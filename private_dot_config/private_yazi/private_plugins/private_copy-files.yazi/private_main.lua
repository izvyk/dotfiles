--- @since 26.8.15
-- Put the selected (or hovered) files on the system clipboard as files, like
-- Ctrl+C in Nautilus, so Ctrl+V in Telegram, a browser or Nautilus pastes them.
-- Wayland only: uses wl-copy with the text/uri-list type.

local selected_or_hovered = ya.sync(function()
	local tab, paths = cx.active, {}
	for _, f in pairs(tab.selected) do
		paths[#paths + 1] = tostring(f.path)
	end
	if #paths == 0 and tab.current.hovered then
		paths[1] = tostring(tab.current.hovered.path)
	end
	return paths
end)

-- file:// URI with everything except unreserved characters and "/" percent-encoded
local function file_uri(path)
	return "file://" .. path:gsub("[^%w%-%._~/]", function(c)
		return string.format("%%%02X", c:byte())
	end)
end

local function notify(level, s, ...)
	ya.notify { title = "Copy files", content = string.format(s, ...), level = level, timeout = 3 }
end

return {
	entry = function()
		ya.emit("escape", { visual = true })

		local paths = selected_or_hovered()
		if #paths == 0 then
			return notify("warn", "No file selected")
		end

		local uris = {}
		for i, p in ipairs(paths) do
			uris[i] = file_uri(p)
		end

		-- wl-copy forks and keeps serving the clipboard, so don't capture its output
		local status, err = Command("wl-copy")
			:arg("--type")
			:arg("text/uri-list")
			:arg("--")
			:arg(table.concat(uris, "\r\n") .. "\r\n")
			:stdin(Command.NULL)
			:stdout(Command.NULL)
			:stderr(Command.NULL)
			:status()

		if not status then
			notify("error", "Failed to run wl-copy: %s", err)
		elseif not status.success then
			notify("error", "wl-copy failed")
		elseif #paths == 1 then
			notify("info", "Copied %s", paths[1]:match("[^/]+$"))
		else
			notify("info", "Copied %d files", #paths)
		end
	end,
}
