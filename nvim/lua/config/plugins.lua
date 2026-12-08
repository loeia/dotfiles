-- Plugin management built on Neovim's `vim.pack` (Neovim 0.12+).

local specs = {}
local by_name = {}

local function spec_name(spec)
    return spec.name or (spec.src:gsub("%.git$", ""):match("[^/]+$") or "")
end

local function add_spec(spec)
    spec.name = spec_name(spec)
    if spec.name == "" or type(spec.src) ~= "string" or spec.src == "" then
        vim.notify("plugins: invalid spec: " .. vim.inspect(spec), vim.log.levels.ERROR)
        return
    end
    if by_name[spec.name] then
        return
    end
    by_name[spec.name] = spec
    table.insert(specs, spec)
end

local function collect()
    local root = vim.fn.stdpath("config") .. "/lua/plugins/"
    local files = vim.fn.glob(root .. "**/*.lua", false, true)
    table.sort(files)

    for _, file in ipairs(files) do
        local mod = "plugins." .. file:sub(#root + 1):gsub("%.lua$", ""):gsub("/", ".")
        local ok, result = pcall(require, mod)
        if not ok then
            vim.notify(("plugins: failed to load %s:\n%s"):format(mod, tostring(result)), vim.log.levels.ERROR)
        elseif type(result) == "table" then
            local list = type(result[1]) == "table" and result or { result }
            for _, spec in ipairs(list) do
                add_spec(spec)
            end
        end
    end
end

-- Dependencies first: the list order is the order vim.pack adds and loads them.
local function dependency_order()
    local ordered, seen = {}, {}
    local function visit(spec)
        if seen[spec.name] then
            return
        end
        seen[spec.name] = true
        for _, dep in ipairs(spec.requires or {}) do
            if by_name[dep] then
                visit(by_name[dep])
            else
                vim.notify(("plugins: %s requires unknown plugin %q"):format(spec.name, dep), vim.log.levels.WARN)
            end
        end
        table.insert(ordered, spec)
    end
    for _, spec in ipairs(specs) do
        visit(spec)
    end
    return ordered
end

-- vim.pack has no `build` field; run post-install/update commands from the
-- PackChanged event instead. Registered before the first vim.pack.add().
local builds = {
    ["telescope-fzf-native.nvim"] = { "make" },
}

local function register_builds()
    if next(builds) == nil then
        return
    end
    vim.api.nvim_create_autocmd("PackChanged", {
        callback = function(ev)
            local argv = builds[ev.data.spec.name]
            if not argv or (ev.data.kind ~= "install" and ev.data.kind ~= "update") then
                return
            end
            local ok, obj = pcall(vim.system, argv, { cwd = ev.data.path })
            local res = ok and obj:wait() or nil
            if not ok or res.code ~= 0 then
                local detail = ok and (res.stderr or "") or tostring(obj)
                vim.notify(
                    ("plugins: build failed for %s:\n%s"):format(ev.data.spec.name, detail),
                    vim.log.levels.ERROR
                )
            end
        end,
    })
end

collect()
local ordered = dependency_order()
register_builds()

-- Default `load` is false while init.lua runs: :packadd! makes each plugin
-- require-able immediately and its plugin/ + after/plugin files are sourced by
-- the normal startup sequence.
local ok, err = pcall(vim.pack.add, ordered, { confirm = false })
if not ok then
    vim.notify("plugins: vim.pack.add failed:\n" .. tostring(err), vim.log.levels.ERROR)
end

for _, spec in ipairs(ordered) do
    if spec.config then
        local cok, cerr = pcall(spec.config)
        if not cok then
            vim.notify(("plugins: config for %s failed:\n%s"):format(spec.name, tostring(cerr)), vim.log.levels.ERROR)
        end
    end
end
