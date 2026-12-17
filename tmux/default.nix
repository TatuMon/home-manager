{ pkgs, config, ... }:
{
  programs.tmux = {
    enable = true;
    shell = "${config.programs.zsh.package}/bin/zsh";
    clock24 = true;
    mouse = true;
    baseIndex = 1;
    plugins = with pkgs.tmuxPlugins; [
      {
        plugin = gruvbox;
        extraConfig = ''
          set -g @tmux-gruvbox "dark"
          set -g @tmux-gruvbox-left-status-a '#S'
          set -g @tmux-gruvbox-right-status-x '%a %d/%m/%Y'
          set -g @tmux-gruvbox-right-status-z '#h #{tmux_mode_indicator}'
        '';
      }
      {
        plugin = tmux-sm;
        extraConfig = ''
          set -g @session_manager_key 's'
          set -g @sessionizer_key 'g'

          set -g @session_manager_height '50%'
          set -g @session_manager_width '60%'
        '';
      }
      {
        plugin = mode-indicator;
        extraConfig = ''
          set -g @mode_indicator_prefix_prompt ' 󱦟 '
          set -g @mode_indicator_copy_prompt '  '
          set -g @mode_indicator_sync_prompt ' 󰓦 '
          set -g @mode_indicator_empty_prompt ' 󰀵 '
          set -g @mode_indicator_prefix_mode_style 'bg=#3B82F6,fg=black'
          set -g @mode_indicator_copy_mode_style 'bg=yellow,fg=black'
          set -g @mode_indicator_sync_mode_style 'bg=red,fg=black'
          set -g @mode_indicator_empty_mode_style 'bg=#665c54,fg=black'
        '';
      }
      {
        plugin = sensible;
      }
      {
        plugin = resurrect;
      }
    ];
    extraConfig = ''
      set -g default-command /bin/zsh
      setw -g mouse on

      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      bind S choose-tree -s

      setw -g pane-base-index 1
      set -g repeat-time 1000
      set -g allow-passthrough on
    '';
  };
}
