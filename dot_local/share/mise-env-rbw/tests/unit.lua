local calls = {}
local locked = false
package.preload.cmd = function()
    return {exec = function(command, opts)
        calls[#calls+1] = {command=command, opts=opts}
        if command == 'exec rbw unlocked' then
            if locked then error('locked') end
            return ''
        end
        return '  mock secret\n\n'
    end}
end
PLUGIN = {}
dofile('hooks/mise_env.lua')
local result = PLUGIN:MiseEnv({options={profile='work', secrets={A='item', B={item='item'}}}})
assert(#calls == 2)
assert(result.env[1].value == '  mock secret\n')
assert(result.env[2].key == 'B')
assert(result.redact and not result.cacheable)
assert(calls[2].opts.env.RBW_PROFILE == 'work')
assert(calls[2].opts.env.MISE_RBW_FIELD == 'password')
assert(not pcall(function() PLUGIN:MiseEnv({options={secrets={['BAD-NAME']='item'}}}) end))
locked = true
assert(not pcall(function() PLUGIN:MiseEnv({options={secrets={A='item'}}}) end))
print('Mock tests passed')
