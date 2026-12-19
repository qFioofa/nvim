local function config()
	local ok, neogen = pcall(require, "neogen")
	if not ok then
		return
	end

	neogen.setup(require("qfioofa.plugins.neogen.options"))
end

return {
	"danymat/neogen",
	keys = require("qfioofa.plugins.neogen.keymaps"),
	config = config,
}
