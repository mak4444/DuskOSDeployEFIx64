needs mem/dict
unit lib/loop

\ Our data structure is a simple linked list with one element: a pointer to a
\ routine.

0 value _loop \ first element of the loop
0 value _current \ next element to be executed

: _word@ ( ll -- ) 4+ @ ;

:realias idle ( -- )
  _current ?dup not if _loop then
  ?dup if dup _word@ execute @ to _current then ;

: loopadd ( w -- ) _loop ?dup not if @{>_loop &} then lladd , ;

: .theloop ( -- )
  _loop ?dup if begin ( ll ) dup _word@ .word nl> @ ?dup not until then ;
