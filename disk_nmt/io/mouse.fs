needs lib/bm lib/struct
unit io/mouse

consts $01 BTN_LEFT $02 BTN_RIGHT $04 BTN_MIDDLE

struct Mouse
  fields rawx rawy xmax ymax divisor buttons
  method update ( mouse -- )
endstruct

: x W@A divisor /{>rawx A} ;
: y W@A divisor /{>rawy A} ;

: bounds ( mouse -- )
  r! rawx max0 r@ xmax 1- min r@ to rawx
  r@ rawy max0 r@ ymax 1- min r> to rawy ;

: moveto ( rawx rawy mouse -- ) W@A rot> !{>rawy A} !{>rawx A} bounds ;
: moveby ( rawx rawy mouse -- ) W@A rot> +{>rawy !A} +{>rawx !A} bounds ;
: configuremouse ( scrw scrh divisor mouse -- )
  W@A !{>divisor k} tuck * !{>ymax A} * !{>xmax A} ;

: newmouse ( 'update -- mouse ) here# 0 , 0 , 640 , 480 , 1 , 0 , swap , ;

' drop newmouse value mouse
: mouseupdate mouse update ;
