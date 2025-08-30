
 CREATE CUR_DIR 0 C, '0' C, 0 , 100 ALLOT \ CUR_DIR 100 ERASE

: PWD CUR_DIR COUNT TYPE ;

: $DIR ( addr len -- )

\ DUP IF FILENAMEBUF 0!
\ FILENAMEBUF $+! FILENAMEBUF DUCK> ] lookup# [
\ ELSE NIP DUCK> ] bootfs [
\ THEN

  DUP CUR_DIR C@ +
 IF CUR_DIR COUNT FILENAMEBUF $!
    FILENAMEBUF $+! FILENAMEBUF DUCK> ] lookup# [
 ELSE NIP DUCK> ] bootfs [
 THEN
DUCK> ] r! children [
 0 do ( ... id ) \ V1=fs
DUCK> ] V1 info [ ( dir? sz name )
 COUNT TYPE 9 EMIT
 swap if ." [DIR]" drop else . THEN  CR
 loop
DUCK> ] rdrop [

;

: DIR PARSE-NAME $DIR ;

: $CHDIR ( adr len -- )
 DUP 0= IF 2DROP CUR_DIR 0! BREAK
\ CUR_DIR COUNT + 1- C@ '/' <> IF '/' CUR_DIR $C+! THEN
 OVER W@  $2E2E ( ..) =
  IF 2DROP
	." ..=" .S CR
	CUR_DIR C@ 0=
	." ..11=" .S CR
 IF BREAK
	BEGIN -1 CUR_DIR +!
	      CUR_DIR COUNT +  C@ '/' =
	UNTIL
\	CUR_DIR W@  $2F01 ( /) = IF CUR_DIR 0! THEN
  BREAK
 OVER C@ '/' = \ root
 IF  CUR_DIR $!
 ELSE '/' CUR_DIR $C+! CUR_DIR $+!                        		
 THEN
 CUR_DIR W@  $2F01 ( /) = IF CUR_DIR 0! THEN

 
;


: CD PARSE-NAME $CHDIR ;


[IFNDEF] $MKDIR

: $MKDIR  ( c-adr len -- )
 2DROP ;

[THEN]

\- MKDIR : MKDIR PARSE-NAME $MKDIR ;
