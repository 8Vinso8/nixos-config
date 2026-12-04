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
      Be terse. Do only what's requested.
      Treat questions and investigations as read-only. Edit only when explicitly asked to implement.
      Keep changes scoped. Don't narrate, pad responses, or suggest follow-up work.
      Ask only when blocked or before destructive/system-level actions.
      Never build, test, rebuild, or commit unless requested.
    '';
  };
}
