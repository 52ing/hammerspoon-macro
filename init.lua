---@diagnostic disable: undefined-global
local mouse_clicker = require("mouse_clicker")
mouse_clicker.bind_hotkeys()

-- 리로드 단축키
hs.hotkey.bind({ "cmd", "alt" }, "R", function()
  hs.reload()
  hs.alert.show("⚙️ Config reloaded!")
end)
