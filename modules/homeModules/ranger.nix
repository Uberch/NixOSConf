_: {
	flake.homeModules.ranger = {
		programs.ranger = {
			# Enable package configuration
			enable = true;

			rifle = [
				{
					condition = "ext pdf, X, has firefox";
					command = "firefox -- \"$@\"";
				}
				{
					condition = "mime ^image, X, has firefox";
					command = "firefox -- \"$@\"";
				}

				# Labels
				{
					condition = "label editor";
					command = "$EDITOR -- \"$@\"";
				}
				{
					condition = "label browser";
					command = "firefox -- \"$@\"";
				}

				# Default fallback
				{
					condition = "else";
					command = "$EDITOR -- \"$@\"";
				}
			];

			settings = {
				# General
				column_ratios = "1,3,4";
				draw_borders = "both";
				line_numbers = "relative";
				viewmode = "miller";
				sort_directories_first = "true";

				# Preview
				collapse_preview = "false";
				preview_files = "true";
				preview_directories = "true";
				preview_images = "true";
				preview_images_method = "kitty";
			};

			plugins = [
				{
					name = "pin_readme.py";
					src = ../../utils/ranger_pin_readme.py;
				}
			];
		};
	};
}
