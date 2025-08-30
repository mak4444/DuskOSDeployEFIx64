needs lib/arch lib/fmt
familyname "hal/%s/range.fs" sprintf loadpath
code vmove ( src dst u -- )
  S) &) !, PSP) A>) @, nip, drop, vmove,
  drop, exit,
