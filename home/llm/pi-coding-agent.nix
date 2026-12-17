{ pkgs, ollamaContextLength, ... }:

{

  programs.pi-coding-agent = {
    enable = true;

    extraPackages = [ pkgs.nodejs ];
    settings = {
      defaultProvider = "ollama";
      defaultModel = "qwen3.5:9b";
      defaultThinkingLevel = "medium";
      hideThinkingBlock = true;

      compaction = {
        enabled = true;
        reserveTokens = 16384;
        keepRecentTokens = 8000;
      };

      packages = [
        "npm:pi-web-access"
      ];
    };

    models = {
      providers = {
        ollama = {
          baseUrl = "http://127.0.0.1:11434/v1";
          api = "openai-completions";
          apiKey = "ollama";

          compat = {
            supportsDeveloperRole = false;
            supportsReasoningEffort = true;
            thinkingFormat = "openai";
          };

          models = [
            {
              id = "qwen3.5:9b";
              name = "Qwen 3.5 9B (Local)";

              reasoning = true;
              input = [
                "text"
                "image"
              ];

              contextWindow = ollamaContextLength;
              maxTokens = 8192;

              thinkingLevelMap = {
                off = "none";
                minimal = "low";
                low = "low";
                medium = "medium";
                high = "high";
                xhigh = null;
              };
            }
          ];
        };
      };
    };

    context = ''
      Resolve relative paths from the project root.
      Be terse; do only what's requested.
      Investigations are read-only; edit only when asked to implement.
      Ask only when blocked or before destructive/privileged operations.
      No narration, filler, or unsolicited suggestions.
    '';
  };
}
