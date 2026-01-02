local BaseContentElement = require("code-assist.ui.chat.base-element")

--- @class MessageElement: BaseContentElement
--- @field new fun(self:MessageElement, role: string, name: string, content: string): MessageElement
--- @field append fun(self: MessageElement, content: string)
--- @field get_content fun(self: MessageElement): string
--- @field set_content fun(self: MessageElement, content: string)
--- @field redraw fun(self: MessageElement): string[]
--- @field protected _role string
--- @field protected _name string
--- @field protected _content string
local MessageElement = {}
MessageElement.__index = MessageElement
setmetatable(MessageElement, BaseContentElement)

function MessageElement:new(role, name, content)
	local obj = BaseContentElement.new(self) --[[@as MessageElement]]
	obj._role = role
	obj._name = name
	obj._content = content
	return obj
end

function MessageElement:append(content)
	if content == "" then
		return
	end
	self._content = self._content .. content

	if self._rendered == nil then
		return
	end

	local processed_lines = vim.split(content, "\n", { plain = true, trimempty = false })
	local num_rendered_lines = #self._rendered
	local last_rendered_line = self._rendered[num_rendered_lines]
	self._rendered[num_rendered_lines] = last_rendered_line .. processed_lines[1]

	if #processed_lines > 1 then
		for i = 2, #processed_lines do
			table.insert(self._rendered, "> " .. processed_lines[i])
		end
		if self:is_attached() then
			self._context:invalidate_element()
		end
	else
		if self:is_attached() then
			self._context:update_region(num_rendered_lines - 1, 1)
		end
	end
end

function MessageElement:get_content()
	return self._content
end

function MessageElement:set_content(content)
	self._content = content
	self._rendered = nil
	if self:is_attached() then
		self._context:invalidate_element()
	end
end

function MessageElement:redraw()
	local content_lines = vim.split(self._content, "\n", { plain = true, trimempty = false })
	local header_line = "> [!" .. self._role .. "] " .. self._name
	local all_lines = { header_line }
	for i, line in ipairs(content_lines) do
		all_lines[i + 1] = "> " .. line
	end
	all_lines[#content_lines + 2] = ""
	return all_lines
end

return MessageElement
