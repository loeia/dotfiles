local fn = vim.fn
local api = vim.api

local pack_root = fn.stdpath("data") .. "/site/pack/nvim"

local by_name = {}
local specs = {}

local function echo_err(msg)
  api.nvim_echo({ { msg, "ErrorMsg" } }, true, {})
end

-------------------------------------------------------------------------------
-- Install
-------------------------------------------------------------------------------
local function install(spec)
  local kind = spec.start and "start" or "opt"
  local dest = pack_root .. "/" .. kind .. "/" .. spec.name

  if vim.uv.fs_stat(dest) then
    return
  end

  fn.mkdir(pack_root .. "/" .. kind, "p")

  local url = spec.url
  if not url:find("^https?://") then
    url = "https://github.com/" .. url .. ".git"
  end

  io.stderr:write("nvim pack: installing " .. spec.name .. " ...\n")

  local out = fn.system({ "git", "clone", "--depth", "1", url, dest })
  if vim.v.shell_error ~= 0 then
    api.nvim_echo({
      { "Failed to clone " .. spec.name .. ":\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    return
  end

  if spec.build == "make" then
    fn.system({ "make", "-C", dest })
  end
end

-------------------------------------------------------------------------------
-- Load an opt plugin (and its dependencies) on demand.
-------------------------------------------------------------------------------
-- :packadd sources plugin/ but NOT after/plugin/, so opt plugins that
-- register themselves there (e.g. cmp-buffer, cmp-cmdline, cmp_luasnip) would
-- never activate. Source those files manually.
local function source_after_plugin(name)
  local dir = pack_root .. "/opt/" .. name .. "/after/plugin"
  if vim.uv.fs_stat(dir) == nil then
    return
  end

  local files = fn.glob(dir .. "/**/*.lua", false, true)
  vim.list_extend(files, fn.glob(dir .. "/**/*.vim", false, true))
  table.sort(files)

  for _, file in ipairs(files) do
    local ok, err = pcall(vim.cmd.source, fn.fnameescape(file))
    if not ok then
      echo_err("Failed to source " .. file .. ":\n" .. tostring(err))
    end
  end
end

local function packadd(name)
  local spec = by_name[name]
  if not spec or spec.start or spec.loaded or spec._loading then
    return
  end

  -- Phase 1: `packadd` every plugin in the dependency tree (deps first) so that
  -- all their runtime files are on 'runtimepath' before anything else runs.
  local order = {}
  local function load_tree(n)
    local s = by_name[n]
    if not s or s.start or s.loaded or s._loading then
      return
    end
    s._loading = true
    for _, dep in ipairs(s.requires or {}) do
      load_tree(dep)
    end
    vim.cmd("packadd " .. n)
    s.loaded = true
    s._loading = false
    table.insert(order, n)
  end
  load_tree(name)

  -- Phase 2: source after/plugin/ (skipped by :packadd at runtime).
  for _, n in ipairs(order) do
    source_after_plugin(n)
  end

  -- Phase 3: user config, dependencies first.
  for _, n in ipairs(order) do
    local s = by_name[n]
    if s and s.config then
      s.config()
    end
  end
end

-------------------------------------------------------------------------------
-- Discover plugin files in lua/plugins/**/*.lua.
-------------------------------------------------------------------------------
local function discover()
  local lua_root = fn.stdpath("config") .. "/lua/"
  local files = fn.glob(lua_root .. "plugins/**/*.lua", false, true)
  table.sort(files)

  for _, file in ipairs(files) do
    local mod = file:sub(#lua_root + 1):gsub("%.lua$", ""):gsub("/", ".")

    local ok, result = pcall(require, mod)
    if not ok then
      echo_err("Failed to load " .. mod .. ":\n" .. tostring(result))
    elseif type(result) == "table" then
      if type(result[1]) == "table" then
        vim.list_extend(specs, result)
      else
        table.insert(specs, result)
      end
    end
  end
end

-------------------------------------------------------------------------------
-- Register lazy-loading triggers for an opt plugin.
-------------------------------------------------------------------------------
local function comma_list(v)
  return type(v) == "table" and table.concat(v, ",") or v
end

local function register_triggers(spec)
  local function load()
    packadd(spec.name)
  end

  if spec.cmd then
    api.nvim_create_autocmd("CmdUndefined", { pattern = comma_list(spec.cmd), callback = load })
  end

  if spec.event then
    local events = type(spec.event) == "table" and spec.event or { spec.event }
    api.nvim_create_autocmd(events, { once = true, callback = load })
  end

  if spec.ft then
    api.nvim_create_autocmd("FileType", { pattern = comma_list(spec.ft), once = true, callback = load })
  end
end

-------------------------------------------------------------------------------
-- Setup
-------------------------------------------------------------------------------
local function setup()
  discover()

  -- De-duplicate specs (shared dependencies may be declared in several files).
  local seen, uniq = {}, {}
  for _, spec in ipairs(specs) do
    if not seen[spec.name] then
      seen[spec.name] = true
      table.insert(uniq, spec)
    end
  end
  specs = uniq

  for _, spec in ipairs(specs) do
    by_name[spec.name] = spec
    install(spec)
  end

  local start_specs = {}
  for _, spec in ipairs(specs) do
    if spec.start then
      table.insert(start_specs, spec)
    else
      register_triggers(spec)
    end
  end

  if #start_specs == 0 then
    return
  end

  -- Always-loaded plugins become available after packloadall (which runs after
  -- this file), so defer their configs with vim.schedule.
  vim.schedule(function()
    local configured = {}
    local function run_config(name)
      local spec = by_name[name]
      if not spec or configured[name] then
        return
      end
      for _, dep in ipairs(spec.requires or {}) do
        local dep_spec = by_name[dep]
        if dep_spec and dep_spec.start then
          run_config(dep)
        end
      end
      if spec.config then
        local ok, err = pcall(spec.config)
        if not ok then
          echo_err("Error configuring " .. name .. ":\n" .. tostring(err))
        end
      end
      configured[name] = true
    end

    for _, spec in ipairs(start_specs) do
      run_config(spec.name)
    end
  end)
end

setup()
