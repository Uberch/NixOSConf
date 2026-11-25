_: {
	flake.homeModules.pozor = { pkgs, lib, ... }: {
		home = {
			packages = with pkgs; [
					pi-coding-agent
			];
			file.".pi/agent/models.json".text = builtins.toJSON {
				providers = {
					circus = {
						api = "openai-completions";
						apiKey = "ollama";
						authHeader = false;
						baseUrl = "http://circus:11434/v1";
						models = [
							{
								id = "qwen3.5:35b-a3b-q4_K_M";
								name = "Qwen 3.5 MoE 35B";
								reasoning = false;
							}
						];
					};
				};
			};
		};
	};
}
