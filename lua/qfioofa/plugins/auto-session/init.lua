local function config()
	local ok, auto_session = pcall(require, "auto-session")
	if not ok then
		return
	end

	auto_session.setup(require("qfioofa.plugins.auto-session.options"))
end

return {
	"rmagatti/auto-session",
	eager = true,
	keys = require("qfioofa.plugins.auto-session.keymaps"),
	config = config,
}
