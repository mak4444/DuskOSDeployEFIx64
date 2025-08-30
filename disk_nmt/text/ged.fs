needs io/prompt io/kbd io/grid lib/bm lib/psrs mem/range mem/kv text/ts text/ed
unit text/ged

: height LINES 1- ;
0 value visualmode
0 value mark \ The pos that was marked
80 value gutter

: highlight[] ( -- a u ) mark edbuf pos ?swap over - ;
: spitline ( lineidx -- )
  dup edbuf line range COLS gutter 1+ min min r! rot ( a u idx ) \ V1=lnsz
  visualmode if
    0 joinpos r! V1 highlight[] ( a u pos u ha hu ) \ V2=edpos
    cintersect[] ?dup if ( a u ha hu ) \ "ha hu" is a *pos* range
      swap r> - swap ( a u ha hu ) \ now it's a relative range
      over if \ has non-highlighted prelude
        dip dipover tuck rtype ( a u ha )
        -{P!k} +{P+4 !} | ( a+ u- hu )
        else nip then ( a u hu )
      highlight 2dup = if drop else \ has non-highlighted postlude
        dipover tuck rtype ( a u hu )
        tuck - dip + | normal then ( a u )
    else rdrop then ( a u )
  else drop then ( a u ) \ grid highlight flag is properly set for "a u"
  rtype COLS gutter min r> ( lnsz ) - max0 nspcs normal ;

: spitpage ( fromidx -- )
  height 0 do ( fromidx )
    0 i at-xy
    dup i + dup edbuf linecnt < if ( fromidx idx )
      spitline else drop COLS gutter min nspcs then loop drop ;

: drawgutter
  COLS gutter > if
    height 0 do
      gutter i at-xy
      highlight ." " normal
      COLS gutter - 1- max0 nspcs loop then ;

: pagerefresh drawgutter edbuf top spitpage ;
: top! ( lineno -- ) edbuf !{>top} pagerefresh ;

: reframe ( -- )
  edbuf top edbuf pos lpos tuck > if top! else ( lpos )
    height 1- - max0 edbuf top over <= if top! else drop then then ;

: refreshscreen ( -- )
  reframe edbuf pos lpos edbuf top - COLS * edbuf pos cpos + poscursor! ;

: statusclr height clrline ;
: statusline statusclr height COLS * poscursor! ;
: bottomtype ( -- ?a u-or-0 ) statusline typeline ;
: typeval ( -- ?n f )
  bottomtype ?dup if ['] n< rot> exec[] 1 else 0 then ;
: moved visualmode if pagerefresh then ;

: |S LShift or ;
: |C LControl or ;
: V! @!{>visualmode #1} not if edbuf pos to mark then ;

kvtbl[
'Q'    :> statusline quit ;
'H'    :> 1 edbuf goleft moved ;
ArrowLeft over
'J'    :> 1 edbuf godown moved ;
ArrowDown over
'K'    :> 1 edbuf goup moved ;
ArrowUp over
'L'    :> 1 edbuf goright moved ;
ArrowRight over
'J' |S :> bol V! 1 l+ moved ;
ArrowDown |S over
'K' |S :> bol V! 1 l- moved ;
ArrowUp |S over
'H' |S :> edbuf prevword moved ;
ArrowLeft |S over
'L' |S :> edbuf nextword moved ;
ArrowRight |S over
'H' |C :> bol moved ;
ArrowLeft |C over
'L' |C :> bol gutter c+ moved ;
ArrowRight |C over
'G'    :> typeval if 1- max0 edbuf go moved then ;
'R'    :> key edbuf replchar pagerefresh ;
'I'    :> bottomtype ?dup if 1- edbuf write# then pagerefresh ;
'F'    :> bottomtype ?dup if 1- []>str edbuf edfind then moved ;
'N'    :> edbuf edfindnext moved ;
'O'    :>
   bottomtype ?dup if edbuf appendline 1- edbuf write# then pagerefresh ;
'O' |S :>
   bottomtype ?dup if edbuf insertline 1- edbuf write# then pagerefresh ;
'\'    :> jl pagerefresh ;
'\' |S :> sl pagerefresh ;
'Z'    :> edbuf pos lpos height 2/ - max0 top! moved ;
'Z' |S :> edbuf pos lpos top! moved ;
'V'    :> xor{>visualmode !#1} edbuf pos to mark pagerefresh ;
'Y'    :> visualmode if mark edbuf clipto then ;
'P'    :> clipboard[] edbuf write# pagerefresh ;
'D' |S :> @!{>visualmode #0} if mark edbuf delto pagerefresh then ;
'X' |S :> 1 edbuf delchars pagerefresh ;
'['    :> pagesz edbuf goup moved ;
']'    :> pagesz edbuf godown moved ;
';' |S :> bottomtype statusline ?dup if interpret[] then pagerefresh ;
'B' |C :> statusline .edbufs key drop ;
']' |C :> nextedbuf pagerefresh ;
'Q' |C :> edbuf empty nextedbuf pagerefresh ;
'W' |S :> statusline edsave ;
]kvtbl handlers

: waitkey ( -- nkc ) begin idle keyboard ?nkc until ;
: ged$ 0 to visualmode text/ed pagerefresh ;
: handlekey ( nkc -- ) keyboard melt handlers swap ?kvexec drop ;
: ged ged$ begin refreshscreen waitkey handlekey again ;
