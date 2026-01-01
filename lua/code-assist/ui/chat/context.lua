--- @class ContentElementContextOpts
--- @field invalidate_element fun(context: ContentElementContext, element_index: integer)?
--- @field update_region fun(context: ContentElementContext, element_index: integer, start: integer, height: integer)?

--- @class ContentElementContext
--- @field new fun(self: ContentElementContext, opts: ContentElementContextOpts, element_index: integer): ContentElementContext
--- @field invalidate_element fun(self: ContentElementContext)
--- @field update_region fun(self: ContentElementContext, start: integer, height: integer)
--- @field private _element_index integer
--- @field private _invalidate_cb fun(context: ContentElementContext, element_index: integer)
--- @field private _update_region_cb fun(context: ContentElementContext, element_index: integer, start: integer, height: integer)
local ContentElementContext = {}
ContentElementContext.__index = ContentElementContext

function ContentElementContext:new(opts, element_index)
	local obj = {
		_element_index = element_index,
		_invalidate_cb = opts.invalidate_element or function(_, _) end,
		_update_region_cb = opts.update_region or function(_, _, _, _) end,
	}
	setmetatable(obj, self)
	return obj
end

function ContentElementContext:invalidate_element()
	self._invalidate_cb(self, self._element_index)
end

function ContentElementContext:update_region(start, height)
	self._update_region_cb(self, self._element_index, start, height)
end

return ContentElementContext
