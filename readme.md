Probably need UART to use serial USB to communicate with computer (so build into firmware next time)
May want to do LFS since uploading is easy, not a need though (unless for convenience OR if NodeMCU-Tool doesn't work)


https://nodemcu.readthedocs.io/en/release/getting-started/#cloud-builder


Install esptool.py
https://nodemcu.readthedocs.io/en/release/getting-started/#esptoolpy

Generate download link of bootloader (use floating point, one of the 2 download links).
https://nodemcu.readthedocs.io/en/release/getting-started/#cloud-builder

Install [NodeMCU-Tool](https://github.com/NodeMCU-Tool/NodeMCU-Tool)
https://nodemcu.readthedocs.io/en/release/getting-started/#nodemcu-tool

## Upload then run (to see serial output)

```sh
nodemcu-tool upload --port=/dev/ttyUSB0 helloworld.lua
nodemcu-tool run --port=/dev/ttyUSB0 helloworld.lua
```


## TODO

- MQTT test
- Dithering algo
- Draw pixels from array/message
