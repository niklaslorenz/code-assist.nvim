local reload = require("ca-dev.reload")

-- Run current Lua file
vim.keymap.set("n", "<leader>rr", function()
	vim.cmd("luafile %")
	vim.notify("Ran current Lua file")
end, { desc = "Dev: run lua file" })

-- Reload entire plugin
vim.keymap.set("n", "<leader>rl", function()
	reload.reload_plugin("code-assist")
	vim.notify("Reloaded code-assist")
end, { desc = "Dev: reload plugin" })

-- Optional: reload + run scratch
vim.keymap.set("n", "<leader>rs", function()
	reload.reload_plugin("code-assist")
	vim.cmd("luafile lua/ca-dev/scratch.lua")
end, { desc = "Dev: reload + run scratch" })

vim.notify("Dev environment loaded")
