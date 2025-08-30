\ This unit contains kernel words that are common to both i386 and amd64
\ It it expected to be loaded in the middle of the compilation process and needs
\ those macros:
\ sysv) ( off -- opmod )
\   Yields an opmod that references the specified SYSVARS offset. Under i386
\   it's "bp swap d)" but under amd64 it's platform-specific.
\ mem) ( opmod -- opmod )
\   A noop under i386, it adds "bp r+)" under amd64
\ mem+, ( opmod -- )
\   A noop under i386, a "rex.w bp add," under amd64
\ mem-, ( opmod -- )
\   Same as mem+, in the opposite side.


 $40 xconst ARCH

 0 HBANKIDX !

xcode litn
  $89fcc683 imm) dwrite,  $b8003544 imm) dwrite,
  ax dwrite,  xdrop, ret,

xcode (wnf) 0 jmp, 3 allot0 \ for realias
xcode (div0) 0 jmp, 3 allot0 \ for realias
xcode dbg ret,

ycode +   dx ppop, ax dx add, ret,
ycode -   dx ppop, ax neg, ax dx add, ret,
ycode and dx ppop, ax dx and, ret,
xcode invand ax not, dx ppop, ax dx and, ret,
ycode or  dx ppop, ax dx or, ret,
ycode xor dx ppop, ax dx xor, ret,
ycode lshift cx ax mov, xdrop, ax cl shl, ret,
ycode rshift cx ax mov, xdrop, ax cl shr, ret,
ycode dup  xdup, ret,
ycode drop xdrop, ret,
ycode swap ax si mem) 0 d) xchg, ret,
ycode over xdup, ax si mem) 4 d) mov, ret,
ycode rot  ax si mem) 0 d) xchg, ax si mem) 4 d) xchg, ret,
ycode @  ax ax mem) 0 d) mov, ret,
ycode c@ ax ax mem) 0 d) byte)  movzx, ret,

ycode !  cx ppop, ax mem) 0 d) cx mov, xdrop, ret,
ycode c!  cx ppop, ax mem) 0 d) cl mov, xdrop, ret,

xcode HERE xdup, ax oCURALLOC sysv) mov, ret,
ycode , ax dwrite, xdrop, ret,
ycode w, ax wwrite, xdrop, ret,
ycode c, al cwrite, xdrop, ret,

xcode exit, $c3 imm) cwrite, ret,
xcode popexit, wjmp, exit,
xcode pushlr, ret,
xcode poplr, ret,

xcode word ( -- str )
  xdup, \ reserve wiggle room on PS.
  di oINPTR sysv) mov,
  pc
    al di mem) 0 d) mov,
    di inc,
    al SPC 1+ imm) cmp, \ is ws?
    ( pc ) abs>rel jc,
  dx di mov,
  dx dec, dx dec,
  dx mem) 0 d) byte) 0 imm) mov,
  pc
    dx mem) 0 d) byte) inc,
    al di mem) 0 d) mov,
    di inc,
    al SPC 1+ imm) cmp, \ is ws?
    ( pc ) abs>rel jnc,
  oINPTR sysv) di mov,
  ax dx mov,
  ret,

xcode findentry ( str 'dict -- entry-or-0 )
  bx ax mov, xdrop, \ ax=str bx='dict
  oFINDSTR sysv) ax mov,
  si push,
  cx ax mem) 0 d) byte) movzx, \ cx=sz
  si ax mov,
  si cx add, \ si=last char
  si si mem) -2 d) mov,
  si $ffffff imm) and, \ si=last 3 chars
  ax inc, \ ax=str+1
  dx cx mov, dx 24 imm) shl, \ dx=tofind
  dx si or,
  cx 1 imm) cmp, forward8 jnz, dx $ffff0000 imm) and, forward!
  cx 2 imm) cmp, forward8 jnz, dx $ffffff00 imm) and, forward!
pc ( loop )
  cx bx mem) -4 d) mov, \ cx=last 3 chars + len
  cx $3fffffff imm) and,
  dx cx cmp,
  forward jz, ( loop forward )
    pc to L1 \ no match, try next
    bx bx mem) 0 d) mov,
    bx bx test,
    swap ( loop ) abs>rel jnz,
    \ not found
    si pop,
    ax ax xor,
    ret,
  forward!
  \ same length
  di bx mov,
  di 1 imm) sub,
  cx 24 imm) shr, \ cx=len
  di cx sub, \ di=beginning of name
  si ax mov,
  si mem+, di mem+,
  repz, cmpsb,
  L1 abs>rel jnz,
  \ same contents
  si pop,
  ax bx mov,
  ret,

pc to L1 \ parse unsuccessful
  ax ax xor,
  ret,

xcode parsehex ( a u -- n? f ) \ *without the $*
  cx ppop, ( u )
  ax ax or,
  L1 abs>rel jz,   \ fail
  ax cx xchg, \ eax=a ecx=u
  di di xor, \ res
  dx dx xor,
