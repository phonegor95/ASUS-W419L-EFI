DefinitionBlock ("", "SSDT", 2, "HACK", "HDEF", 0x00000000)
{
    External (_SB_.PCI0.HDEF, DeviceObj)

    Scope (_SB.PCI0.HDEF)
    {
        Method (_DSM, 4, NotSerialized)
        {
            If (LEqual (Arg2, Zero))
            {
                Return (Buffer (One)
                {
                     0x03
                })
            }

            Return (Package (0x04)
            {
                "layout-id",
                Buffer (0x04)
                {
                     0x03, 0x00, 0x00, 0x00
                },

                "PinConfigurations",
                Buffer (Zero) {}
            })
        }
    }
}
