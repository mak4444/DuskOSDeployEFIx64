

[IFNDEF] OR!	:  OR! ( N ADDR -- )	DUP @ ROT OR	SWAP ! ; [THEN]
[IFNDEF] AND!	: AND! ( N ADDR -- )	DUP @ ROT AND	SWAP ! ; [THEN]

: L+!  ( N ADDR -- )	DUP L@ ROT + SWAP L! ;
\- BOUNDS : BOUNDS OVER + SWAP ;
\- ?THROW : ?THROW SWAP IF THROW THEN DROP ;
\- ?PAIRS : ?PAIRS	( x1 x1 -- )  XOR -22 ?THROW ;

\- D>S : D>S DROP ;

0 VALUE MSTR_IMG

REQUIRE NUMBER? ~mak/lib/fpcnum.f 
REQUIRE 'NOOP	Meta_x86_64/SRC/forward.f

: CMOVE ( c-addr1 c-addr2 u --- )
\ Copy u bytes starting at c-addr1 to c-addr2, proceeding in ascending
\ order.

   DUP IF  >R
   BEGIN
    OVER 
\ ." C=" DUP H.
 C@
 SWAP DUP >R C!
 R> 1+ SWAP 1+ SWAP
    R>  1- DUP  >R 0=
   UNTIL
   R>
   THEN
   2DROP DROP
;

: cmove>	\ addr1 addr2 len --
  dup if
    tuck over + 1-			\ -- addr1 len addr2 addr2+len-1
    2swap + -rot			\ -- addr1+len addr2 addr2+len-1
    do  1- dup c@ i  c!  -1 +loop
    drop  exit
  endif
  2drop drop
;
[then]

: move		\ addr1 addr2 u --
  -rot 2dup u<
  if  rot cmove>  else  rot cmove  THEN
;

: M_CMOVE ( c-addr1 c-addr2 u --- )
\ Copy u bytes starting at c-addr1 to c-addr2, proceeding in ascending
\ order.

   DUP IF  >R
   BEGIN
    OVER 
 MC@
 SWAP DUP >R
 C!
 R> 1+ SWAP 1+ SWAP
    R>  1- DUP  >R 0=
   UNTIL
   R>
   THEN
   2DROP DROP
;

[IFNDEF] #HEADER
: #HEADER ( cfa -- )
  HERE >R
  DP M! HEADER
 R> DP M! ;
[THEN]

[IFNDEF] ALIGN-NOP
: ALIGN-NOP ( n -- )
\ выровнять HERE на n и заполнить NOP
  HERE DUP ROT 2DUP
  MOD DUP IF - + ELSE 2DROP THEN
  OVER - DUP ALLOT 0x90 FILL
;
[THEN]

[IFNDEF] ALIGN-0
: ALIGN-0 ( n -- )
\ выровнять HERE на n и заполнить NOP
  HERE DUP ROT 2DUP
  MOD DUP IF - + ELSE 2DROP THEN
  OVER - DUP ALLOT 0 FILL
;
[THEN]

: XOR!	DUP @ ROT XOR SWAP ! ;

\+ OPTVALNEED 0 TO OPTVALNEED
 Meta_x86_64/SRC/macroopt.4
\ REQUIRE INLINE? src/macroopt.f 
 ~mak/OptTr.f 
 ~mak/DOP.F 

