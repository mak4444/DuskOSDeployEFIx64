
.( asm=) .s cr

\- U>= : U>= U< 0= ;
\- dipswap : dipswap >R SWAP R> ;
\- 4/ : 4/ 4 / ;
\- @{P+8} : @{P+8} 2 PICK ;
: <<8 8 lshift ;
: >>8 8 rshift ;
: regid@ 7 and ;
: mod@ 6 rshift 3 and ;
: mod! ( opmod mod -- opmod ) 6 lshift swap $c0 ANDC or ;
: modrm@ $c7 and ;
: bankid@ 20 rshift $f and ;
: newbankedop ( n -- opmod ) hbank! 20 lshift ;
: sib@ 24 rshift ;
: imm? $40000 and bool ;
: 8b?
 DUP  $100 and not 
 SWAP $ff00 and $8300 = or ;
: has66hprefix? $20000 and bool ;
: special? $38 and bool ;

0 value _imm?
0 value _imm
0 value _has66h
0 value rex
0 value realmode

: sib?
 DUP	mod@ 3 < 
 SWAP	regid@ 4 = and realmode not and ;
: memmodrm realmode $05 + ;
: ismem? modrm@ memmodrm = ;
: indirect? DUP mod@ 3 <> SWAP ismem? or ;

: asm$ 0 to _has66h 0 to _imm? 0 to rex ;
: _err asm$ abort" asm error" ;
: _assert not if _err then ;

: RL: CREATE , does> @ $c0 or ;
  0 RL: al    1 RL: cl    2 RL: dl    3 RL: bl
  4 RL: ah    5 RL: ch    6 RL: dh    7 RL: bh
  8 RL: es    9 RL: cs   10 RL: ss   11 RL: ds
 12 RL: fs   13 RL: gs
$10 RL: cr0 $12 RL: cr2 $13 RL: cr3
$18 RL: dr0 $19 RL: dr1 $1a RL: dr2 $1b RL: dr3
$1c RL: dr4 $1d RL: dr5 $1e RL: dr6 $1f RL: dr7
$26 RL: tr6 $27 RL: tr7
.( asm35=) .s cr

: RX: CREATE , does> @ $1c0 or ;
  0 RX: ax    1 RX: cx    2 RX: dx    3 RX: bx
  4 RX: sp    5 RX: bp    6 RX: si    7 RX: di
  0 RX: r8    1 RX: r9    2 RX: r10   3 RX: r11
  4 RX: r12   5 RX: r13   6 RX: r14   7 RX: r15

\ disp32=2 disp8=1 none=0 bp/sp=special
: dispmod ( disp -- mod ) dup if $100 U>= 1 AND 1+ then ;
: notreal# ( -- ) realmode not _assert ;
: real# ( -- ) realmode _assert ;
: setb8 ( opmod -- opmod ) $100 or ;

: _d) ( opmod n -- opmod ) tuck dispmod mod! $ff0fffff and swap newbankedop or ;
: D): ( reg -- ) CREATE , does> ( n reg ) @ real# setb8 swap _d) ;
0 D): bx+si) 1 D): bx+di) 2 D): bp+si) 3 D): bp+di)
4 D): si+) 5 D): di+) 6 D): _bp+) 7 D): bx+)
: bp+) ?dup if _bp+) else 1 _bp+) 0 over bankid@ hbank' ! then ;

: imm) newbankedop $40000 or setb8 ;
: abs) newbankedop memmodrm setb8 or ;
: d) notreal# _d)
     dup ismem? if ( bp+0 ) $40 + then
     dup sib? if ( sp+n ) dup 24 rshift not if $24000000 or then then ;

: ~+)  ( opmod reg ss -- opmod )
  >r DUP>R regid@ 4 = abort" can't use r+) with sp" ( opmod ) \ V1=ss V2=reg
  dup mod@ 3 = if 0 d) then
  DUP $fffff8 and SWAP regid@ 24 lshift or 4 or \ move regid to SIB's base
  r> 27 lshift or r> 30 lshift or ;
