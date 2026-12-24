# sap.nvim

A warm-spectrum dark colorscheme with builtin desaturation variants, suitable for dark environments and wide gammut monitors.

![Preview](screenshots/preview.png)

## Installation

`vim.pack`

```lua
vim.pack.add({
    'https://github.com/linhusp/sap.nvim',
})
vim.cmd.colorscheme('sap')
```

## Usage

```vim
:colorscheme sap
```

## Showcase

There are the default colorscheme and 3 desaturation variants:

|         default         |       soft        |
| :---------------------: | :---------------: |
| ![Default][default_img] | ![Soft][soft_img] |

|        softer         |         softest         |
| :-------------------: | :---------------------: |
| ![Softer][softer_img] | ![Softest][softest_img] |

## Plugins support

The main focus is for treesitter and lsp highlightings. But I will sometimes add support for other plugins, at least the ones that I actively use.

- [indenmini](https://github.com/nvimdev/indentmini.nvim)
- [gitsigns](https://github.com/lewis6991/gitsigns.nvim)
- [mini.pick](https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-pick.md)
- [blink.cmp](https://github.com/Saghen/blink.cmp)
- mason.nvim

## Applications support

`sap.nvim` also supports the following applications. See `extras/` for their respective themes.

- btop
- foot

## Inspirations

- [xero/miasma.nvim](https://github.com/xero/miasma.nvim)
- [sainnhe/everforest](https://github.com/sainnhe/everforest)

[default_img]: https://raw.githubusercontent.com/linhusp/sap.nvim/master/screenshots/default.png
[soft_img]: https://raw.githubusercontent.com/linhusp/sap.nvim/master/screenshots/soft.png
[softer_img]: https://raw.githubusercontent.com/linhusp/sap.nvim/master/screenshots/softer.png
[softest_img]: https://raw.githubusercontent.com/linhusp/sap.nvim/master/screenshots/softest.png
