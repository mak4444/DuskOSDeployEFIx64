unit hal/shim

: src) dup HALDIRECT and if $c0 or then $00f601c7 and ;
: mem) ( opmod -- opmod ) ;
: mem+, ( opmod -- ) drop ;
: mem-, ( opmod -- ) drop ;
