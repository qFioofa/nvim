-- Static data for the jdtls attach (logic lives in languages/java/init.lua).
local M = {}

M.root_markers = {
	".git",
	"mvnw",
	"gradlew",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
}

-- jdtls needs JDK 21+.
M.min_java = 21

-- JDK lookup order:
--   env  = $<VAR>/bin/java
--   path = explicit binary
--   exe  = $PATH lookup
--   glob = vim.fn.glob(pattern, false, true)
M.jdk_candidates = {
	{ env = "JDTLS_JAVA_HOME" },
	{ env = "JAVA_HOME" },
	{ path = "/run/current-system/sw/bin/java" },
	{ exe = "java" },
	{ glob = "/nix/store/*-openjdk-21*/bin/java" },
	{ glob = "/usr/lib/jvm/*/bin/java" },
}

-- Paths are relative to stdpath("data")/<mason_dir> and stdpath("cache").
M.mason_dir = "mason"
M.workspace_dir = "jdtls-workspace"
M.jdtls_package = "/packages/jdtls"
M.launcher_glob = "/plugins/org.eclipse.equinox.launcher_*.jar"
M.lombok = "/lombok.jar"

-- Debug + test extensions, so code lens ("run tests | debug tests") and DAP
-- work in both the nvim-jdtls and the native vim.lsp.start paths.
M.bundle_globs = {
	"/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar",
	"/packages/java-test/extension/server/*.jar",
}

M.cmd_args = {
	"-Declipse.application=org.eclipse.jdt.ls.core.id1",
	"-Dosgi.bundles.defaultStartLevel=4",
	"-Declipse.product=org.eclipse.jdt.ls.core.product",
	"-Dlog.protocol=true",
	"-Dlog.level=ALL",
	"-Xmx4g",
	"--add-modules=ALL-SYSTEM",
	"--add-opens",
	"java.base/java.util=ALL-UNNAMED",
	"--add-opens",
	"java.base/java.lang=ALL-UNNAMED",
}

M.settings = {
	java = {
		-- `home` is filled in from the detected JDK at attach time.
		eclipse = { downloadSources = true },
		maven = { downloadSources = true },
		references = { includeDecompiledSources = true },
		implementationsCodeLens = { enabled = false },
		referencesCodeLens = { enabled = false },
		signatureHelp = { enabled = true },
		format = { enabled = true },
		completion = {
			importOrder = { "java", "javax", "com", "org" },
		},
		sources = {
			organizeImports = {
				starThreshold = 9999,
				staticStarThreshold = 9999,
			},
		},
	},
}

return M
