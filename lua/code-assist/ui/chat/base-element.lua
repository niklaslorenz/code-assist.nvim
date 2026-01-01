--- @class BaseContentElement
--- @field new fun(self: BaseContentElement): BaseContentElement
--- @field render fun(self: BaseContentElement)
--- @field append fun(self: BaseContentElement, content: string)
--- @field on_attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field on_detach fun(self: BaseContentElement)
--- @field is_attached fun(self: BaseContentElement): boolean
--- @field protected _attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field protected _detach fun(self: BaseContentElement)
--- @field protected _context ContentElementContext?
--- @field private _position integer
local BaseContentElement = {}
BaseContentElement.__index = BaseContentElement

function BaseContentElement:new()
	local obj = {
		_context = nil,
		_height = 0,
		_start_line = 0,
	}
	setmetatable(obj, self)
	return obj
end

function BaseContentElement:render()
	error("BaseContentElement:render() must be overridden by subclass")
end

function BaseContentElement:append(_)
	error("BaseContentElement:append() must be overridden by subclass")
end

function BaseContentElement:on_attach(_) end

function BaseContentElement:on_detach() end

function BaseContentElement:is_attached()
	return self._context ~= nil
end

function BaseContentElement:_attach(context)
	assert(self._context == nil)
	self._context = context
	self:on_attach(context)
end

function BaseContentElement:_detach()
	assert(self._context ~= nil)
	self:on_detach()
	self._context = nil
end

return BaseContentElement
