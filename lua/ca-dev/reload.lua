local M = {}

-- Reload a single module
function M.reload_module(name)
	package.loaded[name] = nil
	return require(name)
end

-- Reload *everything* under the plugin namespace
function M.reload_plugin(prefix)
	prefix = prefix or "code-assist"

	for name, _ in pairs(package.loaded) do
		if name:match("^" .. prefix) then
			package.loaded[name] = nil
		end
	end

	return require(prefix)
end

return M
