# ESP8266 Desk Display

https://nodemcu.readthedocs.io/en/release/getting-started/#cloud-builder


Install [esptool.py](https://nodemcu.readthedocs.io/en/release/getting-started/#esptoolpy)


Generate download link of bootloader (use floating point, one of the 2 download links).

Build against the release branch and include the following modules: enduser_setup, file, gpio, http, i2c, mdns, mqtt, net, node, ow, tmr, u8g2, uart, wifi, tls:

https://nodemcu.readthedocs.io/en/release/getting-started/#cloud-builder

Install [NodeMCU-Tool](https://github.com/NodeMCU-Tool/NodeMCU-Tool)
https://nodemcu.readthedocs.io/en/release/getting-started/#nodemcu-tool

## Upload then run (to see serial output)

```sh
nodemcu-tool upload --port=/dev/ttyUSB0 helloworld.lua
nodemcu-tool run --port=/dev/ttyUSB0 helloworld.lua
```


## TODO

- Dithering algo
- Draw pixels from array/message
