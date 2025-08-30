needs lib/bm io/kbd text/ged
unit text/gedx

0 value gedmode
0 value shifted
0 value overwrite

: shiftmove ( enable/disable visual mode depending on shift state )
  shifted if
    visualmode not if 1 to visualmode edbuf pos !{>mark} then
  else
    0 to visualmode pagerefresh
  then ;

: visualdelete ( -- deleted? ) ( delete selection if visual mode )
  visualmode if 0 to visualmode mark edbuf delto 1 else 0 then ;

: prepareoverwrite ( delete selection and/or next char depending on mode )
  visualdelete not and{>overwrite} if 1 edbuf delchars then ;

: |C LControl or ;

kvtbl[
  ArrowUp       :> shiftmove 1 edbuf goup moved ;
  ArrowDown     :> shiftmove 1 edbuf godown moved ;
  ArrowLeft     :> shiftmove 1 edbuf goleft moved ;
  ArrowRight    :> shiftmove 1 edbuf goright moved ;
  ArrowRight |C :> shiftmove 1 edbuf nextword moved ;
  PageUp        :> shiftmove pagesz edbuf goup moved ;
  PageDown      :> shiftmove pagesz edbuf godown moved ;
  Home          :> shiftmove $ffff edbuf goleft moved ;
  End           :> shiftmove $ffff edbuf goright moved ;
  ESC           :> 1 to gedmode ;
  CR            :> prepareoverwrite LF edbuf putc pagerefresh ;

  Home |C :> shiftmove $ffff edbuf goup $ffff edbuf goleft moved ;
  End  |C :> shiftmove $ffff edbuf godown $ffff edbuf goright moved ;
  Insert |C :>
    shifted not and{>visualmode} if mark edbuf clipto then ;
  Insert :>
    shifted if
      visualdelete drop clipboard[] edbuf write# pagerefresh
      else xor{>overwrite !#1} then ;
  BS :>
    shifted not if visualdelete if pagerefresh else
      edbuf pos cpos if
        1 edbuf goleft 1 edbuf delchars
      else edbuf pos lpos if
        edbuf pos 1 edbuf goup $ffff edbuf goright edbuf delto
      then then pagerefresh
    then then ;
  Delete :>
    shifted if
      visualmode if mark edbuf clipto visualdelete drop then
    else visualdelete if pagerefresh else
      edbuf pos cpos edbuf curline cnt < if
        1 edbuf delchars
      else edbuf pos lpos edbuf linecnt 1- < if
        edbuf pos 1 edbuf godown $ffff edbuf goleft edbuf delto
      then then pagerefresh
    then then ;
]kvtbl keyhandlers

: gedx
  ged$ 0 to gedmode begin
    refreshscreen waitkey ( nkc )
    gedmode if
      dup keyboard melt CR = if drop 0 to gedmode else handlekey then
    else
      dup keyboard melt
      dup LShift and to shifted
      LShift invand keyhandlers swap ?kvexec if
        drop
      else
        keyboard nkc>char ?dup if
          prepareoverwrite edbuf putc pagerefresh then
      then
    then
  again ;
