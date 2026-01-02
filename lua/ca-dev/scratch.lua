local ChatWindow = require("code-assist.ui.chat.chat-window")
local MessageElement = require("code-assist.ui.chat.message-element")
local InfoElement = require("code-assist.ui.chat.info-element")

Window = ChatWindow:new()
Elem1 = MessageElement:new(
	"TIP",
	"Assistant",
	"Hello there! This is a simple message. It hopefully is long enough to span multiple lines, but we will see...\n"
		.. "On a second thought, I can just add lines myself."
)
Elem2 = MessageElement:new("QUESTION", "User", "Hi, I am here too!")
Window:add_element(Elem1)
Window:add_element(Elem2)

Elem3 = InfoElement:new("INFO", "Context", "This is an info element. It should be toggleable.", false)
Window:add_element(Elem3)

Window:show()
