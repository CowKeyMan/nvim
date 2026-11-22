return {
  -- Use 'serve' as the primary subcommand argument
  cmd = { 'clice', 'serve' }, 
  filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
  root_markers = { 'compile_commands.json', 'compile_flags.txt', '.git' },
  single_file_support = true,
}
