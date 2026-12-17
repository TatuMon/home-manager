{ ... }:
{
  nix.registry = {
    embedded-c.to = {
      type = "github";
      owner = "TatuMon";
      repo = "embedded-c-nix";
    };
  };
}
