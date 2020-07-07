# Variants
There are at least two variants of the Axepoint.
The one that uses an A1 chip is known to be working for wireless backauls, while the A0 variant doesn't.

You can check which chip your device is using by running:
```
cat /proc/net/mtlk/wlan0/eeprom_parsed
```
For an A1 chip, the output should contain '0x910':
```
HW ID         : 0x1a30,0x910,0x0,0x0
```

# Building and running

See [building and running for the rax40](https://github.com/prplfoundation/prplMesh/wiki/prplMesh-on-Nighthawk-RAX40) .