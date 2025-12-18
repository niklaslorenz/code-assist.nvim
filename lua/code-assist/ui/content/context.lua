--- @class ContentElementContextOpts
--- @field invalidate fun(context: ContentElementContext, reason: string)?

--- @class ContentElementContext
--- @field new fun(self: ContentElementContext, opts: ContentElementContextOpts): ContentElementContext
--- @field invalidate fun(self, reason?: string)
--- @field _invalidate_cb fun(context: ContentElementContext, reason: string)
local ContentElementContext = {}
ContentElementContext.__index = ContentElementContext

function ContentElementContext:new(opts)
	local obj = {
		_invalidate_cb = opts.invalidate or function() end,
	}
	setmetatable(obj, self)
	return obj
end

function ContentElementContext:invalidate(reason)
	self._invalidate_cb(self, reason)
end

return ContentElementContext
