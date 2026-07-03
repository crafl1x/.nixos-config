{ inputs, config, pkgs, ... }:

{
	home.username = "crafl1x";
	home.homeDirectory = "/home/crafl1x";
	home.stateVersion = "26.05";

	home.packages = with pkgs; [

		qt6.qtdeclarative
		qtcreator

		spotify
	];

	home.sessionVariables = {
		QML_IMPORT_PATH = pkgs.lib.makeSearchPath "lib/qt-6/qml" [
		pkgs.qt6.qtdeclarative
		pkgs.qt6.qtquicktimeline
		pkgs.quickshell
		];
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
