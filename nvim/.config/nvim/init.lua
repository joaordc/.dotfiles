-- =============== Bootstrap do gerenciador de plugins (lazy.nvim) ===============
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- =============== Opções básicas ===============
vim.g.mapleader = " " -- Leader = espaço (para "Command Palette" estilo VSCode)
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.updatetime = 250
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- =============== Plugins ===============
require("lazy").setup({
	-- Tema VSCode-like
	{ "Mofiqul/vscode.nvim", lazy = false, priority = 1000 },

	-- UI/Qualidade de vida
	{ "nvim-tree/nvim-web-devicons" },
	{ "nvim-lualine/lualine.nvim" },
	{ "nvim-tree/nvim-tree.lua" },
	{ "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
	{ "folke/which-key.nvim" },
	{ "lewis6991/gitsigns.nvim" },
	{ "lukas-reineke/indent-blankline.nvim", main = "ibl" },
	{ "numToStr/Comment.nvim" },
	{ "akinsho/toggleterm.nvim", version = "*" },
	{ "folke/todo-comments.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
	{ "mg979/vim-visual-multi" }, -- múltiplos cursores (Alt+n, Ctrl+Down, etc.)

	-- Treesitter (syntax & highlight avançado)
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

	-- LSP / Autocomplete / Snippets
	{ "neovim/nvim-lspconfig" },
	{ "williamboman/mason.nvim" },
	{ "williamboman/mason-lspconfig.nvim" },
	{ "hrsh7th/nvim-cmp" },
	{ "hrsh7th/cmp-nvim-lsp" },
	{ "hrsh7th/cmp-buffer" },
	{ "hrsh7th/cmp-path" },
	{ "L3MON4D3/LuaSnip" },
	{ "saadparwaiz1/cmp_luasnip" },
	{ "rafamadriz/friendly-snippets" },
	{ "windwp/nvim-autopairs" },

	-- Format on save
	{ "stevearc/conform.nvim" },
})

-- =============== Tema VSCode ===============
require("vscode").setup({
	transparent = true,
	italic_comments = true,
})
vim.cmd.colorscheme("vscode")

-- =============== Lualine ===============
require("lualine").setup({ options = { theme = "auto", globalstatus = true } })

-- =============== Nvim-Tree (Explorer) ===============
require("nvim-tree").setup({
	view = { width = 32 },
	renderer = { icons = { show = { git = true, folder = true, file = true } } },
	filters = { dotfiles = false },
})

-- =============== Telescope (Ctrl+P) ===============
local telescope = require("telescope")
telescope.setup({ defaults = { mappings = { i = { ["<esc>"] = require("telescope.actions").close } } } })

-- =============== Which-Key (Command Palette estilo) ===============
require("which-key").setup({})

-- =============== Gitsigns ===============
require("gitsigns").setup({})

-- =============== Indent guides ===============
require("ibl").setup()

-- =============== Comment.nvim (Ctrl+/) ===============
require("Comment").setup({})

-- =============== ToggleTerm (terminal integrado) ===============
require("toggleterm").setup({
	open_mapping = [[<C-`>]], -- em alguns terminais Ctrl+` não funciona; veja mapeamentos abaixo
	direction = "float",
	float_opts = { border = "rounded" },
})

-- =============== TODO comments (TODO/FIX/NOTE) ===============
require("todo-comments").setup({})

-- =============== Treesitter ===============
require("nvim-treesitter.configs").setup({
	ensure_installed = {
		"lua",
		"vim",
		"vimdoc",
		"bash",
		"json",
		"html",
		"css",
		"javascript",
		"typescript",
		"python",
		"cpp",
	},
	highlight = { enable = true },
	indent = { enable = true },
})

-- =============== Autocomplete (nvim-cmp) + Snippets ===============
local cmp = require("cmp")
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},
	mapping = cmp.mapping.preset.insert({
		["<CR>"] = cmp.mapping.confirm({ select = true }),
		["<C-Sace>"] = cmp.mapping.complete(),
		["<Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_next_item()
			elseif luasnip.expand_or_jumpable() then
				luasnip.expand_or_jump()
			else
				fallback()
			end
		end, { "i", "s" }),
		["<S-Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_prev_item()
			elseif luasnip.jumpable(-1) then
				luasnip.jump(-1)
			else
				fallback()
			end
		end, { "i", "s" }),
	}),
	sources = {
		{ name = "nvim_lsp" },
		{ name = "path" },
		{ name = "buffer" },
		{ name = "luasnip" },
	},
})

-- Autopairs com cmp
require("nvim-autopairs").setup({})
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

-- =============== LSP (Mason + LSPConfig) ===============
require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "ts_ls", "html", "cssls", "jsonls", "pyright", "clangd" },
	automatic_installation = true,
})
local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Helpers de mapeamentos LSP
local function on_attach(_, bufnr)
	local map = function(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
	end
	map("n", "K", vim.lsp.buf.hover, "Hover")
	map("n", "gd", vim.lsp.buf.definition, "Go to Definition")
	map("n", "gr", vim.lsp.buf.references, "References")
	map("n", "gi", vim.lsp.buf.implementation, "Implementation")
	map("n", "<F2>", vim.lsp.buf.rename, "Rename (F2)")
	map("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
	-- VSCode-like:
	map("n", "<F12>", vim.lsp.buf.definition, "Go to Definition (F12)")
end

-- Servidores
lspconfig.lua_ls.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.ts_ls.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.html.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.cssls.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.jsonls.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.pyright.setup({ capabilities = capabilities, on_attach = on_attach })
lspconfig.clangd.setup({ capabilities = capabilities, on_attach = on_attach })

-- Inlay hints (quando servidor suportar)
if vim.lsp.inlay_hint then
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			if client and client.server_capabilities.inlayHintProvider then
				vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
			end
		end,
	})
