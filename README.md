# ASUS X455LJ / W419L Hackintosh EFI

OpenCore EFI configuration for ASUS X455LJ (W419L in China) running macOS Monterey 12.7.6

## Hardware Specifications

| Component | Details |
|-----------|---------|
| **Model** | ASUS X455LJ (W419L) |
| **CPU** | Intel Core i5-5200U (Broadwell) |
| **iGPU** | Intel HD Graphics 5500 (device-id: 0x1616) |
| **RAM** | [Your RAM size] |
| **Storage** | [Your storage details] |
| **Audio Codec** | Realtek ALC233 |
| **Wireless** | BCM43142A0 (Bluetooth/WiFi) |
| **Ethernet** | Realtek RTL8111 |
| **Display** | Internal: 1366x768, External: LG UltraFine via HDMI |

## macOS Version

- **macOS Monterey 12.7.6**
- **OpenCore Version**: [Check your version]
- **SMBIOS**: MacBookPro12,1

## What's Working

- ✅ Intel HD Graphics 5500 with full acceleration (QE/CI)
- ✅ Internal display (1366x768)
- ✅ External display via HDMI (1920x1080 @ 60Hz)
- ✅ Bluetooth (BCM43142A0)
- ✅ WiFi (BCM43142A0)
- ✅ Ethernet (RTL8111)
- ✅ Trackpad (PS2 via ApplePS2SmartTouchPad)
- ✅ Keyboard
- ✅ USB ports
- ✅ Sleep/Wake
- ✅ Battery management

## What's NOT Working

- ❌ **HDMI Audio** - Hardware detected but no audio output (under investigation)
- ❌ **Internal Audio (ALC233)** - Codec incompatible with macOS Monterey, no fix available
- ⚠️ **Display Resolution** - External monitor limited to 1080p 60Hz (hardware may support higher)

## Known Issues

### HDMI Audio Issue
The Intel HDMI audio device (HDAU@3) is detected and the codec loads, but no audio endpoints are created. Tested configurations:
- Multiple layout-ids (1, 3, 7, 28, 29)
- AppleALC.kext, AppleALCU.kext, and native AppleHDA
- Various framebuffer patches and WhateverGreen properties

The `AppleHDAHDMI_DPDriver` loads successfully but doesn't create audio streams. Root cause still under investigation.

### Internal Audio
The Realtek ALC233 codec is not supported in macOS Monterey. VoodooHDA was tested but conflicts with AppleHDA. **Internal audio is not fixable on this hardware with Monterey.**

## EFI Configuration

### Kexts Used

| Kext | Version | Purpose |
|------|---------|---------|
| Lilu.kext | [version] | Patching framework |
| WhateverGreen.kext | 1.7.0 | Graphics patches |
| AppleALC.kext | 1.9.6 | Audio codec patching |
| VirtualSMC.kext | [version] | SMC emulation |
| SMCBatteryManager.kext | [version] | Battery management |
| SMCProcessor.kext | [version] | CPU monitoring |
| SMCSuperIO.kext | [version] | Fan monitoring |
| RealtekRTL8111.kext | [version] | Ethernet |
| BrcmPatchRAM3.kext | [version] | Bluetooth firmware |
| BrcmFirmwareData.kext | [version] | Bluetooth firmware data |
| BrcmBluetoothInjector.kext | [version] | Bluetooth injector |
| BlueToolFixup.kext | [version] | Bluetooth fixes for Monterey |
| ApplePS2SmartTouchPad.kext | [version] | Trackpad support |
| AsusSMC.kext | [version] | ASUS-specific SMC functions |

### DeviceProperties

#### PciRoot(0x0)/Pci(0x2,0x0) - Intel HD Graphics 5500
```xml
AAPL,ig-platform-id: 0x16260006
framebuffer-patch-enable: 0x01
framebuffer-con1-enable: 0x01
framebuffer-con1-type: 0x00008000 (HDMI)
framebuffer-con2-type: 0x00008000 (HDMI)
enable-hdmi20: 0x01
igfxonln: 0x01
hda-gfx: onboard-1
```

#### PciRoot(0x0)/Pci(0x1b,0x0) - Audio Controller (HDEF)
```xml
layout-id: 1
```

#### PciRoot(0x0)/Pci(0x3,0x0) - HDMI Audio (HDAU)
```xml
layout-id: 1
hda-gfx: onboard-1
```

### Boot Arguments
```
-v keepsyms=1 debug=0x100 -wegnoegpu alcid=1 bpr_probedelay=100 bpr_initialdelay=300 bpr_postresetdelay=300 -btlfxallownyaddr
```

### ACPI Patches
- SSDT-PLUG.aml - CPU power management
- SSDT-EC.aml - Embedded controller
- SSDT-PNLF.aml - Backlight control
- [List your other SSDTs]

## Installation Notes

1. **BIOS Settings**:
   - Disable Secure Boot
   - Set DVMT Pre-Allocated to 64MB or higher (if available)
   - Enable AHCI mode for SATA
   - Disable VT-d (or use `dart=0` boot-arg)

2. **Post-Installation**:
   - Generate new SMBIOS serials using GenSMBIOS
   - Update PlatformInfo in config.plist
   - Test and adjust Bluetooth boot-args for stability

3. **Known Quirks**:
   - Bluetooth may show "busy timeout" errors on boot if delays are not configured
   - AppleALC auto-detects layout-id 7 by default; use `alcid=1` to override

## Troubleshooting

### Bluetooth "Busy Timeout" Errors
Add these boot-args:
```
bpr_probedelay=100 bpr_initialdelay=300 bpr_postresetdelay=300 -btlfxallowanyaddr
```

### Graphics Glitches
Ensure framebuffer patches are applied correctly and WhateverGreen is loaded.

### Display Not Detected
Check that connector-type is set to HDMI (0x00008000) in framebuffer properties.

## Credits

- [Acidanthera](https://github.com/acidanthera) - OpenCore and most kexts
- [Dortania OpenCore Guide](https://dortania.github.io/OpenCore-Install-Guide/)
- [RehabMan](https://github.com/RehabMan) - Laptop patches and guides
- Hackintosh community for support and troubleshooting

## Disclaimer

This EFI is configured specifically for the ASUS X455LJ/W419L model. Use at your own risk. Always backup your data before making changes to your EFI configuration.

## License

This EFI configuration is provided as-is for educational purposes.

---

**Last Updated**: 2025-12-28
**macOS Version**: Monterey 12.7.6
**OpenCore Version**: [Your version]