: DTSTON   ['] DoDTST TO DTST ; IMMEDIATE
: DTSTOFF   ['] DROP TO DTST ; IMMEDIATE
: MINLINE? INLINE? ;

: IHERE HERE DUP TO :-SET ;

0 VALUE ?SOURCETYPE
: SOURCETYPE_SET -1 TO ?SOURCETYPE ;


MODULE: TC

: not 0= ;
\- 8+ : 8+ 8 + ;



: BINFILE,
   R/O OPEN-FILE THROW >R
   R@  FILE-SIZE THROW D>S
   HERE T> SWAP R@ READ-FILE THROW
   ALLOT
   R> CLOSE-FILE THROW
;

create pe  S" fs/data/pe.bin" BINFILE,
$200 constant PESZ


: ALLOT0 0 ?DO 0 C, LOOP ;

VARIABLE SYSDICT

$04 CONSTANT oCOMPILING
$08 CONSTANT oCURALLOC \ $08 oCURALLOC
$0c CONSTANT oSYSDICT
$10 CONSTANT oFINDSTR
$14 CONSTANT oRCNT
$18 CONSTANT oFINDCOMPILER
$1c CONSTANT oSYSALLOC
$28 CONSTANT oINPTR
$48 CONSTANT oPSORIGIN
$4c CONSTANT oPSSZ
$50 CONSTANT oRSORIGIN

$20 CONSTANT SPC

0 value lbl1ststage
0 value lblinitialRSP
0 value lblspring
0 value lblreloc
0 value lblcoldboot

: BOOL 0<> ;

 FLOAD Meta_x86_64/SRC/lo.fs
 FLOAD Meta_x86_64/SRC/x86.4th 
 FLOAD Meta_x86_64/SRC/label.fs 

: xcode 
 SHERE-TO-TAB  \ for listing
  4 ALIGN-0
  PARSE-NAME 
  DUP 1+ HERE + 3 + 3 ANDC 1- DP !
  DUP C,   HERE 1- OVER - SWAP
  CMOVE
  HERE SYSDICT @ L, SYSDICT !
 SHERE-TO-TAB  \ for listing

;

: ximm SYSDICT @ 1- dup c@ $80 or swap c! ;

: argN!, ( n -- ) rex.w sp swap 1+ 8* d) ax mov, ;

$100	CONSTANT SYSVARSSZ
$20000	CONSTANT SYSVARSOFFSET

$1000 CONSTANT STACKSZ

$8664 CONSTANT PEAMD64

0 value lblbaseboot

\ : sysv) bp swap d) ;
: sysv) ( off -- )
 SYSVARSOFFSET + bp swap d) ;

: neg NEGATE ;

: mem) ( opmod -- opmod ) bp r+) ;
: mem+, ( opmod -- ) rex.w bp add, ;
: mem-, ( opmod -- ) rex.w bp sub, ;


: duckwords 
  SYSDICT
  BEGIN L@ DUP
  WHILE DUP 1- C@ 2DUP 1+ - T> SWAP TYPE 9 EMIT
  REPEAT
;

: duckfind ( adr len -- cfa | 0  )
  2>R
  SYSDICT
  BEGIN L@ DUP
  WHILE DUP 1- C@ 2DUP 1+ - T> SWAP 
	2R@ COMPARE 0=
	IF RDROP  RDROP 4 + BREAK	
  REPEAT
  RDROP   RDROP

;

: xlatest SYSDICT @ ;

: xwordlbl ( "name" -- pc )
\  word xbindict find ?dup not if (wnf) then xoffset + ;
 PARSE-NAME  duckfind ;

: xnip, si 4 imm) add, ;
: ppop, ( reg -- ) si mem) 0 d) mov, xnip, ;
: xdrop, ax ppop, ;
: xgrow, si 4 imm) sub, ;
: xdup,  xgrow, si mem) 0 d) ax mov, ;
: absjmp, abs>rel jmp, ;
: abscall, abs>rel call, ;
: wcall, xwordlbl abscall, ;
: wjmp, xwordlbl absjmp, ;

: dropl, $8b c, $04 c, $2e c, $04768d67 L, ;
: dropz, $c085 w, dropl, ;

: xconst ( n -- ) xcode xdup, ax swap imm) mov, ret, ;

: nwrite, ( opmod n -- )
  dx oCURALLOC sysv) mov,
  dx mem) 0 d) over imm) add, ( opmod n )
  dx dx mem) 0 d) mov,
  dx mem) swap neg d) swap mov, ;

: cwrite, ( opmod -- ) byte) 1 nwrite, ;
: wwrite, ( opmod -- ) word) 2 nwrite, ;
: dwrite, ( opmod -- ) 4 nwrite, ;

0 value lblcallwr

: HERE@, ( dstreg -- ) dup oCURALLOC sysv) mov, dup mem) 0 d) mov, ;

0 value kernellen

: ><DP DP M@ T-DP M@
       DP M! T-DP M! ;

: DHERE	D-DP M@ ;
: DP><DDP    DHERE IHERE  D-DP M! DP M! ;

: I, , ;

: T_COMPILE,
  0xE8 C, \ CALL
  IHERE 4 + - L,
 ;

: SUBST ( cfa adr -- )
  IHERE >R DP M!
  T_COMPILE,
  R>  DP M! 
;

-1 VALUE RRRPP
0 VALUE 'PEXIT
\ -1 VALUE SPEED?

: IALLOT ALLOT ;
0 VALUE TO_MOVK

