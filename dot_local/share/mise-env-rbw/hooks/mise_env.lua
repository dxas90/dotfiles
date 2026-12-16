local cmd = require("cmd")

local function required(value, name)
    assert(type(value) == "string" and value ~= "" and not value:find("%z"),
        name .. " must be a non-empty string without NUL")
    return value
end

function PLUGIN:MiseEnv(ctx)
    local opts = ctx.options or {}
    assert(type(opts) == "table", "rbw options must be a table")
    local timeout = tonumber(opts.timeout or 5)
    assert(timeout and timeout > 0 and timeout < math.huge, "invalid timeout")
    assert(type(opts.secrets) == "table", "secrets mapping required")
    local base_env = {}
    if opts.profile ~= nil then
        base_env.RBW_PROFILE = required(opts.profile, "profile")
    end
    if opts.folder ~= nil then required(opts.folder, "folder") end
    local specs, names = {}, {}
    for name, spec in pairs(opts.secrets) do
        assert(type(name) == "string" and name:match("^[A-Za-z_][A-Za-z0-9_]*$"),
            "invalid environment variable name")
        if type(spec) == "string" then spec = { item = spec } end
        assert(type(spec) == "table", "invalid rbw secret mapping")
        local folder = spec.folder or opts.folder
        if folder ~= nil then required(folder, "folder") end
        specs[name] = { item = required(spec.item, "item"),
            field = required(spec.field or "password", "field"), folder = folder }
        table.insert(names, name)
    end
    table.sort(names)
    local variables, resolved = {}, {}
    if #names > 0 then
        local ok = pcall(cmd.exec, "exec rbw unlocked", {env = base_env, timeout = timeout})
        assert(ok, "rbw locked or unavailable; run rbw unlock for the selected profile")
    end
    for _, name in ipairs(names) do
        local spec = specs[name]
        local key = table.concat({spec.folder or "", spec.item, spec.field}, "\0")
        local value = resolved[key]
        if value == nil then
            local env = {}
            for k, v in pairs(base_env) do env[k] = v end
            env.MISE_RBW_ITEM = spec.item
            env.MISE_RBW_FIELD = spec.field
            local command = 'exec rbw get --field="$MISE_RBW_FIELD"'
            if spec.folder ~= nil then
                env.MISE_RBW_FOLDER = spec.folder
                command = command .. ' --folder="$MISE_RBW_FOLDER"'
            end
            command = command .. ' -- "$MISE_RBW_ITEM"'
            local ok, output = pcall(cmd.exec, command, {env = env, timeout = timeout})
            assert(ok and type(output) == "string", "rbw lookup failed for " .. name)
            -- rbw on Unix appends LF; remove exactly one, preserving secret whitespace.
            value = output:gsub("\n$", "")
            assert(value ~= "" and not value:find("%z"), "empty or invalid rbw secret for " .. name)
            resolved[key] = value
        end
        table.insert(variables, {key = name, value = value})
    end
    return {env = variables, cacheable = false, redact = true}
end
