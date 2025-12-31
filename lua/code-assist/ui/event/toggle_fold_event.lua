--- @class ToggleFoldEvent
--- @field row integer
--- @field column integer
--- @field new fun(self: ToggleFoldEvent, row: integer, column: integer): ToggleFoldEvent
local ToggleFoldEvent = {}
ToggleFoldEvent.__index = ToggleFoldEvent

function ToggleFoldEvent:new(row, column)
  local instance = {
    row = row,
    column = column,
  }
  setmetatable(instance, self)
  return instance
end

return ToggleFoldEvent
