{
  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.*";
    rust-overlay.url = "https://flakehub.com/f/oxalica/rust-overlay/*";
    rust-overlay.inputs.nixpkgs.follows = "nixpkgs";
    helix-extras.url = "https://flakehub.com/f/frectonz/helix-extras/*";
    helix-extras.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      rust-overlay,
      helix-extras,
    }:
    let
      forAllSystems =
        fn:
        let
          systems = [
            "x86_64-linux"
            "aarch64-darwin"
          ];
          overlays = [
            (import rust-overlay)

            helix-extras.overlays.default
          ];
        in
        nixpkgs.lib.genAttrs systems (
          system:
          fn (
            import nixpkgs {
              inherit system overlays;
            }
          )
        );
    in
    {
      devShells = forAllSystems (
        pkgs:
        let
          helix = pkgs.helix.withConfig {
            servers = {
              nil.enable = true;

              rust-analyzer.enable = true;
              rust-analyzer.config.check.command = "clippy";

              typescript-language-server.enable = true;
              typescript-language-server.except-features = [ "format" ];
            };

            languages.rust.auto-format = true;
            languages.typescript.auto-format = true;

            languages.nix.auto-format = true;
            languages.nix.formatter.command = pkgs.lib.getExe pkgs.nixfmt;

            settings.theme = "ayu_light";
          };
        in
        {
          default = pkgs.mkShell {
            packages = [
              helix

              pkgs.gleam
              pkgs.erlang
              pkgs.rebar3
              pkgs.unison-ucm

              pkgs.idris2
              pkgs.idris2Packages.idris2Lsp

              pkgs.ocaml
              pkgs.dune_3
              pkgs.ocamlformat
              pkgs.ocamlPackages.ocaml-lsp

              pkgs.ghc
              pkgs.haskell-language-server

              pkgs.elmPackages.elm
              pkgs.elmPackages.elm-format
              pkgs.elmPackages.elm-language-server

              pkgs.bun

              pkgs.rust-analyzer
              pkgs.rust-bin.stable.latest.default
            ];
          };
        }
      );

      formatter = forAllSystems (
        pkgs:
        pkgs.treefmt.withConfig {
          runtimeInputs = [ pkgs.nixfmt-rfc-style ];
          settings = {
            on-unmatched = "info";
            formatter.nixfmt = {
              command = "nixfmt";
              includes = [ "*.nix" ];
            };
          };
        }
      );
    };
}
