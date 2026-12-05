-- Codex (GPT-6.2 Sol, medium effort, fast tier) in a split, fed with context from the buffer.
-- <leader>c prefix because <leader>a is harpoon add.
local function cli() return require 'sidekick.cli' end

local function send(msg)
  return function() cli().send { msg = msg, name = 'codex' } end
end

return {
  'folke/sidekick.nvim',
  opts = {
    nes = { enabled = false }, -- Next Edit Suggestions need a Copilot subscription
    cli = {
      picker = 'telescope',
      tools = {
        codex = {
          cmd = {
            'codex',
            '-m',
            'gpt-6.2-sol',
            '-c',
            'service_tier="fast"',
            '-c',
            'model_reasoning_effort="medium"',
            '-c',
            'hide_agent_reasoning=true',
            '-c',
            'model_reasoning_summary="none"',
          },
        },
      },
    },
  },
  keys = {
    { '<c-.>', function() cli().focus { name = 'codex' } end, mode = { 'n', 't', 'i', 'x' }, desc = 'Codex: focus/hide' },
    { '<leader>cc', function() cli().toggle { name = 'codex', focus = true } end, desc = 'Codex: toggle' },
    { '<leader>cd', function() cli().close { name = 'codex' } end, desc = 'Codex: close session' },
    { '<leader>ct', send '{this}', mode = { 'n', 'x' }, desc = 'Codex: send this' },
    { '<leader>cf', send '{file}', desc = 'Codex: send file' },
    { '<leader>cv', send '{selection}', mode = { 'x' }, desc = 'Codex: send selection' },
    {
      '<leader>cp',
      function()
        cli().prompt {
          cb = function(_, text)
            if text then cli().send { text = text, name = 'codex' } end
          end,
        }
      end,
      mode = { 'n', 'x' },
      desc = 'Codex: pick prompt',
    },
  },
}
