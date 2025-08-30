
' rtype &type !
' emit &emit !
\ ' key drop \ &key !
' .x &hh. !

' efirtype console!
AllocatedPages $1000 * HEREMAX !
 bootblkidx newefidrive newfatfs bootfs!
:~ f<< quit ; ~ init.fs
