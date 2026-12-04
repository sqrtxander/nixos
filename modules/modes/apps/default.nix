{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.apps = moduleWithSystem ({
    inputs',
    pkgs,
    unfreePkgs,
  }: {
    imports = with self.nixosModules; [
      fonts
      foot
      librewolf
      tailscale
      zsh
    ];
    environment.systemPackages =
      [
        inputs'.helium.packages.default
      ]
      ++ (with pkgs; [
        chromium
        gimp
        imv
        inkscape
        kdePackages.kdenlive
        libreoffice
        xournalpp
        zathura
      ])
      ++ (with unfreePkgs; [
        discord
        insync
        slack
      ]);
    services.zerotierone.enable = true;
  });
}
