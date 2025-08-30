needs io/drive
unit io/secwin

extends Drive struct SecWin
  fields tgtdrv fsec
endstruct
: reframe ( fsec cnt secwin -- ) swap 1 max over !{>seccnt} !{>fsec} ;
: fulldrv ( secwin -- ) 0 over tgtdrv seccnt rot reframe ;
:~ ( sec dst secwin -- sec dst drv )
  W@A seccnt rot tuck <= ?abort"secwin out of range" ( dst sec )
  +{>fsec A} swap @{>tgtdrv A} ;
: _readsector ~ readsector ;
: _writesector ~ writesector ;
: newsecwin ( tgtdrv -- secwin )
  dup secsz ['] _readsector ['] _writesector rot 1
  newdrive ( tgtdrv secwin ) swap , 0 , ;
