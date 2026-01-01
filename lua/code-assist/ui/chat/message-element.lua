local BaseContentElement = require("code-assist.ui.content.base-element")

--- @class MessageElement: BaseContentElement
--- @field new fun(self:MessageElement, content: string): MessageElement
--- @field render fun(self: MessageElement): string[]
--- @field append fun(self: MessageElement, content: string)
--- @field get_content fun(self: MessageElement): string
--- @field set_content fun(self: MessageElement, content: string)
--- @field redraw fun(self: MessageElement)
--- @field protected _content string The raw content as a string
--- @field protected _rendered string[] An always valid precomputed representation
local MessageElement = {}
MessageElement.__index = MessageElement
setmetatable(MessageElement, BaseContentElement)

function MessageElement:new(content)
	local obj = BaseContentElement.new(self) --[[@as MessageElement]]
	obj._content = content
	obj:redraw()
	return obj
end

function MessageElement:render()
	return self._rendered
end

function MessageElement:append(content)
	if content == "" then
		return
	end
	self._content = self._content .. content
	local processed_lines = vim.split(content, "\n", { plain = true, trimempty = false })
	local num_rendered_lines = #self._rendered
	local last_rendered_line = self._rendered[num_rendered_lines]
	self._rendered[num_rendered_lines] = last_rendered_line .. processed_lines[1]

	if #processed_lines > 1 then
		for i = 2, #processed_lines do
			table.insert(self._rendered, processed_lines[i])
		end
		if self:is_attached() then
			self._context:invalidate_element()
		end
	else
		if self:is_attached() then
			self._context:update_region(num_rendered_lines, 1)
		end
	end
end

function MessageElement:get_content()
	return self._content
end

function MessageElement:set_content(content)
	self._content = content
	self:redraw()
end

function MessageElement:redraw()
	self._rendered = vim.split(self._content, "\n", { plain = true, trimempty = false })
	if self:is_attached() then
		self._context:invalidate_element()
	end
end

return MessageElement
