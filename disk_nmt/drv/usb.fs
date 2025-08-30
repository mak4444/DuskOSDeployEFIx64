\ Parts of this code is derived from Plan 9
\ Source: http://www.9legacy.org/ 4th release from 2015-01-10
\ Filenames: sys/src/cmd/usb/usbd.c sys/src/cmd/usb/usbd/dev.c
\ License: /licenses/plan9legacy
needs lib/bm hal/muldiv lib/psrs lib/fmt mem/scratch text/ts drv/timer \
      drv/usb/const drv/usb/struct drv/usb/parse
unit drv/usb

: epread ( u a ep -- n ) dup ephci execute{>read()} ;
: epwrite ( u a ep -- n ) dup ephci execute{>write()} ;
: epopen ( ep -- ) dup ephci execute{>epopen()} ;

0 value usbidgen
: newusbid ( -- n )
  +{>usbidgen !#1} usbidgen dup $7f >= if abort"too many USB addresses" then ;

: epalloc ( hp -- ep )
  here# EPSZ allot0 W@A swap !{>ephci A} ( ep )
  !{>maxpkt A#8} ;

\ Create endpoint 0 for a new device
: newep0 ( isroot ishub hp -- ep )
  r! highspeed if Highspeed else Fullspeed then \ V1=hp
  newusbid here# DEVSZ allot0 W@A >r \ V2=dev
  !{>devnb A} !{>speed A} !{>ishub A} !{>isroot A} !{>devstate A#Dconfig} ( )
  r> r> epalloc ( dev ep )
  W@A !{>ep0 A} !{>epdev A} ( )
  !{>ttype A#Tctl} @{A&} ;

: epishub? ( ep -- f ) bi dup ep0 = | epdev ishub and ;
: newdev ( port speed ep -- ep )
  dup epishub? not if abort"not a hub" then
  bi epdev devnb | ephci 0 0 rot newep0 ( port speed parentnb newep )
  W@A >r over Lowspeed <> if !{>maxpkt A#64} then \ assume full speed
  @A{>epdev A} !{>hubnb A} !{>speed A} !{>portnb A} ( ) \ V1=newep
  r> dup epopen ;

: newdevep ( tt i ep0 -- ep )
  r! ephci epalloc ( tt i ep ) \ V1=ep0
  W@A rot> !{>epnb A} !{>ttype A} ( ep )
  r@ epdev !{>epdev A}
  r@ epinfo !{>epinfo A}
  r> !{>ep0 A} dup epopen ;

$1000 newscratchpad bindrun1 _pad1
create reqbuf 8 allot
: usbreq ( u a index value req type -- u a )
  reqbuf c!+ c! ( u a index value )
  reqbuf 2 + wle!
  reqbuf 4 + wle!
  over reqbuf 6 + wle! ( u a )
  ?dup if
    over dup 8 + _pad1 allot@ ( u a u dst )
    r! swap cmove ( u ) r>
    else drop 8 reqbuf then ( u a ) ;

4 const tries
50 const delay
: usbcmd ( u a index value req type ep -- n )
  >r dup Rd2h and if 0 @!{P+16} else 0 then >r \ V1=ep V2=read-a
  @{P+20} >r \ V3=count
  usbreq tries 0 do ( u a )
    2dup dipdup V1 epwrite ( u a expected n )
    tuck <> ( u a n f ) if ."cmdreq: short write " else
      V2 if drop V3 V2 V1 epread then ( n )
      ?dup if break then then
    delay waitms loop ( u a n )
  broke? not if abort"usbcmd error" then
  nip nip 2rdrop rdrop ;

1024 const Maxdevconf
create buf Maxdevconf allot
:~ ( payloadsz n ep -- res )
  >r >r buf 0 Dconf 8 lshift r> or ( u a index value )
  Rgetdesc Rd2h Rstd Rdev or or r> usbcmd ( res ) ;
: loaddevconf ( nconf ep -- nr )
  2dup REQSZ rot> ~ ( n ep res )
  Maxdevconf > ?abort"loaddevconf error" ( n ep )
  tuck buf wTotalLength rot> ~ ( ep res )
  dup 0< if nip exit then ( ep res )
  buf rot epinfo parseconf ;

: mkstr ( n a -- str )
  swap 2/ dup 1 < if 2drop "none" exit then ( a n )
  1- +{P!#2} \ skip LANGID
  here >r dup c, 0 do ( a ) c@+ c, 1+ loop ( a )
  drop r> ;

:~ ( payloadsz sid ep -- res )
  >r >r buf 0 Dstr 8 lshift r> or ( u a index value )
  Rgetdesc Rd2h Rstd Rdev or or r> usbcmd ( res ) ;
: loaddevstr ( sid ep -- str )
  over not if 2drop "none" exit then
  2dup REQSZ rot> ~ ( sid ep res )
  128 > ?abort"loaddevstr error" ( sid ep )
  buf bLength rot> ~ ( res )
  buf mkstr ;

: loaddevdesc ( ep -- )
  >r buf Ddevlen 0 cfill ( ) \ V1=ep
  Ddevlen buf 0 Ddev 8 lshift ( u a index value )
  Rgetdesc Rd2h Rstd Rdev or or r@ usbcmd ( res )
  dup 0< ?abort"loaddevdesc error"
  \ Several hubs are returning descriptors of 17 bytes, not 18.
  \ We accept them and leave number of configurations as zero.
  \ (a get configuration descriptor also fails for them!)
  dup Ddevlen 1- < ?abort"short device descriptor\n"
  dup Ddevlen < if ."warning: device with short desc\n" then ( res )
  \ TODO: reuse memory
  here# r! V1 !{>epinfo} IDEVSZ allot0 ( res ) \ V2=idev
  0 V2 mkep ( res iep0 )
  W@A !{>dir #Eboth} !{>ieptype A#Econtrol} !{>iepmaxpkt A#8} ( res )
  buf V1 parsedev ( res )
  0< ?abort"parsedev  error" ( )
  V2 vsid V1 loaddevstr dup V2 !{>vendor} ( str )
  "none" s= not if
    V2 psid V1 loaddevstr V2 !{>product}
    V2 ssid V1 loaddevstr V2 !{>serial} then ( )
  2rdrop ;

: configdev ( ep -- )
  dup loaddevdesc ( ep )
  dup epinfo nconf 0 do ( ep )
    i over loaddevconf 0< ?abort"configdev failed" loop ( ep )
  drop ;

: hubfeature ( on f port hub -- res )
  >r >r >r if Rsetfeature else Rclearfeature then ( cmd )
  0 0 rot r> r> ( 0 0 cmd f port )
  rot> swap ( 0 0 port f cmd )
  Rh2d Rclass Rother or or r> hubep usbcmd ;

: getmaxpkt ( isslow ep -- n-or--1 )
  >r if 8 else 64 then buf !{>bMaxPacketSize0 k} ( u )
  buf 0 Ddev 8 lshift Rgetdesc ( u a index value req )
  Rd2h Rstd Rdev or or r> usbcmd ( res )
  dup 0>= if drop buf bMaxPacketSize0 then ;

alias abort portdetach ( p hub -- )

\ If during enumeration we get an I/O error the hub is gone or
\ in pretty bad shape. Because of retries of failed usb commands
\ (and the sleeps they include) it can take a while to detach all
\ ports for the hub. This detaches all ports and makes the hub void.
\ The parent hub will detect a detach (probably right now) and close it later.
: hubfail ( hub -- )
  dup nport 1 do ( h ) i over portdetach loop ( h )
  !{>failed #1} ;

variable hubs
variable nhubs

: detach ( ep -- )
  dup ep0 over <> over inuse not and ?abort"must configure before using"
  epdev dup isroot ?abort"can't detach a root hub" ( dev )
  !{>devstate #Ddetach} ;

\ TODO: As I've Forth-ified this, I noticed that this was never actually tested
\ to behave correctly, even in its C incarnation.
: closehub ( hub -- )
  dup hubs llfind ?dup not ?abort"hub not found" ( hub idx prev )
  nip over @ swap ! ( hub )
  -1 nhubs +!
  dup hubfail ( hub )
  hubep detach ;

: portstatus ( p hub -- sts )
  >r 4 buf rot 0 Rgetstatus ( u a index value )
  Rd2h Rclass Rother or or r> hubep usbcmd
  0< if -1 else buf wle@ then ;

create chars ,"pezor???wlh?????"
: stsstr ( sts -- str )
  $ffff and ?dup not if "-" exit then ( sts )
  buf 16 0 do ( sts a )
    and{P+4 #1} if i chars + c@ swap c!+ then ( sts a )
    rshift{P !#1} loop ( sts a )
  nip buf tuck - []>str ;

extends Common struct Hub
  fieldb bNbrPorts
  fieldwle wHubCharacteristics
  fieldb bPwrOn2PwrGood
  fieldb bHubContrCurrent
  reference DeviceRemovable \ variable length
endstruct

\ TODO: parse "removable" and "pwrctl"
\ I didn't translate the logic because it *seems* to me that its logic is off
\ by one. I'll just redo from scratch when I need those fields.
: confighub ( hub -- )
  >r 128 buf 0 Dhub 8 lshift Rgetdesc ( u a index value ) \ V1=hub
  Rd2h Rclass Rdev or or V1 hubep usbcmd
  Dhublen < ?abort"Hub short descriptor" ( )
  buf bPwrOn2PwrGood 2* Powerdelay max r> W@A !{>pwrms} \ A=hub
  buf bHubContrCurrent !{>maxcurrent A}
  buf wHubCharacteristics dup 3 and !{>pwrmode A} ( charac )
  dup 4 and bool !{>compound A} ( charac )
  $80 and bool !{>leds A} ( )
  buf bNbrPorts !{>nport kA} ( nport )
  here# !{>hubports A} ( nport )
  1+ PORTSZ * allot0 ;

: sethub ( ep -- )
  dup ep0 not ?abort"allowed only on a setup endpoint"
  epdev !{>ishub #1} ;

: createhub ( ep -- hub ) here# HUBSZ allot0 tuck !{>hubep} ;
: addhub ( hub -- ) hubs @! over ! 1 nhubs +! ;

: newroothub ( ep -- hub )
  dup createhub ( ep hub )
  over ephci nports over !{>nport k} ( ep hub nport )
  rot sethub ( hub nport )
  over here# swap !{>hubports} ( hub nport )
  1+ PORTSZ * allot0 ( hub )
  \ TODO: this was added by me. Without this, there's a timing error at USB
  \ initialization on a RPi1. Is 100ms really necessary? can it be shorter?
  Powerdelay waitms
  dup addhub ;

: newhub ( ep -- hub )
  dup createhub dup confighub ( ep hub )
  swap sethub ( hub )
  dup nport 1+ 1 do ( hub )
    1 Fportpower i @{P+12} hubfeature drop loop
  dup pwrms waitms ( hub )
  dup leds if dup nport 1+ 1 do ( hub )
    1 Fportindicator i @{P+12} hubfeature drop loop then
  dup addhub ;

: startdev ( port -- )
  dup portdev dup epinfo class Clhub = if ( port dev )
    newhub ( port hub ) swap !{>porthub}
    else 2drop then ;

:realias portdetach ( p hub -- )
  hubports [*n+] PORTSZ ( port )
  \ Clear present, so that we detect an attach on reconnects.
  dup and{>sts !#"PSpresent PSenable or inv"}
  dup ={>portstate #Pdisabled} if drop exit then ( port )
  0 over @!{>porthub} ?dup if closehub then ( port )
  0 over @!{>portdevmaskp} ?abort"TODO"
  0 swap @!{>portdev} ?dup if ( ep ) detach then ( ) ;

: unstall ( dir ep ep0 -- res ) abort"TODO: unstall" ;

: setmaxpkt ( val ep -- )
  over 1- 1023 > ?abort"maxpkt not in [1:1024]"
  !{>maxpkt} ;

: portattach ( sts p hub -- ep )
  r! hubports over PORTSZ * + >r ( sts p ) \ V1=hub V2=port
  >r drop ( ) \ V3=pnum
  V1 hubep >r ( ) \ V4=ep
  @A{>V2} !{>portstate A#Pattached}
  Connectdelay waitms
  1 Fportenable V3 V1 hubfeature drop
  Enabledelay waitms
  1 Fportreset V3 V1 hubfeature drop
  Resetdelay waitms
  V3 V1 portstatus ( sts )
  dup 0< ?abort"portattach failed" ( sts )
  dup PSenable and not if
    1 Fportenable V3 V1 hubfeature drop ( sts )
    drop V3 V1 portstatus ( sts )
    dup PSenable and not ?abort"portattach failed" then ( sts )
  case
    PSslow and of Lowspeed endof
    PShigh and of Highspeed endof
    drop Fullspeed endcase ( speed )
  V3 over r> ( ep ) newdev ( speed nep )
  r! not ?abort"newdev error" ( speed ) \ V4=nep
  0 0 0 V4 epdev devnb Rsetaddress ( speed u a index value )
  Rh2d Rstd Rdev or or V4 usbcmd ( speed res )
  0< ?abort"setaddress error" ( speed )
  V4 epdev !{>devstate #Denabled} ( speed )
  Lowspeed = V4 getmaxpkt ( mp )
  dup 0< ?abort"getmaxpkt error" ( mp )
  V4 setmaxpkt ( )
  V4 configdev
  \ We always set conf #1. BUG.
  0 0 0 1 Rsetconf ( u a index value )
  Rh2d Rstd Rdev or or V4 usbcmd ( res )
  0< ?abort"setconf error" ( )
  V2 !{>portstate #Pconfiged}
  r> ( nep ) rdrop r> ( port ) rdrop ( nep port )
  !{>portdev k} ;

0 value _p
0 value _hub
0 value _oldsts
: port@ ( -- port ) _p _hub hubports [*n+] PORTSZ ;
: ?suspend ( sts -- sts )
  dup PSsuspend and not if exit then
  1 Fportenable _p _hub hubfeature drop
  Enabledelay waitms
  drop _p _hub portstatus
  port@ !{>sts k} ;
: ?attach ( sts -- sts )
  dup PSpresent and not if exit then
  _oldsts PSpresent and if exit then
  dup _p _hub portattach if port@ startdev then ;
: ?detach ( sts -- sts )
  dup PSpresent and if exit then
  _oldsts PSpresent and not if exit then
  _p _hub portdetach ;
: enumhub ( p hub -- res )
  dup failed if 2drop 0 exit then ( p hub )
  over !{>_p} !{>_hub k} portstatus ( sts )
  dup 0< ?abort"enumhub portstatus failed"
  dup port@ @!{>sts} !{>_oldsts} ( sts )
  nhubs @ >r ?suspend ?attach ?detach ( sts )
  drop r> ( old-nhubs ) nhubs @ <> neg ;

: usbwork ( -- )
  hubs @ begin ?dup while ( hub )
    dup nport 1+ 1 do
      i over enumhub 0< if break then loop
    \ if hub changed, start again
    broke? if drop hubs @ else hubnext then repeat ;

: ?stype ( str-or-0 -- ) ?dup if stype spc> then ;
: .iep ( iep -- )
  bi iepmaxpkt | tri ieptype | dir | addr $f and
  .f"ep id %d dir %d type %d maxpkt %d\n" ;
: .ep ( ep -- )
  bi epnb 4* | epinfo ieps* + @ .iep ;
: lsdev ( lvl ep -- )
  r! epinfo tri did | vid | csp V1 epdev devnb \ V1=ep
  .f"device id %d csp %x vendor %w id %w " ( lvl )
  r> epinfo dup vendor ?stype ( lvl idev )
  dup product ?stype
  dup serial ?stype nl>
  Ndeveps 0 do ( lvl idev )
    i 4* over ieps* + @ ?dup if ( lvl idev iep )
      @{P+8} 1+ nspcs .iep then loop
  2drop ;

: lshub ( lvl hub -- )
  dup tri hubep maxpkt | nport | hubep epdev devnb
  .f"hub id %d with %d ports %d maxpkt\n" ( lvl hub )
  +{P!#1}
  dup nport 1+ 1 do ( lvl hub )
    over nspcs
    i over portstatus i .f"port %d [%w]: "
    i over hubports [*n+] PORTSZ case ( lvl hub )
      porthub ?dup of dipover lshub endof
      portdev ?dup of dipover lsdev endof
      drop ."nothing\n" endcase
    loop 2drop ;

: lsusb ( -- )
  hubs @ begin ?dup while
    dup hubep epdev isroot not while hubnext repeat then ( hub )
  ?dup not if abort"no root hub!" then ( hub )
  0 swap lshub ;

: finddevofclass ( subclass class -- ep-or-0 )
  lshift{P!#8} or hubs @ begin ( csp hub )
    ?dup while dup nport 1+ 1 do ( csp hub )
      dup hubports i [*n] PORTSZ + portdev ( csp hub dev )
      ?dup if dup epinfo and{>csp #$ffff} ={P+8} if
        break else drop then then loop ( csp hub ?ep )
    broke? if ( csp hub ep ) nip nip exit then ( csp hub )
    hubnext repeat ( csp )
  drop 0 ;

: findcsp ( csp -- ep-or-0 )
  hubs @ begin ( csp hub )
    ?dup while dup nport 1+ 1 do ( csp hub )
      dup hubports i [*n] PORTSZ + portdev ( csp hub dev )
      ?dup if dup epinfo csp ={P+8} if
        break else drop then then loop ( csp hub ?ep )
    broke? if ( csp hub ep ) nip nip exit then ( csp hub )
    hubnext repeat ( csp )
  drop 0 ;
