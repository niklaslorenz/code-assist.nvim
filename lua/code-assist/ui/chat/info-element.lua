local MessageElement = require("code-assist.ui.chat.message-element")

--- @class InfoElement: MessageElement
--- @field new fun(self: InfoElement, role: string, name: string, content: string, expanded: boolean): InfoElement
--- @field set_expanded fun(self: InfoElement, expanded: boolean)
--- @field toggle fun(self: InfoElement)
--- @field append fun(self: InfoElement, content: string)
--- @field redraw fun(self: InfoElement): string[]
--- @field private _expanded boolean
InfoElement = {}
InfoElement.__index = InfoElement
setmetatable(InfoElement, MessageElement)

function InfoElement:new(role, name, content, expanded)
	local instance = MessageElement.new(self, role, name, content) --[[@as InfoElement]]
	instance._expanded = expanded
	return instance
end

function InfoElement:set_expanded(expanded)
	self._expanded = expanded
	self._rendered = nil
	if self:is_attached() then
		self._context:invalidate_element()
	end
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
	if self._expanded then
		return MessageElement.redraw(self)
	else
		return { "> [!" .. self._role .. "] " .. self._name }
	end
end

return InfoElement