: TI_COMPILE,
	INLINE? IF  INLINE, BREAK
	T_COMPILE, ;

-1 VALUE NEWLIT

: NEWLITON  -1 TO NEWLIT ; IMMEDIATE
: NEWLITOFF  0 TO NEWLIT ; IMMEDIATE

: TC-LIT, ( n -- )  xdup, ax SWAP imm) mov, ;

: T>BODY 5 + ;

: T?VALUE ( cfa -- cfa flg)  DUP 1+ DUP L@ L>S + 4 + 'DOVALUE = ;
: TCOMPILE, ( tcfa -- )  
  DUP THERE? 0=
  IF 	?CONST IF EXECUTE TC-LIT, BREAK
\+	?VALUE ?VALUE  IF EXECUTE TC-LIT, BREAK
      -9 THROW
  THEN
\   T?VALUE IF T>BODY TC-LIT, 'GET INLINE, BREAK
  TI_COMPILE,
 ;

: DO_COMPILE, ( tcfa -- )  
 SHERE-TO-TAB T_COMPILE, SHERE-TO-TAB ;

: TCONSTANT ( n -- )	CON:THS ><DP CONSTANT   ><DP ;

: CONSTANT HERE THERE? IF TCONSTANT BREAK CONSTANT ;

: TENUM ( n -- )	CON:THS ><DP ENUM  ><DP ;

: ENUM HERE THERE? IF TENUM BREAK ENUM ;

0 VALUE ZZZZ

: COMPILE,  
\ ZZZZ IF  THEN
 HERE
 THERE?
 IF TCOMPILE,
 BREAK
 COMPILE, ;


: [COMPILE] '  COMPILE,  ; IMMEDIATE

0 VALUE 'DO-CONST

: ICONSTANT HEADER xdup, ax swap imm) mov, ret, ;

: #define  HERE THERE? IF ><DP #define ><DP BREAK #define ;

: DLIT, ( D -> )
  SWAP LIT, LIT,
;

