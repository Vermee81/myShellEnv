local vim = vim
local opts = { noremap = true, silent = true } -- local_opts = {silent = true }
local keymap = vim.keymap.set
-- オプションテーブルにdescを追加するための簡略化
local function extend_opts(desc)
    return vim.tbl_extend("force", opts, { desc = desc })
end


-- Neotree
keymap("n", "<leader>nn", ":Neotree toggle<cr>", extend_opts("Neotree Toggle"))

-- coc.nvim
-- 移動
keymap("n", "gd", "<Plug>(coc-definition)", extend_opts("Coc: 定義へ移動"))
keymap("n", "gy", "<Plug>(coc-type-definition)", extend_opts("Coc: 型定義へ移動"))
keymap("n", "gri", "<Plug>(coc-implementation)", extend_opts("Coc: 実装へ移動"))
keymap("n", "grr", "<Plug>(coc-references)", extend_opts("Coc: 参照一覧"))

-- 編集
keymap("n", "grn", "<Plug>(coc-rename)", extend_opts("Coc: リネーム"))
keymap("n", "gra", "<Plug>(coc-codeaction-cursor)", extend_opts("Coc: コードアクション"))
keymap("x", "gra", "<Plug>(coc-codeaction-selected)", extend_opts("Coc: コードアクション(選択範囲)"))
keymap("n", "<leader>qf", "<Plug>(coc-fix-current)", extend_opts("Coc: カーソル行を自動修正"))
keymap("n", "<leader>cf", "<Plug>(coc-format)", extend_opts("Coc: ファイルを整形"))

-- 診断(エラー・警告)
keymap("n", "[d", "<Plug>(coc-diagnostic-prev)", extend_opts("Coc: 前の診断"))
keymap("n", "]d", "<Plug>(coc-diagnostic-next)", extend_opts("Coc: 次の診断"))
keymap("n", "<leader>cd", "<cmd>CocList diagnostics<cr>", extend_opts("Coc: 診断一覧"))

-- ドキュメント表示(cocが使えないときは標準のKを実行)
keymap("n", "K", function()
    if vim.g.coc_service_initialized == 1 and vim.fn.CocAction("hasProvider", "hover") then
        vim.fn.CocActionAsync("doHover")
    else
        vim.api.nvim_feedkeys("K", "in", false)
    end
end, extend_opts("Coc: ドキュメント表示"))

-- 補完
local expr_opts = { silent = true, expr = true, replace_keycodes = false }
keymap("i", "<Tab>", [[coc#pum#visible() ? coc#pum#next(1) : "\<Tab>"]], expr_opts)
keymap("i", "<S-Tab>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], expr_opts)
keymap("i", "<CR>", [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<C-r>=coc#on_enter()\<CR>"]], expr_opts)
keymap("i", "<C-Space>", "coc#refresh()", expr_opts)
