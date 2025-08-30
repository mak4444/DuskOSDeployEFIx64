needs asm/x86
unit hal/shim

: src) dup 28 rshift ?dup if $40 or or{>rex !} then
       dup HALDIRECT and if $c0 or then $00f601c7 and ;
: mem) ( opmod -- opmod ) bp r+) ;
: mem+, ( opmod -- ) rex.w bp add, ;
: mem-, ( opmod -- ) rex.w bp sub, ;
