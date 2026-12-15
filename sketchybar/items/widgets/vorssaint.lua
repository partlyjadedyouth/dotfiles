local sbar = require("sketchybar")
local settings = require("settings")
local colors = require("colors")
local strings = require("helpers.strings")
local config_dir = os.getenv("CONFIG_DIR") or (os.getenv("HOME") .. "/.config/sketchybar")

-- Open Vorssaint's native menu-bar panel through the existing menu helper.
local vorssaint = sbar.add("item", "widgets.vorssaint", {
  position = "right",
  width = 36,
  icon = { drawing = false },
  label = { drawing = false },
  background = {
    drawing = true,
    color = { alpha = 0 },
    border_width = 0,
    image = {
      string = config_dir .. "/assets/vorssaint.png",
      scale = 0.025,
      corner_radius = 0,
      border_width = 0,
    },
  },
})

-- Reopening a running Vorssaint shows its app panel. Clicking its status item
-- through the menus helper no longer works: since macOS 27.2 third-party
-- status items are hosted by MenuBarAgent and are not exposed to Accessibility.
local function open_panel()
  sbar.exec("open -a Vorssaint")
end

vorssaint:subscribe("mouse.clicked", function()
  sbar.exec("pgrep -x Vorssaint", function(result)
    if strings.trim(result) ~= "" then
      open_panel()
      return
    end

    sbar.exec("open -g -a Vorssaint", function()
      -- A fresh launch does not show the panel; reopen once the app is up.
      sbar.delay(1, open_panel)
    end)
  end)
end)

sbar.add("bracket", "widgets.vorssaint.bracket", { vorssaint.name }, {
  background = { color = colors.bg1 },
})

sbar.add("item", "widgets.vorssaint.padding", {
  position = "right",
  width = settings.group_paddings,
})