: r+) 0 ~+) ; : 2r+) 1 ~+) ; : 4r+) 2 ~+) ; : 8r+) 3 ~+) ;
: _remsz $fffffeff and ;
' _remsz SYNONYM byte)

: _set66h $20000 or ;
: _clear66h $fffdffff and ;
: word) realmode if _clear66h else _set66h then setb8 ;
: dword) realmode if _set66h else _clear66h then setb8 ;


: rex.w REX $48 OR TO REX ;
: rex.r REX $44 OR TO REX ;
: rex.x REX $42 OR TO REX ;
: rex.b REX $41 OR TO REX ;

: _addr, realmode if W, else L, then ;
: _data, realmode _has66h xor if W, else L, then ;
: ?disp, ( opmod -- ) dup mod@ case ( opmod )
    0 of dup ismem? if bankid@ hbank@ _addr, else drop then endof
    1 of bankid@ hbank@ c, endof
    2 of bankid@ hbank@ _addr, endof
    drop endcase ;
: ?8b, ( n f -- ) if c, else _data, then ;
: ?imm, ( opmod -- ) _imm? if 8b? _imm swap ?8b, else drop then ;
: ?sib, ( opmod -- ) dup sib? if sib@ c, else drop then ;
: checkimm ( arg -- f ) dup bankid@ hbank@ to _imm imm? dup to _imm? ;
: check66h ( arg -- ) has66hprefix? if 1 to _has66h then ;
: notimm# ( opmod -- ) checkimm not _assert ;
: op, ( opcode -- )
  _has66h if $66 c, then
  rex ?dup if c, then
  dup $100 and if $0f c, then c, ;

: opmod, ( opmod -- )
  dup check66h dup >>8 op, dup c, dup ?sib, dup ?disp, ?imm, asm$ ;

\ Inherent
: op1: ( opcode -- ) CREATE , does> @ op, asm$ ;
  $c3 op1: ret,   $90 op1: nop,  $f4 op1: hlt,
  $fa op1: cli,   $fb op1: sti,  $fc op1: cld, $fd op1: std,
  $ac op1: lodsb, $aa op1: stosb,
  $a6 op1: cmpsb,
  $a4 op1: movsb, $ae op1: scasb,
  $6c op1: insb,  $6e op1: outsb,
  $f3 op1: repz,  $f2 op1: repnz, $f3 op1: rep,
  $60 op1: pusha, $61 op1: popa,
  $9c op1: pushf, $9d op1: popf,  $cf op1: iret,

\ Inherent 32-bit
: op32: ( opcode -- ) CREATE , does> @ realmode if $66 c, then op, asm$ ;
  $ad op32: lods, $ab op32: stos, $a7 op32: cmps, $a5 op32: movs,
  $af op32: scas, $6d op32: ins,  $6f op32: outs,

\ Inherent 16-bit
: op16: ( opcode -- ) CREATE , does> @ realmode not if $66 c, then op, asm$ ;
  $ad op16: lodsw, $ab op16: stosw, $a7 op16: cmpsw, $a5 op16: movsw,
  $af op16: scasw, $6d op16: insw,  $6f op16: outsw,

\ Single operand
: _single, over notimm# or opmod, ;
: ops: ( opmod -- ) CREATE , does> ( arg opmod -- ) @ _single, ;
  $f618 ops: neg, $f610 ops: not, $f620 ops: mul,  $f630 ops: div,
  $fe08 ops: dec, $fe00 ops: inc, $f628 ops: imul, $f638 ops: idiv,

.( asm55=) .s cr

