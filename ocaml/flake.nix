{
  description = "Advent of Code 2026 Solutions in OCaml";

  inputs = {
    nixpkgs.url = "github:nix-ocaml/nix-overlays";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages."${system}".extend (
          self: super: {
            ocamlPackages = super.ocaml-ng.ocamlPackages_5_1;
          }
        );
        # Create a new buildDunePackage package and use github as source.
        # This works both with pkgs.fetchFromGitHub and builtins.fetchurl
        code_mirror = ocamlPackages.buildDunePackage rec {
          pname = "code-mirror";
          version = "";
          src = builtins.fetchurl {
            url = "https://github.com/emilpriver/jsoo-code-mirror/archive/refs/tags/v0.0.1.tar.gz";
            sha256 = "sha256:0rby6kd9973icp72fj8i07awibamwsi3afy71dhrbq771dgz16cq";
          };
          propagatedBuildInputs = with pkgs; [
            # Add the packages needed
            ocamlPackages.brr
            ocamlPackages.js_of_ocaml
          ];
        };
        ocamlPackages = pkgs.ocamlPackages;
        packages = [
          code_mirror
          ocamlPackages.brr # I inform nix that I need the brr library
          ocamlPackages.utop
        ];
      in
      {
        formatter = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;
        defaultPackage = pkgs.stdenv.mkDerivation {
          name = "ocamlbyexample";
          src = ./.;
        };

        devShell = pkgs.mkShell {
          nativeBuildInputs = with pkgs.ocamlPackages; [
            gapi-ocaml
          ];
          buildInputs = with pkgs; [
            packages
          ];
        };
      }
    );
}
