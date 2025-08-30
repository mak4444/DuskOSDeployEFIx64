needs io/key mem/range
unit text/pager

20 value pagerthreshold
variable _cnt
variable _oldrtype
_oldrtype @alias oldrtype

: _reset 0 _oldrtype @! ?dup if RTYPE ! then ;
current addquithook

: _waitkey _oldrtype @ RTYPE @! >r key r> RTYPE ! ;
: _rtype ( a u -- )
  begin 2dup LF rot> cidx while
    1+ rot 2dup swap oldrtype ( u idx a )
    rot> ltrim[] ( a u )
    1 _cnt +! _cnt @ pagerthreshold = if
      0 _cnt ! "Next Page ('q' to quit) ...\n" c@+ oldrtype
      _waitkey 'q' = if abort then then repeat ( a u )
  oldrtype ;

: page 0 _cnt ! ['] _rtype RTYPE @! _oldrtype ! run1 _reset ;
