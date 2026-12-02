-- neotat: tat's sessions in Neovim (the plugin lives in the tat repo).
-- :Tat toggles the sidebar; in it, ? lists the keys. Ctrl-] goes between a
-- session's terminal and the sidebar, both ways.
return {
  dir = '~/code/personal/tat/clients/neovim',
  name = 'neotat',
  cmd = 'Tat',
  keys = {
    { '<leader>tt', '<cmd>Tat toggle<cr>', desc = '[T]oggle [t]at sidebar' },
    { '<leader>ts', '<cmd>Tat switch<cr>', desc = '[T]at: [s]witch session' },
  },
  -- The daily tat (~/.local/bin/tat on the PATH). For the dev tat instead:
  -- cmd = { vim.fn.expand '~/code/personal/tat/target/debug/tat', 'serve' },
  -- args = { '--config-dir', vim.fn.expand '~/.local/state/tat-dev',
  --          '--state-dir', vim.fn.expand '~/.local/state/tat-dev' },
  opts = {
    cmd = { vim.fn.expand '~/.local/bin/tat', 'serve' },
  },
}
