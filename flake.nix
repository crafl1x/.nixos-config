{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

	};
	
	outputs = inputs@{ self, nixpkgs, home-manager, ... }: {

		nixosConfigurations = {

			crafl1x-loq = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [ 
					./hosts/crafl1x-loq/configuration.nix
					home-manager.nixosModules.home-manager { 
						
							home-manager = {
								useGlobalPkgs = true;
								useUserPackages = true;
								users.crafl1x = { pkgs, ... }: {
									imports = [
										./hosts/crafl1x-loq/home.nix
									];
								};
								extraSpecialArgs = {
  								inherit inputs;
								};
								backupFileExtension = "backup";
							};
						}
					];
					
			};


		};	
	};	


}
