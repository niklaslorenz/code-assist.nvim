local BaseWindow = require("code-assist.ui.base-window")
local ContentElementContext = require("code-assist.ui.chat.context")

--- @class ChatWindow: BaseWindow
--- @field new fun(self: ChatWindow, orientation: WindowOrientation?): ChatWindow
--- @field redraw fun(self: ChatWindow)
--- @field add_element fun(self: ChatWindow, element: BaseContentElement)
--- @field invalidate_element fun(self: ChatWindow, context: ContentElementContext)
--- @field update_region fun(self: ChatWindow, context: ContentElementContext, start: integer, height: integer)
--- @field private _elements {id: integer, element: BaseContentElement, start: integer, height: integer}[]
--- @field private _element_id_counter integer
--- @field private _context ContentElementContextOpts
local ChatWindow = {}
ChatWindow.__index = ChatWindow
setmetatable(ChatWindow, BaseWindow)

function ChatWindow:new(orientation)
	local instance = BaseWindow.new(self, orientation) --[[@as ChatWindow]]
	instance._elements = {}
	instance._element_id_counter = 0
	instance._context = {
		invalidate_element = function(context)
			instance:invalidate_element(context)
		end,
		update_region = function(context, start, height)
			instance:update_region(context, start, height)
		end,
	}

	instance.on_buffer_setup:subscribe(function(buf)
		vim.bo[buf].filetype = "markdown"
		instance:redraw()
	end)
	return instance
end

--- Requires the element to have a valid layout (this means that the lines in the buffer
--- that belong to this element are still at the correct position regarding the start and height values).
--- But the rendered output could be different and the buffer will be updated to reflect these changes.
function ChatWindow:invalidate_element(context)
	local element_index = self:_find_element(context.element_id)
	local element = self._elements[element_index]
	local rendered = element.element:render()
	local rendered_height = #rendered

	local buf = self:get_buf()
	if buf then
		vim.bo[buf].modifiable = true
		vim.api.nvim_buf_set_lines(buf, element.start, element.start + element.height, true, rendered)
		vim.bo[buf].modifiable = false
		if element.height ~= rendered_height then
			self:_change_element_height(element_index, rendered_height)
		end
	end
end

function ChatWindow:update_region(context, start, height)
	local buf = self:get_buf()
	if buf then
		local element_index = self:_find_element(context.element_id)
		local element = self._elements[element_index]
		assert(element.height >= start + height, "Tried to update region outside element")
		local rendered = element.element:render()
		assert(element.height == #rendered, "change in rendered content height")
		local lines = {}
		for i = 1, height do
			lines[i] = rendered[i + start]
		end
		vim.bo[buf].modifiable = true
		vim.api.nvim_buf_set_lines(buf, element.start + start, element.start + start + height, true, lines)
		vim.bo[buf].modifiable = false
	end
end

function ChatWindow:redraw()
	local buf = self:get_buf()
	local line = 0
	if buf then
		vim.bo[buf].modifiable = true
		local buf_lines = vim.api.nvim_buf_line_count(buf)
		vim.api.nvim_buf_set_lines(buf, 0, buf_lines, true, { "" })
		for _, element in ipairs(self._elements) do
			local rendered = element.element:render()
			element.start = line
			element.height = #rendered
			vim.api.nvim_buf_set_lines(buf, line, line, true, rendered)
			line = line + element.height
		end
		vim.bo[buf].modifiable = false
	end
end

function ChatWindow:add_element(element)
	local element_id = self._element_id_counter
	self._element_id_counter = self._element_id_counter + 1

	local start = 0
	if #self._elements > 0 then
		local previous_element = self._elements[#self._elements]
		start = previous_element.start + previous_element.height
	end
	table.insert(self._elements, { id = element_id, element = element, start = start, height = 0 })

	local element_context = ContentElementContext:new(self._context, element_id)
	element:attach(element_context)
end

function ChatWindow:_change_element_height(element_index, new_height)
	local element = self._elements[element_index]
	local delta = new_height - element.height
	element.height = new_height
	if delta == 0 then
		return
	end
	for i = element_index + 1, #self._elements do
		local e = self._elements[i]
		e.start = e.start + delta
	end
end

function ChatWindow:_find_element(element_id)
	for i, element in ipairs(self._elements) do
		if element.id == element_id then
			return i
		end
	end
	error("Could not find content element")
end

return ChatWindow
