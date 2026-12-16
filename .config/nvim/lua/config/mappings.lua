--mappings, including plugins

local function map(m, k, v, opts)
	local options = { noremap = true, silent = true }
	if opts then
		options = vim.tbl_extend("force", options, opts)
	end
	vim.keymap.set(m, k, v, options)
end

-- set leader
map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- buffers
map("n", "<S-l>", "<Cmd>BufferNext<CR>", { desc = "previous buffer" }) --goto previous buffer (left)
map("n", "<S-h>", "<Cmd>BufferPrevious<CR>", { desc = "next buffer" }) --goto next buffer (right)
map("n", "<leader>q", ":BufferClose<CR>", { desc = "close buffer" }) --close current buffer (better than :q)
map("n", "<leader>Q", ":BufferClose!<CR>", { desc = "force close buffer" }) --force close buffer
map("n", "<leader>U", "<Cmd>bufdo bd<CR>", { desc = "close all buffers" }) --close all
map("n", "<leader>vs", ":vsplit<CR>:bnext<CR>", { desc = "vertical split & open next buffer" }) --ver split + open next buffer

-- buffer position nav + reorder
map("n", "<AS-h>", "<Cmd>BufferMovePrevious<CR>", { desc = "Move buffer to left" })
map("n", "<AS-l>", "<Cmd>BufferMoveNext<CR>", { desc = "Move buffer to right" })
map("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", { desc = "goto buffer 1" })
map("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", { desc = "goto buffer 2" })
map("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", { desc = "goto buffer 3" })
map("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", { desc = "goto buffer 4" })
map("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", { desc = "goto buffer 5" })
map("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", { desc = "goto buffer 6" })
map("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", { desc = "goto buffer 7" })
map("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", { desc = "goto buffer 8" })
map("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", { desc = "goto buffer 9" })
map("n", "<A-0>", "<Cmd>BufferLast<CR>", { desc = "goto last buffer" })
-- map('n', '<A-=>', '<Cmd>BufferPin<CR>') --For some reason, <A-p> is not recorded by my note, but <M-p> is the same thing

-- windows - ctrl nav, fn resize
map("n", "<C-h>", "<C-w>h", { desc = "left window" })
map("n", "<C-j>", "<C-w>j", { desc = "bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "right window" })
map("n", "<F5>", ":resize +2<CR>", { desc = "window h resize +" })
map("n", "<F6>", ":resize -2<CR>", { desc = "window h resize -" })
map("n", "<F7>", ":vertical resize +2<CR>", { desc = "window v resize +" })
map("n", "<F8>", ":vertical resize -2<CR>", { desc = "window v resize -" })

-- better movement in wrapped text, dont need description
map("n", "j", function()
	return vim.v.count == 0 and "gj" or "j"
end, { expr = true, desc = "down" })
map("n", "k", function()
	return vim.v.count == 0 and "gk" or "k"
end, { expr = true, desc = "up" })

-- file explorer
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Open file explorer" }) --open file explorer

-- fzf and grep
local fzf = require("fzf-lua")

local fzf_grep_home = function()
	fzf.files({ cwd = "~/" })
end

map("n", "<leader>ff", fzf.files, { desc = "search in pwd" }) --search cwd
map("n", "<leader>fh", fzf_grep_home, { desc = "search in home" }) --search home
map("n", "<leader>fg", fzf.live_grep, { desc = "live grep" }) --grep
map("n", "<leader>fw", fzf.grep_cword, { desc = "grep word under cursor" }) --grep word under cursor
map("n", "<leader>fr", fzf.resume, { desc = "open last search" }) --last search

-- FTerm
map("n", "<leader>t", ":lua require('FTerm').open()<CR>", { desc = "Open terminal" }) --open term
map("t", "<Esc><Esc>", '<C-\\><C-n><Cmd>lua require("FTerm").close()<CR>', { desc = "exit terminal" }) -- exit & preserves session

--trouble
-- map("n", "<leader>xx", "<Cmd>Trouble diagnostics toggle<CR>", { desc = "workspace diganostics" }) -- , "Trouble: workspace diagnostics")
map("n", "<leader>xb", "<Cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Buffer diagnostics" }) -- , "Trouble: buffer diagnostics")
map("n", "<leader>xq", "<Cmd>Trouble qflist toggle<CR>", { desc = "Quick fix list" }) -- , "Trouble: quickfix list")

