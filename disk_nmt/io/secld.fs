unit io/secld

variable _sec
variable _buf

: _next< ( -- a u )
  1 _sec +! _sec @ _buf @ bootsec@
  _buf @ BOOTSECSZ ( a u ) ;
: secload ( fromsec -- )
  here# _buf ! BOOTSECSZ allot
  1- _sec ! ['] _next< NEXTIN< ! 0 INSZ ! ;
