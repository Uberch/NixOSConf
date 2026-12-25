_: {
	flake.homeModules.qutebrowser = {
		programs.qutebrowser = {
			enable = true;
			searchEngines = let
				chan = "channel=26.11";
			in {
				np = "https://search.nixos.org/packages?${chan}&query={}";
				no = "https://search.nixos.org/options?${chan}&query={}";
				npo = "https://search.nixos.org/options?${chan}&source=home-manager&type=options&query={}";
				aw = "https://wiki.archlinux.org/?search={}";
				gl = "https://google.com/search?q={}";
				gai = "https://google.com/search?q={}&udm=50";
			};
			settings = {
				auto_save = {
					interval = 10000;
					session = true;
				};
				colors = {
					webpage.darkmode.enabled = true;
				};
				tabs = {
					position = "left";
					pinned.frozen = false;
				};
			};
		};
	};
}