: ops> ( opmod -- ) CREATE , does> ( arg opmod -- ) @ >R _remsz R> _single, ;
  $19f00 ops> setg,    $19c00 ops> setl,     $19700 ops> seta,     $19200 ops> setb,
  $19d00 ops> setge,   $19e00 ops> setle,    $19300 ops> setae,    $19600 ops> setbe,
  $19c00 ops> setnge,  $19f00 ops> setnle,   $19200 ops> setnae,   $19700 ops> setnbe,
  $19400 ops> setz,    $19500 ops> setnz,    $19200 ops> setc,     $19300 ops> setnc,
  $19000 ops> seto,    $19100 ops> setno,    $19800 ops> sets,     $19900 ops> setns,
  $19a00 ops> setp,    $19b00 ops> setnp,    $19a00 ops> setpe,    $19b00 ops> setpo,
  $19400 ops> sete,    $19500 ops> setne,
  $10110 ops> lgdt,    $10118 ops> lidt,

: AX? modrm@ $c0 = rex not and ;
: ?signext ( opmod -- opmod )
  dup 8b? not if  _imm $80 +
 $100 U< if $300 or _imm $ff and TO _imm then then ;
: _ax, ( ax opmod -- ) or dup >>8 op, ?imm, asm$ ;

\- 8* : 8* 8 * ;
\- 4* : 4* 4 * ;
: _modrm, ( regarg modarg opmod -- )
  or over 8b? if byte) then swap dup check66h regid@ 8* or opmod, ;
: _regular, ( dst src opmod -- )
  @{P+8} indirect? if dipswap else $200 or then _modrm, ;
: op+: ( idx ) CREATE , does> @ 8* ( dst src idx*8 )
  over checkimm if    nip over AX?
	if 4 or <<8 _ax, else swap ?signext or $8000 or opmod, then
    else <<8 _regular, then ;
 0 op+: add, 1 op+: or,  2 op+: adc, 3 op+: sbb,
 4 op+: and, 5 op+: sub, 6 op+: xor, 7 op+: cmp,

\ yyyyyyyyyyyyyyy
: _swappable ( dst src opcode -- ) @{P+8} indirect? if dipswap then _modrm, ;
: test, ( dst src -- )
  dup checkimm if
    drop dup AX? if $a800 _ax, else $f600 or opmod, then
    else $8400 _swappable then ;

: _1bmerge, ( arg opcode -- ) swap dup check66h regid@ or op, asm$ ;
: xchg, ( dst src -- )
  dup notimm# over AX? if swap then
  over indirect? not over AX? and over 8b? not and if
    drop $90 _1bmerge, else $8600 _swappable then ;

: opm: ( idx ) CREATE , does> ( dst src idx ) @
  over notimm# 11 lshift $1b600 or _modrm, ;
0 opm: movzx,        1 opm: movsx,

: ismem# ( arg -- ) ismem? _assert ;
: pop, ( arg -- )
  dup notimm# dup indirect? if
    dup ismem# $8f00 or opmod, else $58 _1bmerge, then ;

: isbyte? ( n -- f ) $100 U< ;
: push, ( arg -- )
  dup checkimm if
    drop _imm dup isbyte? $68 over 2* + op, ?8b, asm$
    else dup indirect? if
      dup ismem# $ff00 or opmod, else $50 _1bmerge, then then ;

: opio: CREATE , does> ( ax arg idx ) @
  >R over has66hprefix? if $66 c, then over AX? _assert R> over checkimm if
    nip $e4 + swap >>8 or op, _imm c, asm$
    else swap $1c2 ( DX ) = _assert swap 8b? - $ed + op, asm$ then ;
0 opio: in,           2 opio: out,

: opr: ( idx ) CREATE , does> @ 8* ( arg narg opmod )
  rot dup check66h or over checkimm if
    0 TO _imm? nip _imm 1 = if
      $d000 or opmod, else $c000 or opmod, _imm c, then
    else swap $c1 = _assert ( cl ) $d200 or opmod, then ;
 0 opr: rol, 1 opr: ror, 2 opr: rcl, 3 opr: rcr,
 4 opr: shl, 5 opr: shr, 6 opr: sal, 7 opr: sar, \ mmo!!! 

