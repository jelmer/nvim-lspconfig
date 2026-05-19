---@brief
---
--- https://github.com/jelmer/debian-lsp
---
--- Language Server for Debian packaging files (debian/control, debian/copyright,
--- debian/changelog, debian/watch, debian/source/format, debian/source/options,
--- debian/source/local-options, debian/tests/control, debian/upstream/metadata,
--- debian/rules, and debian/patches/series).
---
--- `debian-lsp` can be installed via cargo:
--- ```sh
--- cargo install debian-lsp
--- ```

vim.filetype.add({
  pattern = {
    ['.*/debian/source/options$'] = 'debsourceoptions',
    ['.*/debian/source/local%-options$'] = 'debsourceoptions',
    ['.*/debian/watch$'] = 'debwatch',
    ['.*/debian/upstream/metadata$'] = 'debupstream',
    ['.*/debian/tests/control$'] = 'autopkgtest',
  },
})

---@type vim.lsp.Config
return {
  cmd = { 'debian-lsp' },
  filetypes = {
    'debcontrol',
    'debcopyright',
    'debchangelog',
    'debsources',
    'debsourceoptions',
    'debwatch',
    'debupstream',
    'autopkgtest',
  },
  root_markers = { 'debian/control', 'debian' },
}
