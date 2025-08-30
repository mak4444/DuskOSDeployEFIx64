unit lib/str

create NULLSTR 0 c,

: []>str ( a u -- str )
  dup dup 1+ strallot r! ( a u u dst )
  c!+ swap cmove r> ;
: str>pool c@+ []>str ;
: s[]= ( str a u -- f )
  rot dup c@ rot = if ( a str ) c@+ c[]= else 2drop 0 then ;

: cmove+ ( src dst u -- dst+ ) cmove [ dup, A) &) @, ] ;
: cmove" ( dst -- a u ) [rcompile] " c@+ >r over r@ cmove r> ;
: strcat ( s1 s2 -- str )
  swap c@+ newstr swap cmove+ ( s2 a )
  >r c@+ r> swap cmove+ endstr ;
: zstrlen ( zstr -- len )
  0 swap STR_MAXSZ cidx not ?abort"string too long" ;
: zmove ( zsrc dst -- dst+ ) over zstrlen 1+ cmove+ ;
: str>zstr ( str -- zstr )
  c@+ dup 1+ strallot ( a u dst )
  r! swap cmove+ 0 swap c! r> ;
: z[] dup zstrlen ;

: do[] ( a u -- ) PSP) +, swap, [compile] do ; immediate
: [str]? ( str a u -- idx ) rot >r ( a u ) \ V1=str
  V1 c@ - dup 0>= if ( a u-adj ) 1+ 0 do ( a )
      dup i + V1 c@+ c[]= if i break then loop
      broke? not if -1 then nip
    else 2drop -1 then ( idx ) rdrop ;

: s) ( str -- a ) c@+ + ;
: sfind ( str list -- idx? f )
  0 >r begin ( s a )
    2dup s= not while
    r> 1+ >r s) dup c@ while repeat
    2drop rdrop 0 else 2drop r> 1 then ;

: slistiter ( idx list -- str ) swap 0 do s) loop ;
: slistlen ( list -- len ) 0 begin swap s) dup c@ while swap 1+ repeat drop ;

: stringlist create begin wordorquote s, eol? until 0 c, ;
: strings< 0 begin wordorquote swap 1+ eol? until ;

: startswith? ( substr str -- f ) c@+ [str]? not ;
: endswith? ( substr str -- f )
  c@+ tuck + ( substr strlen strend )
  rot> over c@ < if 2drop 0 else ( end substr )
    c@+ rot over - ( a1 u a2 ) swap c[]= then ;

: ws? ( c -- f ) SPC <= ;
: upcase ( c -- c ) dup 'a' - 26 < if $df and then ;
: lowcase ( c -- c ) dup 'A' - 26 < if $20 or then ;
