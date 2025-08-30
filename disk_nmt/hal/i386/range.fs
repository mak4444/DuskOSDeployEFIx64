needs asm/x86
unit hal/range

: vmove, \ AX=src BX=dst DX=count
  di ax mov, di bx or, di dx or, di 3 imm) and, ifz,
    dx 2 imm) shr, move, [compile] else cmove, [compile] then ;
