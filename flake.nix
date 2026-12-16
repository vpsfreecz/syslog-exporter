{
  description = "Syslog Exporter development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/66c57d8321982360dbdfea29dc7815778ae28b97";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
    in
    {
      packages = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        { default = pkgs.callPackage ./package.nix { }; });

      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            name = "syslog-exporter";
            packages = with pkgs; [ cargo rustc rustfmt clippy git python3 cargo-audit ];
          };
        });
    };
}
