needs lib/bm lib/struct io/drive io/stream
unit io/drvstr

extends Stream struct DriveStream
  fields tgtdrv pos bufsec dirty buf(
endstruct

: dirty! !{>dirty #1} ;
: flush ( drvstr -- )
  W@A @!{>dirty A#0} if tri bufsec | buf( | tgtdrv writesector else drop then ;
: invalidate ( drvstr -- ) dup flush !{>bufsec #-1} ;
: load ( sec drvstr -- )
  2dup bufsec = if 2drop else
    dup flush W@A !{>bufsec k} @{>buf( A} @{>tgtdrv A} readsector then ;
: window ( pos drvstr -- a? n-or-0 ) \ A=drvstr
  tuck tgtdrv W@A secsz /mod ( drvstr off relsec ) \ A=drv
  <={>seccnt Ak} if 2drop W@A drop 0 exit then ( drvstr off relsec )
  rot tuck load ( off drvstr )
  W@A +{>buf( k} @{>tgtdrv A} secsz rot - ;
: _readbuf ( n drvstr -- a? n-or-0 ) \ A=drvstr
  bi pos | window dup if ( n a n A=drvstr )
    rot min +{>pos A!k} else ( n 0 ) nip then ;
: _writebuf ( a n drvstr -- written-n )
  _readbuf dup if ( a a n ) \ A=drvstr
    !{>dirty A#1} r! cmove r> else ( a 0 ) nip then ;
: newdrivestream ( tgtdrv -- drvstr )
  ['] _readbuf ['] _writebuf newstream ( tgtdrv drvstr )
  over , 0 , -1 , 0 , 0 , ( drvstr )
  swap secsz allot@ over !{>buf(}
  ['] flush over to close ;
