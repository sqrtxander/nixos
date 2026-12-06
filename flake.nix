{
  description = "sqrtxander/nixos";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrappers.url = "github:nix-community/nix-wrapper-modules";

    neovim = {
      url = "github:sqrtxander/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wallpaper-generator = {
      url = "github:sqrtxander/wallpaper_generator";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cyberdream.url = "github:scottmckendry/cyberdream.nvim";

    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;}
    (inputs.import-tree ./modules);
}
