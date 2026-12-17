{
  description = "NixOS-OpenRC - OpenRC backend for NixOS";

  inputs = {
    nixpkgs.url =
      "github:NixOS/nixpkgs/0e38b80e89954d74990f056730ca713b6d95cdd6";

    openrc-nixpkgs.url =
      "github:Guelakais/nixpkgs/openrc";
  };

  outputs = {
    self,
    nixpkgs,
    openrc-nixpkgs,
    ...
  }:

  let
    system = "x86_64-linux";

    pkgs = import nixpkgs {
      inherit system;
    };

    openrcPkgs =
      openrc-nixpkgs.legacyPackages.${system};

  in {
    nixosModules.default =
      import ./modules/default.nix;

    packages.${system}.openrc =
      openrcPkgs.openrc;
  };
}
