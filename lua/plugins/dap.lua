local mason_bin = vim.fn.stdpath "data" .. "/mason/bin/"

local function dap_call(method)
  return function()
    require("dap")[method]()
  end
end

return {
  "mfussenegger/nvim-dap",
  dependencies = {
    { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
  },
  keys = {
    { "<F5>", dap_call "continue", desc = "DAP continue" },
    { "<F10>", dap_call "step_over", desc = "DAP step over" },
    { "<F11>", dap_call "step_into", desc = "DAP step into" },
    { "<F12>", dap_call "step_out", desc = "DAP step out" },
    { "<leader>db", dap_call "toggle_breakpoint", desc = "DAP toggle breakpoint" },
    { "<leader>dt", dap_call "terminate", desc = "DAP terminate" },
    {
      "<leader>du",
      function()
        require("dapui").toggle()
      end,
      desc = "DAP toggle UI",
    },
  },
  config = function()
    local dap, dapui = require "dap", require "dapui"

    dapui.setup()
    dap.listeners.after.event_initialized["dapui_config"] = dapui.open
    dap.listeners.before.event_terminated["dapui_config"] = dapui.close
    dap.listeners.before.event_exited["dapui_config"] = dapui.close

    dap.adapters.lldb = {
      type = "executable",
      command = mason_bin .. "codelldb",
      name = "lldb",
    }

    for _, lang in ipairs { "c", "cpp", "rust", "zig" } do
      dap.configurations[lang] = {
        {
          name = "Launch",
          type = "lldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
      }
    end

    dap.adapters.python = {
      type = "executable",
      command = mason_bin .. "debugpy-adapter",
    }

    dap.configurations.python = {
      {
        type = "python",
        request = "launch",
        name = "Launch file",
        program = "${file}",
        pythonPath = function()
          return require("python_env").interpreter(vim.fn.expand "%:p:h")
        end,
      },
    }
  end,
}
