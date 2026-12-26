_: {
	flake = {
		homeModules.pozor = { pkgs, lib, ... }: {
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

		nixosModules.ai-host = {
			services = {
				open-webui = let
					context7 = {
						type = "mcp";
						url = "http://127.0.0.1:8080";
						auth_type = "none";
						key = "";
						config = {
							enable = true;
						};
						info = {
							id = "context7";
							name = "Context 7";
							description = "Up-to-date documentation via MCP";
						};
					};
				in {
					enable = true;
					host = "0.0.0.0";
					port = 8000;

					environment = {
						# Prefer declarative settings from nix
						ENABLE_PERSISTENT_CONFIG = "False";
						RESET_CONFIG_ON_START = "True";

						# Ollama provider
						OLLAMA_BASE_URL = "http://127.0.0.1:11434";
						ANONYMYZED_TELEMETRY = "False";
						DO_NOT_TRACK = "True";
						SCARF_NO_ANALYTICS = "True";

						# External tools
						TOOL_SERVER_CONNECTIONS = builtins.toJSON [
						];

						# Web search
						ENABLE_WEB_SEARCH = "True";
						WEB_SEARCH_ENGINE = "searxng";
						SEARXNG_QUERY_URL = "http://127.0.0.1:8888/search?q=<query>&format=json";
						WEB_SEARCH_RESULT_COUNT = "5";
						WEB_SEARCH_CONCURRENT_REQUESTS = "2";
						BYPASS_WEB_SEARCH_WEB_LOADER = "True";
					};
				};

				ollama = {
					enable = true;
					# acceleration = "cuda";
					host = "127.0.0.1";
					port = 11434;
					user = "ollama";
					loadModels = [
						"qwen3.5:0.8b"
					];
					environmentVariables = {
						OLLAMA_FLASH_ATTENTION = "1";
						OLLAMA_KV_CACHE_TYPE = "q8_0";
						OLLAMA_CONTEXT_LENGTH = "16348";
					};
				};

				searx = {
					enable = true;
					redisCreateLocally = true;
					settings = {
						server = {
							bind_address = "127.0.0.1";
							port = 8888;
							limiter = false;
							secret_key = "bd5bae6a02df542966dcc6ee417afc0759f1f7000f88be9a52fd4df9b36bb0b4";
						};
						search = {
							formats = [ "html" "json" ];
						};
					};
				};
			};
		};
	};
}
