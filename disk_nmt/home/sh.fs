\ very crude and simple shell
needs text/ts text/ged

:~ ( -- id fs ) eol? if 0 bootfs else word lookup# then ;
: ls ~ listdir ;
: ll
  ~ r! children 0 do ( ... id ) \ V1=fs
  V1 info ( dir? sz name )
  ts[ swap stype 16 tsgo ]ts ( dir? sz )
  swap if ."[DIR]" drop else
    dup dup if 0 else 1 then swap ( size len size )
      begin dup while 10 / swap 1+ swap repeat drop ( size len )
      16 swap- nspcs dup . ." (" .sz .")"
  then nl> loop rdrop ;
: edit edload<< ged ;
