needs lib/type
unit lib/bm

16 const MOUSTACHESZ
create RESETVALUE map< , 0 0 0 DWord
create moustache MOUSTACHESZ allot

: flags moustache @ ;
: _ does> moustache + ; map< _ 4 off 8 lit 12 type
: base flags 7 and ;
: base! moustache @ 7 invand or moustache ! ;
: baseW? base not ;
: baseA! 2 base! ;
: ?moustachelit flags $40 and if lit @ 1 else 0 then ;
: _ does> flags and bool ; map< _ $80 store $100 ref $200 keep
variable done \ when 1, we're done parsing the moustache
variable op \ pointer to currently active compiler word.
op @alias op,
variable invop \ the "inverted" version of "op".
invop @alias invop,
: err abort"moustache error" ;

: ?trimMoustache ( str -- str )
  dup c@+ + 1- c@ '}' = if [ -1 W) 8b) +n, ] 1 done ! then ;
: parseval ( str -- n )
  scnt >r ?trimMoustache c@+ interpret[]
  r> scnt 1- <> ?abort"stack imbalance" ;
: val< wordorquote parseval ;
: _m) off +! $03 base! ;
: absolute! 3 base! ;
: flagsor! ( n -- ) flags or moustache ! ;
: recall ( -- )
  word ?trimMoustache sysdict findentry ?wnf
  bi scryentry# | entrytag case
    n"VALU" = of _m) endof
    n"LVAR" = of 4 base! off ! endof
    n"FILD" = of @+ @+ type ! @ off ! @ if absolute! then endof
    n"MREF" = of $100 flagsor! @+ off ! @ if absolute! then endof
    abort"wrong recall target" endcase ;

: mreset RESETVALUE moustache MOUSTACHESZ 4/ move ;
: m< ( -- )
  mreset 0 done !
  begin in< case
      SPC = of endof \ we ignore spurious spaces
      '}' = of 1 done ! endof
      ''' = of val< _m) endof
      '#' = of val< lit ! $40 flagsor! endof
      '+' = of val< off +! endof
      '-' = of val< neg off +! endof
      '>' = of recall endof
      'c' = of Byte type ! endof
      'w' = of Word type ! endof
      "RA'FP" c@+ cidx of 1+ base! endof
      "#!&k" c@+ cidx of 6 + 1 swap lshift flagsor! endof
      err endcase done @ until ;

: W@A A) &) !, ; immediate

\ Compile-time tools
: mem 0 m) ;
: F RSP) [rcnt] @ neg +) ;
create _ ' W) , ' RSP) , ' A) , ' mem , ' F , ' PSP) , ' S) , ' err ,
: }base) base 4* _ + @ execute ;
create _ ' noop , ' 8b) , ' 16b) , ' err ,
: widthexec ( tbl -- )
  type @ typesz dup 4 > if err then ( width )
  3 and 4* + @ execute ;
: }width) _ widthexec ;
: }) }base) off @ +) ref if &) else }width) then ;

\ If we have a non-W base, we need to make some wiggle room for the result
\ (except of the ! action).
: ?dupW, baseW? not if dup, then ;
\ ... and the opposite for drop
: ?dropW, baseW? if drop, then ;

\ Interpret-time tools
: mem 0 ;
create _ ' noop , ' err , ' err , ' mem ,
: }addr ( -- a ) base 4* _ + @ execute off @ + ;
create _ ' @ , ' c@ , ' w@ , ' err ,
: ?moustache@ ref not if _ widthexec then ;
create _ ' ! , ' c! , ' w! , ' err ,
: moustache! keep if over swap then _ widthexec ;
: bank) hbank! slot) ;
:> m< }) litn off @ litn compile bank) ; :> m< }) ; compiling ){

\ Access actions
\ Don't uselessly compile a noop "W) &) @,".
: _?@, ( op -- ) W) &) over = if drop else @, then ;
: do@, }) ?dupW, _?@, ;
:> m< do@, ; :> m< }addr ?moustache@ ; compiling @{
: le@{ m< }) ?dupW, le@, ; immediate
: be@{ m< }) ?dupW, be@, ; immediate

: @A{ m< }) A>) @, ?dropW, ; immediate

:~ ( -- )
  baseW? if
    ?moustachelit if i) S>) @, else
      PSP) S>) keep if @, else @+, then then
    }) S>) op, drop,
  else
    ?moustachelit if
      i) S>) @, }) S>) op, else
      }) op, keep not if drop, then then then ;
: do!, ['] !, op ! ~ ;
:> m< do!, ; :> m< }addr moustache! ; compiling !{
: le!{ m< ['] le!, op ! ~ ; immediate
: be!{ m< ['] be!, op ! ~ ; immediate


create _ ' @! , ' c@! , ' w@! , ' err ,
:>
  m< ?moustachelit if
      i) S>) @, }) S>) @!,
      ?dupW, S) &) @,
    else
      baseW? if
        PSP) S>) keep if @, else @+, then
        }) S>) @!, S) &) @,
        else keep if dup, then }) @!, then then ;
:> m< }addr _ widthexec ;
compiling @!{

\ Arithmetic actions
: dolit ( n -- )
  store if
    i) S>) @, }) dir) S>) op, ?dropW,
  else
    ref not baseW? not or if do@, then
    i) op, then ;

: dostore ( -- )
  ref if err then
  baseW? if
    S) &) !, 6 ( S ) base! PSP) @, }) dir) op,
    keep if drop, else 2drop, then
    else }) dir) op, keep not if drop, then then ;

\ sometimes, there's just no invop available. Go slowly around that.
: slowinvop, S) &) !, @, S) &) op, ;

:~ invop ! op ! m<
   ?moustachelit if dolit else
     store if dostore else
       }) baseW? if
         _?@, PSP) op, keep not if nip, then
         else keep if dup, then invop, then
     then then ;

: +{ ['] +, dup ~ ; immediate
: -{ ['] -, ['] swap-, ~ ; immediate
: swap-{ ['] swap-, ['] -, ~ ; immediate
: *{ ['] *, dup ~ ; immediate
: /{ ['] /mod, ['] slowinvop, ~ ; immediate
: and{ ['] &, dup ~ ; immediate
: or{ ['] |, dup ~ ; immediate
: xor{ ['] ^, dup ~ ; immediate
: lshift{ ['] <<, ['] slowinvop, ~ ; immediate
: rshift{ ['] >>, ['] slowinvop, ~ ; immediate
: condop does> ( op cond ) bool, ;
=)  condop op=  <>) condop op<>
<)  condop op<  >)  condop op>
<=) condop op<=  >=) condop op>=
: ={ ['] op= dup ~ ; immediate
: <>{ ['] op<> dup ~ ; immediate
: <{ ['] op< ['] op> ~ ; immediate
: >{ ['] op> ['] op< ~ ; immediate
: >={ ['] op>= ['] op<= ~ ; immediate
: <={ ['] op<= ['] op>= ~ ; immediate

: execute{ m< }) baseW? if S>) @, ?dropW, S) &) then brr, ; immediate
