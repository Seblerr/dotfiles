Config.on_filetype('cs', function()
  vim.pack.add({ 'https://github.com/seblyng/roslyn.nvim' })

  vim.env.DOTNET_ROOT = vim.env.DOTNET_ROOT or vim.fn.expand('~/.dotnet')
  vim.env.EnableWindowsTargeting = vim.env.EnableWindowsTargeting or 'true'
  vim.env.NUGET_PACKAGES = vim.env.NUGET_PACKAGES or vim.fn.expand('~/.nuget/packages')
  -- Keep the shared daemon alive for 8 hours (seconds) after the last client disconnects.
  vim.env.ROSLYN_LANGUAGE_SERVER_DAEMON_KEEPALIVE = vim.env.ROSLYN_LANGUAGE_SERVER_DAEMON_KEEPALIVE or tostring(8 * 60 * 60)

  vim.lsp.config('roslyn', {
    settings = {
      -- Analyze only open files instead of the whole solution.
      ['csharp|background_analysis'] = {
        dotnet_analyzer_diagnostics_scope = 'openFiles',
        dotnet_compiler_diagnostics_scope = 'openFiles',
      },
      -- These code lenses search the whole solution for references/tests.
      ['csharp|code_lens'] = {
        dotnet_enable_references_code_lens = false,
        dotnet_enable_tests_code_lens = false,
      },
    },
  })

  require('roslyn').setup({
    choose_target = function(targets)
      local slns = vim.iter(targets):filter(function(t) return t:match('%.sln$') end):totable()
      if #slns == 1 then return slns[1] end
    end,
  })
end)
