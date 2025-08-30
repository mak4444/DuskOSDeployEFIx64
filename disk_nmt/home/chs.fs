\ explore contents of sectors in CHS addressing in BIOS INT13h
\ This only works on a "bare" system without PIC, ATA etc.
needs lib/fmt lib/diag

variable cyl
variable head
create sec 1 ,

: .addr cyl @ . spc> head @ . spc> sec @ . nl> ;
: look .addr DRVNO head @ cyl @ sec @ $02 int13h dump ;
: s+ 1 sec +! look ;
: h+ 1 head +! 1 sec ! look ;
: c+ 1 cyl +! 0 head ! 1 sec ! look ;