pc ( loop )
  dl ax mem) 0 d) mov,
  dl $20 imm) or,
  dl '0' imm) sub,
  L1 abs>rel jc,   \ fail
  dl 10 imm) cmp,
  forward8 jc, \ parse ok, under 10
    dl 'a' '0' - imm) sub,
    L1 abs>rel jc,   \ fail
    dl 10 imm) add,
    dl 16 imm) cmp,
    L1 abs>rel jnc,   \ fail
  forward! \ parse ok
  di 4 imm) shl,     \ res*16
  di dx add,
  ax inc,
  ( pc ) abs>rel loop, ( loop )
  xgrow,
  si mem) 0 d) di mov,
  ax 1 imm) mov,
  ret,

xcode parse ( str -- n? f )
  cx ax mem) 1 d) byte) movzx,
  cx '$' imm) cmp,
  L1 abs>rel jnz,   \ fail
  cx ax mem) 0 d) byte) movzx,
  cx dec,
  ax inc,
  ax inc,
  xdup,
  ax cx mov,
  wjmp, parsehex

xcode stack? ret, 4 allot0 \ for realias

ycode execute ( a -- )
  di ax mov,
  xdrop,
  di mem+, di jmpr,

pc to L1 ( -- e ) \ dx=str. find in sys dict
  xdup,
  ax dx mov,
  xdup, ax oSYSDICT sysv) mov,
  wcall, findentry
  ax ax test,
  xwordlbl (wnf) abs>rel jz,
  ret,

pc to L2 ( xt -- ) \ execute imm word
  wcall, execute
  wjmp, stack?

pc to lblcallwr \ di=absaddr
  $e8 imm) cwrite, \ CALL opcode
  cx oCURALLOC sysv) mov,
  di cx mem) 0 d) sub, \ displacement
  di 4 imm) sub,       \ ... from *after* call op
  di dwrite,
  ret,

pc to L3 ( str -- )
  ax push, wcall, parse dx pop,
  di ax mov, xdrop,
  di di test,
  xwordlbl litn abs>rel jnz, \ literal: jump to litn
  \ not a literal, find and compile
  L1 abscall, \ ax=e
  ax 4 imm) add,
  ax mem) -5 d) byte) $80 imm) test, forward8 jz,
    ax mem) -5 d) byte) $40 imm) test, forward8 jz,
      oFINDCOMPILER sysv) 1 imm) mov,
      L2 abscall, forward!
    oFINDCOMPILER sysv) 0 imm) mov,
    L2 absjmp, forward!
  \ compile word
  ax mem) -5 d) byte) $40 imm) test, forward8 jz,
    oFINDCOMPILER sysv) 1 imm) mov,
    L2 abscall, forward!
  oFINDCOMPILER sysv) 0 imm) mov,
  di ax mov,
  xdrop,
  lblcallwr absjmp,

xcode ]
  oCOMPILING sysv) 1 imm) mov,
pc
  wcall, word
  L3 abscall,
  oCOMPILING sysv) -1 imm) test,
  ( pc ) abs>rel jnz,
pc to L3
  ret,

xcode run1 ( -- )
  wcall, word
  ax push, wcall, parse dx pop,
  di ax mov, xdrop,
  di di test,
  L3 abs>rel jnz, \ literal: nothing to do
  \ not a literal, find and execute
  L1 abscall,
  ax 4 imm) add,
  oFINDCOMPILER sysv) 0 imm) mov,
  ax mem) -5 d) byte) $40 imm) test, forward8 jz,
    L2 abscall, forward!
  L2 absjmp,

xcode alignhere
  cx HERE@,
  cx 3 imm) and,
  forward8 jz,
    cx 4 imm) sub,
    cx neg,
    di oCURALLOC sysv) mov,
    di mem) 0 d) cx add,
  forward!
  ret,

xcode entry[] ( 'dict a u -- )
  wcall, alignhere
  di si mem) 0 d) mov, \ di=a
  cx ax mov, \ cx=len
  ax cx mov,
  ax inc,
  ax 3 imm) and,
  forward8 jz,
    dx HERE@,
	dx mem) 0 d) 0 imm) mov,
    dx ax sub,
    dx 4 imm) add,
    ax oCURALLOC sysv) mov,
    ax mem) 0 d) dx mov,
  forward!
  xnip, xdrop, \ ( 'dict -- )
  cx push,
  si push,
  si di mov,
  dx oCURALLOC sysv) mov,
  di dx mem) 0 d) mov,
  dx mem) 0 d) cx add,
  si mem+, di mem+,
  rep, movsb,
  si pop,
  cx pop,
  cl cwrite,
  di ax mem) 0 d) mov, \ ax='dict di=dict
  dx HERE@,
  ax mem) 0 d) dx mov, xdrop, ( -- )
  di dwrite,
  oRCNT sysv) 0 imm) mov,
  ret,

xcode code
  xdup, ax oSYSDICT sysv) lea, ax mem-,
  wcall, word
  cx ax mem) 0 d) byte) movzx,
  ax inc,
  xdup,
  ax cx mov,
  wjmp, entry[]

xcode :
  wcall, code
  wjmp, ]

xcode [ ximm
  oCOMPILING sysv) 0 imm) mov,
  ret,

xcode ; ximm
  oCOMPILING sysv) 0 imm) mov,
  wjmp, exit,