create _tbl $8c , $120 , $121 , $124 ,
: _special, ( reg special dir -- )
  >R >R _remsz R> DUP modrm@ SWAP 4/ $c and _tbl + @ R> ( reg spec opcode dir )
  or <<8 dipswap _modrm, ;
: _shortimm ( opmod -- )
  dup check66h DUP 8b? SWAP regid@
  over 8* $b8 swap - or op, _imm swap ?8b, asm$ ;
: mov, ( dst src -- )
  dup special? if 0 _special, exit then
  over special? if swap 2 _special, exit then
  dup checkimm if
    drop dup indirect? if $c600 or opmod, else _shortimm then
    else $8800 _regular, then ;

: lea, swap $8d00 _regular, ;
: int, ( n -- ) $cd c, c, ;

\ Jumps and relative addresses
\ i386 jumps and calls in their immediate modes are relative. We keep it that
\ way. However, those relative addresses are inconvenient to use because it's
\ relative to the *end* of the op, which can be 2, 3 or 5 bytes in size. This
\ makes it very inconvenient to use reliably because the caller has to be aware
\ of the size of its relative offset. To that end, we auto adjust that relative
\ address to the size of the op. Therefore, "0 jmp," is an infinite loop encoded
\ as EB FE.
: jrel8? ( rel -- f ) $80 + 2- isbyte? ;
: jrel8, 2- c, ;
: jrel32, ( rel32-or-16 ) realmode if 3 - W, else 5 - L, then ;

\ Conditional jumps
: opj: ( opcode -- ) CREATE , does> ( rel opcode -- ) @
  over jrel8? if $70 or op, jrel8, else $180 or op, 1- jrel32, then ;
   $0 opj: jo,   $1 opj: jno, \
   $2 opj: jb,   $3 opj: jnb,  $6 opj: jbe,  $3 opj: jnbe, \
   $2 opj: jc,   $3 opj: jnc, \
   $4 opj: je,   $5 opj: jne,  $4 opj: jz,   $5 opj: jnz,  \
   $7 opj: ja,   $6 opj: jna,  $3 opj: jae,  $2 opj: jnae, \
   $8 opj: js,   $9 opj: jns, \
   $a opj: jp,   $b opj: jnp,  $a opj: jpe,  $b opj: jpo,  \
   $c opj: jl,   $d opj: jnl,  $e opj: jle,  $f opj: jnle, \
   $f opj: jg,   $e opj: jng,  $d opj: jge,  $c opj: jnge,

: opl: ( opcode -- ) CREATE , does> ( rel opcode -- ) @
 over jrel8? _assert op, jrel8, ;
$e2 opl: loop,     $e1 opl: loopz,   $e0 opl: loopnz,

: jmpr, $ff20 or opmod, asm$ ;
: jmp, dup jrel8? if $eb op, jrel8, else $e9 op, jrel32, then asm$ ;
: callr, $ff10 or opmod, asm$ ;
: call, $e8 op, jrel32, asm$ ;

: jmpfar, ( seg16 absaddr ) $ea op, _addr, W, asm$ ;
: callfar, ( seg16 absaddr ) $9a op, _addr, W, asm$ ;

: _jmpop@ ( a -- a+n is8? )
  COUNT dup $0f = if \ 16 bit jcc
    drop 1+ 0 else ( a op )
    dup $eb = swap $f0 and $70 = or then ( a is8? ) ;

: forward! ( jmpaddr -- )
  _jmpop@ ( a is8? ) swap here over - ( is8? a rel )
  rot if 1- swap c! else realmode if
    2- swap W! else 4- swap L! then then ;

\ Disabled in realmode because it's broken for now
: ?movzx, ( dst src -- ) notreal# case
    imm? ?OF_ r@ mov, endof
    8b? ?OF_ r@ movzx, endof
    has66hprefix? of r@ dword) movzx, endof
    mov, DUPENDCASE ;
