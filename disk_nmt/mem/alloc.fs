needs mem/dict
unit mem/alloc

: entry+ ( payloadsz 'dict str -- payload ) rot r! reserveentry r> allot@ ;

: ]sysmem ( -- ) SYSALLOC CURALLOC ! ;
: newallocator ( newhere a u -- alloc )
  here# >r over , + , , r> ;

: activate ( alloc -- ) CURALLOC ! alignhere ;
: bindactivate ( alloc "name" -- ) ['] activate swap bind ;
: _run, ( alloc -- ) litn compile activate compile run1 compile ]sysmem ;
: _compile, ( alloc -- ) litn compile activate ' execute, compile ]sysmem ;
: bindrun1 ( alloc "name" -- )
  code> over litn ['] _compile, bbr,
  code> pushlr, rot _run, popexit,
  compiling ;
: _, _compile, dup, PREVRESERVE m) @, ;
: bindrun1@ ( alloc "name" -- )
  code> over litn ['] _, bbr,
  code> pushlr, rot _run, dup, PREVRESERVE m) @, popexit,
  compiling ;
