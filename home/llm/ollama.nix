{ ollamaContextLength, ... }:

{
  services.ollama = {
    enable = true;
    acceleration = "rocm";
    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "1";
      OLLAMA_CONTEXT_LENGTH = toString ollamaContextLength;
    };
  };
}
