return {
	api_token = os.getenv("OLLAMA_KEY"),
	backend = "openai",
	url = "http://" .. os.getenv("OLLAMA_HOST") .. "/v1",
	model = os.getenv("OLLAMA_MODEL"),

	tokens_to_clear = { "<|endoftext|>", "<|file_sep|>" },
	request_body = {
		max_tokens = 60,
		temperature = 0.2,
		top_p = 0.95,
	},
	fim = {
		enabled = false,
	},
	debounce_ms = 250,
	accept_keymap = "<S-Space>",
	dismiss_keymap = "<M-a>", -- Alt
	tls_skip_verify_insecure = false,
	lsp = {
		bin_path = nil,
		host = nil,
		port = nil,
		cmd_env = nil,
		version = "0.5.3",
	},
	tokenizer = nil,
	context_window = 2048,
	enable_suggestions_on_startup = true,
	enable_suggestions_on_files = "*",
	disable_url_path_completion = false,
}
