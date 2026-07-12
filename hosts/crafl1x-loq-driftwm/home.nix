{ inputs, config, pkgs, ... }:

{
	home.username = "crafl1x";
	home.homeDirectory = "/home/crafl1x";
	home.stateVersion = "26.05";

	home.packages = with pkgs; [
		spotify
	];

	home.sessionVariables = {

	};
	
	programs = {
		bash = {
			enable = true;
			shellAliases = {
				ns = "sudo nixos-rebuild switch --flake ~/.nixos-config/";
				sett = "codium ~/system_settings.code-workspace";
			};
		};
		firefox = {
			enable = true;
		};
		brave = {
			enable = true;
		};
		vscodium.enable = true;
	};

}
