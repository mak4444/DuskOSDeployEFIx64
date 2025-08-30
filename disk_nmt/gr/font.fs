needs lib/struct lib/bm gr/buf
unit gr/font

struct Font
  fields width height tgtbuf tgtx tgty bgcolor fgcolor
  method drawglyph ( g font -- )
endstruct

: fonttarget! ( x y pixbuf font -- )
  W@A !{>tgtbuf} !{>tgty A} !{>tgtx A} ;
: fontcolors! ( bg fg font -- )
  W@A !{>fgcolor} !{>bgcolor A} ;

: fontinvalidate ( font -- )
  W@A tgtx @{>tgty A} @{>width A} @{>height A} @{>tgtbuf A} invalidate ;

: newfont ( width height draw -- font )
  here# >r rot , swap , 0 , 0 , 0 , 0 , 0 , , r> ;
