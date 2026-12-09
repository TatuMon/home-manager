{
  enable = true;
  signs = {
    dapBreakpoint.text = "🛑";
    dapStopped.text = "▶";
    dapBreakpointRejected.text = "🚫";
    dapBreakpointCondition.text = "❓";
    dapLogPoint.text = "💬";
  };
  adapters = {
    executables.gdb = {
      command = "gdb";
      args = [
        "-q"
        "-i"
        "dap"
      ];
    };
  };
  configurations = {
    php = [
      {
        type = "php";
        request = "attach";
        name = "Listen for XDebug";
        port = 9003;
      }
    ];
    c = [
      {
        type = "gdb";
        request = "launch";
        name = "Launch file";
        program.__raw = ''
                        function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end
        '';
        cwd = "\${workspaceFolder}";
        stopOnEntry = false;
      }
    ];
  };
}
