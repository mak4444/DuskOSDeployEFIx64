needs lib/bit io/grid gr/color gr/font gr/buf
unit gr/grid

0 value _font
: dark $606060 - ;
:~ >screencolor , ;
create palette rgbblack ~    rgbblue dark ~    rgbgreen dark ~  rgbcyan dark ~
               rgbred dark ~ rgbmagenta dark ~ rgbyellow dark ~ rgbwhite dark ~
               $707070 ~     rgbblue ~         rgbgreen ~       rgbcyan ~
               rgbred ~      rgbmagenta ~      rgbyellow ~      rgbwhite ~

: toxy ( pos -- x y )
  COLS /mod 1+ LINES swap- _font Font.height * dip _font Font.width * | ;
: _cell! ( g pos -- )
  toxy screen _font fonttarget! ( g )
  8 bitsplit ( cols<<8 c )
  over 10 rshift $3c and palette + @ ( cols c col0 )
  rot 6 rshift $3c and palette + @ ( c col0 col1 )
  _font fontcolors! _font drawglyph ;
: _newln ( oldln -- newln ) dup LINES 1- = if scroll else 1+ then ;
: grgrid$ ( font -- )
  to _font ['] _newln ['] defcursor! ['] _cell!
  screen Pixbuf.width _font Font.width /
  screen Pixbuf.height _font Font.height / grid$ ;
