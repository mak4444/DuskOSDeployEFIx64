needs io/key io/stream mem/range
unit io/ride

0 value autoLF

: contype ( a u -- )
  autoLF not if rtype exit then
  2dup CR rot> cidx if ( a u idx )
    1+ split[]
    2>r rtype LF emit 2r> contype
    else rtype then ;
$11 const QUITKEY \ CTRL+Q
: ride ( stream -- )
  begin
    -1 over readbuf ?dup if contype promptforkey then
    ?key if dup QUITKEY = if 2drop exit then over putc then again ;