needs lib/struct
unit io/drive

struct Drive
  fields secsz seccnt
  method readsector ( sec dst drv -- )
  method writesector ( sec dst drv -- )
endstruct
: newdrive ( 'readxt 'writext secsz seccnt -- drv )
  here# rot , swap , rot , swap , ;
