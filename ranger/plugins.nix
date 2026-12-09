{ pkgs }:
[
  {
    # https://github.com/cdump/ranger-devicons2
    name = "devicons2";
    src = pkgs.fetchFromGitHub {
      owner = "cdump";
      repo = "ranger-devicons2";
      rev = "94bdcc19218681debb252475fd9d11cfd274d9b1";
      sha256 = "sha256-aJCIoDfzmOnzMLlbOe+dy6129n5Dc4OrefhHnPsgI8k=";
    };
  }
  {
    # https://github.com/jchook/ranger-zoxide
    name = "zoxide";
    src = pkgs.fetchFromGitHub {
      owner = "jchook";
      repo = "ranger-zoxide";
      rev = "c64d4aed906487cc8c648f51814682a2c01c21d9";
      sha256 = "sha256-63EAmdvOxfaBVHKxAp4OyAA+nX3+FPlqFXTvKrmAnYE=";
    };
  }
  {
    # https://github.com/MuXiu1997/ranger-fzf-filter
    name = "fzf-filter";
    src = pkgs.fetchFromGitHub {
      owner = "MuXiu1997";
      repo = "ranger-fzf-filter";
      rev = "bf16de2e4ace415b685ff7c58306d0c5146f9f43";
      sha256 = "sha256-4J0OLNeXPKvS7WvpgGWJPOeecXFG0QJ5/GbM3qogFTk=";
    };
  }
  {
    # https://github.com/maximtrp/ranger-archives
    name = "archives";
    src = pkgs.fetchFromGitHub {
      owner = "maximtrp";
      repo = "ranger-archives";
      rev = "1f5629bc81e6798deec6a767d780e271dc517d27";
      sha256 = "sha256-mKz+4TgpenEebag1aWscfC1mTkKQVYPfy/Crz5Mnvbw=";
    };
  }
  {
    # https://github.com/Stock84-dev/ranger-most-used-sort
    name = "most-used-sort";
    src =
      pkgs.fetchFromGitHub {
        owner = "Stock84-dev";
        repo = "ranger-most-used-sort";
        rev = "2f8978f116515d3ea740d18cd08c973c453bd062";
        sha256 = "sha256-x2LN58519vkUwVwePdcLKgz/n6ULedRMWyhXFYiwXMc=";
      }
      + /plugin_most_used.py;
  }
]
