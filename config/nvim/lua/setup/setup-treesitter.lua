-- [[ Configure Treesitter ]]
-- See `:help nvim-treesitter`
local ensure_installed = {
  -- If a parser is missing entirely, reinstall from the nvim-treesitter repo:
  -- `nvim -l scripts/install-parsers.lua python rust` (run in the plugin checkout).
  'c', 'cpp', 'go', 'lua',
  'java', 'scala',
  'html', 'css',
  'latex', 'markdown',
  'python',
  'rust', 'zig',
  'jsx', 'tsx', 'javascript', 'typescript',
  'vimdoc', 'vim', 'bash'
}

local function install_missing_parsers()
  local ok, treesitter = pcall(require, 'nvim-treesitter')
  if not ok then
    return
  end

  local installed = {}
  for _, lang in ipairs(treesitter.get_installed()) do
    installed[lang] = true
  end

  local missing = {}
  for _, lang in ipairs(ensure_installed) do
    if not installed[lang] then
      missing[#missing + 1] = lang
    end
  end

  if #missing == 0 then
    return
  end

  -- Temporary stopgap until a clearer parser manager wins out upstream.
  local install_ok, err = pcall(function()
    treesitter.install(missing):wait(300000)
  end)

  if not install_ok then
    vim.schedule(function()
      vim.notify(('Treesitter parser install failed: %s'):format(err), vim.log.levels.WARN)
    end)
  end
end

install_missing_parsers()

local use_default_indent = { python = true, rust = true, markdown = true }

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterSetup', { clear = true }),
  callback = function(event)
    local lang = vim.treesitter.language.get_lang(event.match)
    if not lang or not vim.treesitter.language.add(lang) then
      return
    end

    vim.treesitter.start(event.buf, lang)
    if not use_default_indent[lang] and vim.treesitter.query.get(lang, 'indents') then
      vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- vim: ts=2 sts=2 sw=2 et
