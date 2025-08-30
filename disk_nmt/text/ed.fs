needs lib/bm lib/fmt lib/math lib/psrs lib/str lib/match io/stream fs/core \
      mem/range mem/alloc mem/arena mem/array mem/scratch text/ts text/clip
unitalias mem/array empty arrayempty
unitalias mem/array delete arraydelete
unitalias mem/array insert arrayinsert
unitalias mem/array append arrayappend
unitalias mem/array get' arrayget'
unitalias mem/array cnt arraycnt
unit text/ed

: cpos ( pos -- cpos ) and{&#$ffff} ;
: lpos ( pos -- lpos ) rshift{&#16} ;
: joinpos ( lpos cpos -- pos ) lshift{P!#16} $ffff min or ;

struct Line
  field ptr
  fieldw cnt
  fieldw allocsz
endstruct
16 const GRANULARITY \ when we realloc a line, we round up to this.

: fits? ( n line -- f ) W@A +{>cnt} >={>allocsz A} ;
: #fits fits? not if abort"not enough line space" then ;
: range ( line -- a u ) W@A ptr @{>cnt A} ;
: printline ( line -- ) range rtype nl> ;
: _delchars ( idx n line -- ) >r \ V1=line
  2dup + V1 cnt < if ( idx n )
    swap V1 +{>ptr} 2dup + ( n dst src )
    swap dup V1 range + swap- ( n src dst u )
    cmove ( n ) r> -{>cnt !}
    else ( idx n ) drop r> !{>cnt} then ;
: ?realloc ( arena n line -- ) \ n=bytes to add to line
  2dup fits? if 2drop drop else
    r! +{>cnt} GRANULARITY roundup ( arena newsz ) \ V1=line
    @A{>V1} !{>allocsz Ak} swap activate allot@ ]sysmem ( dst )
    V1 range dipover cmove ( dst )
    r> !{>ptr} then ;
: append ( a u line -- )
  2dup #fits W@A ptr +{>cnt A} ( src u dst )
  over +{>cnt !A} swap cmove ;
: split ( idx line -- a u )
  r! range rot tuck - max0 dip + | ( a u )
  r> -{>cnt !k} ;

\ An empty line doesn't point into the content buffer, but it's not null
\ either (to avoid repetitive null-checking logic). It's just a pointer to
\ NULLSTR with a count of 0 and an alloc of zero.
create EMPTY NULLSTR , 0 ,
: initempty ( a -- ) EMPTY swap Line typesz cmove ;

extends Stream struct EdBuf
  fields buf lines pos top
  reference filename
endstruct

: line lines arrayget' ;
: linecnt lines arraycnt ;
: curline bi pos lpos | lines arrayget' ;

create _findstr STR_MAXSZ allot0
: edfindnext ( ed -- ) >r \ V1=ed
  _findstr V1 curline range V1 pos cpos 1+ ltrim[] [str]? ( idx )
  dup 0< if drop V1 linecnt V1 pos lpos 1+ do ( ) \ search following lines
      _findstr i V1 line range [str]? dup 0>= if ( idx )
        i swap joinpos V1 !{>pos} break then ( -1 ) drop loop ( ) rdrop
    else ( idx ) 1+ r> +{>pos !} then ;
: edfind ( str ed -- ) swap _findstr strmove edfindnext ;
: restofline ( ed -- a u ) dup curline range rot pos cpos ltrim[] ;
: linetopos ( ed -- a u ) bi curline ptr | pos cpos ;
: _curaddr bi pos cpos | curline ptr + ;

:~ ( ed invert? -- )
  >r r! restofline 0 do ( a ) \ V1=invert? V2=ed
    c@+ ws? V1 xor if i V2 +{>pos !} break then loop
  drop 2rdrop ;
: nextword dup _curaddr c@ ws? not if dup 0 ~ then 1 ~ ;
:~ ( ed invert? -- )
  >r r! linetopos tuck + swap 0 do ( a ) \ V1=invert? V2=ed
    1- dup c@ ws? V1 xor if i V2 -{>pos !} break then loop
  broke? not if V2 and{>pos !#$ffff0000} then
  drop 2rdrop ;
: prevword dup _curaddr 1- c@ ws? if dup 1 ~ then 0 ~ ;
: wordundercursor ( ed -- a u )
  begin
    dup pos cpos bool over _curaddr 1- c@ ws? not and while
    dup -{>pos !#1} repeat ( ed )
  restofline 2dup rfind"\0 " if ( a u idx ) nip then ;

: _sel$ ( ed -- ) !{>pos #0} ;

: _lpos! ( lpos ed -- ) dup pos cpos rot swap joinpos swap !{>pos} ;
: _cpos! ( cpos ed -- ) dup pos lpos rot joinpos swap !{>pos} ;
: _cbounds ( ed -- ) dupbi pos cpos | curline cnt min swap _cpos! ;
: _lbounds ( idx ed -- idx ) linecnt 1- min ;
: go ( idx ed -- ) tuck _lbounds over _lpos! _cbounds ;
: godown ( n ed -- ) tuck pos lpos + max0 swap go ;
: _eol? ( ed -- f ) bi pos cpos | curline cnt = ;
: lastline? bi pos lpos | linecnt 1- = ;
: _eof? ( ed -- f ) bi lastline? | _eol? and ;
: _readbuf ( n ed -- a? read-n )
  dup _eof? if 2drop 0 exit then
  dup _eol? if nip 1 over godown 0 swap _cpos! LF c[] exit then
  r! curline cnt r@ pos cpos - ( n1 n2 ) \ V1=ed
  r@ curline ptr r@ pos cpos + ( n1 n2 a )
  rot> min dup r> +{>pos !} ;

: _newline ( idx ed -- )
  2dup 1 rot> lines arrayinsert ( a ) initempty ( idx ed ) go ;
: appendline ( ed -- ) bi pos lpos 1+ | _newline ;
: insertline ( ed -- ) bi pos lpos | _newline ;

: _append ( a u ed -- )
  dup curline >r buf over r@ ?realloc ( a u ) r> append ;
: _append+ ( a u ed -- ) >r tuck r@ _append r> +{>pos !} ;
: _writebuf ( a u ed -- written-n ) r! \ V1=ed
  bi pos cpos | curline split r! ( a u a u )
  syspad1 allot@ r! V2 cmove ( a u ) \ V2=sp-u V3=sp-a
  r! begin ( a u ) \ V4=written-n
    2dup LF rot> cidx while ( a u idx )
    dipover ( a u a sub-u )
    tuck V1 _append+ V1 appendline ( a u sub-u )
    1+ tuck - dip + | ( new-a new-u ) repeat ( a u )
  V1 _append+ r> r> r> ( written-n split-a split-u )
  r> _append ;

: _ensureline ( ed -- )
  dup linecnt if drop else
    1 over lines arrayappend ( ed a )
    initempty ( ed ) _sel$ then ;

: dellines ( n ed -- )
  r! pos lpos tuck r@ lines arraydelete ( lpos )
  r@ _ensureline r> go ;
: empty ( ed -- )
  0 over filename ! 0 over to top
  dup lines arrayempty _ensureline ;
: empty? ( ed -- f ) bi linecnt 1 = | curline cnt not and ;
: delchars ( n ed -- ) bi curline | pos cpos rot> _delchars ;
: replchar ( c ed -- ) bi pos cpos | curline +{>ptr} c! ;
\ Size in characters, including newlines between lopos and hipos
: posdiff ( lopos hipos ed -- len ) >r 0 >r \ V1=ed V2=res
  over lpos over lpos swap do ( lo hi )
    i V1 line cnt 1+ +{>V2 !} loop ( lo hi )
  dip cpos | cpos swap- r> + rdrop ;
: clipto ( pos ed -- )
  r! pos ?swap ( lo hi ) over @A{>V1} @!{>pos A} ( lo hi oldpos )
  rot> V1 posdiff dup clipset ( oldpos n a )
  swap V1 read# ( oldpos )
  r> !{>pos} ;
: rangeafter ( pos ed -- a u )
  dip bi cpos | lpos | line range rot cpos ltrim[] ;
: delto ( pos ed -- ) >r \ V1=ed
  V1 pos ?swap ( lo hi ) over @A{>V1} !{>pos A} ( lo hi )
  over lpos over lpos = if swap- V1 delchars else ( lo hi )
    \ We join the two "leftovers" in curline and then delete the rest.
    swap cpos V1 curline !{>cnt} ( hi )
    dup V1 rangeafter V1 buf over V1 curline ?realloc ( hi a u )
    V1 curline append ( hi )
    lpos V1 pos lpos V1 curline cnt bool + ( linehi linelo )
    tuck - 1+ swap V1 lines arraydelete V1 _ensureline then rdrop ;

: newedbuf ( -- ed )
  newarena Line typesz $200 newarray ( arena lines )
  ['] _readbuf ['] _writebuf newstream
  ['] empty over to close ( arena lines edbuf )
  rot ( arena ) , swap ( lines ) , 0 ( pos ) , 0 ( top ) ,
  STR_MAXSZ allot0 dup empty ;

: goleft ( n ed -- ) dup pos cpos rot - max0 swap _cpos! ;
: goright ( n ed -- ) dup pos cpos rot + over _cpos! _cbounds ;
: goup ( n ed -- ) swap neg swap godown ;

: printlines ( n ed -- ) >r \ V1=ed
  V1 pos lpos tuck + swap do i V1 line printline loop rdrop ;

: cprint ( ed -- )
  dup curline printline pos cpos nspcs '^' emit nl> ;

\ Buffer
variable edbufs \ LL of 4b pointer to edbuf
variable curbuf \ pointer to LL of active buf
: addedbuf newedbuf edbufs lladd , edbufs llend curbuf ! ;
addedbuf
: edbuf curbuf @ 4+ @ ;
: nextedbuf curbuf @ @ ?dup not if edbufs @ then curbuf ! ;
: .edbuf ( ed -- )
  dup filename dup c@ if stype else drop ."(no file)" then ( ed )
  spc> dup linecnt . spc>
  edbuf = if '*' emit then nl> ;
: .edbufs edbufs @ begin ?dup while dup 4+ @ .edbuf @ repeat ;
: findedbuf ( strpath -- f )
  edbufs @ begin ( s ll )
    ?dup while
    2dup 4+ @ filename s= not while @ repeat
    ( s ll ) curbuf ! 1 else ( s ) 0 then nip ;
: findemptybuf ( -- f )
  edbufs @ begin ( ll )
    dup while dup 4+ @ empty? not while @ repeat
    ( ll ) curbuf ! 1 else ( 0 ) then ;
: ?addedbuf ( -- ) findemptybuf not if addedbuf then ;

\ Convenience layer

20 value pagesz

: s ( -- ) edbuf cprint edbuf linecnt edbuf pos lpos .f"%d / %d" ;

: g ( n -- ) edbuf go ;
: c- ( n -- ) edbuf goleft ;
: bol ( -- ) $10000 c- ;
: c+ ( n -- ) edbuf goright ;
: eol ( -- ) $10000 c+ ;
: l+ ( n -- ) edbuf godown ;
: l- ( n -- ) edbuf goup ;
: p ( -- ) pagesz edbuf printlines ;
: dc ( n -- ) edbuf delchars ;
: dl ( n -- ) edbuf dellines ;
: ?readline< peekback LF = if NULLSTR 0 1 else readline<# then ;
: I ?readline< edbuf write# ;
: f ?readline< []>str edbuf edfind ;
: n edbuf edfindnext ;
: o edbuf appendline I ;
: O edbuf insertline I ;
: sl ( -- )
  edbuf pos cpos edbuf curline split ( a u )
  edbuf appendline edbuf write# bol ;
: jl ( -- )
  edbuf pos lpos 1+ edbuf linecnt over = if drop exit then ( lpos )
  dup edbuf line range ( lpos a u )
  rot 1 swap edbuf lines arraydelete ( a u )
  eol edbuf pos >r edbuf write# r> edbuf to pos ;
: edload ( strpath -- )
  dup openpath ( strpath file )
  edbuf empty
  swap edbuf filename strmove ( file )
  edbuf swap spit ( )
  edbuf _sel$ ;
: edload<< word edload ;
: ?edload ( strpath -- ) dup findedbuf if drop else ?addedbuf edload then ;
: ?edload<< word ?edload ;
: edsaveto ( file -- )
  edbuf @!{>pos #0} >r
  dup edbuf spit ( file )
  dup truncate close
  r> edbuf !{>pos} ;
: edsave ( -- )
  edbuf filename dup c@ not ?abort"no file associated to edbuf"
  ."Saving edbuf to " dup stype ( fn )
  openpath ( file ) edsaveto ;
