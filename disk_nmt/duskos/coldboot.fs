
lblcoldboot forward! \ ESP starts disaligned by 8
  lblreloc abscall,
  di ax 0 d) mov,
  rex.w ax di sub,
  ax L3 8 + d) 0 imm) cmp, \ AllocatedPages
  lbl1ststage abs>rel jz,
  bp push, \ ESP is 16b-aligned
  rex.w bp ax mov, \ RBP=base addr
  rex.w bp lblinitialRSP d) sp mov,
  rex.w bp L1 d) dx mov, \ SystemTable
  rex.w bp L1 8 + d) cx mov, \ ImageHandle
  \ fill SYSVARS with zeroes
  rex.w di bp mov,
  rex.w di SYSVARSOFFSET imm) add,
  ax ax xor,
  cx SYSVARSSZ 4/ imm) mov, rep, stos,
  oPSSZ sysv) STACKSZ SYSVARSSZ - imm) mov,
  oPSORIGIN sysv) SYSVARSOFFSET STACKSZ + imm) mov,
  oRSORIGIN sysv) SYSVARSOFFSET STACKSZ 2* + imm) mov,
  oSYSALLOC sysv) SYSVARSOFFSET STACKSZ 2* + imm) mov, \ HERE is after stacks
  ax bp L2 d) mov,
  oINPTR sysv) ax mov,
  oCURALLOC sysv) SYSVARSOFFSET oSYSALLOC + imm) mov,
  oSYSDICT sysv) xlatest imm) mov,
  lblbaseboot absjmp,

