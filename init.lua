vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/site")
require("config.options")
require("config.lazy")
require("config.keymaps")
