--- @generic T
--- @class BaseContentElement
--- @field new fun(self: BaseContentElement, channel: string): BaseContentElement
--- @field get_lines fun(self: BaseContentElement): string[]
--- @field get_line_count fun(self: BaseContentElement): integer
--- @field get_channel fun(self: BaseContentElement): string
--- @field get_context fun(self: BaseContentElement): ContentElementContext?
--- @field handle_event fun(self: BaseContentElement, event: WindowEvent): boolean
--- @field add_event_handler fun(self: BaseContentElement, event_type, handler)
--- @field on_attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field on_detach fun(self: BaseContentElement)
--- @field is_attached fun(self: BaseContentElement): boolean
--- @field protected _attach fun(self: BaseContentElement, context: ContentElementContext)
--- @field protected _detach fun(self: BaseContentElement)
--- @field private _channel string
--- @field private _context ContentElementContext
--- @field private _handlers table<any, (fun(event): boolean)>?
local BaseContentElement = {}
BaseContentElement.__index = BaseContentElement

function BaseContentElement:new(channel)
	local obj = {
		_channel = channel,
		_context = nil,
		_handlers = nil,
	}
	setmetatable(obj, self)
	return obj
end

function BaseContentElement:get_lines()
	error("BaseContentElement:get_lines() must be overridden by subclass")
end

function BaseContentElement:get_line_count()
	return #self:get_lines()
end

function BaseContentElement:get_channel()
	return self._channel
end

function BaseContentElement:get_context()
	return self._context
end

function BaseContentElement:handle_event(event)
	if not self._handlers then
		return false
	end
	local mt = getmetatable(event)
	while mt do
		local handler = self._handlers[getmetatable(event)]
		if handler ~= nil then
			return handler(event)
		end
		mt = getmetatable(mt)
	end
	return false
end

--- @generic T
--- @param event_type T
--- @param handler fun(event: T): boolean
function BaseContentElement:add_event_handler(event_type, handler)
	if self._handlers == nil then
		self._handlers = {}
	end
	if self._handlers[event_type] ~= nil then
		error("Duplicate handler definition")
	end
	self._handlers[event_type] = handler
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
