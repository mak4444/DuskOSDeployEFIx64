needs lib/bm lib/psrs lib/str
unit io/grid

enum BLACK BLUE  GREEN  CYAN  RED  MAGENTA  BROWN  LGRAY \
     DGRAY LBLUE LGREEN LCYAN LRED LMAGENTA YELLOW WHITE
8 const TABSTOP

0 value COLS
0 value LINES
$0f value normalcolors
$f0 value highlightcolors
normalcolors value colors
0 value buffer
: err abort"grid required" ;
alias err rawcell! ( g pos -- )
alias err cursor! ( pos -- )
alias err newln ( oldln -- newln )

: poscnt LINES *{>COLS} ;
: ?buf! ( g pos -- f ) dipdup 2* +{>buffer} @!{w} <> ;
: ?rawcell! ( g pos -- ) 2dup ?buf! if rawcell! else 2drop then ;
: cell! ( c pos -- ) lshift{>colors #8} or{P+4 !} ?rawcell! ;
: clrline ( ln -- ) COLS * COLS 0 do ( pos ) SPC over cell! 1+ loop drop ;
: highlight highlightcolors !{>colors} ;
: normal normalcolors !{>colors} ;
: ?highlight if highlight else normal then ;
: inverthighlight colors highlightcolors <> ?highlight ;

0 value pos
: posx pos COLS mod ;
: posy pos COLS / ;
: clear ( -- ) !{>pos #0} buffer poscnt 2/ 0 fill LINES 0 do i clrline loop ;
: ?moveto ( pos -- f ) dup poscnt < if to pos 1 else drop 0 then ;
: at-xy ( x y -- ) COLS * swap max0 COLS 1- min + ?moveto drop ;
: pcell! ( c -- ) pos cell! ;
: poscursor! ( pos -- ) dup !{>pos} cursor! ;
: linefeed ( -- ) posy newln COLS * !{>pos} ;
: movetoorLF ( newpos -- ) ?moveto not if linefeed then ;

: gridrtype ( a u -- )
  do[] i c@ case
    BS = of SPC pcell! -{>pos !#1} endof
    LF = of linefeed endof
    CR = of posy COLS * to pos endof
    9 = of pos TABSTOP / 1+ TABSTOP * movetoorLF endof
    SPC < of endof
    pcell! pos 1+ movetoorLF
  endcase loop ;

: copyline ( src dst -- )
  COLS * swap COLS * 2* buffer + ( dstpos srca )
  COLS 0 do
    tuck w@ over ?rawcell! ( srca dstpos )
    1+ swap 2+ loop 2drop ;

: scroll ( -- ) LINES 1- 0 do i 1+ i copyline loop LINES 1- clrline ;

: insertlines ( n -- )
  1 max LINES min ( n )
  LINES over - posy 2dup > if
    swap do ( n ) i over - i copyline 1 -loop then ( n )
  posy tuck + LINES min swap do i clrline loop ;

: deletelines ( n -- )
  1 max LINES min ( n )
  LINES over - posy 2dup > if
    do ( n ) i over + i copyline loop then ( n )
  LINES dup rot - do i clrline loop ;

variable _oldpos
: buf@ ( pos -- g ) 2* buffer + w@ ;
: defcursor! ( pos -- )
  dup _oldpos @! 2dup = if drop else ( pos oldpos )
    dup buf@ swap rawcell! then ( pos )
  dup buf@ $ff and highlightcolors 8 lshift or swap rawcell! ;
: grid$ ( 'newln 'cursor! 'cell! cols lines -- )
  here# !{>buffer} 2dup * 2* allot0
  !{>LINES} !{>COLS}
  ['] rawcell! realias ['] cursor! realias ['] newln realias ;

:~ ( n pos -- ) @!{>pos} swap .x !{>pos} ;
: dbgnum1! ( n -- ) COLS 8 - ~ ;
: dbgnum2! ( n -- ) COLS 17 - ~ ;

:~ 10 mod dup not ?highlight '0' + ;
\ We don't show the ruler mark on the last line because it causes an unwanted
\ newline on some grid implementations.
: showruler
  0 1 at-xy
  COLS 1- 0 do i ~ i cell! loop
  LINES 1 do i ~ i COLS * 1- cell! loop
  normal ;
: showcolors $100 0 do i !{>colors} 'X' emit loop normal ;
