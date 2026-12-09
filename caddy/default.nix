{ caddy-nix, config, ... }:
{
  imports = [
    caddy-nix.homeModules.caddy
  ];

  # age.secrets = {
  #   "caddy/caddyfile" = {
  #     file = ./../secrets/caddyfile.age;
  #   };
  # };

  programs.caddy = {
    enable = true;
    # config.path = config.age.secrets."caddy/caddyfile".path;
    config.text = ''
      #####################
      # ALTO RENDIMIENTO #
      #####################
      ar.localhost {
        tls internal
        reverse_proxy localhost:30000
      }

      ar.backend.localhost {
        tls internal
        reverse_proxy localhost:30001
      }

      ##################
      # BDUAR.EVUTION #
      ##################
      bduar.evo.localhost {
        reverse_proxy localhost:30235
      }

      bduar.evo.backend.localhost {
        tls internal
        reverse_proxy localhost:30234
      }

      bduar.evo.mailpit.localhost {
        tls internal
        reverse_proxy localhost:8026
      }

      ##########
      # BDTMT #
      ##########
      bdtmt.localhost {
        tls internal
        reverse_proxy localhost:31235
      }

      bdtmt.backend.localhost {
        tls internal
        reverse_proxy localhost:31234
      }

      ############
      # MAILPIT #
      ###########
      mailpit.localhost {
        tls internal
        reverse_proxy localhost:8025
      }
    '';
  };

  home.sessionVariables = {
    ALTO_RENDIMIENTO_PORT = "30000";
    ALTO_RENDIMIENTO_BACKEND_PORT = "30001";
    BDUAR_EVO_PORT = "30235";
    BDUAR_EVO_BACKEND_PORT = "30234";
    BDTMT_PORT = "31235";
    BDTMT_BACKEND_PORT = "31234";
    MAILPIT_PORT = "8025";
  };
}
