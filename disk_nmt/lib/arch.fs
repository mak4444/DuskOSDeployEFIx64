unit lib/arch

consts 0 FAMILY_none $10 FAMILY_i386 $20 FAMILY_arm \
       $30 FAMILY_riscv $40 FAMILY_amd64 $50 FAMILY_m68k

: instrfamily? ( id -- f ) ARCH $f0 and = ;
: isx86? ARCH $f0 and bi FAMILY_i386 = | FAMILY_amd64 = or ;
: instrset ARCH $ff and ;
: machineoptions ARCH 8 rshift $ff and ;
: familyname ARCH $f0 and case
    FAMILY_i386 = of "i386" endof
    FAMILY_arm = of "arm" endof
    FAMILY_riscv = of "riscv" endof
    FAMILY_amd64 = of "amd64" endof
    FAMILY_m68k = of "m68k" endof
    drop "none" endcase ;
