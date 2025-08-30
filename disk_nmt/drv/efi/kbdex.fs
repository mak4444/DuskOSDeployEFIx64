needs lib/bm drv/efi drv/efi/devpath io/kbd drv/efi/kbd
unit drv/efi/kbdex

0 value kbdexcnt
0 value kbdexs \ 64-bit handles

efiguid textinputexguid
  34 75 9e dd 62 77 98 46 8c 14 f5 85 17 a6 25 aa

:~ textinputexguid LocateProtocol ?dup not ?err ( a u )
   dup q/ !{>kbdexcnt} here# !{>kbdexs} cmoveallot ; ~
: bootkbd ( -- kbdid )
  SystemTable [q+@] $18 4 ( ConsoleInHandle )
  kbdexs kbdexcnt q* 4/ idx not ?err qsz 4/ / ;
: kbdex@ ( kbdid -- a64 ) q* kbdexs + aq@ ;
: .kbdex ( kbdid -- ) dup . .": " 1 1 rot kbdex@ .devpath nl> ;
: lskbdex kbdexcnt 0 do i .kbdex loop ;

: kbdexprotocol ( kbdid -- a64 )
  textinputexguid swap kbdex@ HandleProtocol# ;
: Reset ( extverif kbdid -- )
  argstart swap arg1! kbdexprotocol arg0k! [q+@] 0 0 efiexec# ;

create _ $10 allot
: ReadKeyStrokeEx ( kbdid -- struct-or-0 )
  argstart _ absaddr arg1!
  kbdexprotocol arg0k! [q+@] 0 1 efiexec
  if 0 else _ then ;

extends Keyboard struct EFIKeyboard
  field kbdid
endstruct

0 value _kbd
: ?mods! ( keydata -- keydata )
  dup 4+ @ dup $80000000 and not if drop exit then
  bi $55 and 17 lshift | $aa and 15 lshift or ( keydata mods )
  _kbd !{>mods} ;

:> ( kbd -- ?nkc event-type )
  !{>_kbd k} kbdid ReadKeyStrokeEx ?dup if ( keydata )
    ?mods! ?specialkey not if ( keydata )
      2+ c@ _kbd ?char>nkc if
        CodeMask and else 0 then then ( nkc-or-0 )
      dup if BOTH then
    else NONE then ;
: newefikbdex ( kbdid -- kbd ) [ litn ] newkbd swap , ;
