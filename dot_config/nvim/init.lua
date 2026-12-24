if vim.loader then
	vim.loader.enable()
end

-- _G.dd = function(...)
--     require("util.debug").dump(...)
-- end
-- vim.print = _G.dd

_G.S1m0wn = require("s1m0wn.utils")
require("s1m0wn.config.options")
require("s1m0wn.config.keymaps")
require("s1m0wn.config.autocmds")
require("s1m0wn.config.commands")
require("s1m0wn.config.workarounds")
require("s1m0wn.plugins")
