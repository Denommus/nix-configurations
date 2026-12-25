{
  config,
  pkgs,
  lib,
  ...
}:

{
  system.primaryUser = "yuri";

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
    vim
    gnupg
    nodejs_latest
    yarn
    nixfmt
    #lldb
    exercism
    #nixd
    pinentry_mac
    wasm-pack
    meson
    ninja
    cmake
    uv
    cabal-install
    ghc
  ];

  # Use a custom configuration.nix location.
  # $ darwin-rebuild switch -I darwin-config=$HOME/.config/nixpkgs/darwin/configuration.nix
  # environment.darwinConfig = "$HOME/.config/nixpkgs/darwin/configuration.nix";

  # Auto upgrade nix package and the daemon service.
  # services.nix-daemon.enable = true;
  # nix.package = pkgs.nix;

  # Create /etc/bashrc that loads the nix-darwin environment.
  programs.zsh.enable = true; # default shell on catalina
  # programs.fish.enable = true;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 5;
  nix = {
    enable = false;
    optimise.automatic = false;
    extraOptions = ''
      experimental-features = nix-command flakes
    '';
  };

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  nixpkgs.config.allowUnfree = true;

  homebrew = {
    enable = true;
    brews = [
      "ollama"
      "mlx"
      "webp"
      "freetype"
      "argp-standalone"
      "libiconv"
      "libgit2"
      "pkg-config"
      "awscli"
      "libpq"
      "protobuf"
      "libusb"
      "ripgrep"
      "coreutils"
      "telnet"
      "zstd"
      "ffmpeg"
      "mermaid-cli"
      "terramaid"
      "qemu"
    ];
    casks = [
      "krita"
      "element"
      "slack"
      "docker-desktop"
      "spotify"
      "discord"
      "anki"
      "slack-cli"
      "telegram-desktop"
      "firefox"
      "keepassxc"
      "dropbox"
      "zoom"
      "libreoffice"
      "google-chrome"
      "grok-build-app"
      "cursor-cli"
      "pgadmin4"
      "vlc"
      "nordvpn"
      "utm"
      "transmission"
      "deepseek-harness"
      "visual-studio-code"
    ];
    taps = [
      # "homebrew/cask"
    ];
    onActivation.cleanup = "zap";
    onActivation.upgrade = true;
  };

  fonts.packages = with pkgs; [
    anonymousPro
    ubuntu-classic
    wqy_microhei
    wqy_zenhei
    ttf-tw-moe
    fira-code
    fira-code-symbols
  ];

  users.users."yuri" = {
    home = "/Users/yuri";
    shell = "/bin/zsh";
  };

  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToControl = true;
  };

  # nix-rosetta-builder.enable = false;
}
