{ ... }:

{

  programs.pi-coding-agent = {
    enable = true;

    settings = {
      defaultProvider = "ollama";
      defaultModel = "qwen3.5:9b";
      defaultThinkingLevel = "medium";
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

              contextWindow = 131072;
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

    # Optional: global instructions for Pi.
    context = ''
      Be concise. Investigate before acting. Only edit files when explicitly asked to implement or fix something. Keep changes within scope. Ask before destructive or system-level actions.
    '';
  };
}
