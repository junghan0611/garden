{
  description = "notes.junghanacs.com - Digital Garden";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/dd3cfcafd3168dacca0c76edcb40f60247041ade"; # nixos-config 26.11
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.nodejs
            pkgs.gitleaks       # 비밀 탐지 (secretlint 대체)
          ];

          shellHook = ''
            echo "🌱 Digital Garden 개발 환경"
            echo "================================"
            echo "Node: $(node --version)"
            echo "Gitleaks: $(gitleaks version)"
            echo ""
            echo "명령어:"
            echo "  npx quartz build      # 빌드"
            echo "  ./lint.sh             # 비밀 탐지"
            echo ""
          '';
        };
      }
    );
}
