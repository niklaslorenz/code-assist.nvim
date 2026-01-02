--- @class BaseContentElement
--- @field new fun(self: BaseContentElement): BaseContentElement
--- @field render fun(self: BaseContentElement): string[]
--- @field append fun(self: BaseContentElement, content: string)
--- @field redraw fun(self: BaseContentElement): string[]
--- @field render_height fun(self: BaseContentElement): integer
--- @field on_attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field on_detach fun(self: BaseContentElement)
--- @field is_attached fun(self: BaseContentElement): boolean
--- @field attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field detach fun(self: BaseContentElement)
--- @field protected _context ContentElementContext?
--- @field protected _rendered string[]?
local BaseContentElement = {}
BaseContentElement.__index = BaseContentElement

function BaseContentElement:new()
	local obj = {
		_context = nil,
		_rendered = nil,
	}
	setmetatable(obj, self)
	return obj
end

function BaseContentElement:render()
	if self._rendered == nil then
		self._rendered = self:redraw()
	end
	return self._rendered
end

function BaseContentElement:append(_)
	error("BaseContentElement:append() must be overridden by subclass")
end

function BaseContentElement:redraw()
	error("BaseContentElement:redraw() must be overridden by subclass")
end

function BaseContentElement:render_height()
	return #self:render()
end

function BaseContentElement:on_attach(_) end

function BaseContentElement:on_detach() end

function BaseContentElement:is_attached()
	return self._context ~= nil
end

function BaseContentElement:attach(context)
	assert(self._context == nil)
	self._context = context
	self:on_attach(context)
	context:invalidate_element()
end

function BaseContentElement:detach()
	assert(self._context ~= nil)
	self:on_detach()
	self._context = nil
end

return BaseContentElement
