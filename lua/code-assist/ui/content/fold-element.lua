local BaseContentElement = require("code-assist.ui.content.base-element")

--- @class FoldElement: BaseContentElement
--- @field new fun(self: FoldElement, child: BaseContentElement, desc: string, expanded: boolean): FoldElement
--- @field get_lines fun(self: FoldElement): string[]
--- @field append fun(self: FoldElement, content: string)
--- @field get_child fun(self: FoldElement): BaseContentElement
--- @field private _child BaseContentElement
--- @field private _desc string
--- @field private _expanded boolean
FoldElement = {}
setmetatable(FoldElement, BaseContentElement)

function FoldElement:new(child, desc, expanded)
  local instance = BaseContentElement.new(self) --[[@as FoldElement]]
  instance._child = child
  instance._desc = desc
  instance._expanded = expanded
  return instance
end

function FoldElement:get_lines()
  if self._expanded then
    local lines = { "+ " .. self._desc }
    for i, line in ipairs(self._child:get_lines()) do
      lines[i + 1] = "| " .. line
    end
    return lines
  else
    return { "- " .. self._desc }
  end
end

function FoldElement:append(content)
  self._child:append(content)
end

function FoldElement:get_child()
  return self._child
end

return FoldElement
