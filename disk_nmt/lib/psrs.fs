unit lib/psrs

code dipdup ( a b -- a a b )
  PSP) A>) @, PSP) A>) -!, exit,

code dipswap ( a b c -- b a c )
  PSP) @!, PSP) 4 +) @!, PSP) @!, exit,

code dipnip ( a b c -- b c )
  PSP) A>) @+, PSP) A>) !, exit,

code dipover ( a b c -- a b a c )
  PSP) 4 +) A>) @, PSP) A>) -!, exit,

: rswap RSP) @!, RSP) 4 +) @!, RSP) @!, ; immediate

code dig ( ... n -- ... val )
  2 i) <<, PSP) &) +, W) @, exit,

code roll ( ... n -- ... )
  1 i) +, S) &) !, PSP) &) A>) @, A) @+, begin
    A) @!, 4 i) A>) +, 1 i) S>) -, ?brnz,
  nip, exit,

code roll> ( ... n -- ... )
  1 i) +, S) &) !, 2 i) <<, PSP) &) A>) @, W) &) A>) +, PSP) @, begin
    A) @!, 4 i) A>) -, 1 i) S>) -, ?brnz,
  nip, exit,

code ps[] ( ... n -- ... a u )
  PSP) &) A>) @, PSP) A>) -!, exit,

code rs[] ( n -- a u )
  RSP) &) A>) @, 4 i) A>) -, PSP) A>) -!, exit,

code ndrop ( ... n -- )
  2 i) <<, PSP) &) +, PSP) &) !,
  drop, exit,
