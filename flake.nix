{
    description = "Trynix Dotfiles";
    inputs = {
        nixpkgs.url = "nixpkgs";
        home-manager = {
            url = "home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, home-manager, ...}:
    let
        lib = nixpkgs.lib;
        pkgs = import nixpkgs {
            system = "aarch64-linux";
            config = {
                allowUnfree = true;
            };
        };
    in {

        homeConfigurations = {
            "default" = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;
                modules = [{
                    home = {
                        username = "root";
                        homeDirectory = "/root";
                        packages = with pkgs; [
                            cowsay
                        ];
                        file.".config/nixpkgs/config.nix".text = "{allowUnfree = true;}";
                        file.".config/nixpkgs/nix.conf".text = "experimental-features = nix-command flakes";
                    };
                }];
            };
        };
    };
}
