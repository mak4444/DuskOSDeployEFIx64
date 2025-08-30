: bankrel, hslot@ rel, ;
: br, dup HALIMM and if $e9 c, bankrel, else ?mem+, $ff20 or op, then ;
: brr, dup HALIMM and if $e8 c, bankrel, else  ?mem+, $ff10 or op, then ;

: brc,
  over HALIMM and if swap hslot@ swap bbrc, else
    $1 xor $70 or c,
    here $0 , swap br, here over - $1 - swap ! then ;

: le@, @, ;

: xchgLH, dup $3 invand if halerr then $86 c, dup $3 lshift or $e0 or c, ;
: rol16, $c1 c, $c0 or c, $10 c, ;

: dst@ >>3 b2:0 ;
: be@,
  dup HAL8B and if
    dup HALINV and if
      dup HAL16B and if
        dup dst@ xchgLH, @,
        else dup dst@ dup xchgLH, dup rol16, xchgLH, @, then
    else
      dup HAL16B and if
        dup @, dst@ xchgLH,
        else dup @, dst@ dup xchgLH, dup rol16, xchgLH, then then
  else @, then ;
: ale@, @, ;
: abe@, be@, ;
: u@, @, ;

: @!, $8600 or op, ;

: ?,
  dup HAL16B and if
    drop dup c, $8 rshift c,
    else HAL8B and if , else c, then then ;

: arii, or dup op, ?, ;
: +n,
  $0 reg! dup HAL8B and if
    over $80 + $ffffff00 and if $8000 arii, else $8300 or op, c, then
    else $8000 arii, then ;
: testz, $0 swap +n, ;

: cx $1 ;
: _reg $b lshift $200 + or op, ;
: ari,
  over HALIMM and if
    single! dup hslot@
    dup $80 + $ffffff00 and if $81 c, swap c, , else $83 c, swap c, c, then
  else
    over HALINV and if _reg else
      over HAL16B HAL8B or and HAL8B - if
        swap dup cx reg! @,
        $ff and $3 cx modrm! $300 or swap $b lshift or op,
        else _reg then then then ;

: +, $0 ari, ;
: -, $5 ari, ;
: &, $4 ari, ;
: |, $1 ari, ;
: ^, $6 ari, ;
: compare, $7 ari, ;

: ?br, swap compare, bbrc, ;
: if, swap compare, invcond fbrc, ;
( ax 0 i) mov, al setXX, )
: bool, swap compare, $b8 , $f00 w, $c090 or w, ;

: _<>0+,
  dup HALIMM and if
    dup hslot@ if +, else drop then
  else +, then ;
: _neg+ $f600 or rmrex op, _<>0+, ;
: swap-,
  dup dup HALINV and if
    HALINV invand $3 reg!
    else HALDIRECT invand $3 single! then _neg+ ;

: _<>cx!,
  dup b2:0 cx xor if
    cx reg! @,
  else drop then ;
: shift,
  over HALIMM and if
    single! $c1 c, dup c, hslot@ c,
  else
    over HALINV and if
      <<3 swap dup $3 cx modrm! clrb @,
      HALINV invand $0 reg! or $d300 or op,
      else over _<>cx!, single! $d3 c, c, then then ;
: <<, $4 shift, ;
: >>, $5 shift, ;
: s>>, $7 shift, ;

: ?immDI! dup HALIMM and if $bf c, dup hslot@ , HALIMM invand $c7 or then ;
: ?AXdst! dup b2:0 if else dup >>3 b2:0 or then ;
: ?swapAX, dup $38 and if dup >>3 b2:0 $90 or c, $0 reg! then ;
: ?AX>DI, dup HALINV and if HALINV invand $c789 ( di ax mov, ) w, then ;
: ?AX>src, dup HALINV and if $0 reg! dup @, $f889 ( ax di mov, ) w, then ;
: ?src>DX, dup (sz $4 - if S>) @, S) &) then ;

: *, deref! ?immDI! ?AXdst!
     dup ?AX>DI, ?swapAX,
     $d189 ( cx dx mov, ) w,
     ?src>DX,
     $f620 or op,
     $ca89 ( dx cx xchg, ) w,
     ?AX>src, ?swapAX, drop ;

: __ $d231 ( dx dx xor, ) w, dup ?swapAX, $f630 or op, ?swapAX, drop ;
: _
  deref! ?immDI! dup $7 and $2 - if
    __ else $d189 ( cx dx mov, ) w, $1 - __ then ;
: /mod, dup HALINV and if HALINV invand dup @!, dup _ @!, else _ then ;

( cx dx mov,
  di bx xchg,
  si ax xchg, )
: pre $fb87d189 , $96 c, ?di+, ?si+, ;
( si ax xchg,
  di dx xchg, )
: post ?di-, ?si-, $96 c, $fb87 w, ;
( rep, movs, )
: move, pre $a5f3 w, post ;
: wmove, pre $f3 c, $a566 w, post ;
: cmove, pre $a4f3 w, post ;

( cx dx mov,
  di dx xchg,
  si ax xchg,
  ax ax cmp, (set Z for zero guard) )
: pre $fb87d189 , $96 c, ?di+, ?si+, $c039 w, ;
: post $96 c, $fb87 w, ;
( repz, cmps, )
: []=, pre $a7f3 w, post ;
: w[]=, pre $f3 c, $a766 w, post ;
: c[]=, pre $a6f3 w, post ;

( cx dx mov,
  di bx mov, )
: pre $df89d189 , ?di+, ;
( jnz(
  cx inc,
  dx cx sub,
  ax ax cmp, )
: post $0675 w, $c1ff w, $c039ca29 , ;
( repnz, scas, )
: idx, pre $aff2 w, post ;
: widx, pre $f2 c, $af66 w, post ;
: cidx, pre $aef2 w, post ;

( di bx xchg,
  cx dx mov, )
: pre $fb87d189 , ?di+, ;
( di bx xchg, )
: post ?di-, $fb87 w, ;
( rep, stos, )
: fill, pre $abf3 w, post ;
: wfill, pre $f3 c, $ab66 w, post ;
: cfill, pre $aaf3 w, post ;
