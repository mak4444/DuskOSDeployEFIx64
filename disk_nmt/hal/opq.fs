needs lib/arch lib/fmt
\ don't use loadpath to avoid endunit
' interpret familyname "hal/%s/opq.fs" sprintf openpath exec<

: (&? HALDIRECT and bool ;
: (dir? HALINV and bool ;
: (bank (slot hbank@ ;
: bank) hbank! slot) ;

create src map< , <) >) <=) >=)
create dst map< , s<) s>) s<=) s>=)
: signedcond dup src 4 idx if nip 4* dst + @ then ;

create src map< , <) >) <=) >=) s<) s>) s<=) s>=)
create dst map< , >) <) >=) <=) s>) s<) s>=) s<=)
: swappedcond dup src 8 idx if nip 4* dst + @ then ;

: ?err ?abort"invalid HAL op" ;
create regs map< , REGW REGA REGS REGPSP REGRSP
create letters ,"WASPR"
: .reg regs 5 idx not ?err letters + c@ emit ;
: .hal ( op -- )
  dup .x spc>
  dup (dst .reg
  dup (dir? if .">" else ."<" then
  dup &) (i? if swap dup &) = if ."imm " else ."mem " then .x else
    dup (&? if ."&" then
    dup (src .reg
    dup (sz case 1 = of ."c" endof 2 = of ."w" endof drop endcase
    (slot hbank@ ?dup if ."+" .x then
  then
  nl> ;
