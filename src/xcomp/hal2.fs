: HAL8B $100 ;
: HAL16B $20000 ;
: HALIMM $40000 ;
: HALDIRECT $10000 ;
: HALINV $80000 ;
: <<3 $3 lshift ;
: >>3 $3 rshift ;
: b2:0 $7 and ;
: reg! <<3 swap $38 invand or ;
: single! <<3 over >>3 b2:0 or $c0 or swap $ff invand or ;
: modrm! rot $c7 invand or swap $6 lshift or ;
: W) $100 ; : A) $103 ; : S) $102 ; : PSP) $106 ;
: =) $4 ; : <>) $5 ;
: <) $2 ; : >=) $3 ; : <=) $6 ; : >) $7 ;
: s<) $c ; : s>=) $d ; : s<=) $e ; : s>) $f ;
: invcond $1 xor ;
: W>) $38 invand ;
: A>) $18 or ;
: S>) $10 or ;
: dir) HALINV or ;
: bank) hbank! $14 lshift ;
: i) bank) HALIMM or HAL8B or ;
: m) bank) $105 or ;
: (slot $14 rshift b3:0 ;
: hslot@ (slot hbank@ ;

: rel, here - $4 - , ;
: bbr, $e9 c, rel, ;
current BBR, !
: bbrc, $0f c, $80 or c, rel, ;
: fbrc, here dup rot bbrc, ;
: ?brz, =) bbrc, ;
: ?brnz, <>) bbrc, ;
: ifz, <>) fbrc, ;
: ifnz, =) fbrc, ;

: if0, dropz, ifnz, ;
current IF !
: br1! over - $6 - swap $2 + ! ;
current BR! !
: br! over c@ $0f - if swap $1 - swap then br1! ;
current BR! !

: ( begin ?read) while repeat ; immediate

: ind HALDIRECT invand dup HALIMM and if HALIMM invand $05 or then ;
: 8b) ind HAL8B invand ;
: 16b) ind HAL16B or ;
: clrb HAL8B or HAL16B invand ;
: 32b) ind clrb ;
: &)
  dup HALIMM and if else
  dup $c7 and $05 - if 32b) HALDIRECT or else $c7 invand HALIMM or then then ;

: ?dispupg
  dup hslot@ $ffffff80 and if
    dup $c0 and $40 - if else $40 + then then ;

: slot) $14 lshift swap $f00000 invand or ;
: +)
  dup if
    over (slot if
      over hslot@ + hbank! slot)
      else bank) or $40 or then
    ?dispupg
    else drop then ;

: (sz dup HAL16B and if drop $2 else HAL8B and if $4 else $1 then then ;