: TLIT,
 HERE THERE?
 IF  TC-LIT, BREAK
 [ ' LIT, DEFER@ COMPILE, ] ;


' TLIT,  TO  LIT,

: MCREATE CREATE  ;

: LABEL        ( | name --- )  \ 
   IHERE    TCONSTANT ;

: CREATE
   IHERE  \ $7 + $7 ANDC DUP DP M!
  TCONSTANT ;

: NEXT	$C3 C, ; \  RET


: ?OLD
  S"  HERE THERE? 0= IF" EVALUATE
  POSTPONE POSTPONE
  S" EXIT THEN" EVALUATE ; IMMEDIATE

0 VALUE 'EXIT

: EXIT, $C3 C, ;

: EXIT
	?OLD EXIT	EXIT,
; IMMEDIATE

: T_RECURSE   \ 94
\ Итерпретация: семантика не определена.
\ Компиляция: ( -- )
\ Добавить семантику выполнения текущего определения в текущее определение.
\ Неоднозначная ситуация возникает, если RECURSE используется после DOES>.
\	?OLD RECURSE
  LAST @ NAME>  T_COMPILE,
; IMMEDIATE


 0 VALUE ;OPT?
 0 value DOES_FLG
 
: ; 
	?OLD ;
		EXIT,
	SMUDGE	[COMPILE] [
	SHERE-TO-TAB
; IMMEDIATE

: ?BRANCH, ( A -- )
\   $C085 W, \ test   %eax,%eax
   dropz,
\   SetOP
     0x0F C,  0x84 C,
  DUP IF IHERE 4 + - THEN L, \ DP @ TO LAST-HERE
;

1	CONSTANT IF_FLAG
13	CONSTANT HEAD_FLAG
7	CONSTANT BEGIN_FLAG	
3	CONSTANT DO_FLAG1

: T>ORESOLVE1 ( A -> )
    IHERE
    OVER - 4 -
    SWAP     L!
;

: T>ORESOLVE ( A, N -- )
  DUP IF_FLAG = IF   DROP T>ORESOLVE1
          ELSE HEAD_FLAG <> IF -2007 THROW THEN \ ABORT" Conditionals not paired"
               T>ORESOLVE1
          THEN
;

\ : FORWARD_RESOLVE  ( adr_after_?BRANCH_BRANCH target_adr -- )
\    SWAP L! ;

\- ?COMP : ?COMP   ?STATE 0= IF -312 THROW THEN ; ( Только для режима компиляции )

: AHEAD
\+ AHEAD ?OLD AHEAD
	?COMP THERE  jmp,	HERE 4 - HEAD_FLAG	; IMMEDIATE

: IF	?OLD IF	
	?COMP THERE ?BRANCH,	HERE 4 - IF_FLAG	; IMMEDIATE
: THEN	?OLD THEN	?COMP 
  T>ORESOLVE ; IMMEDIATE
: BREAK ?OLD BREAK	POSTPONE EXIT POSTPONE THEN ; IMMEDIATE

: TCS-SWAP 2SWAP ;
: TCS-DUP  2DUP ;

: ELSE   ( BO BI ADDR ? -- 0 0 ADDR1 ?1 )
  HERE THERE? 0= IF POSTPONE ELSE BREAK
  POSTPONE  AHEAD TCS-SWAP
  POSTPONE  THEN
;  IMMEDIATE

: MVARIABLE VARIABLE ;

S" Meta_x86_64/SRC/case.4" INCLUDED

: BEGIN
  HERE THERE? 0= IF POSTPONE BEGIN EXIT THEN
  ?COMP IHERE
\  CELL-
 3
 ; IMMEDIATE

: UNTIL \ 94
  HERE THERE? 0= IF POSTPONE UNTIL EXIT THEN
  3 <> IF -2004 THROW THEN \ ABORT" UNTIL 
  ?COMP
  ?BRANCH,

; IMMEDIATE

: WHILE \ 94
  HERE THERE? 0= IF POSTPONE WHILE EXIT THEN
  ?COMP [COMPILE] IF
  TCS-SWAP
; IMMEDIATE

: AGAIN  HERE THERE? 0= IF  POSTPONE AGAIN EXIT THEN
  ?COMP
  ?COMP 3 <> IF -2006 THROW THEN \ ABORT" AGAIN 
  absjmp,
; IMMEDIATE

: REPEAT HERE THERE? 0= IF  POSTPONE REPEAT EXIT THEN
  POSTPONE AGAIN
  POSTPONE THEN 
; IMMEDIATE

: M_WL TCS-DUP POSTPONE WHILE ; IMMEDIATE

: RECURSE 
  ?COMP
\	
  LAST-NON
  DUP 0= 
  IF
 DROP 
 LATEST NAME>
  THEN
 HERE  THERE?
 IF
  T_COMPILE,
 BREAK
  COMPILE,
; IMMEDIATE

: [']  \ 94
  ?COMP	?OLD [']
  '  LIT, 
; IMMEDIATE

: [CHAR]
  ?COMP
  PARSE-NAME  DROP MC@  LIT,
; IMMEDIATE

: [2CHAR]
  ?COMP
  PARSE-NAME  DROP MW@  LIT,
; IMMEDIATE

: S", ( addr u -- ) \ 
  DUP  C, 
 IHERE SWAP DUP IALLOT
\  TT_? IF  THEN
   M_CMOVE ;

: ALIGNED  1+ -2 AND ;

: C"L, ( addr len --  )
 2>R
  HERE 5 + 
   POSTPONE AHEAD
 SHERE-TO-TAB  \ for listing
  2R> S",
 SHERE-TO-TAB  \ for listing
   POSTPONE THEN
  LIT, ;

: C"  [CHAR] " PARSE C"L, ; IMMEDIATE

: SLITERAL
\  HERE THERE? DROP
  IHERE THERE?  STATE M@ AND
  IF  C"L, 'COUNT COMPILE,
  ELSE  POSTPONE SLITERAL
  THEN   ; IMMEDIATE

: S"  ( "ccc<quote>" --- )
\ Parse a string delimited by " and compile the following runtime semantics.
\ Runtime: ( --- c-addr u) Return start address and length of that string.
  [CHAR] " PARSE
  POSTPONE SLITERAL
 ; IMMEDIATE



: Z"  ( "ccc<quote>" --- )
\ Parse a string delimited by " and compile the following runtime semantics.
\ Runtime: ( --- c-addr u) Return start address and length of that string.
  [CHAR] " PARSE
   '(Z")
\  IHERE - 2 >> $3FFFFFF AND  $94000000 OR  L,  
  T_COMPILE,
 1+ S", -1 IALLOT 0 C,
\	HERE 1 AND IF 0xFF C, THEN
\	HERE 3 AND IF 0xFFFF W,	THEN
 ; IMMEDIATE

0 VALUE '(.")
: ."
	?COMP
	HERE THERE? 0= IF  POSTPONE ." EXIT THEN
	POSTPONE S"
	S" TYPE" EVALUATE
; IMMEDIATE

: ABORT"
	?COMP
	HERE THERE? 0= IF  POSTPONE ABORT" EXIT THEN
	POSTPONE S"
	S" (ABORT'')" EVALUATE
; IMMEDIATE

MVARIABLE 'LEAVE ( --- a-addr)
\ This variable is used for LEAVE address resolution.

\ \

: LEAVE ( --- )
\ Runtime: leave the matching DO LOOP immediately.
\ All places where a leave address for the loop is needed are in a linked
\ list, starting with 'LEAVE variable, the other links in the cells where
\ the leave addresses will come.
   ?OLD LEAVE

  S" (LEAVE)" EVALUATE
	HERE 'LEAVE @ DUP IF OVER - NEGATE THEN
	W, 'LEAVE ! \   0 TO LASTPTC 

; IMMEDIATE

: RESOLVE-LEAVE
\ Resolve the references to the leave addresses of the loop.
\ EXIT
          'LEAVE @  \ alv
        BEGIN DUP
	WHILE \ F7_ED
    DUP DUP
    W@ DUP      \ alv alv alv@ alv@
    IF -  OVER	\ alv alv@-alv	alv
    ELSE  SWAP  \ alv  0	alv
    THEN  HERE - NEGATE  \ alv  alv' here-alv
  ROT  W!  \ alv'

	REPEAT DROP ;

: DO 
  ?OLD DO
  'LEAVE @
  S" (DO)" EVALUATE
   'LEAVE 0!
  HERE   DO_FLAG1
 ; IMMEDIATE


: ?DO
  ?OLD DO
  S" (?DO)" EVALUATE
  'LEAVE @ HERE 'LEAVE ! 0 W,
   HERE DO_FLAG1

 ; IMMEDIATE

: LOOP  ( x flg --- )
\ End a DO LOOP.
\ Runtime: Add 1 to the count and if it is equal to the limit leave the loop.
  ?OLD LOOP
 DO_FLAG1 <> IF -2007 THROW THEN \ Conditionals not paired
  $4FF W, $24 C, \ inc dword [esp]
  HERE - 6 - $F C, $81 C, L, \ jno near
  $1024648D L, \ lea esp, 16 [esp]
	  RESOLVE-LEAVE 
	 'LEAVE !
; IMMEDIATE


0 VALUE '+LOOP_ASM

: +LOOP ( x flg --- )
\ End a DO LOOP.
\ Runtime: Add 1 to the count and if it is equal to the limit leave the loop.
  ?OLD LOOP
 DO_FLAG1 <> IF -2007 THROW THEN \ Conditionals not paired

  1 C, 4 C, $24 C,  \ add	%eax,(%rsp)
  dropl,
  HERE - 6 - $F C, $81 C, L, \ jno near
  $1024648D L, \ lea esp, 16 [esp]
	  RESOLVE-LEAVE 
	 'LEAVE !
; IMMEDIATE

: I
  'DUP T_COMPILE,
\ OPT_INIT SetOP
\ $4c C, $f089 W, 	\	mov %r14,%rax
 0x8B C, 0x4 C, 0x24 C,		\ mov     (%rsp),%eax
 0x3 C, 0x44 C, 0x24 C, 0x8 C,	\ add     0x08(%rsp),%eax
\  OPT OPT_CLOSE
; IMMEDIATE

: ]L  LIT, ] ;

: TO
  ?OLD TO
  '
 STATE @
 IF  DUP THERE? 0=  IF -9 THROW  THEN
   T>BODY TLIT, S" !" EVALUATE 
\ TLIT,   S" DEFER!" EVALUATE 
 BREAK
 DUP THERE?
 IF
	  T>BODY
	  L!
 BREAK
  
	  >BODY
	  !

 ; IMMEDIATE


: DUP>R
 	?OLD DUP>R
  OPT_INIT
 SetOP $50 C, OPT \ Push    %rax
 OPT_CLOSE
; IMMEDIATE


: >R 
 	?OLD >R
\ OPT_INIT SetOP
 $50 C,  \ Push    %rax
\  OPT OPT_CLOSE
 'DROP T_COMPILE,
; IMMEDIATE

: R>
 	?OLD R>
 'DUP T_COMPILE,
\ OPT_INIT SetOP
  $58 C, \ POP    %rax
\ OPT OPT_CLOSE
; IMMEDIATE

: R@
 	?OLD R>
 'DUP T_COMPILE,
 0x8B C, 0x4 C, 0x24 C, \ mov	(%rsp),%eax
; IMMEDIATE

: RDROP
 	?OLD RDROP
\ OPT_INIT SetOP
 $24648D48 L, $08 C, \  	lea    0x8(%rsp),%rsp
\ OPT OPT_CLOSE
; IMMEDIATE

: 2RDROP
 	?OLD RDROP
\ OPT_INIT SetOP
 $24648D48 L, $10 C, \  	lea    0x10(%rsp),%rsp
\ OPT OPT_CLOSE
; IMMEDIATE

: R>DROP 	?OLD R>DROP	[COMPILE] RDROP ; IMMEDIATE



[IFDEF] TEXEC_BUF
: EXEC_BUF_SET
	>IN M@ >R
	PARSE-NAME
 SFIND

	IF
			TEXEC_BUF TEXEC_BUF CELL+ TEB_SIZE MOVE
			TEXEC_KEY TEXEC_KEY CELL+ TEB_SIZE MOVE
			TEXEC_BUF M!
		HERE	TEXEC_KEY M!
	ELSE	2DROP
	THEN

	R> >IN M!
;
[ELSE]
: EXEC_BUF_SET ;
[THEN]

: T:
    HERE THERE? 0= IF  :  BREAK
\  HERE 1 AND IF $FF C, THEN
\  HERE 2 AND IF $FFFF W, THEN
   :#THS
  EXEC_BUF_SET
  :
 SHERE-TO-TAB  \ for listing
;

: ycode >IN M@ xcode >IN M!

   :#THS
  EXEC_BUF_SET
   HEADER
\ SHERE-TO-TAB

 ;

: .qwerty ." qwerty" cr ; immediate

: :_tst
 ." :_tst" cr
    HERE THERE? 0= IF  :  BREAK
 ." :22=:" cr
   :#THS
 ." :29=:" cr
  : 
\ SHERE-TO-TAB
 HERE TO :-SET
 ." :33= ok" cr
;

: :
    HERE THERE? 0= IF  :  BREAK
   :#THS
  : 
 SHERE-TO-TAB
 HERE TO :-SET
;

: IMMEDIATE  IMMEDIATE  1 TO TLASTFLG ;

: L:
    HERE THERE? 0= IF  :  BREAK
  : 
  SHERE-TO-TAB
 HERE TO :-SET
;

: THEAD:  :#THS   HEADER ;

: DECIMAL
 STATE @ 0= IF DECIMAL BREAK
 S" $A BASE !" EVALUATE    ; IMMEDIATE

: HEX
 STATE @ 0= IF HEX BREAK
 S" $10 BASE !" EVALUATE    ; IMMEDIATE


: \ [COMPILE] \ ; IMMEDIATE
: ( [COMPILE] ( ; IMMEDIATE
: .( [COMPILE] .( ; IMMEDIATE

0 VALUE TVIEW_LINK

 VARIABLE TLAST ( --- addr)

: TLINK, ( -> ) 
\ cr ." tl=" HERE TC_IMG - h. 
  TLAST   @ \ DUP H.
 L,
  HERE TLAST !

 ;

: TIMMED  1 TLAST M@ 8 -  W! ;

: VIEW_{
  HERE TVIEW_LINK L, TO TVIEW_LINK 0 L,

;

: }VIEW_PATH
  HERE TVIEW_LINK L, TO TVIEW_LINK -1 L,
   PARSE-NAME S",
;

: #THEADER ( FLine cfa "<spaces>name" -- )
	T-ALIGN
	 L,	\ cfa
	0 W,	\ flags
	  W,	\ FLine
	TLINK,
	PARSE-NAME S",
 	TLAST @ MH. TLAST @ T> COUNT TYPE  CR
;

: THEADER: >IN M@ ' SWAP >IN M! #THEADER ;

: TCONSTANT:
 SHERE-TO-TAB  \ for listing 
 HERE xdup, ax ROT imm) mov, ret, 
 SHERE-TO-TAB  \ for listing
 #THEADER ;

: DOES>  S" (DOES>) R> reladdr" EVALUATE
; IMMEDIATE

: VALUE 
   DP M@ THERE? 0= IF  VALUE   BREAK
\ F7_ED
 :#THS
	HEADER
 SHERE-TO-TAB  \ for listing 
 'DOVALUE T_COMPILE,
 SHERE-TO-TAB  \ for listing 
 L,
;  

0 VALUE 'CRASH
	
: ->DEFER
 :#THS
  EXEC_BUF_SET
	HEADER 
 'DOVECT DO_COMPILE, I,
;  

: DEFER ?OLD   VECT  'CRASH ->DEFER ;

: FIELD
 :#THS
	HEADER 
 'DOFIELD  DO_COMPILE,  OVER L, + 
;  

: 4FIELD 3 + 3 ANDC 4 FIELD ;
: 8FIELD 7 + 7 ANDC 8 FIELD ;
: *FIELD 8FIELD ;
: @FIELD $F + $F ANDC 8 FIELD ;

: MO_TST_VAL-ON  $FFC7FF TO MO_TST_VAL ; IMMEDIATE
: MO_TST_VAL-OFF $0 TO MO_TST_VAL ; IMMEDIATE

: THERE HERE ;
: HERE HERE DUP TO :-SET ;

: VARIABLE    ALIGN CREATE 4 ALLOT ;
: 2VARIABLE   ALIGN CREATE 8 ALLOT ;

EXPORT

1 [IF]

' <PRE> >BODY M@  ' NOOP  TO <PRE> \ 

[DEFINED] DBG_COUNT [IF] DBG_COUNT M@  DBG_COUNT 0! [THEN]

[DEFINED] DBG_COUNT   [IF]  DBG_COUNT ! [THEN]

TO <PRE>

: T-STOP
  PREVIOUS DEFINITIONS
  HERE THERE?    IF ><DP THEN
;

: T-GO
[DEFINED] DBG_STOP [IF]  DBG_STOP [THEN]
  ALSO TC DEFINITIONS
  HERE THERE? 0= IF ><DP THEN
;

\ : THERE?A  IMAGE-BEGIN   U< ;
: THERE?B  'FSTART - $880000  U< ;

: TTH  ['] THERE?B TO THERE? ;

: SEG: ( len seg -- )
  HERE $14 + OVER >SEG_DT
  HERE TCONSTANT , DUP , IALLOT
  0 L,
 ; 

: SEG_SET
 M@ DP M!
;

:  ?COMP_ STATE M@ =
         IF  COMPILE,
         ELSE EXECUTE
         THEN ;

-1 VALUE N.FLOAD?

: TC-INTERPRET ( -> )
\ ?SOURCETYPE IF  ." SOURCE=" SOURCE H. H. CR  KEY DROP THEN
 ?SOURCETYPE IF  ." S=" SOURCE TYPE  CR ( KEY DROP) THEN
\  STATE M@ 0= IF  MAIN_S THEN
  BEGIN
    PARSE-NAME DUP
  WHILE
    SFIND ?DUP
    IF [']  ?COMP_  CATCH 
        THROW
    ELSE 
[IFDEF] ?_.
	?_.  N.FLOAD? AND
        IF  F-SIZE @ >R FSINGLE ['] MFFFFF CATCH R> F-SIZE ! THROW
		STATE M@ IF LIT, THEN
        ELSE ?SLITERAL
        THEN
[ELSE] ?SLITERAL
[THEN]
\         S" NOTFOUND" SFIND 
	\         IF EXECUTE
\         ELSE 2DROP
\         ?SLITERAL
\         THEN
    THEN
    ?STACK
  REPEAT 2DROP 
\  STATE M@ 0= IF  MAIN_S THEN
;

 ' TC-INTERPRET  TO INTERPRET

[THEN]

0 VALUE EFI_FID

: EFI_CREATE ( adr len <neme> -- )
  R/W CREATE-FILE THROW TO EFI_FID
  pe PESZ  EFI_FID  WRITE-FILE THROW
 EFI_FID  WRITE-FILE THROW

\  R> CLOSE-FILE THROW 
;

: EFI_CAT
 HERE >R BINFILE, $20 C,
 R@ T> HERE R@ - EFI_FID  WRITE-FILE THROW
 R> DP M!
;

: EFI_CLOSE EFI_FID CLOSE-FILE THROW ;

.( sub99=)
 ' sub, 44 dump

;MODULE
: [T] ALSO TC ; IMMEDIATE

