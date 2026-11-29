{
  nix-homebrew,
  username,
  ...
}:
{
  nix-homebrew = {
    enable = true;
    user = username;
    enableRosetta = false;
  };

  homebrew = {
    enable = true;
    user = username;
    onActivation = {
      upgrade = true;
      autoUpdate = true;
      cleanup = "uninstall";
    };
    global.autoUpdate = false;

    casks = [
      "google-chrome"
      "slack"
      "telegram"
      "obsidian"
      "ghostty"
      "raycast"
      "cursor"
      "tailscale-app"
      "codex"
    ];

    brews = [
      "llama.cpp"
      "uv"
      "whisper.cpp"
    ];
  };
}
