needs lib/str fs/core mem/dict mem/kv text/ged
unit text/help

create buf STR_MAXSZ allot
: ?debracket ( str -- str )
  "[" over startswith? if
    ']' over c@+ cidx if ( str idx )
      dip 2 + | 1- []>str then then ;
: wrapdocpath ( str -- str )
  ?debracket '.' over c@+ cidx if drop else
    ".txt" strcat ( str )
    "doc/" over startswith? not if
      buf strmove "doc/" buf strcat then then ;

: helppath ( str -- str )
  dup sysdict findentry ?dup if
    unitofentry ?dup if nip unitname then then ( str ) wrapdocpath ;
: ?load ( str -- f )
  dup lookup if drop ?edload ged$ 1 else drop 0 then ;
: help ( "..." -- )
  peekback LF = if "doc/index.txt" else word helppath then ( str )
  ?load if ged else abort"documentation not found" then ;

:realias handlekey ( nkc -- )
  keyboard melt case
    'E' |C = of
      edbuf wordundercursor ?dup if
        []>str buf tuck strmove ( str )
        helppath ?load drop then endof
    handlers swap ?kvexec drop endcase ;
