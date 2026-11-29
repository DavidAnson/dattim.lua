-- EdgeTX telemetry script to display the date and time
-- https://github.com/DavidAnson/dattim.lua
-- Copy to /SCRIPTS/TELEMETRY/ and add as a Display Script
-- https://manual.edgetx.org/bw-radios/model-select/display
-- Telemetry scripts run on monochrome screen radios only

-- Pixel constants for text size DBLSIZE
local CHAR_H = 16
local CHAR_W = 10
-- Some characters are narrower than CHAR_W
local CHAR_FUDGE = 2

-- "Function is called periodically when telemetry screen is visible"
local function my_run(event)
  lcd.clear()
  local dateTime = getDateTime()
  local dateString = string.format("%04d-%02d-%02d", dateTime.year, dateTime.mon, dateTime.day)
  local dateX = (LCD_W / 2) - ((string.len(dateString) / 2) * CHAR_W) + (CHAR_W / CHAR_FUDGE)
  local dateY = (LCD_H / 2) - ((CHAR_H * 5) / 4)
  lcd.drawText(dateX, dateY, dateString, DBLSIZE)
  local timeString = string.format("%d:%02d:%02d%s", dateTime.hour12, dateTime.min, dateTime.sec, dateTime.suffix)
  local timeX = (LCD_W / 2) - ((string.len(timeString) / 2) * CHAR_W) + (CHAR_W / CHAR_FUDGE)
  local timeY = (LCD_H / 2) + (CHAR_H / 4)
  lcd.drawText(timeX, timeY, timeString, DBLSIZE)
end

return { run = my_run }
