{ config, ... }:
let
  personalCodeDir = "${config.home.homeDirectory}/Code/Tatumon";
  workCodeDir = "${config.home.homeDirectory}/Code/Work";
in
{
  age.secrets = {
    "git/workidentity" = {
      file = ./../secrets/gitworkidentity.age;
      path = "${workCodeDir}/.gitidentity";
    };
    "git/personalidentity" = {
      file = ./../secrets/gitpersonalidentity.age;
      path = "${personalCodeDir}/.gitidentity";
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "tatumon";
      user.email = "tatumonar@proton.me";
      init.defaultBranch = "main";
      core.editor = "nvim";
      alias.stashall = "stash --include-untracked";
    };
    includes = [
      {
        path = config.age.secrets."git/workidentity".path;
        condition = "gitdir:${workCodeDir}/**";
      }
      {
        path = config.age.secrets."git/personalidentity".path;
        condition = "gitdir:${personalCodeDir}/**";
      }
    ];
  };

  home.file = {
    "${personalCodeDir}/.gitconfig" = {
      # Git configuration common to all personal projects
      recursive = true;
      text = "";
    };
    "${workCodeDir}/.gitconfig" = {
      # Git configuration common to all work projects
      recursive = true;
      text = "";
    };
  };
}
