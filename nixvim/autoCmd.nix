[
  {
    pattern = [ "*.nix" ];
    command = "setlocal shiftwidth=2 tabstop=2 softtabstop=2 expandtab";
    event = [
      "BufRead"
      "BufNewFile"
    ];
  }
  {
    pattern = [ "*.h" ];
    command = "set filetype=c";
    event = [
      "BufRead"
      "BufNewFile"
    ];
  }
  {
    pattern = [ "*.hpp" ];
    command = "set filetype=cpp";
    event = [
      "BufRead"
      "BufNewFile"
    ];
  }
  {
    pattern = [ ".env" ];
    command = "set filetype=env";
    event = [
      "BufRead"
      "BufNewFile"
    ];
  }
]
