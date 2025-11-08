-- init.lua
print("Booting...\n")

print("Available u8g2 fonts:")
for k,v in pairs(u8g2) do
  if (k:match("^font_")) then
    print("\t" .. k)
  end
end
print("\n")

-- I2C setup
local sda = 2  -- D2 (GPIO4)
local scl = 1  -- D1 (GPIO5)
i2c.setup(0, sda, scl, i2c.SLOW)

-- Load OLED display
local sla = 0x3C
disp = u8g2.ssd1306_i2c_128x64_noname(0, sla)

disp:clearBuffer()
disp:setFont(u8g2.font_6x10_tf)
disp:drawStr(0, 32, "Hello,")
disp:drawStr(0, 60, "World!")

local function drawPixel(x, y, drawColor)
  -- if drawColor == nil then drawColor = 1 end
  drawColor = drawColor or 1
  disp:setDrawColor(drawColor)  -- Set color index 1 (draw/foreground)
  disp:drawPixel(x, y)  -- Draw pixel at x=10, y=20
end

local function drawMultiple(pixels)
  disp:setDrawColor(1)
  for _, p in ipairs(pixels) do
    disp:drawPixel(p.x, p.y)
  end
end

local function renderMultiple(pixels)
  drawMultiple(pixels)
end

-- Usage:
renderMultiple({{x=10,y=10}, {x=20,y=20}, {x=30,y=30}})

drawPixel(10, 20, 1)

disp:sendBuffer()
print("Displayed: Hello World")
