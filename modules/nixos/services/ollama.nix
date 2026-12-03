{ pkgs, ... }:

{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
    user = "ollama";
    group = "ollama";

    loadModels = [
      "qwen2.5:3b"
    ];

    # Listen on all interfaces so bridged Docker containers (e.g. Karakeep)
    # can connect via host.docker.internal:11434.
    # External access remains blocked by the NixOS firewall.
    host = "0.0.0.0";
    port = 11434;

    environmentVariables = {
      # Intel 8th Gen iGPU Vulkan settings
      OLLAMA_VULKAN = "1";
      OLLAMA_IGPU_ENABLE = "1";
      GGML_VK_DISABLE_INTEGER_DOT_PRODUCT = "1";

      # 8,192 tokens (~6,000 words) comfortably fits full web articles
      # while using ~3.0-3.2 GB of 16 GB system RAM
      OLLAMA_CONTEXT_LENGTH = "8192";

      # Process one bookmark at a time so background queues don't duplicate
      # the KV cache or saturate the 8th Gen i5
      OLLAMA_NUM_PARALLEL = "1";

      # Quantize KV cache to save ~400 MB of RAM at 8k context
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";

      # Keep model warm for 10m during batch bookmark imports, then free RAM
      OLLAMA_KEEP_ALIVE = "10m";
    };
  };

  users.users.ollama = {
    isSystemUser = true;
    group = "ollama";
    extraGroups = [ "video" "render" ];
  };
  users.groups.ollama = {};
}