-- Options
local toggle_trailspace_highlight = function()
	-- Alterna o estado local do buffer
	local is_disabled = not vim.b.minitrailspace_disable
	vim.b.minitrailspace_disable = is_disabled

	if is_disabled then
		MiniTrailspace.unhighlight()
		print("Trailspace disabled for this buffer")
	else
		-- Ativa explicitamente no buffer atual
		vim.b.minitrailspace_disable = nil -- É mais seguro remover/setar nil para voltar ao padrão do plugin
		MiniTrailspace.highlight()
		print("Trailspace enabled for this buffer")
	end
end

map("n", "<leader><leader>h", toggle_trailspace_highlight, { desc = "Toggle Trailspace highlight in buffer " })

--lsp

local tiny_code_action = require("tiny-code-action")

local goto_def = function()
	fzf.lsp_definitions({ jump1 = true })
end

local code_action = function()
	tiny_code_action.code_action()
end

local inc_rename = function()
	return ":IncRename " .. vim.fn.expand("<cword>")
end

local lsp_refs = function()
	fzf.lsp_references()
end

local diagnostic_window = function()
	vim.diagnostic.open_float({ scope = "line" })
end

map("n", "K", vim.lsp.buf.hover, { desc = "hover docs" })
map("n", "<leader>gd", goto_def, { desc = "goto definition" })
map({ "n", "x" }, "<leader>ca", code_action, { desc = "Code action" })
map("n", "<leader>rn", inc_rename, { expr = true, silent = false, desc = "Rename symbol" })
map("n", "<leader>gr", lsp_refs, { desc = "goto references" })
map("n", "<leader>d", diagnostic_window, { desc = "Open diagnostic window" })

-- quality of life
map("n", "<leader>c", ":nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>s", ":%s//g<Left><Left>", { desc = "search & replace" }) --replace all --todo: make it more intuituve
map("n", "<leader>w", ":w<CR>", { desc = "Save file" }) --write but one less key
map("n", "<leader>u", ':silent !xdg-open "<cWORD>" &<CR>', { desc = "Open URL" }) --open a url under cursor

map("n", "n", "nzzzv", { desc = "Next match (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous match (centered)" })

map({ "n", "v" }, "<leader>x", '"_d', { desc = "Delete without yanking" })
map("x", "<leader>p", "P", { desc = "Paste without yanking" })

-- Mappings moved to mini-move, as it offers better functionality
-- But they are the same as listed here
--[[
map("n", "<A-j>", "<Cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<Cmd>m .-2<CR>==", { desc = "Move line up" })
map("v", "<A-j>", "<Cmd>m '>+1<CR>gv=gv<CR>==", { desc = "Move selection down" })
map("v", "<A-k>", "<Cmd>m '<-2<CR>gv=gv<CR>==", { desc = "Move selection up" })
]]

-- Tabs and identation
map("v", "<S-Tab>", "<gv", { desc = "unident selection" })
map("v", "<Tab>", ">gv", { desc = "indent selection" })

map("n", "<S-Tab>", "<<", { desc = "unident current line" })
map("n", "<Tab>", ">>", { desc = "indent current line" })

map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

local number_state = {
	relative = 0,
	confy = 1,
	canonical = 2,
}

local current_number_state = number_state.confy

local apply_number_mode = function(state)
	vim.wo.number = true

	if state == number_state.relative then
		pcall(function()
			require("comfy-line-numbers").disable()
		end)
		vim.wo.relativenumber = true
		vim.notify("Line numbers: relative", vim.log.levels.INFO)
	elseif state == number_state.confy then
		vim.wo.relativenumber = true
		local ok, comfy = pcall(require, "comfy-line-numbers")
		if ok and comfy.enable then
			pcall(comfy.enable)
		end
		vim.notify("Line numbers: comfy-relative", vim.log.levels.INFO)
	elseif state == number_state.canonical then
		pcall(function()
			require("comfy-line-numbers").disable()
		end)
		vim.wo.relativenumber = false
		vim.notify("Line numbers: canonical", vim.log.levels.INFO)
	end
end

apply_number_mode(current_number_state)

local toggle_number_mode = function()
	current_number_state = (current_number_state + 1) % 3
	apply_number_mode(current_number_state)
end

local togle_ghost_types = function()
	local current_buf = vim.api.nvim_get_current_buf()

	local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = current_buf })

	vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = current_buf })

	if not is_enabled then
		vim.notify("Ghost Types: OFF", vim.log.levels.INFO)
	else
		vim.notify("Ghost Types: ON", vim.log.levels.WARN)
	end
end

map("n", "<leader>h", togle_ghost_types, { desc = "togle ghost types" })
map("n", "<leader>nn", toggle_number_mode, { desc = "Togle relative numbers" })
