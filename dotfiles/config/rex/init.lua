rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>shift+k", "session.previous")
rex.bind("ctrl+s>shift+j", "session.next")
rex.bind("ctrl+s>p", "client.tab.previous")
rex.bind("ctrl+s>n", "client.tab.next")

-- Program Resume Protocol
-- Pi
local function trust_pi(name, ...)
	rex.set("resume.trust.pi_" .. name, { command = { "pi", ... } })
end

local id = rex.match.uuid
trust_pi("plain", "--session", id)
trust_pi("readonly", "--session", id, "-t", "read,grep,find,ls")
trust_pi("readonly_noext", "--session", id, "-t", "read,grep,find,ls", "--no-extensions")
