{ pkgs, username, ... }:

{
  imports = [
    ./cursor/cursor.nix
  ];

  home.username = username;
  home.homeDirectory = "/Users/${username}";

  # Do not change this value after initial setup.
  home.stateVersion = "25.11";

  # nixpkgs-unstable (27.05) can run ahead of home-manager's release label (26.11).
  home.enableNixpkgsReleaseCheck = false;

  home.sessionPath = [
    "/Users/${username}/.local/bin"
    "/Applications/Obsidian.app/Contents/MacOS"
    "/Applications/Cursor.app/Contents/Resources/app/bin"
    "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
  ];

  # CLI tools managed by Nix.
  home.packages = with pkgs; [
    bat
    claude-code
    git
    gh
    ghq
    tree
    zsh-completions
  ];

  # Dotfiles symlinked into $HOME.
  home.file = {
    ".gitconfig".source = ./git/.gitconfig;
    ".config/starship.toml".source = ./starship/starship.toml;
    ".config/zsh" = {
      source = ./zsh;
      recursive = true;
    };
    ".config/ghostty/config".source = ./ghostty/config;
    ".config/ghostty/banner.txt".source = ./ghostty/banner.txt;
  };

  programs = {
    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      shellAliases = {
        brewup = "brew update && brew upgrade && brew cleanup";
      };
      envExtra = ''
        if [[ -n "$CURSOR_AGENT" || -n "$VSCODE_INJECTION" ]]; then
          eval "$(mise activate zsh --shims)"
        fi
      '';
      initContent = ''
        source ~/.config/zsh/.zshrc
      '';
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    mise = {
      enable = true;
      enableZshIntegration = true;
      globalConfig = {
        tools = {
          node = "24.22.2";
          pnpm = "12.18.0";
        };
      };
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
    };

    home-manager.enable = true;
  };
}
