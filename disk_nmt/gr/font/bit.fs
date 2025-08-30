needs hal/instr hal/vreg lib/struct lib/bm lib/wordtbl \
      gr/color gr/buf gr/rdwr gr/font
unit gr/font/bit

extends Font struct BitFont
  field pixbuf
endstruct

code pre ( g font -- linesz src dst )
  PSP) S>) @, ){>Font.height} S>) *, ( g font S=topY )
  ){>pixbuf} A>) @, dup, S) &) @, yaddr, ( g font src )
  swap, ){>tgtbuf} A>) @, ){>linesz A} S>) @,
  ){>flipY A} testz, ifnz, 0 i) S>) swap-, then
  PSP) 4 +) S>) !, ( linesz src font A=tgtbuf )
  ){>tgtx} S>) @, ){>tgty} @, xyaddr, ( linesz src dst )
  exit,

: TODO abort"unsupported depth" ;

code wr2h ( g font -- )
  RSP) -!, pushlr, ' pre execute, poplr, \ R+0=font
  3 inv i) &, swap, dup, \ P+0=src P+4=dst P+8=linesz W=junk
  RSP) @, ){>Font.fgcolor} R0>) @, 2 i) R0>) <<,
  ){>Font.bgcolor} R0>) |, \ R0=bg/fg
  ){>tgtx} S>) @, RSP) S>) !,
  ){>Font.width} S>) @, RSP) S>) -!,
  ){>Font.height} @, RSP) -!, \ R+8=tgtx R+4=width R+0=height
  begin
    RSP) 4 +) @, R2) !, \ R2=xcnt
    PSP) A>) @, A) A>) @, 4 PSP) +n, \ A=input buf P+0=src+
    PSP) 4 +) @, R3) !, \ R3=dstaddr
    RSP) 8 +) R1>) @, W) ?trim2h, \ R1=idx S=output buf
    begin
      R0) &) @, 1 A) &) &nf, ifnz, 2 i) >>, then 3 i) &,
      2 i) S>) <<, W) &) S>) |, \ S=modified output
      1 i) A>) >>, \ A=modified input
      1 i) R1>) +, $f i) R1>) &, ifz,
        R3) @, W) S>) !+, R3) !, then
      -1 R2) +n, ?brnz,
    $f i) R1>) &, ifnz,
      R3) A>) @, A) @, mix2h, A) S>) !, then
    PSP) 4 +) @, PSP) 8 +) +, R3) !, PSP) 4 +) !, \ P+4=R3=dst+
    -1 RSP) +n, ?brnz,
  12 ps+, drop, 12 rs+, exit,

: wr16/32, ( widthxt -- ) ( run: c font -- )
  >r RSP) -!, pushlr, ['] pre execute, poplr, \ R+0=font
  swap, RSP) A>) @, ){>Font.bgcolor A} R0>) @,
  ){>Font.fgcolor A} R1>) @,
  ){>Font.width A} S>) @, RSP) S>) !, \ R+0=width
  ){>Font.height A} S>) @, RSP) S>) -!, \ R+4=width R+0=height
  [compile] begin
    RSP) 4 +) S>) @, R2) S>) !,
    PSP) A>) @, W) S>) @,
    [compile] begin
      ( lsz dst src A=dst S=bits R0=bg R1=fg R2=xcnt )
      1 S) &) &nf, ifz,
        A) R0>) r@ execute !+, [compile] else
        A) R1>) r> execute !+, [compile] then
      1 i) S>) >>, -1 R2) +n, ?brnz,
    4 i) +, PSP) A>) @, PSP) 4 +) A>) +, PSP) A>) !,
    -1 RSP) +n, ?brnz,
  8 ps+, drop, 8 rs+, exit, ;

code wr16 ' 16b) wr16/32,
code wr32 ' noop wr16/32,

10 wordrefs writetbl TODO TODO TODO wr2h TODO TODO TODO wr16 TODO wr32

: drawbitglyph ( c font -- )
  r! W@A writetbl @{>tgtbuf A} Pixbuf.depth depth>idx wexec
  r> fontinvalidate ;

: newbitfont ( w h numglyph -- font )
  rot> 2dup ['] drawbitglyph newfont 0 , >r ( num w h ) \ V1=font
  rot * 2>r 1BPPL PALETTE 2r> newpixbuf dup allotbuf r@ !{>pixbuf} r> ;
