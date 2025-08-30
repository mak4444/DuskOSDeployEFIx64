needs lib/bm lib/macro
unit text/clip

$400 const CLIPBOARDSZ
create clipboard CLIPBOARDSZ allot
variable clipboardlen

: clipboard[] clipboard clipboardlen @ ;

: clipclear 0 clipboardlen ! ;

: ?ovfl CLIPBOARDSZ >= ?abort"clipboard overflow" ;
: clipset ( n -- a ) dup ?ovfl clipboardlen ! clipboard ;

: _rtype ( a u -- )
  clipboardlen @ over + ?ovfl
  r! clipboard clipboardlen + swap cmove r> clipboardlen +! ;

variable _old
: clip[ _old @ not if ['] _rtype RTYPE @! _old ! then ;

: ]clip _old @ if 0 _old @! RTYPE ! then ;

: cliprun clipboard[] injectrange ;

: cliprun" ( "prefix" -- ) [rcompile] " c@+ cliprun injectrange ;
