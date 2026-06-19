return {
  'goolord/alpha-nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    -- Set header
    dashboard.section.header.val = {
      '                                                                         ',
      '                                                                         ',
      '                                                                         ',
      '                                                                         ',
      '                                                                         ',
      '██████╗ ██████╗  █████╗ ██╗███████╗███████╗     ██████╗  ██████╗ ██████╗ ',
      '██╔══██╗██╔══██╗██╔══██╗██║██╔════╝██╔════╝    ██╔════╝ ██╔═══██╗██╔══██╗',
      '██████╔╝██████╔╝███████║██║███████╗█████╗      ██║  ███╗██║   ██║██║  ██║',
      '██╔═══╝ ██╔══██╗██╔══██║██║╚════██║██╔══╝      ██║   ██║██║   ██║██║  ██║',
      '██║     ██║  ██║██║  ██║██║███████║███████╗    ╚██████╔╝╚██████╔╝██████╔╝',
      '╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚══════╝     ╚═════╝  ╚═════╝ ╚═════╝ ',
      '                                                                         ',
      '          ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗             ',
      '          ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║             ',
      '          ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║             ',
      '          ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║             ',
      '          ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║             ',
      '          ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝             ',
      '                                                                         ',
    }

    -- Set menu
    dashboard.section.buttons.val = {
      dashboard.button('e', '  > New file', ':ene <BAR> startinsert <CR>'),
      dashboard.button('f', '  > Find file', ':Telescope find_files<CR>'),
      dashboard.button('r', '  > Recent', ':Telescope oldfiles<CR>'),
      dashboard.button('s', '  > Settings', ':e $MYVIMRC<CR>'),
      dashboard.button('q', '  > Quit NVIM', ':qa<CR>'),
    }

    dashboard.section.footer.val = {
      '                                                     ',
      '                                                     ',
      '                                                     ',
      '               "Whether therefore ye eat, or drink, or whatsoever ye do,',
      '                do all to the Glory of GOD."',
      '', -- Empty string for a gap
      '                                                   - 1 Corinthians 10:31 ',
    }
    -- Send config to alpha
    alpha.setup(dashboard.opts)

    -- Disable folding on alpha buffer
    vim.cmd [[
        autocmd FileType alpha setlocal nofoldenable
    ]]
  end,
}
