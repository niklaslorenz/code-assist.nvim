local MessageElement = require("code-assist.ui.content.message-element")

--- @class InfoElement: MessageElement
--- @field new fun(self: InfoElement, content: string, header: string, expanded: boolean): InfoElement
--- @field set_expanded fun(self: InfoElement, expanded: boolean)
--- @field toggle fun(self: InfoElement)
--- @field append fun(self: InfoElement, content: string)
--- @field redraw fun(self: InfoElement)
--- @field private _header string
--- @field private _expanded boolean
InfoElement = {}
InfoElement.__index = InfoElement
setmetatable(InfoElement, MessageElement)

function InfoElement:new(content, header, expanded)
	local instance = MessageElement.new(self, content) --[[@as InfoElement]]
	instance._expanded = expanded
	instance._header = header
	return instance
end

function InfoElement:set_expanded(expanded)
	self._expanded = expanded
	self:redraw()
end

function InfoElement:toggle()
	self:set_expanded(not self._expanded)
end

function InfoElement:append(content)
	if self._expanded then
		MessageElement.append(self, content)
	else
		self._content = self._content .. content
	end
end

function InfoElement:redraw()
	local rendered = vim.split(self._header, "\n", { plain = true, trimempty = false })

	if self._expanded then
		rendered[1] = "+ " .. rendered[1]
		for i = 2, #rendered do
			rendered[i] = "  " .. rendered[i]
		end
		local content_lines = vim.split(self._content, "\n", { plain = true, trimempty = false })
		for i, line in ipairs(content_lines) do
			rendered[i + 1] = "| " .. line
		end
	else
		rendered[1] = "- " .. rendered[1]
		for i = 2, #rendered do
			rendered[i + 1] = "  " .. rendered[i]
		end
	end
	self._rendered = rendered
	if self:is_attached() then
		self._context:invalidate_element()
	end
end

return InfoElement
