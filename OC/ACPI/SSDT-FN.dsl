/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20251212 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of /Volumes/EFI/EFI/OC/ACPI/SSDT-FN.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000406 (1030)
 *     Revision         0x02
 *     Checksum         0xCF
 *     OEM ID           "hack"
 *     OEM Table ID     "FN"
 *     OEM Revision     0x00000000 (0)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20200925 (538970405)
 */
DefinitionBlock ("", "SSDT", 2, "hack", "FN", 0x00000000)
{
    /*
     * iASL Warning: There were 13 external control methods found during
     * disassembly, but only 12 were resolved (1 unresolved). Additional
     * ACPI tables may be required to properly disassemble the code. This
     * resulting disassembler output file may not compile because the
     * disassembler did not know how many arguments to assign to the
     * unresolved methods. Note: SSDTs can be dynamically loaded at
     * runtime and may or may not be available via the host OS.
     *
     * To specify the tables needed to resolve external control method
     * references, the -e option can be used to specify the filenames.
     * Example iASL invocations:
     *     iasl -e ssdt1.aml ssdt2.aml ssdt3.aml -d dsdt.aml
     *     iasl -e dsdt.aml ssdt2.aml -d ssdt1.aml
     *     iasl -e ssdt*.aml -d dsdt.aml
     *
     * In addition, the -fe option can be used to specify a file containing
     * control method external declarations with the associated method
     * argument counts. Each line of the file must be of the form:
     *     External (<method pathname>, MethodObj, <argument count>)
     * Invocation:
     *     iasl -fe refs.txt -d dsdt.aml
     *
     * The following methods were unresolved and many not compile properly
     * because the disassembler had to guess at the number of arguments
     * required for each:
     */
    External (_SB_.ATKD, DeviceObj)
    External (_SB_.ATKD.IANE, MethodObj)    // 1 Arguments
    External (_SB_.ATKD.PWKB, BuffObj)
    External (_SB_.KBLV, FieldUnitObj)
    External (_SB_.PCI0.LPCB.EC0_, DeviceObj)
    External (_SB_.PCI0.LPCB.EC0_.ATKP, IntObj)
    External (_SB_.PCI0.LPCB.EC0_.RRAM, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.LPCB.EC0_.WRAM, MethodObj)    // 2 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0A, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0B, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0C, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0D, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0E, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ0F, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ71, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ72, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.XQ73, MethodObj)    // 0 Arguments
    External (ATKP, MethodObj)    // Warning: Unknown method, guessing 1 arguments
    External (KBLV, IntObj)

    Scope (_SB.PCI0.LPCB.EC0)
    {
        Method (_Q0A, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x5E)
            }

            XQ0A ()
        }

        Method (_Q0B, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x7D)
            }

            XQ0B ()
        }

        Method (_Q0C, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0xC5)
                Local0 = RRAM (0xF8B0)
                Local0 &= 0x80
                Notify (ATKD, 0xC5) // Hardware-Specific
            }

            XQ0C ()
        }

        Method (_Q0D, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0xC4)
                Local0 = RRAM (0xF8B0)
                Local0 &= 0x80
                Notify (ATKD, 0xC4) // Hardware-Specific
            }

            XQ0D ()
        }

        Method (_Q0E, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x20)
            }

            XQ0E ()
        }

        Method (_Q0F, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x10)
            }

            XQ0F ()
        }

        Method (_Q71, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x5C)
            }

            XQ71 ()
        }

        Method (_Q72, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x8A)
            }

            XQ72 ()
        }

        Method (_Q73, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
        {
            If (ATKP)
            {
                \_SB.ATKD.IANE (0x82)
            }

            XQ73 ()
        }
    }

    Scope (_SB.ATKD)
    {
        Name (BOFF, Zero)
        Method (SKBL, 1, NotSerialized)
        {
            If (((Arg0 == 0xED) | (Arg0 == 0xFD)))
            {
                If (((Arg0 == 0xED) & (BOFF == 0xEA)))
                {
                    Local0 = Zero
                    BOFF = Arg0
                }
                ElseIf (((Arg0 == 0xFD) & (BOFF == 0xFA)))
                {
                    Local0 = Zero
                    BOFF = Arg0
                }
                Else
                {
                    Return (BOFF) /* \_SB_.ATKD.BOFF */
                }
            }
            ElseIf (((Arg0 == 0xEA) | (Arg0 == 0xFA)))
            {
                Local0 = KBLV /* External reference */
                BOFF = Arg0
            }
            Else
            {
                Local0 = Arg0
                KBLV = Arg0
            }

            Local1 = DerefOf (KBPW [Local0])
            ^^PCI0.LPCB.EC0.WRAM (0x0448, Local1)
            Return (Local0)
        }

        Name (KBPW, Buffer (0x10)
        {
            /* 0000 */  0x00, 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77,  // .."3DUfw
            /* 0008 */  0x88, 0x99, 0xAA, 0xBB, 0xCC, 0xDD, 0xEE, 0xFF   // ........
        })
        Method (GKBL, 1, NotSerialized)
        {
            If ((Arg0 == 0xFF))
            {
                Return (BOFF) /* \_SB_.ATKD.BOFF */
            }

            Return (KBLV) /* External reference */
        }
    }
}

