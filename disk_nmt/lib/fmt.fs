needs lib/str comp/sig
unit lib/fmt

: .x? dup $ffff > if .x else dup $ff > if .x2 else .x1 then then ;

variable MERGEFMT ( a u -- )
MERGEFMT @alias mergefmt
create _fmtchars "bwxdszc" s,
\ sig: ( n -- a u )
create _fmtwords ' formathex1 , ' formathex2 , ' formathex , ' formatdec ,
                 ' c@+ , ' z[] , ' c[] ,

: dofmt ( ... fmt -- )
  c@+ >r >r begin ( ... ) \ V1=u V2=a
    '%' V2 V1 cidx while ( ... idx )
    V2 over mergefmt 2+ +{>V2 k!} -{>V1 !} ( ... )
    V1 0>= while \ ending with literal %!
    V2 1- c@ dup _fmtchars c@+ cidx if
      nip 4* _fmtwords + @ execute else c[] then ( ... a u )
    mergefmt ( ... ) repeat
    2rdrop else r> r> mergefmt then ;

variable a
:~ a @ swap cmove+ a ! ;
: sprintf ['] ~ MERGEFMT ! newstr a ! dofmt a @ endstr ;
:~ a @ write# ;
: streamprintf ['] ~ MERGEFMT ! a ! dofmt ;

: printf ['] rtype MERGEFMT ! dofmt ;
0 String 1 annotate@ printf varargs!

:> [compile] " compile printf ;
:> [rcompile] " printf ;
compiling .f"
