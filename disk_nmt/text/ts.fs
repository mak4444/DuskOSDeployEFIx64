needs lib/bm mem/range
unit text/ts

0 value tspos
variable _oldrtype

: _ts$ !{>tspos #0} ;
: _rtype ( a u -- )
  2dup begin 2dup LF rot> cidx while _ts$ 1+ ltrim[] repeat ( a u a u )
  +{>tspos !} drop execute{'_oldrtype} ;
: nspcs 0 do spc> loop ;
: tsgo ( pos -- ) swap-{>tspos} dup 0>= if nspcs else drop then ;
: ts[ ( -- oldrtype ) _ts$ ['] _rtype RTYPE @! dup _oldrtype ! ;
: ]ts ( oldemit -- ) RTYPE ! ;
: ts< ( xt -- ) ts[ >r execute r> ]ts ;
