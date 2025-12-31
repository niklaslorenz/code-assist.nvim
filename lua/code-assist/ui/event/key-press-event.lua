--- @class KeyPressEvent
--- @field key string
--- @field row integer
--- @field column integer
--- @field new fun(self: KeyPressEvent, key: string, row: integer, column: integer): KeyPressEvent
local KeyPressEvent = {}
KeyPressEvent.__index = KeyPressEvent

function KeyPressEvent:new(key, row, column)
  local instance = {
    key = key,
    row = row,
    column = column,
  }
  setmetatable(instance, KeyPressEvent)
  return instance
end

function KeyPressEvent:relative_to(root_row, root_column)
  return self:new(self.key, self.row - root_row, self.column - root_column)
end
