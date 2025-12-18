local BaseContentElement = require("code-assist.ui.content.base-element")

--- @class TextElement: BaseContentElement
--- @field new fun(self:TextElement, channel: string, content: string): TextElement
--- @field get_lines fun(self: TextElement): string[]
--- @field append fun(self: TextElement, content: string)
--- @field get_content fun(self: TextElement): string
--- @field private _rebuild fun(self: TextElement)
--- @field private _content string The raw content as a string
--- @field private _lines string[] An always valid precomputed representation
local TextElement = {}
TextElement.__index = TextElement
setmetatable(TextElement, BaseContentElement)

function TextElement:new(channel, content)
	local obj = BaseContentElement.new(self, channel) --[[@as TextElement]]
	obj._content = content
	obj:_rebuild()
	return obj
end

function TextElement:get_lines()
	return self._lines
end

function TextElement:append(content)
	if content == "" then
		return
	end

	self._content = self._content .. content

	local new_lines = vim.split(content, "\n", { plain = true, trimempty = false })

	if #self._lines == 0 then
		self._lines = new_lines
	else
		local old_line_count = #self._lines
		self._lines[old_line_count] = self._lines[old_line_count] .. new_lines[1]
		for i = 2, #new_lines do
			table.insert(self._lines, new_lines[i])
		end
	end

	local ctx = self:get_context()
	if ctx then
		ctx:invalidate("Content appended")
	end
end

function TextElement:get_content()
	return self._content
end

function TextElement:_rebuild()
	self._lines = vim.split(self._content, "\n", { plain = true, trimempty = false })
end
