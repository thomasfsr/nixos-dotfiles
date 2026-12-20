{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/dotfiles";
  symlink = config.lib.file.mkOutOfStoreSymlink;

  configs = {
    mango = "mango";
    nvim = "nvim";
    foot = "foot";
    waybar = "waybar";
    ghostty = "ghostty";
    yazi = "yazi";
    rofi = "rofi";
    dunst = "dunst";
  };
in
{
  imports = [
    ./modules/development.nix
  ];
  home.username = "tfsr";
  home.homeDirectory = "/home/tfsr";
  home.stateVersion = "26.05";

  home.sessionPath = [
    "$HOME/.zvm/bin"
    "$HOME/.config/herd-lite/bin"
    "$HOME/.config/composer/vendor/bin"
    "$HOME/.local/bin"
  ];
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      btw = "echo i use mango btw";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#mango-btw";
      nup = "cd ~/nixos-dotfiles && nix flake update && sudo nixos-rebuild switch --flake .#mango-btw";
      vi = "nvim";
      gitok = "git add . && git commit -m 'ok' && git push";
      ls = "eza --icons";
      ll = "eza -lah --icons";
      la = "eza -a --icons";
      lt = "eza --tree --level=2 --icons";
    };

    initContent = ''
        # Se estiver usando o zsh-vi-mode, ajuste para o método recomendado:
        # source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh

      if [[ -z "$WAYLAND_DISPLAY" && "$(tty)" == /dev/tty1 ]]; then
        exec mango
      fi
    '';
  };

  programs.git.enable = true;

  programs.starship = {
    enable = true;

    settings = {
      bun.symbol = " ";
      nodejs.symbol = " ";
      python.symbol = " ";
      golang.symbol = " ";
      rust.symbol = " ";
      zig.symbol = " ";
      php.symbol = " ";
      lua.symbol = " ";
      nix_shell.symbol = " ";
      git_branch.symbol = " ";
      docker_context.symbol = " ";
      package.symbol = "󰏗 ";
    };
  };

  home.packages = with pkgs; [

    # Terminal utilities
    wget
    unzip
    psmisc
    htop
    imagemagick
    yazi
    eza
    jq
    lazygit
    yq-go
    strace
    lsof

    # Terminal emulators
    foot
    ghostty

    # Desktop applications
    libreoffice
    thunar
    rofi
    obs-studio
    freecad

    # Wayland
    waybar
    swaybg
    swayimg
    sway-audio-idle-inhibit
    wayfreeze
    dunst

    # Screenshots
    grim
    slurp
    satty

    # Clipboard
    wl-clipboard
    wl-clip-persist
    cliphist

    # Other utilities
    brightnessctl
    docker-compose
    xrdb

    # Audio / media
    pavucontrol
    playerctl

    # Security
    keepassxc
  ];
  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = symlink "${dotfiles}/${subpath}";
  }) configs;

  gtk = {
    enable = true;

    theme = {
      name = "Adwaita";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    font = {
      name = "Sans";
      size = 10;
    };
  };

  systemd.user.services = {
    wallpaper = {
      Unit = {
        Description = "Dynamic MangoWM wallpaper";
      };

      Service = {
        Type = "simple";
        ExecStart = "%h/.config/mango/scripts/wallpaper.sh";
      };
    };

    wallpaper-refresh = {
      Unit = {
        Description = "Refresh MangoWM wallpaper";
      };

      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.systemd}/bin/systemctl --user restart wallpaper.service";
      };
    };
  };

  systemd.user.timers.wallpaper = {
    Unit = {
      Description = "Schedule wallpaper changes";
    };

    Timer = {
      OnCalendar = [
        "*-*-* 06:00:00"
        "*-*-* 17:00:00"
      ];
      Persistent = true;
      Unit = "wallpaper-refresh.service";
    };

    Install = {
      WantedBy = [ "timers.target" ];
    };
  };
}