\ Compiling a call to "create code" in all possible kernels is tricky. We're
\ using a spring here.
pc to L2 di pop, ret,
pc to L1 L2 abscall, \ cell code addr will be in EDI.
  \ always aligned. call is 5b, 3b padding.
  xdup, ax pop, ax mem-, ax 3 imm) add, ret,

xcode create
  wcall, code
  L1 abscall,
  di mem-,
  lblcallwr abscall,
  0 imm) wwrite, 0 imm) cwrite, \ align to 4b
  ret,

xcode SYSVARS xdup, ax 0 sysv) lea, ax mem-, ret,

xcode main
  rex.r r15 oRSORIGIN sysv) mov,
  rex.w sp bp lblinitialRSP d) mov,
pc
  wcall, run1
  ( pc ) absjmp,

pc to lblbaseboot
  cld, \ all i386 code assumes cleared D flag.
  si oPSORIGIN sysv) mov,
  wjmp, main

pc to lblspring ax pop, ret,
pc to lblreloc lblspring abscall, pc L, \ reloc canary

xcode q@ rex.w ax ax 0 d) mov, ret,
xcode q+n, $0548 imm) wwrite, ax dwrite, xdrop, ret,
ycode absaddr ax mem+, ret,
ycode reladdr ax mem-, ret,
xcode qrshift32 rex.w ax 32 imm) shr, ret,
xcode q* ax 3 imm) shl, ret,
xcode qmove ( dst u src64 -- )
  si push,
  cx si mem) 0 d) mov,
  di si mem) 4 d) mov,
  di mem+,
  rex.w si ax mov,
  rep, movsb,
  si pop,
  xnip, xnip, xdrop,
  ret,

xcode inccb \ void *notify(EFI_EVENT event, void *ctx)
  dx 0 d) inc, ret,

xcode argstart ( -- )
  bx pop,
  rex.w di sp mov,
  rex.w sp $f INVERT imm) and, \ align to 16 bytes
  di push, \ Stack is 16-b *disaligned* by exactly 8b
  rex.w sp 13 8* imm) sub, \ 16b aligned
  bx jmpr,

xcode arg0k! 0 argN!, ret,
xcode arg0! 0 argN!, xdrop, ret,
xcode arg1! 1 argN!, xdrop, ret,
xcode arg2! 2 argN!, xdrop, ret,
xcode arg3! 3 argN!, xdrop, ret,
xcode arg4! 4 argN!, xdrop, ret,
xcode arg5! 5 argN!, xdrop, ret,
xcode arg6! 6 argN!, xdrop, ret,
xcode arg7! 7 argN!, xdrop, ret,
xcode arg8! 8 argN!, xdrop, ret,
xcode arg9! 9 argN!, xdrop, ret,
xcode arg10! 10 argN!, xdrop, ret,
xcode arg11! 11 argN!, xdrop, ret,

xcode efiexec ( a64 -- res64 )
  di pop,
  rex.w cx sp 0 d) mov,
  rex.w dx sp 8 d) mov,
  rex.w rex.r r8 sp 16 d) mov,
  rex.w rex.r r9 sp 24 d) mov,
  ax callr,
  rex.w sp 13 8* imm) add,
  sp pop,
  di jmpr,

\ system 64-bit values store: +0=SystemTable +8=ImageHandle
pc to L1 2 8* allot0 \ initial 64-bit value for RSP
xcode SystemTable
  xdup, rex.w ax bp L1 d) mov, ret,

xcode ImageHandle
  xdup, rex.w ax bp L1 8 + d) mov, ret,

pc to L3 16 allot0 \ +0=Alloc addr +8=AllocatePages
xcode AllocatedPages
  xdup,
  di L3 imm) mov,
  ax di mem) 8 d) mov,
  ret,


pc to lbl1ststage \ RDX=SystemTable RCX=ImageHandle RAX=baseaddr
  \ ESP starts disaligned by 8, 3 pushes align it.
  dx push, cx push, ax push,
  rex.w dx dx $60 d) mov, \ EDX=BootServices
  rex.w di dx $28 d) mov, \ EDI=AllocatePages, callee-saved
  si $80000 imm) mov, \ npages. ESI is callee-saved
  bx ax mov, bx L3 imm) add, \ Buffer. calee-saved
  rex.w sp 4 8* imm) sub,
  pc \ loop
    cx cx xor, \ Alloc type: any address
    dx 2 imm) mov, \ Memtype=EfiLoaderData
    rex.r r8 si mov, \ npages
    si 1 imm) shr,
    rex.r r9 bx mov, \ Buffer
    rex.b rex.r r9 8 d) r8 mov,
    di callr,
    rex.w ax ax or,
    abs>rel jnz,
  rex.w sp 4 8* imm) add,
  ax pop, \ RAX=baseaddr
  rex.w si ax mov,
  rex.w di ax L3 d) mov,
  cx SYSVARSOFFSET 4/ imm) mov,
  rep, movs,
  rex.w ax ax L3 d) mov,
  cx pop, dx pop,
  ax jmpr,

pc to L2 0 L, \ start value for INPTR
\ xcode www ret,

