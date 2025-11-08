-- mqtt_oled.lua
print("Booting...")

-- ====== CONFIG ======
config = dofile("config.lua")
WIFI_SSID = config.wifi_ssid
WIFI_PASS = config.wifi_password
BROKER    = config.broker   -- or your own broker IP
PORT      = 1883
TOPIC     = config.topic
MQTT_USER = config.mqtt_user
MQTT_PASS = config.mqtt_pass

-- ====== I2C + OLED ======
local sda, scl = 2, 1  -- D2=GPIO4, D1=GPIO5
i2c.setup(0, sda, scl, i2c.SLOW)
local sla = 0x3C
disp = u8g2.ssd1306_i2c_128x64_noname(0, sla)
disp:setFont(u8g2.font_6x10_tf)

-- START LOG LINE
-- Configuration
local line_height = 10   -- height per text line (depends on font)
local max_lines = 6      -- 64 / 10 ≈ 6 lines
local scroll_log = {}           -- store recent lines
-- Function to add a line to the display log
function log(text)
  table.insert(scroll_log, text)
  if #scroll_log > max_lines then
    table.remove(scroll_log, 1) -- drop the oldest line
  end

  -- redraw display
  disp:clearBuffer()
  for i, line in ipairs(scroll_log) do
    disp:drawStr(0, i * line_height, line)
  end
  disp:sendBuffer()
end
-- END LOG LINE

function oled_print(msg)
  disp:clearBuffer()
  disp:drawStr(0, 20, "MQTT Msg:")
  disp:drawStr(0, 40, msg)
  disp:sendBuffer()
end

-- ====== CONNECT TO WIFI ======
wifi.setmode(wifi.STATION)
wifi.sta.config({ssid=WIFI_SSID, pwd=WIFI_PASS})
wifi.sta.connect()

print("Connecting to WiFi...")
log("Connecting to WiFi...")
tmr.create():alarm(1000, tmr.ALARM_AUTO, function(t)
  if wifi.sta.getip() == nil then
    log("Connecting to WiFi...")
    print("Waiting for IP...")
  else
    print("Got IP: "..wifi.sta.getip())
    log("Got IP: "..wifi.sta.getip())
    t:stop()
    start_mqtt()
  end
end)

-- ====== MQTT HANDLER ======
function start_mqtt()
  log("Starting MQTT...")

  log("Id: ESP8266_"..node.chipid())
  m = mqtt.Client("ESP8266_"..node.chipid(), 120, MQTT_USER, MQTT_PASS)

  m:on("message", function(client, topic, data)
    print("Received:", topic, data)
    log("From '"..topic.."':")
    if data ~= nil then log(data) end
  end)

  m:connect(BROKER, PORT, false, 
    function(client)
      print("Connected to MQTT broker")
      log("MQTT broker connected")

      client:subscribe(TOPIC, 0, function() 
        print("Subscribed to topic:", TOPIC)
        log("Subscribed to topic:")
        log(TOPIC)
        log("Waiting for msg...")
      end)
    end,
    function(client, reason)
      print("MQTT connect failed:", reason)
      log("MQTT connect failed: "..reason)
    end
  )
end