end

-- =============== Format on save (Conform) ===============
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "jq", "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		python = { "black" },
		c = { "clang-format" },
		cpp = { "clang-format" },
	},
	format_on_save = { timeout_ms = 1000, lsp_fallback = true },
})

-- =============== Keymaps VSCode-like ===============
local map = vim.keymap.set

-- Salvar
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Salvar (Ctrl+S)" })
map("i", "<C-s>", "<Esc><cmd>w<cr>a", { desc = "Salvar (Ctrl+S)" })

-- Explorer (Ctrl+B)
map("n", "<C-b>", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle Explorer (Ctrl+B)" })

-- Command Palette (Leader+P) – Ctrl+Shift+P no terminal nem sempre funciona
map("n", "<leader>p", "<cmd>Telescope commands<cr>", { desc = "Command Palette" })

-- Abrir arquivo rápido (Ctrl+P)
map("n", "<C-p>", "<cmd>Telescope find_files<cr>", { desc = "Find Files (Ctrl+P)" })

-- Buscar texto (Ctrl+Shift+F "equivalente")
map("n", "<leader>f", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto (ripgrep)" })

-- Terminal integrado (se Ctrl+` não funcionar no seu terminal, use <leader>` )
map({ "n", "t" }, "<leader>'", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })

require("toggleterm").setup({
	open_mapping = [[<C-t>]],
	direction = "float",
	float_opts = { border = "rounded" },
})

-- Comentar (Ctrl+/) – pode falhar em alguns terminais; alternativa: <leader>/
map("n", "<C-/>", function()
	require("Comment.api").toggle.linewise.current()
end, { desc = "Comentar linha" })
map("n", "<leader>/", function()
	require("Comment.api").toggle.linewise.current()
end, { desc = "Comentar linha" })
map(
	"v",
	"<C-/>",
	"<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>",
	{ desc = "Comentar seleção" }
)
map(
	"v",
	"<leader>/",
	"<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>",
	{ desc = "Comentar seleção" }
)

-- Mover linhas (Alt+↑/↓)
map("n", "<A-Down>", ":m .+1<cr>==", { desc = "Mover linha para baixo" })
map("n", "<A-Up>", ":m .-2<cr>==", { desc = "Mover linha para cima" })
map("i", "<A-Down>", "<Esc>:m .+1<cr>==gi", { desc = "Mover linha para baixo" })
map("i", "<A-Up>", "<Esc>:m .-2<cr>==gi", { desc = "Mover linha para cima" })
map("v", "<A-Down>", ":m '>+1<cr>gv=gv", { desc = "Mover bloco para baixo" })
map("v", "<A-Up>", ":m '<-2<cr>gv=gv", { desc = "Mover bloco para cima" })

-- Navegação tipo VSCode
map("n", "<F12>", vim.lsp.buf.definition, { desc = "Ir para definição (F12)" })
map("n", "<S-F12>", vim.lsp.buf.references, { desc = "Referências (Shift+F12)" })

-- =============== Qualquer outra coisinha útil ===============
-- Remap de espaço sem efeito em normal (pra não entrar em r)
map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
