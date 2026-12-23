local color_shifter = require('sap.utils')
local M = {}

M.build = function(opts)
    local colors = {
        bg = '#151e1c',
        fg = '#b6a677',
        clay = '#bb7744',
        grass = '#78834b',
        sand = '#b8944e',
        tree = '#5f875f',
        rock = '#77644b',
        seed = '#a18456',
        moss = '#7c8b6d',
        bark = '#6a6a60',
        shade = '#45473e',

        bg1 = '#122220',
        bg2 = '#152823',
        bg3 = '#192e28',
        bg4 = '#1d352e',
    }

    color_shifter.parse(colors.bg)

    -- Desaturation variants
    local protected_colors = { bg = true }

    if opts.variant ~= nil then
        for key, color in pairs(colors) do
            if not protected_colors[key] then
                colors[key] = color_shifter.shift(color, opts.variant)
            end
        end
    end

    local c = colors

    if opts.zen_mode then
        c.function_fg = c.fg
        c.identifier_fg = c.seed
        c.type = c.tree
        c.special = c.grass
        c.comment = c.moss
        c.constant = c.fg
    else
        c.function_fg = c.grass
        c.identifier_fg = c.fg
        c.type = c.grass
        c.special = c.clay
        c.comment = c.bark
        c.constant = c.seed
    end

    c.diff_add_bg = '#273725'
    c.diff_change_bg = '#30362b'
    c.diff_delete_bg = '#3a2f27'
    c.special_char = '#7f7c66'

    return {
        -- Basic editor highlights
        ColorColumn = { bg = c.shade },
        Conceal = { fg = c.shade },
        CurSearch = { fg = c.bg, bg = c.clay, bold = true },
        Cursor = { fg = c.bg, bg = c.fg },
        lCursor = { fg = c.bg, bg = c.seed },
        CursorIM = { link = 'Cursor' },
        CursorColumn = { bg = c.bg2 },
        CursorLine = { bg = c.bg2 },
        Directory = { fg = c.moss, bold = true },
        DiffAdd = { fg = c.grass, bg = c.diff_add_bg },
        DiffChange = { bg = c.diff_change_bg },
        DiffDelete = { fg = c.clay, bg = c.diff_delete_bg },
        DiffText = { fg = c.bg, bg = c.moss },
        DiffTextAdd = { link = 'DiffText' },
        EndOfBuffer = { link = 'NonText' },
        TermCursor = { reverse = true },
        OkMsg = { fg = c.grass },
        WarningMsg = { fg = c.sand },
        ErrorMsg = { fg = c.clay },
        StderrMsg = { link = 'ErrorMsg' },
        StdoutMsg = {},
        WinSeparator = { link = 'LineNr' },
        Folded = { fg = c.bark, bg = c.bg2 },
        FoldColumn = { fg = c.bark, bold = true },
        SignColumn = { fg = c.bark },
        IncSearch = { link = 'CurSearch' },
        Substitute = { fg = c.bg, bg = c.sand },
        LineNr = { fg = c.shade },
        CursorLineNr = { fg = c.grass, bold = true },
        CursorLineFold = { link = 'FoldColumn' },
        CursorLineSign = { link = 'SignColumn' },
        MatchParen = { fg = c.sand, bold = true, underline = true },
        ModeMsg = { fg = c.fg },
        MsgArea = {},
        MsgSeparator = { link = 'StatusLine' },
        MoreMsg = { fg = c.tree },
        NonText = { fg = c.shade },
        Normal = { fg = c.fg, bg = c.bg },
        NormalFloat = { bg = c.bg2 },
        FloatBorder = { fg = c.bark, bg = c.bg },
        FloatShadow = { bg = '#051a18', blend = 80 },
        FloatTitle = { fg = c.fg, bg = c.bg3, bold = true },
        FloatFooter = { link = 'FloatTitle' },
        NormalNC = {},
        Pmenu = { bg = c.bg2 },
        PmenuSel = { fg = c.bg, bg = c.grass, blend = 0 },
        PmenuKind = { fg = c.moss },
        PmenuKindSel = { link = 'PmenuSel' },
        PmenuExtra = { fg = c.bark },
        PmenuExtraSel = { link = 'PmenuExtraSel' },
        PmenuSbar = { link = 'Pmenu' },
        PmenuThumb = { bg = c.bark },
        PmenuMatch = { fg = c.clay, bold = true },
        PmenuMatchSel = { bold = true },
        PmenuBorder = { link = 'FloatBorder' },
        PmenuShadow = { link = 'FloatShadow' },
        ComplMatchIns = {},
        PreInsert = { link = 'Added' },
        ComplHint = { link = 'NonText' },
        ComplHintMore = { link = 'MoreMsg' },
        Question = { link = 'MoreMsg' },
        QuickFixLine = { link = 'Search' },
        Search = { fg = c.bg, bg = c.grass },
        SnippetTabstop = { bg = c.bg3 },
        SnippetTabstopActive = { link = 'SnippetTabstop' },
        SpecialKey = { link = 'Special' },
        SpellBad = { undercurl = true, sp = c.clay },
        SpellCap = { undercurl = true, sp = c.sand },
        SpellLocal = { undercurl = true, sp = c.tree },
        SpellRare = { link = 'SpellLocal' },
        StatusLine = { fg = c.moss },
        StatusLineNC = { fg = c.bark },
        StatusLineTerm = { link = 'StatusLine' },
        StatusLineTermNC = { link = 'StatusLineNC' },
        TabLine = { link = 'StatusLineNC' },
        TabLineFill = { link = 'TabLine' },
        TabLineSel = { link = 'StatusLine' },
        Title = { fg = c.fg, bold = true },
        Visual = { fg = c.bg2, bg = c.grass },
        Whitespace = { fg = c.shade },
        WildMenu = { link = 'PmenuSel' },
        WinBar = { link = 'StatusLine' },
        WinBarNC = { link = 'StatusLineNC' },

        -- Syntax highlights
        Comment = { fg = c.comment },
        Constant = { fg = c.constant },
        String = { fg = c.rock },
        Character = { link = 'Constant' },
        Number = { link = 'Constant' },
        Boolean = { link = 'Constant' },
        Float = { link = 'Number' },
        Identifier = { fg = c.identifier_fg },
        Function = { fg = c.function_fg },
        Statement = { fg = c.tree, bold = true },
        Conditional = { link = 'Statement' },
        Repeat = { link = 'Statement' },
        Label = { link = 'Statement' },
        Operator = { fg = c.fg },
        Keyword = { fg = c.tree, bold = true },
        Exception = { link = 'Statement' },
        PreProc = { fg = c.tree },
        Include = { link = 'PreProc' },
        Define = { link = 'PreProc' },
        Macro = { link = 'PreProc' },
        PreCondit = { link = 'PreProc' },
        Type = { fg = c.grass },
        StorageClass = { link = 'Type' },
        Structure = { link = 'Type' },
        Typedef = { link = 'Type' },
        Special = { fg = c.special },
        SpecialChar = { link = 'Special' },
        Tag = { link = 'Special' },
        Delimiter = { fg = c.seed },
        SpecialComment = { link = 'Special' },
        Debug = { link = 'Special' },
        Underlined = { underline = true },
        Ignore = { fg = c.bark },
        Error = { fg = c.clay, reverse = true },
        Todo = { fg = c.sand, bold = true, underline = true },
        Added = { fg = c.grass },
        Changed = { fg = c.moss },
        Removed = { fg = c.clay },

        -- Diagnostic
        DiagnosticError = { fg = c.clay },
        DiagnosticWarn = { fg = c.sand },
        DiagnosticInfo = { fg = c.tree },
        DiagnosticHint = { fg = c.moss },
        DiagnosticOk = { fg = c.grass },
        DiagnosticVirtualLinesError = { fg = c.clay, reverse = true },
        DiagnosticVirtualLinesWarn = { fg = c.sand, reverse = true },
        DiagnosticVirtualLinesInfo = { fg = c.tree, reverse = true },
        DiagnosticVirtualLinesHint = { fg = c.moss, reverse = true },
        DiagnosticVirtualLinesOk = { fg = c.grass, reverse = true },
        DiagnosticUnderlineError = { underline = true, sp = c.clay },
        DiagnosticUnderlineWarn = { underline = true, sp = c.sand },
        DiagnosticUnderlineInfo = { underline = true, sp = c.tree },
        DiagnosticUnderlineHint = { underline = true, sp = c.moss },
        DiagnosticUnderlineOk = { underline = true, sp = c.grass },
        DiagnosticDeprecated = { strikethrough = true },
        DiagnosticUnnecessary = { underline = true },

        -- Text
        Bold = { bold = true },

        -- Treesitter
        ['@variable'] = { link = 'Identifier' },
        ['@variable.builtin'] = { link = 'Special' },
        ['@variable.parameter'] = { link = '@variable' },
        ['@variable.parameter.builtin'] = { link = 'Special' },
        ['@variable.member'] = { link = '@variable' },
        ['@constant'] = { link = 'Constant' },
        ['@constant.builtin'] = { link = 'Special' },
        ['@constant.macro'] = { link = '@constant' },
        ['@module'] = { link = 'Structure' },
        ['@module.builtin'] = { link = 'Special' },
        ['@label'] = { link = 'Label' },
        ['@string'] = { link = 'String' },
        ['@string.documentation'] = { link = '@string' },
        ['@string.regexp'] = { link = 'Special' },
        ['@string.escape'] = { link = 'Special' },
        ['@string.special'] = { link = 'Special' },
        ['@string.special.url'] = { link = 'Underlined' },
        ['@character'] = { link = 'Character' },
        ['@character.special'] = { link = 'Special' },
        ['@boolean'] = { link = 'Boolean' },
        ['@number'] = { link = 'Number' },
        ['@number.float'] = { link = '@number' },
        ['@type'] = { link = 'Type' },
        ['@type.builtin'] = { fg = c.tree },
        ['@type.definition'] = { link = '@type' },
        ['@attribute'] = { link = 'PreProc' },
        ['@attribute.builtin'] = { link = 'Special' },
        ['@property'] = { link = 'Identifier' },
        ['@function'] = { link = 'Function' },
        ['@function.builtin'] = { link = 'Special' },
        ['@function.call'] = { link = '@function' },
        ['@function.macro'] = { link = '@function' },
        ['@function.method'] = { link = 'Identifier' },
        ['@constructor'] = { link = 'Special' },
        ['@operator'] = { link = 'Operator' },
        ['@keyword'] = { link = 'Keyword' },
        ['@keyword.coroutine'] = { link = '@keyword' },
        ['@keyword.function'] = { link = '@keyword' },
        ['@keyword.operator'] = { link = '@keyword' },
        ['@keyword.import'] = { link = '@keyword' },
        ['@keyword.type'] = { link = '@keyword' },
        ['@keyword.modifier'] = { link = '@keyword' },
        ['@keyword.repeat'] = { link = '@keyword' },
        ['@keyword.return'] = { link = '@keyword' },
        ['@keyword.debug'] = { link = 'Debug' },
        ['@keyword.exception'] = { link = '@keyword' },
        ['@keyword.conditional'] = { link = '@keyword' },
        ['@keyword.directive'] = { link = 'PreProc' },
        ['@punctuation.delimiter'] = { link = 'Delimiter' },
        ['@punctuation.bracket'] = { link = 'Delimiter' },
        ['@punctuation.special'] = { link = 'Special' },
        ['@comment'] = { link = 'Comment' },
        ['@comment.documentation'] = { link = '@comment' },
        ['@comment.error'] = { link = 'DiagnosticError' },
        ['@comment.warning'] = { link = 'DiagnosticWarn' },
        ['@comment.todo'] = { link = 'Todo' },
        ['@comment.note'] = { link = 'DiagnosticInfo' },
        ['@markup.strong'] = { bold = true },
        ['@markup.italic'] = { italic = true },
        ['@markup.strikethrough'] = { strikethrough = true },
        ['@markup.underline'] = { underline = true },
        ['@markup.heading'] = { fg = c.sand, bold = true },
        ['@markup.quote'] = { link = 'String' },
        ['@markup.math'] = { link = 'Special' },
        ['@markup.link'] = { fg = c.grass, underline = true },
        ['@markup.raw'] = { fg = c.seed },
        ['@markup.list'] = { link = 'Special' },
        ['@diff.plus'] = { link = 'DiffAdd' },
        ['@diff.minus'] = { link = 'DiffDelete' },
        ['@diff.delta'] = { link = 'DiffChange' },
        ['@tag'] = { link = 'Special' },
        ['@tag.builtin'] = { link = '@tag' },
        ['@tag.attribute'] = { link = '@tag' },
        ['@tag.delimiter'] = { link = 'Delimiter' },

        -- Specifics
        ['@tag.kdl'] = { link = 'Keyword' },
        ['@constructor.lua'] = { link = 'Function' },
        ['@markup.raw.markdown_inline'] = { fg = c.special, bg = c.bg1 },
        netrwSymlink = { fg = c.moss },
        netrwExe = { fg = c.grass },
        fishEscapedNl = { link = 'Special' },
        pythonBuiltin = { link = 'Special' },
        pythonAttribute = { link = 'Function' },

        -- Plugins ---------------------------------------------------
        -- indenmini
        IndentLine = { fg = c.shade },
        IndentLineCurrent = { fg = c.moss },

        -- gitsigns
        GitSignsAdd = { link = 'Added' },
        GitSignsChange = { link = 'Changed' },
        GitSignsDelete = { link = 'Removed' },

        -- mini.pick
        MiniPickBorder = { link = 'FloatBorder' },
        MiniPickBorderBusy = { link = 'DiagnosticFloatingWarn' },
        MiniPickBorderText = { link = 'FloatTitle' },
        MiniPickCursor = { nocombine = true, blend = 100 },
        MiniPickIconDirectory = { link = 'Directory' },
        MiniPickIconFile = { link = 'MiniPickNormal' },
        MiniPickHeader = { link = 'DiagnosticFloatingHint' },
        MiniPickMatchCurrent = { link = 'PmenuSel' },
        MiniPickMatchRanges = { link = 'PmenuMatch' },
        MiniPickNormal = { link = 'NormalFloat' },
        MiniPickPreviewLine = { link = 'CursorLine' },
        MiniPickPreviewRegion = { link = 'IncSearch' },
        MiniPickPrompt = { link = 'NormalFloat' },
        MiniPickPromptCaret = { fg = c.tree },
        MiniPickPromptPrefix = { fg = c.tree },

        -- blink.cmp
        BlinkCmpMenu = { link = 'Pmenu' },
        BlinkCmpMenuBorder = { link = 'PmenuBorder' },
        BlinkCmpMenuSelection = { link = 'PmenuSel' },
        BlinkCmpScrollBarThumb = { link = 'PmenuThumb' },
        BlinkCmpScrollBarGutter = { link = 'PmenuSbar' },
        BlinkCmpLabel = { link = 'Pmenu' },
        BlinkCmpLabelDeprecated = { link = 'PmenuExtra' },
        BlinkCmpLabelMatch = { link = 'PmenuMatch' },
        BlinkCmpLabelDetail = { link = 'PmenuExtra' },
        BlinkCmpLabelDescription = { link = 'PmenuExtra' },
        BlinkCmpKind = { link = 'PmenuKind' },
        BlinkCmpSource = { link = 'PmenuExtra' },
        BlinkCmpDoc = { link = 'NormalFloat' },
        BlinkCmpDocBorder = { link = 'FloatBorder' },
        BlinkCmpDocSeparator = { fg = c.bark, bg = c.bg2 },
        BlinkCmpDocCursorline = { link = 'Visual' },
        BlinkCmpSignatureHelp = { link = 'NormalFloat' },
        BlinkCmpSignatureHelpBorder = { link = 'FloatBorder' },

        -- mason
        MasonHeader = { link = 'Title' },
        MasonHeaderSecondary = { link = 'Directory' },
        MasonHeading = { link = 'Title' },
        MasonHighlight = { fg = c.tree },
        MasonHighlightSecondary = { fg = c.tree },
        MasonHighlightBlock = { link = 'PmenuSel' },
        MasonHighlightBlockBold = { link = 'PmenuSel' },
        MasonHighlightBlockSecondary = { link = 'PmenuSel' },
        MasonHighlightBlockBoldSecondary = { link = 'PmenuSel' },
        MasonMuted = { link = 'String' },
        MasonMutedBlock = { link = 'MasonHighlight' },
        MasonMutedBlockBold = { link = 'MasonMuted' },
        MasonError = { link = 'DiagnosticError' },
        MasonWarning = { link = 'DiagnosticWarn' },
    }
end

return M
