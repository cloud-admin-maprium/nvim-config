local M = {}

function M.interpreter(start_dir)
  if vim.env.VIRTUAL_ENV then
    return vim.env.VIRTUAL_ENV .. "/bin/python"
  end

  local project_venv = vim.fs.find(".venv", {
    path = start_dir or vim.fn.getcwd(),
    upward = true,
    type = "directory",
  })[1]
  if project_venv then
    return project_venv .. "/bin/python"
  end

  local home_venv_python = vim.fn.expand "~/.venv/bin/python"
  if vim.fn.executable(home_venv_python) == 1 then
    return home_venv_python
  end

  return vim.fn.exepath "python3"
end

return M
