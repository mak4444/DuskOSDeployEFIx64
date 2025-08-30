AUTOEXEC? \? \EOF
0 TO AUTOEXEC?

: INTERPRET_. ( -> ) \ 
 CR CURSTR @ . ." s=" SOURCE TYPE INTERPRET_ ;

\- \EOF : \EOF  ( -- )  BEGIN REFILL 0= UNTIL  POSTPONE \ ;

: DUCK>  0 PARSE DUCK ; IMMEDIATE

\- REQUIRED : REQUIRED ( waddr wu laddr lu -- )
\- REQUIRED  2SWAP  SFIND  IF DROP 2DROP EXIT  ELSE 2DROP  INCLUDED THEN ;
\- REQUIRE : REQUIRE ( "word" "libpath" -- ) PARSE-NAME PARSE-NAME  REQUIRED ;
\- LAST-NON 0 VALUE LAST-NON
\- :NONAME : :NONAME ( C: -- colon-sys ) ( S: -- xt ) \ 94 CORE EXT
\- :NONAME  HERE DUP TO LAST-NON [COMPILE] ] ;
\- RECURSE : RECURSE \ Compile a call to the current (not yet finished) definition.
\- RECURSE	LAST @ NAME> LAST-NON UMAX COMPILE, ; IMMEDIATE
\- TRUE -1 CONSTANT TRUE
\- FALSE 0 CONSTANT FALSE
\- BL	$20  CONSTANT BL

\- <<	: << LSHIFT ;
\- >>	: >> RSHIFT ;
\- A>>	: A>> ARSHIFT ;

: KEY?QUIT CR KEY $20 OR 'q' = IF ABORT THEN ;

 REQUIRE [IF] ForthLib/tools/CompIF3.4th

 REQUIRE [IFNDEF]  ForthLib/tools/ifdef.4th
 REQUIRE CASE-INS ForthLib/lib/caseins.4th 

 REQUIRE KEYEX ForthLib/lib/keyex.4th 
' KEYEX TO KEY
' KEY?EX
\+ KEY? TO KEY?
\- KEY? VALUE KEY?

1
[IF]

ROWS COLS * CONSTANT MON_SIZE
 
0  VALUE GETX
ROWS 2- VALUE GETY

: GETXY  GETX GETY ;

: SETXY
  2DUP SETXY0
 TO GETY TO GETX ;

: XY_EMIT_SET ( c -- )
  DUP	$D = IF  DROP 0		TO GETX BREAK
	$A = IF GETY 1+ ROWS 1- UMIN TO GETY BREAK
  GETY COLS * GETX + 1+
  OVER 8  = IF 2- 0MAX THEN
  MON_SIZE 1- UMIN 
  COLS /MOD TO GETY TO GETX ;

: S_EMIT DUP UZEMIT \  [ ' EMIT DEFER@ COMPILE, ]
  XY_EMIT_SET ;

\ ' S_EMIT TO EMIT 

[THEN]

FLOAD ForthLib/include/const.4th 
REQUIRE $CHDIR ForthLib/tools/dir.4th
REQUIRE CO ForthLib/tools/acc.4th CO
REQUIRE NC ForthLib/tools/NNC.4th
REQUIRE VIEWS_SEARCH ForthLib/tools/defview.4th 

: >EFIFILENAME_PATH ( adr1 len -- adr )
 CUR_DIR COUNT FILENAMEBUF $!
 '/' FILENAMEBUF $C+!
 FILENAMEBUF $+!
 FILENAMEBUF ; 

' >EFIFILENAME_PATH TO >EFIFILENAME

' S_EMIT TO EMIT
' TYPE_M TO TYPE
 
\ REQUIRE EFI_ERROR_DO ForthLib/ext/error.4th 
REQUIRE VIEW ForthLib/tools/view.4th 
REQUIRE CODE ForthLib/asm/disgasm.4th \  gasm64.4th
REQUIRE WORDS ForthLib/tools/words.4th 

' INTERPRET_ TO INTERPRET


:NONAME  CR
." WORDS - List the definition names" CR
." EDIT ( <filename> ) - text editor" CR
." REE  - continue of editing" CR
." E> ( <name> ) - Hyperlink (in EDIT f11 hyperlink, f12 return)" CR
." SEE ( <name> ) - disasm" CR
." DISA ( addr -- ) - disasm" CR
." NC - file manager"  CR
." CD .. - dir up"  CR
." DUCK> ( <duck source code> ) -- DUCK insert" CR
." BYE - Return control to the host operating system" CR
." DDIS ( a -- ) - duck dis"
; ->DEFER HELP

HELP


 LASTSTP: DUCK> word ForthLib lookup# listdir
 LASTSTP: : RKS BEGIN KEYEX DUP H. BL = UNTIL ; RKS
 LASTSTP: CD DRV/EFI 
 LASTSTP: ' D+ DISA
 LASTSTP: DUCK> needs asm/x86d.fs 
 LASTSTP: DUCK> ll asm
 LASTSTP: H. 6 - W@ H.
 LASTSTP: S" NC" VIEWS_SEARCH
 CR
