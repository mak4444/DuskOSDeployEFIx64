;/
;/CREATE FORTH-WORDLIST 
;/ 0 L, \ last word
	DB 0x0,0x0,0x0
	DB 0x0
;/ 0 L, \ woc link
	DB 0x0,0x0,0x0,0x0
;/ HERE 4 + L,
	DB 0xD1,0x2B,0x0
	DB 0x0
;/ S" FORTH" S",
	DB 0x5,0x46,0x4F,0x52,0x54,0x48
;/
;/CREATE CONTEXT FORTH-WORDLIST L,
	DB 0xC5
	DB 0x2B,0x0,0x0
;/ 0 L, 0 L,  0 L,  0 L,  0 L,  0 L, 
	DD 0x0,0x0,0x0,0x0,0x0
	DB 0x0
	DB 0x0,0x0,0x0
;/ 0 L, 0 L,  0 L,  0 L,  0 L,  0 L, 
	DD 0x0,0x0,0x0,0x0,0x0
	DB 0x0
	DB 0x0,0x0,0x0
;/HERE CONTEXT -   0 L, 
	DB 0x0,0x0,0x0,0x0
;/CONSTANT CONTEXT_SIZE
;/CREATE CURRENT FORTH-WORDLIST L,
	DB 0xC5
	DB 0x2B,0x0,0x0
;/
;/CREATE VOC-LIST FORTH-WORDLIST >BODY  TCELL+ L,
	DB 0xD1,0x2B,0x0,0x0
;/
;/: DO-VOC R> 1 ANDC

DOsubVOC:
	call	dup	# 2c17 e8 4c d5 ff ff 
	pop	%rax	# 2c1c 58 
/*	sub	$0x04,%esi	# 2c1d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c20 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 2c23 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	ANDC	# 2c28 e8 6d e3 ff ff 
;/ CONTEXT ! ;
/*	sub	$0x04,%esi	# 2c2d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c30 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 2c33 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 2c38 e8 a3 d5 ff ff 
	ret		# 2c3d c3 
;/
;/: ?PAIRS        \ x1 x1 --
;/  XOR -22 ?THROW ;


quePAIRS:
	call	xor	# 2c3e e8 e1 d4 ff ff 
/*	sub	$0x04,%esi	# 2c43 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c46 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 2c49 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	queTHROW	# 2c4e e8 f4 eb ff ff 
	ret		# 2c53 c3 
;/
;/
;/T: DEFINITIONS  ( --- )
;/\ Set the definitions wordlist to the last wordlist in the search order.
;/  CONTEXT @ CURRENT ! ;


DEFINITIONS:
/*	sub	$0x04,%esi	# 2c54 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c57 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 2c5a 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	load	# 2c5f e8 60 d5 ff ff 
/*	sub	$0x04,%esi	# 2c64 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c67 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 2c6a 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	save	# 2c6f e8 6c d5 ff ff 
	ret		# 2c74 c3 
;/
;/T: ALIGN HERE ALIGNED DP ! ;


ALIGN:
	call	HERE	# 2c75 e8 a8 f8 ff ff 
	call	ALIGNED	# 2c7a e8 f8 e7 ff ff 
	call	DP	# 2c7f e8 24 e6 ff ff 
	call	save	# 2c84 e8 57 d5 ff ff 
	ret		# 2c89 c3 
;/T: HALIGN HERE HALIGNED DP ! ;


HALIGN:
	call	HERE	# 2c8a e8 93 f8 ff ff 
	call	HALIGNED	# 2c8f e8 86 e7 ff ff 
	call	DP	# 2c94 e8 f e6 ff ff 
	call	save	# 2c99 e8 42 d5 ff ff 
	ret		# 2c9e c3 
;/
;/0 VALUE SOURCE-ID


SOURCEsubID:
	call	DOVALUE	# 2c9f e8 b7 e3 ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/ATIB VALUE TIB

TIB:
	call	DOVALUE	# 2ca8 e8 ae e3 ff ff 

	DB 0x13,0xB,0x0
	DB 0x0
;/: SOURCE TIB  #TIB @ ;

SOURCE:
	call	TIB	# 2cb1 e8 f2 ff ff ff 
/*	sub	$0x04,%esi	# 2cb6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cb9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2cbc 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	load	# 2cc1 e8 fe d4 ff ff 
	ret		# 2cc6 c3 
;/
;/: SOURCE! ( c-addr u -- ) 
;/  #TIB ! TO TIB ;


SOURCEsave:
/*	sub	$0x04,%esi	# 2cc7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2ccd 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 2cd2 e8 9 d5 ff ff 
/*	sub	$0x04,%esi	# 2cd7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cda 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CAD,%eax	# 2cdd 	*/.byte 0xB8,0xAD,0x2C,0x0,0x0
	call	save	# 2ce2 e8 f9 d4 ff ff 
	ret		# 2ce7 c3 
;/
;/: EndOfChunk ( -- flag )
;/ >IN @ SOURCE NIP < 0=        \ >IN 


EndOfChunk:
/*	sub	$0x04,%esi	# 2ce8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2ceb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2cee 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2cf3 e8 cc d4 ff ff 
	call	SOURCE	# 2cf8 e8 b4 ff ff ff 
	call	NIP	# 2cfd e8 c9 e3 ff ff 
	call	less	# 2d02 e8 b9 e3 ff ff 
/*	sub	$0x01,%eax	# 2d07 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2d0a 	*/.byte 0x19,0xC0
;/;
	ret		# 2d0c c3 
;/
;/: IsDelimiter ( char -- flag )
;/ $20 1+ < ;


IsDelimiter:
/*	sub	$0x04,%esi	# 2d0d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d10 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 2d13 	*/.byte 0xB8,0x20,0x0,0x0,0x0
/*	inc	%eax	# 2d18 	*/.byte 0xFF,0xC0
	call	less	# 2d1a e8 a1 e3 ff ff 
	ret		# 2d1f c3 
;/
;/: CharAddr ( -- c-addr )
;/  SOURCE DROP >IN @ +


CharAddr:
	call	SOURCE	# 2d20 e8 8c ff ff ff 
	call	drop	# 2d25 e8 52 d4 ff ff 
/*	sub	$0x04,%esi	# 2d2a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d2d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2d30 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2d35 e8 8a d4 ff ff 
	call	add	# 2d3a e8 7d d3 ff ff 
;/;
	ret		# 2d3f c3 
;/
;/: PeekChar ( -- char )
;/  CharAddr C@


PeekChar:
	call	CharAddr	# 2d40 e8 db ff ff ff 
	call	cload	# 2d45 e8 86 d4 ff ff 
;/;
	ret		# 2d4a c3 
;/
;/: GetChar ( -- char flag )
;/ EndOfChunk


GetChar:
	call	EndOfChunk	# 2d4b e8 98 ff ff ff 
;/ IF 0 FALSE
	test	%eax,%eax	# 2d50 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2d52 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2d55 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GetChar+0x2f 	# 2d59 	*/.byte 0xF,0x84,0x1B,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2d5f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d62 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2d65 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2d6a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d6d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2d70 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/	ELSE PeekChar TRUE THEN ;
/*	jmp	GetChar+0x3f 	# 2d75 	*/.byte 0xE9,0x10,0x0,0x0,0x0
	call	PeekChar	# 2d7a e8 c1 ff ff ff 
/*	sub	$0x04,%esi	# 2d7f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d82 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 2d85 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	ret		# 2d8a c3 
;/
;/: OnDelimiter ( -- flag )
;/	GetChar SWAP IsDelimiter AND ;


OnDelimiter:
	call	GetChar	# 2d8b e8 bb ff ff ff 
	call	swap	# 2d90 e8 fb d3 ff ff 
	call	IsDelimiter	# 2d95 e8 73 ff ff ff 
	call	and	# 2d9a e8 45 d3 ff ff 
	ret		# 2d9f c3 
;/
;/: SkipDelimiters ( -- ) \ 
;/	BEGIN	OnDelimiter


SkipDelimiters:
	call	OnDelimiter	# 2da0 e8 e6 ff ff ff 
;/	WHILE	>IN 1+!
	test	%eax,%eax	# 2da5 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2da7 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2daa 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipDelimiters+0x26 	# 2dae 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2db4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2db7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2dba 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2dbf e8 96 e1 ff ff 
;/	REPEAT >IN @   >IN_WORD ! ;
	jmp	SkipDelimiters	# 2dc4 eb da 
/*	sub	$0x04,%esi	# 2dc6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2dc9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2dcc 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2dd1 e8 ee d3 ff ff 
/*	sub	$0x04,%esi	# 2dd6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2dd9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD15,%eax	# 2ddc 	*/.byte 0xB8,0x15,0xD,0x0,0x0
	call	save	# 2de1 e8 fa d3 ff ff 
	ret		# 2de6 c3 
;/
;/: OnNotDelimiter ( -- flag )
;/  GetChar SWAP IsDelimiter 0= AND ;


OnNotDelimiter:
	call	GetChar	# 2de7 e8 5f ff ff ff 
	call	swap	# 2dec e8 9f d3 ff ff 
	call	IsDelimiter	# 2df1 e8 17 ff ff ff 
/*	sub	$0x01,%eax	# 2df6 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2df9 	*/.byte 0x19,0xC0
	call	and	# 2dfb e8 e4 d2 ff ff 
	ret		# 2e00 c3 
;/
;/: SkipWord ( -- ) \ 
;/ BEGIN	OnNotDelimiter


SkipWord:
	call	OnNotDelimiter	# 2e01 e8 e1 ff ff ff 
;/ WHILE	>IN 1+!
	test	%eax,%eax	# 2e06 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2e08 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2e0b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipWord+0x26 	# 2e0f 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2e15 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e18 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e1b 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2e20 e8 35 e1 ff ff 
;/ REPEAT ;
	jmp	SkipWord	# 2e25 eb da 
	ret		# 2e27 c3 
;/
;/
;/: ParseWord ( -- c-addr u )
;/ CharAddr


ParseWord:
	call	CharAddr	# 2e28 e8 f3 fe ff ff 
;/ >IN @ 
/*	sub	$0x04,%esi	# 2e2d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e30 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e33 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2e38 e8 87 d3 ff ff 
;/ SkipWord
	call	SkipWord	# 2e3d e8 bf ff ff ff 
;/ >IN @ - NEGATE ;
/*	sub	$0x04,%esi	# 2e42 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e45 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e48 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2e4d e8 72 d3 ff ff 
	call	sub	# 2e52 e8 79 d2 ff ff 
/*		neg	%eax	# 2e57 	*/.byte 0xF7,0xD8
	ret		# 2e59 c3 
;/
;/: PSKIP ( char "ccc<char>" -- )
;/\ 
;/  BEGIN
;/    DUP GetChar >R = R> AND


PSKIP:
	call	dup	# 2e5a e8 9 d3 ff ff 
	call	GetChar	# 2e5f e8 e7 fe ff ff 
	Push	%rax	# 2e64 50 
	call	drop	# 2e65 e8 12 d3 ff ff 
	call	equ	# 2e6a e8 37 e2 ff ff 
	call	dup	# 2e6f e8 f4 d2 ff ff 
	pop	%rax	# 2e74 58 
	call	and	# 2e75 e8 6a d2 ff ff 
;/  WHILE
	test	%eax,%eax	# 2e7a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2e7c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2e7f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	PSKIP+0x41 	# 2e83 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
;/    >IN 1+!
/*	sub	$0x04,%esi	# 2e89 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e8c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e8f 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2e94 e8 c1 e0 ff ff 
;/  REPEAT DROP
	jmp	PSKIP	# 2e99 eb bf 
	call	drop	# 2e9b e8 dc d2 ff ff 
;/;
	ret		# 2ea0 c3 
;/
;/: PARSE-NAME ( -- c-addr u )
;/  SkipDelimiters


PARSEsubNAME:
	call	SkipDelimiters	# 2ea1 e8 fa fe ff ff 
;/  ParseWord
	call	ParseWord	# 2ea6 e8 7d ff ff ff 
;/  >IN @ 1+ #TIB @ MIN >IN !   \ 
/*	sub	$0x04,%esi	# 2eab 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2eae 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2eb1 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2eb6 e8 9 d3 ff ff 
/*	inc	%eax	# 2ebb 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 2ebd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2ec0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2ec3 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	load	# 2ec8 e8 f7 d2 ff ff 
	call	MIN	# 2ecd e8 f2 e0 ff ff 
/*	sub	$0x04,%esi	# 2ed2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2ed5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2ed8 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 2edd e8 fe d2 ff ff 
;/;
	ret		# 2ee2 c3 
;/
;/: SkipUpTo ( char -- ) \ 
;/  BEGIN
;/    DUP GetChar >R <> R> AND


SkipUpTo:
	call	dup	# 2ee3 e8 80 d2 ff ff 
	call	GetChar	# 2ee8 e8 5e fe ff ff 
	Push	%rax	# 2eed 50 
	call	drop	# 2eee e8 89 d2 ff ff 
	call	lessgreat	# 2ef3 e8 e6 e1 ff ff 
	call	dup	# 2ef8 e8 6b d2 ff ff 
	pop	%rax	# 2efd 58 
	call	and	# 2efe e8 e1 d1 ff ff 
;/  WHILE
	test	%eax,%eax	# 2f03 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2f05 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2f08 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipUpTo+0x41 	# 2f0c 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
;/    >IN 1+!
/*	sub	$0x04,%esi	# 2f12 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f15 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f18 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2f1d e8 38 e0 ff ff 
;/  REPEAT DROP
	jmp	SkipUpTo	# 2f22 eb bf 
	call	drop	# 2f24 e8 53 d2 ff ff 
;/;
	ret		# 2f29 c3 
;/
;/: PARSE ( char "ccc<char>" -- c-addr u ) \ 94 CORE EXT
;/  CharAddr >IN @


PARSE:
	call	CharAddr	# 2f2a e8 f1 fd ff ff 
/*	sub	$0x04,%esi	# 2f2f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f32 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f35 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2f3a e8 85 d2 ff ff 
;/  ROT SkipUpTo
	call	rot	# 2f3f e8 70 d2 ff ff 
	call	SkipUpTo	# 2f44 e8 9a ff ff ff 
;/  >IN @ - NEGATE
/*	sub	$0x04,%esi	# 2f49 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f4c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f4f 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2f54 e8 6b d2 ff ff 
	call	sub	# 2f59 e8 72 d1 ff ff 
/*		neg	%eax	# 2f5e 	*/.byte 0xF7,0xD8
;/  >IN 1+!
/*	sub	$0x04,%esi	# 2f60 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f63 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f66 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2f6b e8 ea df ff ff 
;/;
	ret		# 2f70 c3 
;/
;/: SEARCH-NFA1 ( c-addr u wid --- 0 | nfa )
;/	@


SEARCHsubNFA1:
	call	load	# 2f71 e8 4e d2 ff ff 
;/	BEGIN   DUP \  CR ." S=" DUP H.  DUP COUNT TYPE
	call	dup	# 2f76 e8 ed d1 ff ff 
;/	WHILE
	test	%eax,%eax	# 2f7b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2f7d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2f80 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubNFA1+0x63 	# 2f84 	*/.byte 0xF,0x84,0x4A,0x0,0x0,0x0
;/	>R 2DUP	R@ COUNT COMPARE 0= 
	Push	%rax	# 2f8a 50 
	call	drop	# 2f8b e8 ec d1 ff ff 
	call	_2DUP	# 2f90 e8 f2 e3 ff ff 
	call	dup	# 2f95 e8 ce d1 ff ff 
/*	mov	(%rsp),%eax	# 2f9a 	*/.byte 0x8B,0x4,0x24
	call	COUNT	# 2f9d e8 eb e0 ff ff 
	call	COMPARE	# 2fa2 e8 82 e5 ff ff 
/*	sub	$0x01,%eax	# 2fa7 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2faa 	*/.byte 0x19,0xC0
;/		IF 2DROP R>
	test	%eax,%eax	# 2fac 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2fae 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2fb1 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubNFA1+0x56 	# 2fb5 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	_2DROP	# 2fbb e8 bc e3 ff ff 
	call	dup	# 2fc0 e8 a3 d1 ff ff 
	pop	%rax	# 2fc5 58 
;/		BREAK
	ret		# 2fc6 c3 
;/ 	R> CDR
	call	dup	# 2fc7 e8 9c d1 ff ff 
	pop	%rax	# 2fcc 58 
	call	CDR	# 2fcd e8 c4 e2 ff ff 
;/	REPEAT
	jmp	SEARCHsubNFA1+0x5 	# 2fd2 eb a2 
;/	2DROP DROP 0
	call	_2DROP	# 2fd4 e8 a3 e3 ff ff 
	call	drop	# 2fd9 e8 9e d1 ff ff 
/*	sub	$0x04,%esi	# 2fde 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2fe1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2fe4 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/;
	ret		# 2fe9 c3 
;/
;/' SEARCH-NFA1 ->DEFER SEARCH-NFA


SEARCHsubNFA:
	call	DOVECT	# 2fea e8 64 e0 ff ff 

	DD 0x2F71
	DB 0x0,0x0,0x0,0x0
;/
;/: SEARCH-WORDLIST1 ( c-addr u wid --- 0 | xt 1 xt -1)
;/\ Search the wordlist with address wid for the name c-addr u.
;/\ Return 0 if not found, the execution token xt and -1 for non-immediate
;/\ words and xt and 1 for immediate words.
;/        SEARCH-NFA DUP

SEARCHsubWORDLIST1:
	call	SEARCHsubNFA	# 2ff7 e8 ee ff ff ff 
	call	dup	# 2ffc e8 67 d1 ff ff 
;/	IF	DUP NAME> SWAP
	test	%eax,%eax	# 3001 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3003 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3006 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubWORDLIST1+0x52 	# 300a 	*/.byte 0xF,0x84,0x39,0x0,0x0,0x0
	call	dup	# 3010 e8 53 d1 ff ff 
	call	NAMEgreat	# 3015 e8 85 e2 ff ff 
	call	swap	# 301a e8 71 d1 ff ff 
;/		NAME>F C@ 1 AND 1- 1 OR
/*	sub	$0x08,%eax	# 301f 	*/.byte 0x83,0xE8,0x8
	call	cload	# 3022 e8 a9 d1 ff ff 
/*	sub	$0x04,%esi	# 3027 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 302a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 302d 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	and	# 3032 e8 ad d0 ff ff 
/*	dec	%eax	# 3037 	*/.byte 0xFF,0xC8
/*	sub	$0x04,%esi	# 3039 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 303c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 303f 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	or	# 3044 e8 c7 d0 ff ff 
;/	THEN
;/
;/;
	ret		# 3049 c3 
;/
;/' SEARCH-WORDLIST1 ->DEFER SEARCH-WORDLIST


SEARCHsubWORDLIST:
	call	DOVECT	# 304a e8 4 e0 ff ff 

	DD 0x2FF7
	DB 0x0,0x0,0x0,0x0
;/
;/: SFIND ( addr len --- addr len 0| xt 1|xt -1 )
;/\ Search all word lists in the search order for the name in the
;/\ counted string at c-addr. If not found return the name address and 0.
;/\ If found return the execution token xt and -1 if the word is non-immediate
;/\ and 1 if the word is immediate.
;/\ ." SFIND=<"
;/  CONTEXT

SFIND:
/*	sub	$0x04,%esi	# 3057 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 305a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 305d 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
;/  BEGIN	DUP @ \ DUP H.
	call	dup	# 3062 e8 1 d1 ff ff 
	call	load	# 3067 e8 58 d1 ff ff 
;/  WHILE	>R
	test	%eax,%eax	# 306c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 306e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3071 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SFIND+0x70 	# 3075 	*/.byte 0xF,0x84,0x4C,0x0,0x0,0x0
	Push	%rax	# 307b 50 
	call	drop	# 307c e8 fb d0 ff ff 
;/	2DUP  R@  @  SEARCH-WORDLIST ?DUP
	call	_2DUP	# 3081 e8 1 e3 ff ff 
	call	dup	# 3086 e8 dd d0 ff ff 
/*	mov	(%rsp),%eax	# 308b 	*/.byte 0x8B,0x4,0x24
	call	load	# 308e e8 31 d1 ff ff 
	call	SEARCHsubWORDLIST	# 3093 e8 b2 ff ff ff 
	call	queDUP	# 3098 e8 e df ff ff 
;/	IF    RDROP 2NIP EXIT \ Exit if found.
	test	%eax,%eax	# 309d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 309f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 30a2 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SFIND+0x60 	# 30a6 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 30ac 	*/.byte 0x48,0x8D,0x64,0x24,0x8
	call	_2NIP	# 30b1 e8 48 df ff ff 
	ret		# 30b6 c3 
;/	THEN
;/	R> CELL+
	call	dup	# 30b7 e8 ac d0 ff ff 
	pop	%rax	# 30bc 58 
/*	inc	%eax	# 30bd 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30bf 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30c1 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30c3 	*/.byte 0xFF,0xC0
;/  REPEAT @
	jmp	SFIND+0xb 	# 30c5 eb 9b 
	call	load	# 30c7 e8 f8 d0 ff ff 
;/;
	ret		# 30cc c3 
;/
;/: ?STACK ( -> ) \ 
;/ SP@ SP0 @ SWAP U< IF SP0 @ SP! -4 THROW THEN


queSTACK:
	call	SPload	# 30cd e8 1 e1 ff ff 
/*	sub	$0x04,%esi	# 30d2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 30d5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 30d8 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 30dd e8 e2 d0 ff ff 
	call	swap	# 30e2 e8 a9 d0 ff ff 
	call	Uless	# 30e7 e8 3 e0 ff ff 
	test	%eax,%eax	# 30ec 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 30ee 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 30f1 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queSTACK+0x53 	# 30f5 	*/.byte 0xF,0x84,0x25,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 30fb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 30fe 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 3101 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 3106 e8 b9 d0 ff ff 
	call	SPsave	# 310b e8 cf e0 ff ff 
/*	sub	$0x04,%esi	# 3110 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3113 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFC,%eax	# 3116 	*/.byte 0xB8,0xFC,0xFF,0xFF,0xFF
	call	THROW	# 311b e8 d6 e6 ff ff 
;/\  SP@ HERE - 0xE00 U< IF ." STACK: MAM" ABORT THEN
;/;
	ret		# 3120 c3 
;/
;/' NOOP ->DEFER MEM_TST


MEM_TST:
	call	DOVECT	# 3121 e8 2d df ff ff 

	DD 0xFB3
	DB 0x0,0x0,0x0,0x0
;/
;/: INTERPRET_ ( -> ) \ 
;/\  '+' EMIT \ CR ." s=" SOURCE TYPE
;/  SAVEERR? ON

INTERPRET_:
/*	sub	$0x04,%esi	# 312e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3131 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 3134 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	ON	# 3139 e8 41 df ff ff 
;/  BEGIN
;/	PARSE-NAME  
	call	PARSEsubNAME	# 313e e8 5e fd ff ff 
;/\ ." <" 2DUP  TYPE ." >"
;/  DUP
	call	dup	# 3143 e8 20 d0 ff ff 
;/  WHILE
	test	%eax,%eax	# 3148 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 314a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 314d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x86 	# 3151 	*/.byte 0xF,0x84,0x5D,0x0,0x0,0x0
;/ SFIND ?DUP
	call	SFIND	# 3157 e8 fb fe ff ff 
	call	queDUP	# 315c e8 4a de ff ff 
;/	IF     STATE @ =
	test	%eax,%eax	# 3161 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3163 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3166 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x7a 	# 316a 	*/.byte 0xF,0x84,0x38,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3170 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3173 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3176 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 317b e8 44 d0 ff ff 
	call	equ	# 3180 e8 21 df ff ff 
;/		IF COMPILE,
	test	%eax,%eax	# 3185 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3187 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 318a 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x70 	# 318e 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COMPILEcom	# 3194 e8 94 f3 ff ff 
;/		ELSE EXECUTE
/*	jmp	INTERPRET_+0x75 	# 3199 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	execute	# 319e e8 b9 d2 ff ff 
;/		THEN
;/	ELSE
/*	jmp	INTERPRET_+0x7f 	# 31a3 	*/.byte 0xE9,0x5,0x0,0x0,0x0
;/ 	?SLITERAL
	call	queSLITERAL	# 31a8 e8 9b f9 ff ff 
;/        THEN
;/
;/    ?STACK \  MEM_TST \  CACHBREAK
	call	queSTACK	# 31ad e8 1b ff ff ff 
;/  REPEAT 2DROP
	jmp	INTERPRET_+0x10 	# 31b2 eb 8a 
	call	_2DROP	# 31b4 e8 c3 e1 ff ff 
;/;
	ret		# 31b9 c3 
;/
;/
;/\ - &INTERPRET_ VARIABLE  &INTERPRET_
;/
;/\ CREATE IIII ' INTERPRET_ ,
;/\ CREATE &INTERPRET ' INTERPRET_ ,
;/\ : INTERPRET &INTERPRET PERFORM ;
;/' INTERPRET_ ->DEFER INTERPRET


INTERPRET:
	call	DOVECT	# 31ba e8 94 de ff ff 

	DD 0x312E
	DB 0x0,0x0,0x0,0x0
;/
;/: .ID ( NFA -- )   COUNT TYPE ;

dotID:
	call	COUNT	# 31c7 e8 c1 de ff ff 
	call	TYPE	# 31cc e8 3c e1 ff ff 
	ret		# 31d1 c3 
;/
;/VARIABLE ID_SHIFT

	DB 0x0,0x0,0x0,0x0
;/: ID_SHIFT@ ID_SHIFT @ ;

ID_SHIFTload:
/*	sub	$0x04,%esi	# 31d6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 31d9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x31D2,%eax	# 31dc 	*/.byte 0xB8,0xD2,0x31,0x0,0x0
	call	load	# 31e1 e8 de cf ff ff 
	ret		# 31e6 c3 
;/
;/\ : JKEY#  #JKEY >CPF WPF> ;
;/\ : GKEY#  JKEY#  DUP $200 AND ID_SHIFT ! $1FF AND ;
;/\ : GKEY?#  #GKEY? >CPF PF> ;
;/
;/0 VALUE UTT?


UTTque:
	call	DOVALUE	# 31e7 e8 6f de ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/: ACCEPT1 ( C-ADDR +N -- +N' ) \ GET LINE FROM TERM'L
;/   OVER + 1- OVER      \ SA EA A

ACCEPT1:
	call	over	# 31f0 e8 ab cf ff ff 
	call	add	# 31f5 e8 c2 ce ff ff 
/*	dec	%eax	# 31fa 	*/.byte 0xFF,0xC8
	call	over	# 31fc e8 9f cf ff ff 
;/   BEGIN
;/ KEY       \ SA EA A C
	call	KEY	# 3201 e8 21 e1 ff ff 
;/   DUP $D <>
	call	dup	# 3206 e8 5d cf ff ff 
/*	sub	$0x04,%esi	# 320b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 320e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 3211 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	lessgreat	# 3216 e8 c3 de ff ff 
;/  OVER $A <> AND
	call	over	# 321b e8 80 cf ff ff 
/*	sub	$0x04,%esi	# 3220 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3223 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 3226 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	lessgreat	# 322b e8 ae de ff ff 
	call	and	# 3230 e8 af ce ff ff 
;/  WHILE
	test	%eax,%eax	# 3235 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3237 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 323a 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x1ef 	# 323e 	*/.byte 0xF,0x84,0x9B,0x1,0x0,0x0
;/       DUP 27 = IF  DROP DUP C@ EMIT  ELSE
	call	dup	# 3244 e8 1f cf ff ff 
/*	sub	$0x04,%esi	# 3249 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 324c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1B,%eax	# 324f 	*/.byte 0xB8,0x1B,0x0,0x0,0x0
	call	equ	# 3254 e8 4d de ff ff 
	test	%eax,%eax	# 3259 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 325b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 325e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x91 	# 3262 	*/.byte 0xF,0x84,0x19,0x0,0x0,0x0
	call	drop	# 3268 e8 f cf ff ff 
	call	dup	# 326d e8 f6 ce ff ff 
	call	cload	# 3272 e8 59 cf ff ff 
	call	EMIT	# 3277 e8 9e e0 ff ff 
/*	jmp	ACCEPT1+0x1de 	# 327c 	*/.byte 0xE9,0x4D,0x1,0x0,0x0
;/       DUP EMIT
	call	dup	# 3281 e8 e2 ce ff ff 
	call	EMIT	# 3286 e8 8f e0 ff ff 
;/       DUP   8  = IF $20 EMIT EMIT
	call	dup	# 328b e8 d8 ce ff ff 
/*	sub	$0x04,%esi	# 3290 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3293 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 3296 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	equ	# 329b e8 6 de ff ff 
	test	%eax,%eax	# 32a0 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 32a2 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 32a5 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0xf5 	# 32a9 	*/.byte 0xF,0x84,0x36,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 32af 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 32b2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 32b5 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	EMIT	# 32ba e8 5b e0 ff ff 
	call	EMIT	# 32bf e8 56 e0 ff ff 
;/                     2- >R OVER 1- R> UMAX ELSE
/*	dec	%eax	# 32c4 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 32c6 	*/.byte 0xFF,0xC8
	Push	%rax	# 32c8 50 
	call	drop	# 32c9 e8 ae ce ff ff 
	call	over	# 32ce e8 cd ce ff ff 
/*	dec	%eax	# 32d3 	*/.byte 0xFF,0xC8
	call	dup	# 32d5 e8 8e ce ff ff 
	pop	%rax	# 32da 58 
	call	UMAX	# 32db e8 5 dd ff ff 
/*	jmp	ACCEPT1+0x1de 	# 32e0 	*/.byte 0xE9,0xE9,0x0,0x0,0x0
;/       DUP   $7F  = IF $20 EMIT EMIT
	call	dup	# 32e5 e8 7e ce ff ff 
/*	sub	$0x04,%esi	# 32ea 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 32ed 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7F,%eax	# 32f0 	*/.byte 0xB8,0x7F,0x0,0x0,0x0
	call	equ	# 32f5 e8 ac dd ff ff 
	test	%eax,%eax	# 32fa 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 32fc 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 32ff 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x14f 	# 3303 	*/.byte 0xF,0x84,0x36,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3309 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 330c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 330f 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	EMIT	# 3314 e8 1 e0 ff ff 
	call	EMIT	# 3319 e8 fc df ff ff 
;/                     2- >R OVER 1- R> UMAX ELSE
/*	dec	%eax	# 331e 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 3320 	*/.byte 0xFF,0xC8
	Push	%rax	# 3322 50 
	call	drop	# 3323 e8 54 ce ff ff 
	call	over	# 3328 e8 73 ce ff ff 
/*	dec	%eax	# 332d 	*/.byte 0xFF,0xC8
	call	dup	# 332f e8 34 ce ff ff 
	pop	%rax	# 3334 58 
	call	UMAX	# 3335 e8 ab dc ff ff 
/*	jmp	ACCEPT1+0x1de 	# 333a 	*/.byte 0xE9,0x8F,0x0,0x0,0x0
;/
;/       DUP 9  = IF  DROP DUP 8 SPACE
	call	dup	# 333f e8 24 ce ff ff 
/*	sub	$0x04,%esi	# 3344 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3347 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 334a 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	equ	# 334f e8 52 dd ff ff 
	test	%eax,%eax	# 3354 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3356 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3359 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x1d4 	# 335d 	*/.byte 0xF,0x84,0x61,0x0,0x0,0x0
	call	drop	# 3363 e8 14 ce ff ff 
	call	dup	# 3368 e8 fb cd ff ff 
/*	sub	$0x04,%esi	# 336d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3370 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 3373 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	SPACE	# 3378 e8 8a e1 ff ff 
;/                    >R OVER R>    \ SA EA SA A
	Push	%rax	# 337d 50 
	call	drop	# 337e e8 f9 cd ff ff 
	call	over	# 3383 e8 18 ce ff ff 
	call	dup	# 3388 e8 db cd ff ff 
	pop	%rax	# 338d 58 
;/                    TUCK  -   \ SA EA SA A-SA
	call	TUCK	# 338e e8 ff df ff ff 
	call	sub	# 3393 e8 38 cd ff ff 
;/                    8 / 1+ 8 * +  ELSE
/*	sub	$0x04,%esi	# 3398 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 339b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 339e 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	rsl	# 33a3 e8 5a df ff ff 
/*	inc	%eax	# 33a8 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 33aa 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 33ad 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 33b0 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	mul	# 33b5 e8 5a dd ff ff 
	call	add	# 33ba e8 fd cc ff ff 
/*	jmp	ACCEPT1+0x1de 	# 33bf 	*/.byte 0xE9,0xA,0x0,0x0,0x0
;/	OVER  C! THEN THEN THEN   THEN
	call	over	# 33c4 e8 d7 cd ff ff 
	call	csave	# 33c9 e8 2a ce ff ff 
;/	1+ OVER UMIN  \ SA EA A
/*	inc	%eax	# 33ce 	*/.byte 0xFF,0xC0
	call	over	# 33d0 e8 cb cd ff ff 
	call	UMIN	# 33d5 e8 f5 db ff ff 
;/   REPEAT                          \ SA EA A C
/*	jmp	ACCEPT1+0x11 	# 33da 	*/.byte 0xE9,0x22,0xFE,0xFF,0xFF
;/
;/   DROP NIP SWAP -
	call	drop	# 33df e8 98 cd ff ff 
	call	NIP	# 33e4 e8 e2 dc ff ff 
	call	swap	# 33e9 e8 a2 cd ff ff 
	call	sub	# 33ee e8 dd cc ff ff 
;/
;/ CR ;
	call	CR	# 33f3 e8 b5 e4 ff ff 
	ret		# 33f8 c3 
;/
;/' ACCEPT1 ->DEFER ACCEPT


ACCEPT:
	call	DOVECT	# 33f9 e8 55 dc ff ff 

	DD 0x31F0
	DB 0x0,0x0,0x0,0x0
;/
;/: QUERY	( -- )
;/
;/	TIB 180 ACCEPT #TIB !

QUERY:
	call	TIB	# 3406 e8 9d f8 ff ff 
/*	sub	$0x04,%esi	# 340b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 340e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB4,%eax	# 3411 	*/.byte 0xB8,0xB4,0x0,0x0,0x0
	call	ACCEPT	# 3416 e8 de ff ff ff 
/*	sub	$0x04,%esi	# 341b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 341e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 3421 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 3426 e8 b5 cd ff ff 
;/	0 >IN !  0 SOURCE + C! ;
/*	sub	$0x04,%esi	# 342b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 342e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 3431 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3436 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3439 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 343c 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 3441 e8 9a cd ff ff 
/*	sub	$0x04,%esi	# 3446 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3449 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 344c 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	SOURCE	# 3451 e8 5b f8 ff ff 
	call	add	# 3456 e8 61 cc ff ff 
	call	csave	# 345b e8 98 cd ff ff 
	ret		# 3460 c3 
;/
;/
;/: OK..  ." OK" CR ;


OKdotdot:
/*	jmp	OKdotdot+0x8 	# 3461 	*/.byte 0xE9,0x3,0x0,0x0,0x0

	DB 0x2,0x4F
	DB 0x4B

/*	sub	$0x04,%esi	# 3469 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 346c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3466,%eax	# 346f 	*/.byte 0xB8,0x66,0x34,0x0,0x0
	call	COUNT	# 3474 e8 14 dc ff ff 
	call	TYPE	# 3479 e8 8f de ff ff 
	call	CR	# 347e e8 2a e4 ff ff 
	ret		# 3483 c3 
;/' OK.. ->DEFER OK.


OKdot:
	call	DOVECT	# 3484 e8 ca db ff ff 

	DD 0x3461
	DB 0x0,0x0,0x0
	DB 0x0
;/
;/' NOOP ->DEFER <PRE>

lessPREgreat:
	call	DOVECT	# 3491 e8 bd db ff ff 

	DD 0xFB3
	DB 0x0,0x0,0x0,0x0
;/
;/: REFILL ( -- flag ) \ 94 FILE EXT
;/  QUERY TRUE

REFILL:
	call	QUERY	# 349e e8 63 ff ff ff 
/*	sub	$0x04,%esi	# 34a3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34a6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 34a9 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
;/;
	ret		# 34ae c3 
;/
;/: EVALUATE ( i*x c-addr u -- j*x ) \ 94
;/  SOURCE-ID >R SOURCE 2>R >IN @ >R


EVALUATE:
	call	SOURCEsubID	# 34af e8 eb f7 ff ff 
	Push	%rax	# 34b4 50 
	call	drop	# 34b5 e8 c2 cc ff ff 
	call	SOURCE	# 34ba e8 f2 f7 ff ff 
	call	_2greatR	# 34bf e8 c1 dc ff ff 
/*	sub	$0x04,%esi	# 34c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 34ca 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 34cf e8 f0 cc ff ff 
	Push	%rax	# 34d4 50 
	call	drop	# 34d5 e8 a2 cc ff ff 
;/  -1 TO SOURCE-ID
/*	sub	$0x04,%esi	# 34da 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34dd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 34e0 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 34e5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34e8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CA4,%eax	# 34eb 	*/.byte 0xB8,0xA4,0x2C,0x0,0x0
	call	save	# 34f0 e8 eb cc ff ff 
;/  SOURCE! >IN 0!
	call	SOURCEsave	# 34f5 e8 cd f7 ff ff 
/*	sub	$0x04,%esi	# 34fa 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34fd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 3500 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	OFF	# 3505 e8 67 db ff ff 
;/    ['] INTERPRET CATCH
/*	sub	$0x04,%esi	# 350a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 350d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x31BA,%eax	# 3510 	*/.byte 0xB8,0xBA,0x31,0x0,0x0
	call	CATCH	# 3515 e8 ac e2 ff ff 
;/  R> >IN ! 2R> SOURCE! R> TO SOURCE-ID
	call	dup	# 351a e8 49 cc ff ff 
	pop	%rax	# 351f 58 
/*	sub	$0x04,%esi	# 3520 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3523 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 3526 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 352b e8 b0 cc ff ff 
	call	_2Rgreat	# 3530 e8 1e dc ff ff 
	call	SOURCEsave	# 3535 e8 8d f7 ff ff 
	call	dup	# 353a e8 29 cc ff ff 
	pop	%rax	# 353f 58 
/*	sub	$0x04,%esi	# 3540 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3543 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CA4,%eax	# 3546 	*/.byte 0xB8,0xA4,0x2C,0x0,0x0
	call	save	# 354b e8 90 cc ff ff 
;/  THROW
	call	THROW	# 3550 e8 a1 e2 ff ff 
;/;
	ret		# 3555 c3 
;/
;/: QUIT
;/ BEGIN  REFILL


QUIT:
	call	REFILL	# 3556 e8 43 ff ff ff 
;/ WHILE  INTERPRET OK.
	test	%eax,%eax	# 355b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 355d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3560 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	QUIT+0x20 	# 3564 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	INTERPRET	# 356a e8 4b fc ff ff 
	call	OKdot	# 356f e8 10 ff ff ff 
;/ REPEAT ;
	jmp	QUIT	# 3574 eb e0 
	ret		# 3576 c3 
;/
;/T: ] STATE ON ;


yc:
/*	sub	$0x04,%esi	# 3577 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 357a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 357d 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	ON	# 3582 e8 f8 da ff ff 
	ret		# 3587 c3 
;/T: [ STATE OFF ; IMMEDIATE


xc:
/*	sub	$0x04,%esi	# 3588 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 358b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 358e 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	OFF	# 3593 e8 d9 da ff ff 
	ret		# 3598 c3 
;/
;/ VARIABLE BYE_FLG

	DB 0x0,0x0,0x0,0x0
;/
;/\ DP><DDP
;/
;/444 CONSTANT  CFNAME_SIZE
;/ CREATE CURFILENAME 0 , CFNAME_SIZE 255 + ALLOT
	DD 0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DB 0x0,0x0,0x0,0x0,0x0,0x0,0x0
;/ CREATE ERRFILENAME 0 , CFNAME_SIZE 255 + ALLOT
	DD 0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DB 0x0,0x0,0x0,0x0
	DB 0x0,0x0,0x0
;/
;/\ DP><DDP
;/
;/VARIABLE CURSTR
	DB 0x0,0x0,0x0,0x0
;/
;/T: SAVEERR
;/	DUP  SAVEERR? @ AND

SAVEERR:
	call	dup	# 3b27 e8 3c c6 ff ff 
/*	sub	$0x04,%esi	# 3b2c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b2f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 3b32 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	load	# 3b37 e8 88 c6 ff ff 
	call	and	# 3b3c e8 a3 c5 ff ff 
;/	IF 	SOURCE ERRTIB $! >IN_WORD @ ER>IN !
	test	%eax,%eax	# 3b41 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3b43 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3b46 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SAVEERR+0xc3 	# 3b4a 	*/.byte 0xF,0x84,0x9A,0x0,0x0,0x0
	call	SOURCE	# 3b50 e8 5c f1 ff ff 
/*	sub	$0x04,%esi	# 3b55 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b58 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3b5b 	*/.byte 0xB8,0x12,0xC,0x0,0x0
	call	dolsave	# 3b60 e8 bb db ff ff 
/*	sub	$0x04,%esi	# 3b65 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b68 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD15,%eax	# 3b6b 	*/.byte 0xB8,0x15,0xD,0x0,0x0
	call	load	# 3b70 e8 4f c6 ff ff 
/*	sub	$0x04,%esi	# 3b75 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b78 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD19,%eax	# 3b7b 	*/.byte 0xB8,0x19,0xD,0x0,0x0
	call	save	# 3b80 e8 5b c6 ff ff 
;/		SOURCE-ID ERR&S-ID ! CURSTR @ ERR-LINE ! SAVEERR? OFF
	call	SOURCEsubID	# 3b85 e8 15 f1 ff ff 
/*	sub	$0x04,%esi	# 3b8a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b8d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD1D,%eax	# 3b90 	*/.byte 0xB8,0x1D,0xD,0x0,0x0
	call	save	# 3b95 e8 46 c6 ff ff 
/*	sub	$0x04,%esi	# 3b9a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b9d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B23,%eax	# 3ba0 	*/.byte 0xB8,0x23,0x3B,0x0,0x0
	call	load	# 3ba5 e8 1a c6 ff ff 
/*	sub	$0x04,%esi	# 3baa 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bad 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD25,%eax	# 3bb0 	*/.byte 0xB8,0x25,0xD,0x0,0x0
	call	save	# 3bb5 e8 26 c6 ff ff 
/*	sub	$0x04,%esi	# 3bba 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bbd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 3bc0 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	OFF	# 3bc5 e8 a7 d4 ff ff 
;/		CURFILENAME COUNT ERRFILENAME $!
/*	sub	$0x04,%esi	# 3bca 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bcd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x359D,%eax	# 3bd0 	*/.byte 0xB8,0x9D,0x35,0x0,0x0
	call	COUNT	# 3bd5 e8 b3 d4 ff ff 
/*	sub	$0x04,%esi	# 3bda 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bdd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3860,%eax	# 3be0 	*/.byte 0xB8,0x60,0x38,0x0,0x0
	call	dolsave	# 3be5 e8 36 db ff ff 
;/	THEN
;/;
	ret		# 3bea c3 
;/
;/VARIABLE CCOUT&OUTPUT

	DB 0x0,0x0,0x0,0x0
;/VARIABLE CCOUTV_EMIT
	DB 0x0
	DB 0x0,0x0,0x0
;/VARIABLE CCOUTV_TYPE
	DB 0x0,0x0,0x0,0x0
;/
;/0 VALUE CCOUT_#

CCOUT_hash:
	call	DOVALUE	# 3bf7 e8 5f d4 ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/: ERROR_DO1
;/
;/	DUP 0= IF DROP BREAK

ERROR_DO1:
	call	dup	# 3c00 e8 63 c5 ff ff 
/*	sub	$0x01,%eax	# 3c05 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3c08 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3c0a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3c0c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3c0f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ERROR_DO1+0x1f 	# 3c13 	*/.byte 0xF,0x84,0x6,0x0,0x0,0x0
	call	drop	# 3c19 e8 5e c5 ff ff 
	ret		# 3c1e c3 
;/	SAVEERR
	call	SAVEERR	# 3c1f e8 3 ff ff ff 
;/	CR ERRTIB COUNT TYPE CR
	call	CR	# 3c24 e8 84 dc ff ff 
/*	sub	$0x04,%esi	# 3c29 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c2c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3c2f 	*/.byte 0xB8,0x12,0xC,0x0,0x0
	call	COUNT	# 3c34 e8 54 d4 ff ff 
	call	TYPE	# 3c39 e8 cf d6 ff ff 
	call	CR	# 3c3e e8 6a dc ff ff 
;/\ ER>IN @ BEGIN SPACE 1- DUP 0 MAX 0= UNTIL
;/	ERRTIB 1+ ER>IN @ $3F AND 0
/*	sub	$0x04,%esi	# 3c43 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c46 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3c49 	*/.byte 0xB8,0x12,0xC,0x0,0x0
/*	inc	%eax	# 3c4e 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 3c50 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c53 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD19,%eax	# 3c56 	*/.byte 0xB8,0x19,0xD,0x0,0x0
	call	load	# 3c5b e8 64 c5 ff ff 
/*	sub	$0x04,%esi	# 3c60 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c63 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3F,%eax	# 3c66 	*/.byte 0xB8,0x3F,0x0,0x0,0x0
	call	and	# 3c6b e8 74 c4 ff ff 
/*	sub	$0x04,%esi	# 3c70 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c73 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 3c76 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/   ?DO COUNT 9 = IF 9 EMIT ELSE SPACE THEN  LOOP DROP
	call	cbigqueDOcend	# 3c7b e8 92 d5 ff ff 
/*	add	%r13lB,%r8lB	# 3c80 	*/.byte 0x4D,0x0,0xE8
/*	add	$-0x2C,%al	# 3c83 	*/.byte 0x6,0xD4
/*	g4??	%edi	# 3c85 	*/.byte 0xFF,0xFF
/*	sub	$0x04,%esi	# 3c87 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c8a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 3c8d 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	equ	# 3c92 e8 f d4 ff ff 
	test	%eax,%eax	# 3c97 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3c99 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3c9c 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ERROR_DO1+0xbb 	# 3ca0 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3ca6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ca9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 3cac 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	EMIT	# 3cb1 e8 64 d6 ff ff 
/*	jmp	ERROR_DO1+0xc0 	# 3cb6 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	SPACE	# 3cbb e8 47 d8 ff ff 
/*	inc	(%rsp)	# 3cc0 	*/.byte 0xFF,0x4,0x24
/*	jNo	ERROR_DO1+0x82 	# 3cc3 	*/.byte 0xF,0x81,0xB9,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 3cc9 	*/.byte 0x8D,0x64,0x24,0x10
	call	drop	# 3ccd e8 aa c4 ff ff 
;/ ." ^" \ DROP
/*	jmp	ERROR_DO1+0xd9 	# 3cd2 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1
	DB 0x5E

/*	sub	$0x04,%esi	# 3cd9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3cdc 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3CD7,%eax	# 3cdf 	*/.byte 0xB8,0xD7,0x3C,0x0,0x0
	call	COUNT	# 3ce4 e8 a4 d3 ff ff 
	call	TYPE	# 3ce9 e8 1f d6 ff ff 
;/	CR ." ERR=" . 
	call	CR	# 3cee e8 ba db ff ff 
/*	jmp	ERROR_DO1+0xfd 	# 3cf3 	*/.byte 0xE9,0x5,0x0,0x0,0x0

	DB 0x4,0x45,0x52,0x52,0x3D

/*	sub	$0x04,%esi	# 3cfd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d00 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3CF8,%eax	# 3d03 	*/.byte 0xB8,0xF8,0x3C,0x0,0x0
	call	COUNT	# 3d08 e8 80 d3 ff ff 
	call	TYPE	# 3d0d e8 fb d5 ff ff 
	call	dot	# 3d12 e8 ed de ff ff 
;/	CR  SP0 @ SP!   STATE 0!
	call	CR	# 3d17 e8 91 db ff ff 
/*	sub	$0x04,%esi	# 3d1c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d1f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 3d22 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 3d27 e8 98 c4 ff ff 
	call	SPsave	# 3d2c e8 ae d4 ff ff 
/*	sub	$0x04,%esi	# 3d31 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d34 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3d37 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	OFF	# 3d3c e8 30 d3 ff ff 
;/;
	ret		# 3d41 c3 
;/
;/' ERROR_DO1 ->DEFER ERROR_DO


ERROR_DO:
	call	DOVECT	# 3d42 e8 c d3 ff ff 

	DD 0x3C00
	DB 0x0,0x0,0x0,0x0
;/
;/: MAIN_CYCLE
;/ BEGIN	[COMPILE] [

MAIN_CYCLE:
	call	xc	# 3d4f e8 34 f8 ff ff 
;/	&?MINUS 0!
/*	sub	$0x04,%esi	# 3d54 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d57 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x231A,%eax	# 3d5a 	*/.byte 0xB8,0x1A,0x23,0x0,0x0
	call	OFF	# 3d5f e8 d d3 ff ff 
;/	['] QUIT CATCH
/*	sub	$0x04,%esi	# 3d64 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d67 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3556,%eax	# 3d6a 	*/.byte 0xB8,0x56,0x35,0x0,0x0
	call	CATCH	# 3d6f e8 52 da ff ff 
;/	DUP $2BAE = IF DROP BREAK
	call	dup	# 3d74 e8 ef c3 ff ff 
/*	sub	$0x04,%esi	# 3d79 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d7c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BAE,%eax	# 3d7f 	*/.byte 0xB8,0xAE,0x2B,0x0,0x0
	call	equ	# 3d84 e8 1d d3 ff ff 
	test	%eax,%eax	# 3d89 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3d8b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3d8e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	MAIN_CYCLE+0x4f 	# 3d92 	*/.byte 0xF,0x84,0x6,0x0,0x0,0x0
	call	drop	# 3d98 e8 df c3 ff ff 
	ret		# 3d9d c3 
;/	ERROR_DO
	call	ERROR_DO	# 3d9e e8 9f ff ff ff 
;/ AGAIN
	jmp	MAIN_CYCLE	# 3da3 eb aa 
;/;
	ret		# 3da5 c3 
;/
;/T: BYE $2BAE THROW ;


BYE:
/*	sub	$0x04,%esi	# 3da6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3da9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BAE,%eax	# 3dac 	*/.byte 0xB8,0xAE,0x2B,0x0,0x0
	call	THROW	# 3db1 e8 40 da ff ff 
	ret		# 3db6 c3 
;/
;/
;/T: ' PARSE-NAME SFIND 0= IF -13 THROW THEN  ; \ ???????


tic:
	call	PARSEsubNAME	# 3db7 e8 e5 f0 ff ff 
	call	SFIND	# 3dbc e8 96 f2 ff ff 
/*	sub	$0x01,%eax	# 3dc1 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3dc4 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3dc6 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3dc8 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3dcb 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	tic+0x2e 	# 3dcf 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3dd5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3dd8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF3,%eax	# 3ddb 	*/.byte 0xB8,0xF3,0xFF,0xFF,0xFF
	call	THROW	# 3de0 e8 11 da ff ff 
	ret		# 3de5 c3 
;/
;/T: ['] '  LIT, ; IMMEDIATE


xcticyc:
	call	tic	# 3de6 e8 cc ff ff ff 
	call	LITcom	# 3deb e8 32 e8 ff ff 
	ret		# 3df0 c3 
;/
;/: CHAR ( "<spaces>name" -- char ) \ 94
;/ PARSE-NAME DROP C@ ;


CHAR:
	call	PARSEsubNAME	# 3df1 e8 ab f0 ff ff 
	call	drop	# 3df6 e8 81 c3 ff ff 
	call	cload	# 3dfb e8 d0 c3 ff ff 
	ret		# 3e00 c3 
;/
;/: >S, ( addr u -- addr addr1 u )
;/  DP @ SWAP DUP ALLOT ;


greatScom:
	call	DP	# 3e01 e8 a2 d4 ff ff 
	call	load	# 3e06 e8 b9 c3 ff ff 
	call	swap	# 3e0b e8 80 c3 ff ff 
	call	dup	# 3e10 e8 53 c3 ff ff 
	call	ALLOT	# 3e15 e8 f5 d5 ff ff 
	ret		# 3e1a c3 
;/
;/T: S, ( addr u -- ) >S, CMOVE ;


Scom:
	call	greatScom	# 3e1b e8 e1 ff ff ff 
	call	CMOVE	# 3e20 e8 c7 d3 ff ff 
	ret		# 3e25 c3 
;/
;/: >S", ( addr u -- addr addr1 u ) 
;/ DUP C, >S,   ;


greatSdticcom:
	call	dup	# 3e26 e8 3d c3 ff ff 
	call	ccom	# 3e2b e8 44 c4 ff ff 
	call	greatScom	# 3e30 e8 cc ff ff ff 
	ret		# 3e35 c3 
;/
;/T: S", ( addr u -- ) 
;/  >S", CMOVE ;


Sdticcom:
	call	greatSdticcom	# 3e36 e8 eb ff ff ff 
	call	CMOVE	# 3e3b e8 ac d3 ff ff 
	ret		# 3e40 c3 
;/
;/DEFER SLIT,


SLITcom:
	call	DOVECT	# 3e41 e8 d d2 ff ff 

	DD 0x462E
	DB 0x0,0x0,0x0,0x0
;/T: S"	[CHAR] " PARSE

Sdtic:
/*	sub	$0x04,%esi	# 3e4e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3e51 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x22,%eax	# 3e54 	*/.byte 0xB8,0x22,0x0,0x0,0x0
	call	PARSE	# 3e59 e8 cc f0 ff ff 
;/	STATE @ IF SLIT, THEN ; IMMEDIATE
/*	sub	$0x04,%esi	# 3e5e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3e61 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3e64 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 3e69 e8 56 c3 ff ff 
	test	%eax,%eax	# 3e6e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3e70 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3e73 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	Sdtic+0x34 	# 3e77 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	SLITcom	# 3e7d e8 bf ff ff ff 
	ret		# 3e82 c3 
;/
;/: (ABORT'') ROT


cbigABORTticticcend:
	call	rot	# 3e83 e8 2c c3 ff ff 
;/ IF TYPE -2 THROW THEN
	test	%eax,%eax	# 3e88 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3e8a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3e8d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	cbigABORTticticcend+0x29 	# 3e91 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
	call	TYPE	# 3e97 e8 71 d4 ff ff 
/*	sub	$0x04,%esi	# 3e9c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3e9f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFE,%eax	# 3ea2 	*/.byte 0xB8,0xFE,0xFF,0xFF,0xFF
	call	THROW	# 3ea7 e8 4a d9 ff ff 
;/ 2DROP
	call	_2DROP	# 3eac e8 cb d4 ff ff 
;/;
	ret		# 3eb1 c3 
;/
;/T: ABORT"
;/	[COMPILE] S" ['] (ABORT'') COMPILE, ; IMMEDIATE


ABORTdtic:
	call	Sdtic	# 3eb2 e8 97 ff ff ff 
/*	sub	$0x04,%esi	# 3eb7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3eba 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3E83,%eax	# 3ebd 	*/.byte 0xB8,0x83,0x3E,0x0,0x0
	call	COMPILEcom	# 3ec2 e8 66 e6 ff ff 
	ret		# 3ec7 c3 
;/
;/: CRASH         ( -- ) 
;/ TRUE                ABORT" <- is an Uninitialized execution vector." 


CRASH:
/*	sub	$0x04,%esi	# 3ec8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ecb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 3ece 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	jmp	CRASH+0x39 	# 3ed3 	*/.byte 0xE9,0x29,0x0,0x0,0x0

	DD 0x202D3C28,0x61207369,0x6E55206E,0x74696E69,0x696C6169,0x2064657A,0x63657865,0x6F697475,0x6576206E
	DB 0x63,0x74,0x6F,0x72
	DB 0x2E

/*	sub	$0x04,%esi	# 3f01 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f04 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3ED8,%eax	# 3f07 	*/.byte 0xB8,0xD8,0x3E,0x0,0x0
	call	COUNT	# 3f0c e8 7c d1 ff ff 
	call	cbigABORTticticcend	# 3f11 e8 6d ff ff ff 
;/ ;
	ret		# 3f16 c3 
;/
;/' CRASH TO 'CRASH
;/
;/: ?COMP ( -> )
;/  STATE @ 0= IF -14 THROW THEN


queCOMP:
/*	sub	$0x04,%esi	# 3f17 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f1a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3f1d 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 3f22 e8 9d c2 ff ff 
/*	sub	$0x01,%eax	# 3f27 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3f2a 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3f2c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3f2e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3f31 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queCOMP+0x34 	# 3f35 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3f3b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f3e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF2,%eax	# 3f41 	*/.byte 0xB8,0xF2,0xFF,0xFF,0xFF
	call	THROW	# 3f46 e8 ab d8 ff ff 
;/;
	ret		# 3f4b c3 
;/
;/: WORD ( char "<chars>ccc<char>" -- c-addr ) \ 94
;/  PARSE PAD $!  PAD ;


WORD:
	call	PARSE	# 3f4c e8 d9 ef ff ff 
/*	sub	$0x04,%esi	# 3f51 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f54 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 3f57 	*/.byte 0xB8,0x35,0xE,0x0,0x0
	call	dolsave	# 3f5c e8 bf d7 ff ff 
/*	sub	$0x04,%esi	# 3f61 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f64 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 3f67 	*/.byte 0xB8,0x35,0xE,0x0,0x0
	ret		# 3f6c c3 
;/
;/
;/T: EXIT, $C3 C, ;


EXITcom:
/*	sub	$0x04,%esi	# 3f6d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f70 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC3,%eax	# 3f73 	*/.byte 0xB8,0xC3,0x0,0x0,0x0
	call	ccom	# 3f78 e8 f7 c2 ff ff 
	ret		# 3f7d c3 
;/
;/THS> CR  .( $18b ' EXIT, #THEADER EXIT ) 1 TO TLASTFLG
;/
;/: BRANCH, ( A -- ) \ ZZZZ IF  THEN
;/   0xE9 C,


BRANCHcom:
/*	sub	$0x04,%esi	# 3f7e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f81 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE9,%eax	# 3f84 	*/.byte 0xB8,0xE9,0x0,0x0,0x0
	call	ccom	# 3f89 e8 e6 c2 ff ff 
;/  DUP IF HERE 4 + - THEN ,  \  DP @ TO LAST-HERE
	call	dup	# 3f8e e8 d5 c1 ff ff 
	test	%eax,%eax	# 3f93 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3f95 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3f98 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	BRANCHcom+0x3e 	# 3f9c 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	HERE	# 3fa2 e8 7b e5 ff ff 
/*	sub	$0x04,%esi	# 3fa7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3faa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 3fad 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	add	# 3fb2 e8 5 c1 ff ff 
	call	sub	# 3fb7 e8 14 c1 ff ff 
	call	com	# 3fbc e8 6b c2 ff ff 
;/;
	ret		# 3fc1 c3 
;/
;/T: ?BRANCH, ( A -- )
;/   DROPZ,


queBRANCHcom:
	call	DROPZcom	# 3fc2 e8 34 d9 ff ff 
;/     0x0F C,  0x84 C,
/*	sub	$0x04,%esi	# 3fc7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3fca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 3fcd 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 3fd2 e8 9d c2 ff ff 
/*	sub	$0x04,%esi	# 3fd7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3fda 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x84,%eax	# 3fdd 	*/.byte 0xB8,0x84,0x0,0x0,0x0
	call	ccom	# 3fe2 e8 8d c2 ff ff 
;/  DUP IF HERE 4 + - THEN , \ DP @ TO LAST-HERE
	call	dup	# 3fe7 e8 7c c1 ff ff 
	test	%eax,%eax	# 3fec 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3fee 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3ff1 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queBRANCHcom+0x53 	# 3ff5 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	HERE	# 3ffb e8 22 e5 ff ff 
/*	sub	$0x04,%esi	# 4000 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4003 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4006 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	add	# 400b e8 ac c0 ff ff 
	call	sub	# 4010 e8 bb c0 ff ff 
	call	com	# 4015 e8 12 c2 ff ff 
;/;
	ret		# 401a c3 
;/
;/: >ORESOLVE1 ( A, N -- )
;/    HERE


greatORESOLVE1:
	call	HERE	# 401b e8 2 e5 ff ff 
;/    OVER -
	call	over	# 4020 e8 7b c1 ff ff 
	call	sub	# 4025 e8 a6 c0 ff ff 
;/    SWAP 4 - !
	call	swap	# 402a e8 61 c1 ff ff 
/*	sub	$0x04,%esi	# 402f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4032 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4035 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	sub	# 403a e8 91 c0 ff ff 
	call	save	# 403f e8 9c c1 ff ff 
;/;
	ret		# 4044 c3 
;/
;/: >ORESOLVE ( A, N -- )
;/ DUP	IF_FLAG =	IF   DROP >ORESOLVE1 BREAK


greatORESOLVE:
	call	dup	# 4045 e8 1e c1 ff ff 
/*	sub	$0x04,%esi	# 404a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 404d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4050 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	equ	# 4055 e8 4c d0 ff ff 
	test	%eax,%eax	# 405a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 405c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 405f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatORESOLVE+0x2f 	# 4063 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	drop	# 4069 e8 e c1 ff ff 
	call	greatORESOLVE1	# 406e e8 a8 ff ff ff 
	ret		# 4073 c3 
;/	HEAD_FLAG <>	IF -2007 THROW THEN \ ABORT" Conditionals not paired"
/*	sub	$0x04,%esi	# 4074 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4077 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 407a 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	lessgreat	# 407f e8 5a d0 ff ff 
	test	%eax,%eax	# 4084 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4086 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4089 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatORESOLVE+0x5e 	# 408d 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4093 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4096 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFF829,%eax	# 4099 	*/.byte 0xB8,0x29,0xF8,0xFF,0xFF
	call	THROW	# 409e e8 53 d7 ff ff 
;/		>ORESOLVE1
	call	greatORESOLVE1	# 40a3 e8 73 ff ff ff 
;/;
	ret		# 40a8 c3 
;/
;/T: ." [COMPILE] S" ['] TYPE COMPILE, ; IMMEDIATE


dotdtic:
	call	Sdtic	# 40a9 e8 a0 fd ff ff 
/*	sub	$0x04,%esi	# 40ae 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 40b1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x130D,%eax	# 40b4 	*/.byte 0xB8,0xD,0x13,0x0,0x0
	call	COMPILEcom	# 40b9 e8 6f e4 ff ff 
	ret		# 40be c3 
;/
;/: ALIGN-NOP ( n -- )
;/\ выровнять HERE на n и заполнить NOP
;/  HERE DUP ROT 2DUP


ALIGNsubNOP:
	call	HERE	# 40bf e8 5e e4 ff ff 
	call	dup	# 40c4 e8 9f c0 ff ff 
	call	rot	# 40c9 e8 e6 c0 ff ff 
	call	_2DUP	# 40ce e8 b4 d2 ff ff 
;/  MOD DUP IF - + ELSE 2DROP THEN
	call	MOD	# 40d3 e8 1f d2 ff ff 
	call	dup	# 40d8 e8 8b c0 ff ff 
	test	%eax,%eax	# 40dd 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 40df 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 40e2 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ALIGNsubNOP+0x3c 	# 40e6 	*/.byte 0xF,0x84,0xF,0x0,0x0,0x0
	call	sub	# 40ec e8 df bf ff ff 
	call	add	# 40f1 e8 c6 bf ff ff 
/*	jmp	ALIGNsubNOP+0x41 	# 40f6 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	_2DROP	# 40fb e8 7c d2 ff ff 
;/  OVER - DUP ALLOT 0x90 FILL
	call	over	# 4100 e8 9b c0 ff ff 
	call	sub	# 4105 e8 c6 bf ff ff 
	call	dup	# 410a e8 59 c0 ff ff 
	call	ALLOT	# 410f e8 fb d2 ff ff 
/*	sub	$0x04,%esi	# 4114 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4117 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x90,%eax	# 411a 	*/.byte 0xB8,0x90,0x0,0x0,0x0
	call	FILL	# 411f e8 71 d0 ff ff 
;/;
	ret		# 4124 c3 
;/
;/T: BEGIN ?COMP HERE BEGIN_FLAG ; IMMEDIATE


BEGIN:
	call	queCOMP	# 4125 e8 ed fd ff ff 
	call	HERE	# 412a e8 f3 e3 ff ff 
/*	sub	$0x04,%esi	# 412f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4132 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 4135 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	ret		# 413a c3 
;/T: UNTIL ?COMP BEGIN_FLAG <> IF -22 THROW THEN  ?BRANCH, ; IMMEDIATE


UNTIL:
	call	queCOMP	# 413b e8 d7 fd ff ff 
/*	sub	$0x04,%esi	# 4140 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4143 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 4146 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	lessgreat	# 414b e8 8e cf ff ff 
	test	%eax,%eax	# 4150 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4152 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4155 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	UNTIL+0x34 	# 4159 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 415f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4162 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 4165 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	THROW	# 416a e8 87 d6 ff ff 
	call	queBRANCHcom	# 416f e8 4e fe ff ff 
	ret		# 4174 c3 
;/T: AGAIN ?COMP BEGIN_FLAG <> IF -22 THROW THEN   BRANCH, ; IMMEDIATE


AGAIN:
	call	queCOMP	# 4175 e8 9d fd ff ff 
/*	sub	$0x04,%esi	# 417a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 417d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 4180 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	lessgreat	# 4185 e8 54 cf ff ff 
	test	%eax,%eax	# 418a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 418c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 418f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	AGAIN+0x34 	# 4193 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4199 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 419c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 419f 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	THROW	# 41a4 e8 4d d6 ff ff 
	call	BRANCHcom	# 41a9 e8 d0 fd ff ff 
	ret		# 41ae c3 
;/: AHEAD, HERE BRANCH,	HERE HEAD_FLAG ;


AHEADcom:
	call	HERE	# 41af e8 6e e3 ff ff 
	call	BRANCHcom	# 41b4 e8 c5 fd ff ff 
	call	HERE	# 41b9 e8 64 e3 ff ff 
/*	sub	$0x04,%esi	# 41be 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 41c1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 41c4 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	ret		# 41c9 c3 
;/T: AHEAD ?COMP	AHEAD, ; IMMEDIATE


AHEAD:
	call	queCOMP	# 41ca e8 48 fd ff ff 
	call	AHEADcom	# 41cf e8 db ff ff ff 
	ret		# 41d4 c3 
;/T: IF	?COMP	HERE ?BRANCH,	HERE  IF_FLAG ; IMMEDIATE


IF:
	call	queCOMP	# 41d5 e8 3d fd ff ff 
	call	HERE	# 41da e8 43 e3 ff ff 
	call	queBRANCHcom	# 41df e8 de fd ff ff 
	call	HERE	# 41e4 e8 39 e3 ff ff 
/*	sub	$0x04,%esi	# 41e9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 41ec 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 41ef 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	ret		# 41f4 c3 
;/T: THEN ( A, N -- ) ?COMP   >ORESOLVE ; IMMEDIATE


THEN:
	call	queCOMP	# 41f5 e8 1d fd ff ff 
	call	greatORESOLVE	# 41fa e8 46 fe ff ff 
	ret		# 41ff c3 
;/T: ELSE   ( BO BI ADDR ? -- 0 0 ADDR1 ?1 )
;/  [COMPILE] AHEAD CS-SWAP [COMPILE] THEN ; IMMEDIATE


ELSE:
	call	AHEAD	# 4200 e8 c5 ff ff ff 
	call	CSsubSWAP	# 4205 e8 ff cd ff ff 
	call	THEN	# 420a e8 e6 ff ff ff 
	ret		# 420f c3 
;/
;/T: WHILE  [COMPILE] IF  CS-SWAP ; IMMEDIATE


WHILE:
	call	IF	# 4210 e8 c0 ff ff ff 
	call	CSsubSWAP	# 4215 e8 ef cd ff ff 
	ret		# 421a c3 
;/T: REPEAT [COMPILE] AGAIN [COMPILE] THEN ; IMMEDIATE


REPEAT:
	call	AGAIN	# 421b e8 55 ff ff ff 
	call	THEN	# 4220 e8 d0 ff ff ff 
	ret		# 4225 c3 
;/
;/VARIABLE 'LEAVE ( --- a-addr)

	DB 0x0,0x0
	DB 0x0,0x0
;/\ This variable is used for LEAVE address resolution.
;/
;/T: LEAVE ( --- )
;/\ Runtime: leave the matching DO LOOP immediately.
;/\ All places where a leave address for the loop is needed are in a linked
;/\ list, starting with 'LEAVE variable, the other links in the cells where
;/\ the leave addresses will come.
;/  ['] (LEAVE) COMPILE,

LEAVE:
/*	sub	$0x04,%esi	# 422a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 422d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1242,%eax	# 4230 	*/.byte 0xB8,0x42,0x12,0x0,0x0
	call	COMPILEcom	# 4235 e8 f3 e2 ff ff 
;/	HERE 'LEAVE @ DUP IF OVER - NEGATE THEN
	call	HERE	# 423a e8 e3 e2 ff ff 
/*	sub	$0x04,%esi	# 423f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4242 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 4245 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	load	# 424a e8 75 bf ff ff 
	call	dup	# 424f e8 14 bf ff ff 
	test	%eax,%eax	# 4254 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4256 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4259 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	LEAVE+0x45 	# 425d 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	over	# 4263 e8 38 bf ff ff 
	call	sub	# 4268 e8 63 be ff ff 
/*		neg	%eax	# 426d 	*/.byte 0xF7,0xD8
;/	W, 'LEAVE ! \   0 TO LASTPTC 
	call	wcom	# 426f e8 dc bf ff ff 
/*	sub	$0x04,%esi	# 4274 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4277 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 427a 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	save	# 427f e8 5c bf ff ff 
;/; IMMEDIATE
	ret		# 4284 c3 
;/
;/T: DO            \ Run: n1|u1 n2|u2 -- ; R: -- loop-sys           6.1.1240
;/\ *G Begin a *\fo{DO ... LOOP} construct. Takes the end-value and
;/\ ** start-value from the stack.
;/  ['] (DO) COMPILE,


DO:
/*	sub	$0x04,%esi	# 4285 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4288 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1250,%eax	# 428b 	*/.byte 0xB8,0x50,0x12,0x0,0x0
	call	COMPILEcom	# 4290 e8 98 e2 ff ff 
;/  'LEAVE @ 'LEAVE 0!
/*	sub	$0x04,%esi	# 4295 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4298 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 429b 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	load	# 42a0 e8 1f bf ff ff 
/*	sub	$0x04,%esi	# 42a5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42a8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 42ab 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	OFF	# 42b0 e8 bc cd ff ff 
;/ HERE 3
	call	HERE	# 42b5 e8 68 e2 ff ff 
/*	sub	$0x04,%esi	# 42ba 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42bd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 42c0 	*/.byte 0xB8,0x3,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 42c5 c3 
;/
;/T: ?DO           \ Run: n1|u1 n2|u2 -- ; R: -- | loop-sys ; 6.2.0620
;/\ *G Compile a *\fo{DO} which will only begin loop execution if
;/\ ** the loop parameters do not specify an interation count of 0.
;/  ['] (?DO) COMPILE,


queDO:
/*	sub	$0x04,%esi	# 42c6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42c9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1212,%eax	# 42cc 	*/.byte 0xB8,0x12,0x12,0x0,0x0
	call	COMPILEcom	# 42d1 e8 57 e2 ff ff 
;/  'LEAVE @ HERE 0 W, 'LEAVE ! HERE 3
/*	sub	$0x04,%esi	# 42d6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42d9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 42dc 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	load	# 42e1 e8 de be ff ff 
	call	HERE	# 42e6 e8 37 e2 ff ff 
/*	sub	$0x04,%esi	# 42eb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42ee 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 42f1 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	wcom	# 42f6 e8 55 bf ff ff 
/*	sub	$0x04,%esi	# 42fb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42fe 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 4301 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	save	# 4306 e8 d5 be ff ff 
	call	HERE	# 430b e8 12 e2 ff ff 
/*	sub	$0x04,%esi	# 4310 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4313 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 4316 	*/.byte 0xB8,0x3,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 431b c3 
;/
;/: RESOLVE-LEAVE
;/\ Resolve the references to the leave addresses of the loop.
;/\ EXIT
;/          'LEAVE @


RESOLVEsubLEAVE:
/*	sub	$0x04,%esi	# 431c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 431f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 4322 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	load	# 4327 e8 98 be ff ff 
;/        BEGIN DUP
	call	dup	# 432c e8 37 be ff ff 
;/	WHILE
	test	%eax,%eax	# 4331 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4333 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4336 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	RESOLVEsubLEAVE+0x73 	# 433a 	*/.byte 0xF,0x84,0x4F,0x0,0x0,0x0
;/    DUP DUP
	call	dup	# 4340 e8 23 be ff ff 
	call	dup	# 4345 e8 1e be ff ff 
;/    W@ DUP      \ alv alv alv@ alv@
	call	Wload	# 434a e8 f6 cb ff ff 
	call	dup	# 434f e8 14 be ff ff 
;/    IF -  OVER	\ alv alv@-alv	alv
	test	%eax,%eax	# 4354 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4356 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4359 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	RESOLVEsubLEAVE+0x56 	# 435d 	*/.byte 0xF,0x84,0xF,0x0,0x0,0x0
	call	sub	# 4363 e8 68 bd ff ff 
	call	over	# 4368 e8 33 be ff ff 
;/    ELSE  SWAP  \ alv  0	alv
/*	jmp	RESOLVEsubLEAVE+0x5b 	# 436d 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	swap	# 4372 e8 19 be ff ff 
;/    THEN  HERE - NEGATE  \ alv  alv' here-alv
	call	HERE	# 4377 e8 a6 e1 ff ff 
	call	sub	# 437c e8 4f bd ff ff 
/*		neg	%eax	# 4381 	*/.byte 0xF7,0xD8
;/    ROT W!  \ alv'
	call	rot	# 4383 e8 2c be ff ff 
	call	Wsave	# 4388 e8 bd cb ff ff 
;/
;/	REPEAT DROP ;
	jmp	RESOLVEsubLEAVE+0x10 	# 438d eb 9d 
	call	drop	# 438f e8 e8 bd ff ff 
	ret		# 4394 c3 
;/
;/T: LOOP          \ Run: -- ; R: loop-sys1 -- | loop-sys2         6.1.1800
;/\ *G The closing statement of a *\fo{DO ... LOOP} construct.
;/\ ** Increments the index and terminates when the index crosses
;/\ ** the limit.
;/  3 ?PAIRS


LOOP:
/*	sub	$0x04,%esi	# 4395 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4398 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 439b 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	quePAIRS	# 43a0 e8 99 e8 ff ff 
;/  $4FF W, $24 C, \ inc dword [esp]
/*	sub	$0x04,%esi	# 43a5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43a8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4FF,%eax	# 43ab 	*/.byte 0xB8,0xFF,0x4,0x0,0x0
	call	wcom	# 43b0 e8 9b be ff ff 
/*	sub	$0x04,%esi	# 43b5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43b8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 43bb 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 43c0 e8 af be ff ff 
;/  HERE -
	call	HERE	# 43c5 e8 58 e1 ff ff 
	call	sub	# 43ca e8 1 bd ff ff 
;/  6 - $F C, $81 C, , \ jno near
/*	sub	$0x04,%esi	# 43cf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43d2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x6,%eax	# 43d5 	*/.byte 0xB8,0x6,0x0,0x0,0x0
	call	sub	# 43da e8 f1 bc ff ff 
/*	sub	$0x04,%esi	# 43df 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43e2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 43e5 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 43ea e8 85 be ff ff 
/*	sub	$0x04,%esi	# 43ef 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43f2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x81,%eax	# 43f5 	*/.byte 0xB8,0x81,0x0,0x0,0x0
	call	ccom	# 43fa e8 75 be ff ff 
	call	com	# 43ff e8 28 be ff ff 
;/  $1024648D , \ lea rsp, 16 [rsp]
/*	sub	$0x04,%esi	# 4404 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4407 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1024648D,%eax	# 440a 	*/.byte 0xB8,0x8D,0x64,0x24,0x10
	call	com	# 440f e8 18 be ff ff 
;/	." <"  RESOLVE-LEAVE ." >"
/*	jmp	LOOP+0x86 	# 4414 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3C

/*	sub	$0x04,%esi	# 441b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 441e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4419,%eax	# 4421 	*/.byte 0xB8,0x19,0x44,0x0,0x0
	call	COUNT	# 4426 e8 62 cc ff ff 
	call	TYPE	# 442b e8 dd ce ff ff 
	call	RESOLVEsubLEAVE	# 4430 e8 e7 fe ff ff 
/*	jmp	LOOP+0xa7 	# 4435 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3E

/*	sub	$0x04,%esi	# 443c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 443f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x443A,%eax	# 4442 	*/.byte 0xB8,0x3A,0x44,0x0,0x0
	call	COUNT	# 4447 e8 41 cc ff ff 
	call	TYPE	# 444c e8 bc ce ff ff 
;/	'LEAVE !
/*	sub	$0x04,%esi	# 4451 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4454 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 4457 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	save	# 445c e8 7f bd ff ff 
;/ ; IMMEDIATE
	ret		# 4461 c3 
;/
;/T: +LOOP         \ Run: n -- ; R: loop-sys1 -- | loop-sys2       6.1.0140
;/\ *G As *\fo{LOOP} except that you specify the increment on the
;/\ ** stack. The action of *\fo{n +LOOP} is peculiar when n is
;/\ ** negative:
;/\ *C   -1 0 ?DO  i .  -1 +LOOP
;/\ *P prints *\fo{0 -1}, whereas:
;/\ *C   0 0 ?DO  i .  -1 +LOOP
;/\ *P prints nothing. This a result of the mathematical trick used
;/\ ** to detect the terminating condition. To prevent confusion
;/\ ** avoid using *\fo{n +LOOP} with negative *\i{n}.
;/  3 ?PAIRS


addLOOP:
/*	sub	$0x04,%esi	# 4462 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4465 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 4468 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	quePAIRS	# 446d e8 cc e7 ff ff 
;/  1 C, 4 C, $24 C,  \ add	%eax,(%rsp)
/*	sub	$0x04,%esi	# 4472 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4475 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4478 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	ccom	# 447d e8 f2 bd ff ff 
/*	sub	$0x04,%esi	# 4482 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4485 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4488 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 448d e8 e2 bd ff ff 
/*	sub	$0x04,%esi	# 4492 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4495 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 4498 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 449d e8 d2 bd ff ff 
;/  dropl,
	call	DROPLcom	# 44a2 e8 13 d4 ff ff 
;/  HERE - 6 - $F C, $81 C, , \ jno near
	call	HERE	# 44a7 e8 76 e0 ff ff 
	call	sub	# 44ac e8 1f bc ff ff 
/*	sub	$0x04,%esi	# 44b1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44b4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x6,%eax	# 44b7 	*/.byte 0xB8,0x6,0x0,0x0,0x0
	call	sub	# 44bc e8 f bc ff ff 
/*	sub	$0x04,%esi	# 44c1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44c4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 44c7 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 44cc e8 a3 bd ff ff 
/*	sub	$0x04,%esi	# 44d1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44d4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x81,%eax	# 44d7 	*/.byte 0xB8,0x81,0x0,0x0,0x0
	call	ccom	# 44dc e8 93 bd ff ff 
	call	com	# 44e1 e8 46 bd ff ff 
;/  $1024648D , \ lea esp, 16 [esp]
/*	sub	$0x04,%esi	# 44e6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44e9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1024648D,%eax	# 44ec 	*/.byte 0xB8,0x8D,0x64,0x24,0x10
	call	com	# 44f1 e8 36 bd ff ff 
;/	." <"  RESOLVE-LEAVE ." >"
/*	jmp	addLOOP+0x9b 	# 44f6 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3C

/*	sub	$0x04,%esi	# 44fd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4500 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x44FB,%eax	# 4503 	*/.byte 0xB8,0xFB,0x44,0x0,0x0
	call	COUNT	# 4508 e8 80 cb ff ff 
	call	TYPE	# 450d e8 fb cd ff ff 
	call	RESOLVEsubLEAVE	# 4512 e8 5 fe ff ff 
/*	jmp	addLOOP+0xbc 	# 4517 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3E

/*	sub	$0x04,%esi	# 451e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4521 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x451C,%eax	# 4524 	*/.byte 0xB8,0x1C,0x45,0x0,0x0
	call	COUNT	# 4529 e8 5f cb ff ff 
	call	TYPE	# 452e e8 da cd ff ff 
;/	 'LEAVE !
/*	sub	$0x04,%esi	# 4533 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4536 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4226,%eax	# 4539 	*/.byte 0xB8,0x26,0x42,0x0,0x0
	call	save	# 453e e8 9d bc ff ff 
;/; IMMEDIATE
	ret		# 4543 c3 
;/
;/T: I
;/ XDUP,


I:
	call	XDUPcom	# 4544 e8 3 d4 ff ff 
;/ 0x8B C, 0x4 C, 0x24 C,		\ mov     (%rsp),%eax
/*	sub	$0x04,%esi	# 4549 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 454c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8B,%eax	# 454f 	*/.byte 0xB8,0x8B,0x0,0x0,0x0
	call	ccom	# 4554 e8 1b bd ff ff 
/*	sub	$0x04,%esi	# 4559 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 455c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 455f 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 4564 e8 b bd ff ff 
/*	sub	$0x04,%esi	# 4569 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 456c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 456f 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 4574 e8 fb bc ff ff 
;/ 0x3 C, 0x44 C, 0x24 C, 0x8 C,	\ add     0x08(%rsp),%eax
/*	sub	$0x04,%esi	# 4579 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 457c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 457f 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	ccom	# 4584 e8 eb bc ff ff 
/*	sub	$0x04,%esi	# 4589 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 458c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x44,%eax	# 458f 	*/.byte 0xB8,0x44,0x0,0x0,0x0
	call	ccom	# 4594 e8 db bc ff ff 
/*	sub	$0x04,%esi	# 4599 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 459c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 459f 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 45a4 e8 cb bc ff ff 
/*	sub	$0x04,%esi	# 45a9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 45ac 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 45af 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	ccom	# 45b4 e8 bb bc ff ff 
;/
;/ ; IMMEDIATE
	ret		# 45b9 c3 
;/
;/T: CLIT, ( adr len -- [ adr len ] )
;/	2>R  HERE 5 + 


CLITcom:
	call	_2greatR	# 45ba e8 c6 cb ff ff 
	call	HERE	# 45bf e8 5e df ff ff 
/*	sub	$0x04,%esi	# 45c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 45c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5,%eax	# 45ca 	*/.byte 0xB8,0x5,0x0,0x0,0x0
	call	add	# 45cf e8 e8 ba ff ff 
;/	AHEAD,    \ 0if
	call	AHEADcom	# 45d4 e8 d6 fb ff ff 
;/	2R> S",
	call	_2Rgreat	# 45d9 e8 75 cb ff ff 
	call	Sdticcom	# 45de e8 53 f8 ff ff 
;/	>ORESOLVE \ then
	call	greatORESOLVE	# 45e3 e8 5d fa ff ff 
;/	LIT,
	call	LITcom	# 45e8 e8 35 e0 ff ff 
;/;
	ret		# 45ed c3 
;/
;/T: CLITERAL ( addr -- ) 
;/  STATE @ IF COUNT CLIT, THEN ; IMMEDIATE


CLITERAL:
/*	sub	$0x04,%esi	# 45ee 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 45f1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 45f4 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 45f9 e8 c6 bb ff ff 
	test	%eax,%eax	# 45fe 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4600 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4603 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	CLITERAL+0x29 	# 4607 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COUNT	# 460d e8 7b ca ff ff 
	call	CLITcom	# 4612 e8 a3 ff ff ff 
	ret		# 4617 c3 
;/
;/T: C"
;/  [CHAR] " WORD [COMPILE] CLITERAL


Cdtic:
/*	sub	$0x04,%esi	# 4618 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 461b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x22,%eax	# 461e 	*/.byte 0xB8,0x22,0x0,0x0,0x0
	call	WORD	# 4623 e8 24 f9 ff ff 
	call	CLITERAL	# 4628 e8 c1 ff ff ff 
;/; IMMEDIATE
	ret		# 462d c3 
;/
;/T: SLIT,0 ( adr len -- [ adr len ] )
;/	CLIT, ['] COUNT COMPILE, ;


SLITcom0:
	call	CLITcom	# 462e e8 87 ff ff ff 
/*	sub	$0x04,%esi	# 4633 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4636 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x108D,%eax	# 4639 	*/.byte 0xB8,0x8D,0x10,0x0,0x0
	call	COMPILEcom	# 463e e8 ea de ff ff 
	ret		# 4643 c3 
;/
;/' SLIT,0 ' SLIT, 5 + L! \  >BODY L!
;/
;/
;/
;/: GET-CURRENT ( -- wid ) \ 94 SEARCH
;/  CURRENT @ ;


GETsubCURRENT:
/*	sub	$0x04,%esi	# 4644 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4647 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 464a 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 464f e8 70 bb ff ff 
	ret		# 4654 c3 
;/
;/: SET-CURRENT ( wid -- ) \ 94 SEARCH
;/  CURRENT ! ;


SETsubCURRENT:
/*	sub	$0x04,%esi	# 4655 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4658 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 465b 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	save	# 4660 e8 7b bb ff ff 
	ret		# 4665 c3 
;/
;/0 VALUE YDP_FL


YDP_FL:
	call	DOVALUE	# 4666 e8 f0 c9 ff ff 

	DB 0x0,0x0,0x0,0x0
;/\ : YDP_FL  &YDP_FL @ ;
;/VARIABLE YDP
	DB 0x0
	DB 0x0,0x0,0x0
;/VARIABLE YDP0
	DB 0x0,0x0,0x0,0x0
;/
;/: YDP><DP
;/  YDP @ DP @

YDPgreatlessDP:
/*	sub	$0x04,%esi	# 4677 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 467a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x466F,%eax	# 467d 	*/.byte 0xB8,0x6F,0x46,0x0,0x0
	call	load	# 4682 e8 3d bb ff ff 
	call	DP	# 4687 e8 1c cc ff ff 
	call	load	# 468c e8 33 bb ff ff 
;/  YDP ! DP ! ;
/*	sub	$0x04,%esi	# 4691 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4694 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x466F,%eax	# 4697 	*/.byte 0xB8,0x6F,0x46,0x0,0x0
	call	save	# 469c e8 3f bb ff ff 
	call	DP	# 46a1 e8 2 cc ff ff 
	call	save	# 46a6 e8 35 bb ff ff 
	ret		# 46ab c3 
;/
;/: ?YDP><DP
;/ YDP_FL \ IS-TEMP-WL 0= AND


queYDPgreatlessDP:
	call	YDP_FL	# 46ac e8 b5 ff ff ff 
;/ IF YDP><DP
	test	%eax,%eax	# 46b1 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 46b3 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 46b6 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queYDPgreatlessDP+0x19 	# 46ba 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	YDPgreatlessDP	# 46c0 e8 b2 ff ff ff 
;/ THEN ;
	ret		# 46c5 c3 
;/
;/0 VALUE VIEW_LINK


VIEW_LINK:
	call	DOVALUE	# 46c6 e8 90 c9 ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/VARIABLE LAST-CFA
	DB 0x0
	DB 0x0,0x0,0x0
;/CREATE WARNING 1 ,
	DD 0x1
	DB 0x0
	DB 0x0,0x0,0x0
;/CREATE NEEDUNIQUE  0 ,
	DD 0x0
	DB 0x0
	DB 0x0,0x0,0x0
;/
;/: SBUILD ( addr u -- )
;/  ?YDP><DP

SBUILD:
	call	queYDPgreatlessDP	# 46e3 e8 c4 ff ff ff 
;/	HERE 0 , DUP LAST-CFA !
	call	HERE	# 46e8 e8 35 de ff ff 
/*	sub	$0x04,%esi	# 46ed 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 46f0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 46f3 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 46f8 e8 2f bb ff ff 
	call	dup	# 46fd e8 66 ba ff ff 
/*	sub	$0x04,%esi	# 4702 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4705 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46CF,%eax	# 4708 	*/.byte 0xB8,0xCF,0x46,0x0,0x0
	call	save	# 470d e8 ce ba ff ff 
;/	0 W,   ( flags )
/*	sub	$0x04,%esi	# 4712 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4715 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4718 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	wcom	# 471d e8 2e bb ff ff 
;/	CURSTR @ W,
/*	sub	$0x04,%esi	# 4722 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4725 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B23,%eax	# 4728 	*/.byte 0xB8,0x23,0x3B,0x0,0x0
	call	load	# 472d e8 92 ba ff ff 
	call	wcom	# 4732 e8 19 bb ff ff 
;/	-ROT WARNING @ NEEDUNIQUE @ OR
	call	subROT	# 4737 e8 ef c8 ff ff 
/*	sub	$0x04,%esi	# 473c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 473f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46D3,%eax	# 4742 	*/.byte 0xB8,0xD3,0x46,0x0,0x0
	call	load	# 4747 e8 78 ba ff ff 
/*	sub	$0x04,%esi	# 474c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 474f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46DB,%eax	# 4752 	*/.byte 0xB8,0xDB,0x46,0x0,0x0
	call	load	# 4757 e8 68 ba ff ff 
	call	or	# 475c e8 af b9 ff ff 
;/	IF 2DUP GET-CURRENT SEARCH-WORDLIST
	test	%eax,%eax	# 4761 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4763 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4766 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SBUILD+0x12b 	# 476a 	*/.byte 0xF,0x84,0x9E,0x0,0x0,0x0
	call	_2DUP	# 4770 e8 12 cc ff ff 
	call	GETsubCURRENT	# 4775 e8 ca fe ff ff 
	call	SEARCHsubWORDLIST	# 477a e8 cb e8 ff ff 
;/	   DUP NEEDUNIQUE @ AND
	call	dup	# 477f e8 e4 b9 ff ff 
/*	sub	$0x04,%esi	# 4784 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4787 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46DB,%eax	# 478a 	*/.byte 0xB8,0xDB,0x46,0x0,0x0
	call	load	# 478f e8 30 ba ff ff 
	call	and	# 4794 e8 4b b9 ff ff 
;/	   ABORT"  unique is need"
/*	jmp	SBUILD+0xcb 	# 4799 	*/.byte 0xE9,0x10,0x0,0x0,0x0

	DD 0x6E75200F,0x65757169,0x20736920
	DB 0x6E,0x65,0x65,0x64

/*	sub	$0x04,%esi	# 47ae 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 47b1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x479E,%eax	# 47b4 	*/.byte 0xB8,0x9E,0x47,0x0,0x0
	call	COUNT	# 47b9 e8 cf c8 ff ff 
	call	cbigABORTticticcend	# 47be e8 c0 f6 ff ff 
;/	   IF ( NOUNIQUE ) DROP 2DUP TYPE ."  isn't unique" CR THEN
	test	%eax,%eax	# 47c3 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 47c5 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 47c8 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SBUILD+0x12b 	# 47cc 	*/.byte 0xF,0x84,0x3C,0x0,0x0,0x0
	call	drop	# 47d2 e8 a5 b9 ff ff 
	call	_2DUP	# 47d7 e8 ab cb ff ff 
	call	TYPE	# 47dc e8 2c cb ff ff 
/*	jmp	SBUILD+0x111 	# 47e1 	*/.byte 0xE9,0xE,0x0,0x0,0x0

	DD 0x7369200D,0x2074276E
	DB 0x75,0x6E
	DB 0x69,0x71,0x75,0x65

/*	sub	$0x04,%esi	# 47f4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 47f7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x47E6,%eax	# 47fa 	*/.byte 0xB8,0xE6,0x47,0x0,0x0
	call	COUNT	# 47ff e8 89 c8 ff ff 
	call	TYPE	# 4804 e8 4 cb ff ff 
	call	CR	# 4809 e8 9f d0 ff ff 
;/	THEN
;/	 CURRENT @ @ ,
/*	sub	$0x04,%esi	# 480e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4811 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 4814 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 4819 e8 a6 b9 ff ff 
	call	load	# 481e e8 a1 b9 ff ff 
	call	com	# 4823 e8 4 ba ff ff 
;/	HERE LAST !
	call	HERE	# 4828 e8 f5 dc ff ff 
/*	sub	$0x04,%esi	# 482d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4830 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4833 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	save	# 4838 e8 a3 b9 ff ff 
;/	S", 
	call	Sdticcom	# 483d e8 f4 f5 ff ff 
;/	ALIGN
	call	ALIGN	# 4842 e8 2e e4 ff ff 
;/	?YDP><DP
	call	queYDPgreatlessDP	# 4847 e8 60 fe ff ff 
;/    HERE SWAP ! ( ......... cfa )
	call	HERE	# 484c e8 d1 dc ff ff 
	call	swap	# 4851 e8 3a b9 ff ff 
	call	save	# 4856 e8 85 b9 ff ff 
;/;
	ret		# 485b c3 
;/
;/: SMUDGE LAST @ CURRENT @ ! ;


SMUDGE:
/*	sub	$0x04,%esi	# 485c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 485f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4862 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4867 e8 58 b9 ff ff 
/*	sub	$0x04,%esi	# 486c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 486f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 4872 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 4877 e8 48 b9 ff ff 
	call	save	# 487c e8 5f b9 ff ff 
	ret		# 4881 c3 
;/
;/T: SHEADER  SBUILD SMUDGE ;


SHEADER:
	call	SBUILD	# 4882 e8 5c fe ff ff 
	call	SMUDGE	# 4887 e8 d0 ff ff ff 
	ret		# 488c c3 
;/
;/T: HEADER  PARSE-NAME SHEADER ;


HEADER:
	call	PARSEsubNAME	# 488d e8 f e6 ff ff 
	call	SHEADER	# 4892 e8 eb ff ff ff 
	ret		# 4897 c3 
;/
;/T: BUILD  PARSE-NAME SBUILD ;


BUILD:
	call	PARSEsubNAME	# 4898 e8 4 e6 ff ff 
	call	SBUILD	# 489d e8 41 fe ff ff 
	ret		# 48a2 c3 
;/
;/CREATE &DOCONSTANT	' DOCONSTANT ,

	DD 0x105C
	DB 0x0
	DB 0x0,0x0,0x0
;/CREATE &DOVALUE		' DOVALUE ,
	DD 0x105B
	DB 0x0
	DB 0x0,0x0,0x0
;/CREATE &DOCREATE	' DOCREATE ,
	DD 0x1066
	DB 0x0
	DB 0x0,0x0,0x0
;/CREATE &DOVECT		' DOVECT ,
	DD 0x1053
	DB 0x0
	DB 0x0,0x0,0x0
;/
;/T: CONSTANT  ( n -- )	HEADER &DOCONSTANT @ COMPILE, , ;

CONSTANT:
	call	HEADER	# 48c3 e8 c5 ff ff ff 
/*	sub	$0x04,%esi	# 48c8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 48cb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x48A3,%eax	# 48ce 	*/.byte 0xB8,0xA3,0x48,0x0,0x0
	call	load	# 48d3 e8 ec b8 ff ff 
	call	COMPILEcom	# 48d8 e8 50 dc ff ff 
	call	com	# 48dd e8 4a b9 ff ff 
	ret		# 48e2 c3 
;/
;/T: VALUE ( n -- )	HEADER &DOVALUE	@ COMPILE, , ;


VALUE:
	call	HEADER	# 48e3 e8 a5 ff ff ff 
/*	sub	$0x04,%esi	# 48e8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 48eb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x48AB,%eax	# 48ee 	*/.byte 0xB8,0xAB,0x48,0x0,0x0
	call	load	# 48f3 e8 cc b8 ff ff 
	call	COMPILEcom	# 48f8 e8 30 dc ff ff 
	call	com	# 48fd e8 2a b9 ff ff 
	ret		# 4902 c3 
;/
;/: CREATED  SHEADER


CREATED:
	call	SHEADER	# 4903 e8 7a ff ff ff 
;/  HERE 3 - ALIGNED 3 + DP ! HERE LAST @ NAME>C !
	call	HERE	# 4908 e8 15 dc ff ff 
/*	sub	$0x04,%esi	# 490d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4910 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 4913 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	sub	# 4918 e8 b3 b7 ff ff 
	call	ALIGNED	# 491d e8 55 cb ff ff 
/*	sub	$0x04,%esi	# 4922 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4925 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 4928 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	add	# 492d e8 8a b7 ff ff 
	call	DP	# 4932 e8 71 c9 ff ff 
	call	save	# 4937 e8 a4 b8 ff ff 
	call	HERE	# 493c e8 e1 db ff ff 
/*	sub	$0x04,%esi	# 4941 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4944 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4947 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 494c e8 73 b8 ff ff 
/*	sub	$0x0C,%eax	# 4951 	*/.byte 0x83,0xE8,0xC
	call	save	# 4954 e8 87 b8 ff ff 
;/ &DOCREATE @ COMPILE, ;
/*	sub	$0x04,%esi	# 4959 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 495c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x48B3,%eax	# 495f 	*/.byte 0xB8,0xB3,0x48,0x0,0x0
	call	load	# 4964 e8 5b b8 ff ff 
	call	COMPILEcom	# 4969 e8 bf db ff ff 
	ret		# 496e c3 
;/
;/
;/T: CREATE	PARSE-NAME CREATED ;


CREATE:
	call	PARSEsubNAME	# 496f e8 2d e5 ff ff 
	call	CREATED	# 4974 e8 8a ff ff ff 
	ret		# 4979 c3 
;/
;/T: VARIABLE	CREATE 0 , ;


VARIABLE:
	call	CREATE	# 497a e8 f0 ff ff ff 
/*	sub	$0x04,%esi	# 497f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4982 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4985 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 498a e8 9d b8 ff ff 
	ret		# 498f c3 
;/
;/T: ->DEFER ( cfa -- )	HEADER 	&DOVECT @ COMPILE, , ;


subgreatDEFER:
	call	HEADER	# 4990 e8 f8 fe ff ff 
/*	sub	$0x04,%esi	# 4995 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4998 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x48BB,%eax	# 499b 	*/.byte 0xB8,0xBB,0x48,0x0,0x0
	call	load	# 49a0 e8 1f b8 ff ff 
	call	COMPILEcom	# 49a5 e8 83 db ff ff 
	call	com	# 49aa e8 7d b8 ff ff 
	ret		# 49af c3 
;/
;/T: DEFER	( -- )  ['] CRASH  ->DEFER ;


DEFER:
/*	sub	$0x04,%esi	# 49b0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 49b3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3EC8,%eax	# 49b6 	*/.byte 0xB8,0xC8,0x3E,0x0,0x0
	call	subgreatDEFER	# 49bb e8 d0 ff ff ff 
	ret		# 49c0 c3 
;/
;/T: #DEFINE  BUILD SMUDGE &DOCONSTANT @ COMPILE, INTERPRET , ; 


hashDEFINE:
	call	BUILD	# 49c1 e8 d2 fe ff ff 
	call	SMUDGE	# 49c6 e8 91 fe ff ff 
/*	sub	$0x04,%esi	# 49cb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 49ce 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x48A3,%eax	# 49d1 	*/.byte 0xB8,0xA3,0x48,0x0,0x0
	call	load	# 49d6 e8 e9 b7 ff ff 
	call	COMPILEcom	# 49db e8 4d db ff ff 
	call	INTERPRET	# 49e0 e8 d5 e7 ff ff 
	call	com	# 49e5 e8 42 b8 ff ff 
	ret		# 49ea c3 
;/
;/
;/: DEFER@ ( xt1 i?? i?? xt2 )
;/\ xt2 is the execution token xt1 is set to execute. An ambiguous condition exists if xt1 is not
;/\ the execution token of a word defined by DEFER, or if xt1 has not been set to execute an
;/  >BODY @ ;


DEFERload:
	call	greatBODY	# 49eb e8 c5 cd ff ff 
	call	load	# 49f0 e8 cf b7 ff ff 
	ret		# 49f5 c3 
;/: DEFER! ( xt2 xt1 i?? i?? )
;/\ Set the word xt1 to execute xt2. An ambiguous condition exists if xt1 is not for a word
;/\ defined by DEFER.
;/  >BODY ! ;


DEFERsave:
	call	greatBODY	# 49f6 e8 ba cd ff ff 
	call	save	# 49fb e8 e0 b7 ff ff 
	ret		# 4a00 c3 
;/
;/T: TO '


TO:
	call	tic	# 4a01 e8 b1 f3 ff ff 
;/ STATE @
/*	sub	$0x04,%esi	# 4a06 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a09 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 4a0c 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 4a11 e8 ae b7 ff ff 
;/ IF
	test	%eax,%eax	# 4a16 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4a18 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4a1b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	TO+0x3f 	# 4a1f 	*/.byte 0xF,0x84,0x1B,0x0,0x0,0x0
;/  >BODY  LIT, ['] !
	call	greatBODY	# 4a25 e8 8b cd ff ff 
	call	LITcom	# 4a2a e8 f3 db ff ff 
/*	sub	$0x04,%esi	# 4a2f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a32 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1E0,%eax	# 4a35 	*/.byte 0xB8,0xE0,0x1,0x0,0x0
;/   COMPILE,
	call	COMPILEcom	# 4a3a e8 ee da ff ff 
;/ BREAK
	ret		# 4a3f c3 
;/ DEFER!  ; IMMEDIATE
	call	DEFERsave	# 4a40 e8 b1 ff ff ff 
	ret		# 4a45 c3 
;/
;/: (DOES>)
;/ R>	HERE >R


cbigDOESgreatcend:
	call	dup	# 4a46 e8 1d b7 ff ff 
	pop	%rax	# 4a4b 58 
	call	HERE	# 4a4c e8 d1 da ff ff 
	Push	%rax	# 4a51 50 
	call	drop	# 4a52 e8 25 b7 ff ff 
;/	LAST @ NAME>  DP !
/*	sub	$0x04,%esi	# 4a57 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a5a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4a5d 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4a62 e8 5d b7 ff ff 
	call	NAMEgreat	# 4a67 e8 33 c8 ff ff 
	call	DP	# 4a6c e8 37 c8 ff ff 
	call	save	# 4a71 e8 6a b7 ff ff 
;/	COMPILE,
	call	COMPILEcom	# 4a76 e8 b2 da ff ff 
;/ R> DP !
	call	dup	# 4a7b e8 e8 b6 ff ff 
	pop	%rax	# 4a80 58 
	call	DP	# 4a81 e8 22 c8 ff ff 
	call	save	# 4a86 e8 55 b7 ff ff 
;/;
	ret		# 4a8b c3 
;/
;/T: DOES>
;/ ['] (DOES>)	COMPILE,


DOESgreat:
/*	sub	$0x04,%esi	# 4a8c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a8f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4A46,%eax	# 4a92 	*/.byte 0xB8,0x46,0x4A,0x0,0x0
	call	COMPILEcom	# 4a97 e8 91 da ff ff 
;/ [COMPILE] R>
	call	Rgreat	# 4a9c e8 e3 da ff ff 
;/; IMMEDIATE
	ret		# 4aa1 c3 
;/
;/T: \ SOURCE NIP >IN ! ; IMMEDIATE


sl:
	call	SOURCE	# 4aa2 e8 a e2 ff ff 
	call	NIP	# 4aa7 e8 1f c6 ff ff 
/*	sub	$0x04,%esi	# 4aac 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4aaf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 4ab2 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 4ab7 e8 24 b7 ff ff 
	ret		# 4abc c3 
;/
;/T: ( [CHAR] ) PARSE 2DROP ; IMMEDIATE


cbig:
/*	sub	$0x04,%esi	# 4abd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ac0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x29,%eax	# 4ac3 	*/.byte 0xB8,0x29,0x0,0x0,0x0
	call	PARSE	# 4ac8 e8 5d e4 ff ff 
	call	_2DROP	# 4acd e8 aa c8 ff ff 
	ret		# 4ad2 c3 
;/T: .( [CHAR] ) PARSE TYPE ; IMMEDIATE


dotcbig:
/*	sub	$0x04,%esi	# 4ad3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ad6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x29,%eax	# 4ad9 	*/.byte 0xB8,0x29,0x0,0x0,0x0
	call	PARSE	# 4ade e8 47 e4 ff ff 
	call	TYPE	# 4ae3 e8 25 c8 ff ff 
	ret		# 4ae8 c3 
;/
;/T: [CHAR] ?COMP CHAR LIT, ; IMMEDIATE


xcCHARyc:
	call	queCOMP	# 4ae9 e8 29 f4 ff ff 
	call	CHAR	# 4aee e8 fe f2 ff ff 
	call	LITcom	# 4af3 e8 2a db ff ff 
	ret		# 4af8 c3 
;/
;/: [DEFINED] ( -- f ) \ "name"
;/  PARSE-NAME SFIND  IF DROP TRUE ELSE 2DROP FALSE THEN


xcDEFINEDyc:
	call	PARSEsubNAME	# 4af9 e8 a3 e3 ff ff 
	call	SFIND	# 4afe e8 54 e5 ff ff 
	test	%eax,%eax	# 4b03 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4b05 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4b08 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	xcDEFINEDyc+0x2e 	# 4b0c 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
	call	drop	# 4b12 e8 65 b6 ff ff 
/*	sub	$0x04,%esi	# 4b17 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4b1a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 4b1d 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	jmp	xcDEFINEDyc+0x3e 	# 4b22 	*/.byte 0xE9,0x10,0x0,0x0,0x0
	call	_2DROP	# 4b27 e8 50 c8 ff ff 
/*	sub	$0x04,%esi	# 4b2c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4b2f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4b32 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 4b37 c3 
;/
;/: [UNDEFINED]  ( -- f )   [COMPILE] [DEFINED] 0= ; IMMEDIATE


xcUNDEFINEDyc:
	call	xcDEFINEDyc	# 4b38 e8 bc ff ff ff 
/*	sub	$0x01,%eax	# 4b3d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4b40 	*/.byte 0x19,0xC0
	ret		# 4b42 c3 
;/: \? ( f -- ) IF [COMPILE] \ THEN ; IMMEDIATE


slque:
	test	%eax,%eax	# 4b43 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4b45 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4b48 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	slque+0x14 	# 4b4c 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	sl	# 4b52 e8 4b ff ff ff 
	ret		# 4b57 c3 
;/T: \+ [COMPILE] [UNDEFINED]	[COMPILE] \? ; IMMEDIATE


sladd:
	call	xcUNDEFINEDyc	# 4b58 e8 db ff ff ff 
	call	slque	# 4b5d e8 e1 ff ff ff 
	ret		# 4b62 c3 
;/T: \- [COMPILE] [DEFINED]	[COMPILE] \? ; IMMEDIATE


slsub:
	call	xcDEFINEDyc	# 4b63 e8 91 ff ff ff 
	call	slque	# 4b68 e8 d6 ff ff ff 
	ret		# 4b6d c3 
;/
;/: FIND ( c-addr -- c-addr 0 | xt 1 | xt -1 ) \ 94 SEARCH
;/  DUP >R COUNT SFIND


FIND:
	call	dup	# 4b6e e8 f5 b5 ff ff 
	Push	%rax	# 4b73 50 
	call	drop	# 4b74 e8 3 b6 ff ff 
	call	COUNT	# 4b79 e8 f c5 ff ff 
	call	SFIND	# 4b7e e8 d4 e4 ff ff 
;/  DUP 0= IF NIP NIP R> SWAP ELSE RDROP THEN
	call	dup	# 4b83 e8 e0 b5 ff ff 
/*	sub	$0x01,%eax	# 4b88 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4b8b 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 4b8d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4b8f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4b92 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FIND+0x48 	# 4b96 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	NIP	# 4b9c e8 2a c5 ff ff 
	call	NIP	# 4ba1 e8 25 c5 ff ff 
	call	dup	# 4ba6 e8 bd b5 ff ff 
	pop	%rax	# 4bab 58 
	call	swap	# 4bac e8 df b5 ff ff 
/*	jmp	FIND+0x4d 	# 4bb1 	*/.byte 0xE9,0x5,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 4bb6 	*/.byte 0x48,0x8D,0x64,0x24,0x8
;/;
	ret		# 4bbb c3 
;/
;/: GET-ORDER ( -- widn ... wid1 n ) \ 94 SEARCH
;/  SP@ >R 0 >R


GETsubORDER:
	call	SPload	# 4bbc e8 12 c6 ff ff 
	Push	%rax	# 4bc1 50 
	call	drop	# 4bc2 e8 b5 b5 ff ff 
/*	sub	$0x04,%esi	# 4bc7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4bca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4bcd 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	Push	%rax	# 4bd2 50 
	call	drop	# 4bd3 e8 a4 b5 ff ff 
;/  CONTEXT
/*	sub	$0x04,%esi	# 4bd8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4bdb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4bde 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
;/  BEGIN DUP @ ?DUP
	call	dup	# 4be3 e8 80 b5 ff ff 
	call	load	# 4be8 e8 d7 b5 ff ff 
	call	queDUP	# 4bed e8 b9 c3 ff ff 
;/  WHILE >R CELL+
	test	%eax,%eax	# 4bf2 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4bf4 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4bf7 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GETsubORDER+0x55 	# 4bfb 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
	Push	%rax	# 4c01 50 
	call	drop	# 4c02 e8 75 b5 ff ff 
/*	inc	%eax	# 4c07 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4c09 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4c0b 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4c0d 	*/.byte 0xFF,0xC0
;/  REPEAT  DROP
	jmp	GETsubORDER+0x27 	# 4c0f eb d2 
	call	drop	# 4c11 e8 66 b5 ff ff 
;/  BEGIN R>
	call	dup	# 4c16 e8 4d b5 ff ff 
	pop	%rax	# 4c1b 58 
;/ DUP 0=
	call	dup	# 4c1c e8 47 b5 ff ff 
/*	sub	$0x01,%eax	# 4c21 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4c24 	*/.byte 0x19,0xC0
;/  UNTIL DROP
	test	%eax,%eax	# 4c26 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4c28 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4c2b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GETsubORDER+0x5a 	# 4c2f 	*/.byte 0xF,0x84,0xE1,0xFF,0xFF,0xFF
	call	drop	# 4c35 e8 42 b5 ff ff 
;/  R> SP@ - 4 /
	call	dup	# 4c3a e8 29 b5 ff ff 
	pop	%rax	# 4c3f 58 
	call	SPload	# 4c40 e8 8e c5 ff ff 
	call	sub	# 4c45 e8 86 b4 ff ff 
/*	sub	$0x04,%esi	# 4c4a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c4d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4c50 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	rsl	# 4c55 e8 a8 c6 ff ff 
;/ 1-
/*	dec	%eax	# 4c5a 	*/.byte 0xFF,0xC8
;/;
	ret		# 4c5c c3 
;/
;/: BLANK $20 FILL ;


BLANK:
/*	sub	$0x04,%esi	# 4c5d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c60 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 4c63 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	FILL	# 4c68 e8 28 c5 ff ff 
	ret		# 4c6d c3 
;/
;/: ID. ( NFA[E] -> )  COUNT TYPE ;


IDdot:
	call	COUNT	# 4c6e e8 1a c4 ff ff 
	call	TYPE	# 4c73 e8 95 c6 ff ff 
	ret		# 4c78 c3 
;/
;/T: LATEST ( -> NFA )    CURRENT @ @ ;


LATEST:
/*	sub	$0x04,%esi	# 4c79 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c7c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 4c7f 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 4c84 e8 3b b5 ff ff 
	call	load	# 4c89 e8 36 b5 ff ff 
	ret		# 4c8e c3 
;/
;/\ : [COMPILE] ' COMPILE, ; IMMEDIATE
;/
;/T: [COMPILE] ' COMPILE, ; IMMEDIATE


xcCOMPILEyc:
	call	tic	# 4c8f e8 23 f1 ff ff 
	call	COMPILEcom	# 4c94 e8 94 d8 ff ff 
	ret		# 4c99 c3 
;/
;/T: POSTPONE
;/  ?COMP


POSTPONE:
	call	queCOMP	# 4c9a e8 78 f2 ff ff 
;/  PARSE-NAME SFIND DUP
	call	PARSEsubNAME	# 4c9f e8 fd e1 ff ff 
	call	SFIND	# 4ca4 e8 ae e3 ff ff 
	call	dup	# 4ca9 e8 ba b4 ff ff 
;/ 0=	IF -13 THROW THEN
/*	sub	$0x01,%eax	# 4cae 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4cb1 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 4cb3 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4cb5 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4cb8 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	POSTPONE+0x38 	# 4cbc 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4cc2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4cc5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF3,%eax	# 4cc8 	*/.byte 0xB8,0xF3,0xFF,0xFF,0xFF
	call	THROW	# 4ccd e8 24 cb ff ff 
;/ 1 = 	IF	COMPILE,
/*	sub	$0x04,%esi	# 4cd2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4cd5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4cd8 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	equ	# 4cdd e8 c4 c3 ff ff 
	test	%eax,%eax	# 4ce2 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4ce4 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4ce7 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	POSTPONE+0x61 	# 4ceb 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COMPILEcom	# 4cf1 e8 37 d8 ff ff 
;/	ELSE	LIT, ['] COMPILE, COMPILE,
/*	jmp	POSTPONE+0x76 	# 4cf6 	*/.byte 0xE9,0x15,0x0,0x0,0x0
	call	LITcom	# 4cfb e8 22 d9 ff ff 
/*	sub	$0x04,%esi	# 4d00 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d03 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x252D,%eax	# 4d06 	*/.byte 0xB8,0x2D,0x25,0x0,0x0
	call	COMPILEcom	# 4d0b e8 1d d8 ff ff 
;/	THEN
;/; IMMEDIATE
	ret		# 4d10 c3 
;/
;/T: BREAK  EXIT, [COMPILE] THEN ; IMMEDIATE


BREAK:
	call	EXITcom	# 4d11 e8 57 f2 ff ff 
	call	THEN	# 4d16 e8 da f4 ff ff 
	ret		# 4d1b c3 
;/
;/: UPPER ( A L -- )
;/         OVER + SWAP


UPPER:
	call	over	# 4d1c e8 7f b4 ff ff 
	call	add	# 4d21 e8 96 b3 ff ff 
	call	swap	# 4d26 e8 65 b4 ff ff 
;/         ?DO I C@ DUP [CHAR] Z U>
	call	cbigqueDOcend	# 4d2b e8 e2 c4 ff ff 
	.byte	0x65	# 4d30 65 
/*	add	%ch,%al	# 4d31 	*/.byte 0x0,0xE8
/*	xor	%esi,0x24048BFF(%rdi,%rdi,8)	# 4d33 	*/.byte 0x31,0xB4,0xFF,0xFF,0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 4d3a 	*/.byte 0x3,0x44,0x24,0x8
	call	cload	# 4d3e e8 8d b4 ff ff 
	call	dup	# 4d43 e8 20 b4 ff ff 
/*	sub	$0x04,%esi	# 4d48 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d4b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5A,%eax	# 4d4e 	*/.byte 0xB8,0x5A,0x0,0x0,0x0
	call	Ugreat	# 4d53 e8 a0 c3 ff ff 
;/            IF  0xDF AND
	test	%eax,%eax	# 4d58 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4d5a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4d5d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	UPPER+0x5b 	# 4d61 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4d67 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d6a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xDF,%eax	# 4d6d 	*/.byte 0xB8,0xDF,0x0,0x0,0x0
	call	and	# 4d72 e8 6d b3 ff ff 
;/            THEN  I C!
	call	dup	# 4d77 e8 ec b3 ff ff 
/*	mov	(%rsp),%eax	# 4d7c 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 4d7f 	*/.byte 0x3,0x44,0x24,0x8
	call	csave	# 4d83 e8 70 b4 ff ff 
;/         LOOP ;
/*	inc	(%rsp)	# 4d88 	*/.byte 0xFF,0x4,0x24
/*	jNo	UPPER+0x16 	# 4d8b 	*/.byte 0xF,0x81,0xA1,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 4d91 	*/.byte 0x8D,0x64,0x24,0x10
	ret		# 4d95 c3 
;/
;/T: 1RP@  ['] RP@   COMPILE,


_1RPload:
/*	sub	$0x04,%esi	# 4d96 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d99 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x6E4EBE72,%eax	# 4d9c 	*/.byte 0xB8,0x72,0xBE,0x4E,0x6E
	call	COMPILEcom	# 4da1 e8 87 d7 ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4da6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4da9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dac 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4db1 e8 77 d7 ff ff 
	ret		# 4db6 c3 
;/
;/T: 2RP@  [COMPILE] 1RP@


_2RPload:
	call	_1RPload	# 4db7 e8 da ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4dbc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4dbf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dc2 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4dc7 e8 61 d7 ff ff 
	ret		# 4dcc c3 
;/
;/T: 3RP@  [COMPILE] 2RP@


_3RPload:
	call	_2RPload	# 4dcd e8 e5 ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4dd2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4dd5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dd8 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4ddd e8 4b d7 ff ff 
	ret		# 4de2 c3 
;/
;/T: 4RP@  [COMPILE] 3RP@


_4RPload:
	call	_3RPload	# 4de3 e8 e5 ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4de8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4deb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dee 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4df3 e8 35 d7 ff ff 
	ret		# 4df8 c3 
;/
;/T: VOC-NAME. ( wid -- )
;/  DUP CELL+ CELL+ @ DUP


VOCsubNAMEdot:
	call	dup	# 4df9 e8 6a b3 ff ff 
/*	inc	%eax	# 4dfe 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e00 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e02 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e04 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e06 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e08 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e0a 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4e0c 	*/.byte 0xFF,0xC0
	call	load	# 4e0e e8 b1 b3 ff ff 
	call	dup	# 4e13 e8 50 b3 ff ff 
;/ IF ID. DROP BREAK
	test	%eax,%eax	# 4e18 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4e1a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4e1d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	VOCsubNAMEdot+0x39 	# 4e21 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	IDdot	# 4e27 e8 42 fe ff ff 
	call	drop	# 4e2c e8 4b b3 ff ff 
	ret		# 4e31 c3 
;/   DROP ." <NONAME>:" U. 
	call	drop	# 4e32 e8 45 b3 ff ff 
/*	jmp	VOCsubNAMEdot+0x4d 	# 4e37 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x4F4E3C09
	DB 0x4E,0x41,0x4D,0x45,0x3E,0x3A

/*	sub	$0x04,%esi	# 4e46 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4e49 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4E3C,%eax	# 4e4c 	*/.byte 0xB8,0x3C,0x4E,0x0,0x0
	call	COUNT	# 4e51 e8 37 c2 ff ff 
	call	TYPE	# 4e56 e8 b2 c4 ff ff 
	call	Udot	# 4e5b e8 af cd ff ff 
;/;
	ret		# 4e60 c3 
;/
;/: VOCS
;/        VOC-LIST


VOCS:
/*	sub	$0x04,%esi	# 4e61 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4e64 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4e67 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
;/        BEGIN @ DUP WHILE
	call	load	# 4e6c e8 53 b3 ff ff 
	call	dup	# 4e71 e8 f2 b2 ff ff 
	test	%eax,%eax	# 4e76 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4e78 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4e7b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	VOCS+0x3d 	# 4e7f 	*/.byte 0xF,0x84,0x19,0x0,0x0,0x0
;/               DUP CELL-  VOC-NAME. SPACE
	call	dup	# 4e85 e8 de b2 ff ff 
/*	dec	%eax	# 4e8a 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e8c 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e8e 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e90 	*/.byte 0xFF,0xC8
	call	VOCsubNAMEdot	# 4e92 e8 62 ff ff ff 
	call	SPACE	# 4e97 e8 6b c6 ff ff 
;/        REPEAT
	jmp	VOCS+0xb 	# 4e9c eb ce 
;/        DROP
	call	drop	# 4e9e e8 d9 b2 ff ff 
;/;
	ret		# 4ea3 c3 
;/
;/VARIABLE RP0

	DB 0x0,0x0,0x0,0x0
;/
;/: WORDLIST ( --- wid)
;/  HERE	0 , 

WORDLIST:
	call	HERE	# 4ea8 e8 75 d6 ff ff 
/*	sub	$0x04,%esi	# 4ead 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4eb0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4eb3 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 4eb8 e8 6f b3 ff ff 
;/  HERE  VOC-LIST @ , VOC-LIST !
	call	HERE	# 4ebd e8 60 d6 ff ff 
/*	sub	$0x04,%esi	# 4ec2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ec5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4ec8 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
	call	load	# 4ecd e8 f2 b2 ff ff 
	call	com	# 4ed2 e8 55 b3 ff ff 
/*	sub	$0x04,%esi	# 4ed7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4eda 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4edd 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
	call	save	# 4ee2 e8 f9 b2 ff ff 
;/	0 ,
/*	sub	$0x04,%esi	# 4ee7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4eea 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4eed 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 4ef2 e8 35 b3 ff ff 
;/\ Make a new wordlist and give its address.
;/;
	ret		# 4ef7 c3 
;/
;/T: VOCABULARY ( "<spaces>name" -- )
;/  WORDLIST


VOCABULARY:
	call	WORDLIST	# 4ef8 e8 ab ff ff ff 
;/  CREATE DUP ,
	call	CREATE	# 4efd e8 6d fa ff ff 
	call	dup	# 4f02 e8 61 b2 ff ff 
	call	com	# 4f07 e8 20 b3 ff ff 
;/   CELL+ \ link
/*	inc	%eax	# 4f0c 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f0e 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f10 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f12 	*/.byte 0xFF,0xC0
;/   CELL+ LAST @ SWAP ! \ 
/*	inc	%eax	# 4f14 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f16 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f18 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f1a 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4f1c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f1f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4f22 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4f27 e8 98 b2 ff ff 
	call	swap	# 4f2c e8 5f b2 ff ff 
	call	save	# 4f31 e8 aa b2 ff ff 
;/   DOES> @ CONTEXT ! ;
	call	cbigDOESgreatcend	# 4f36 e8 b fb ff ff 
	call	dup	# 4f3b e8 28 b2 ff ff 
	pop	%rax	# 4f40 58 
	call	load	# 4f41 e8 7e b2 ff ff 
/*	sub	$0x04,%esi	# 4f46 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f49 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4f4c 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 4f51 e8 8a b2 ff ff 
	ret		# 4f56 c3 
;/
;/T: ALSO ( --- )
;/\ Duplicate the last wordlist in the search order.
;/ CONTEXT CONTEXT  CELL+ CONTEXT_SIZE CELL-  CMOVE> ;


ALSO:
/*	sub	$0x04,%esi	# 4f57 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f5a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4f5d 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 4f62 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f65 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4f68 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 4f6d 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f6f 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f71 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f73 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4f75 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f78 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x34,%eax	# 4f7b 	*/.byte 0xB8,0x34,0x0,0x0,0x0
/*	dec	%eax	# 4f80 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4f82 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4f84 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4f86 	*/.byte 0xFF,0xC8
	call	CMOVEgreat	# 4f88 e8 65 c6 ff ff 
	ret		# 4f8d c3 
;/
;/
;/T: FORTH FORTH-WORDLIST CONTEXT ! ;


FORTH:
/*	sub	$0x04,%esi	# 4f8e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f91 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BC5,%eax	# 4f94 	*/.byte 0xB8,0xC5,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 4f99 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f9c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4f9f 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 4fa4 e8 37 b2 ff ff 
	ret		# 4fa9 c3 
;/
;/T: ONLY ( --- )
;/ FORTH CONTEXT CELL+ 0! ;


ONLY:
	call	FORTH	# 4faa e8 df ff ff ff 
/*	sub	$0x04,%esi	# 4faf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fb2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4fb5 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 4fba 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fbc 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fbe 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fc0 	*/.byte 0xFF,0xC0
	call	OFF	# 4fc2 e8 aa c0 ff ff 
	ret		# 4fc7 c3 
;/
;/T: PREVIOUS ( --- )
;/\ Remove the last wordlist from search order.
;/ CONTEXT CELL+ CONTEXT CONTEXT_SIZE CMOVE  ;


PREVIOUS:
/*	sub	$0x04,%esi	# 4fc8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fcb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4fce 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 4fd3 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fd5 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fd7 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fd9 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4fdb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fde 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4fe1 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 4fe6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fe9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x34,%eax	# 4fec 	*/.byte 0xB8,0x34,0x0,0x0,0x0
	call	CMOVE	# 4ff1 e8 f6 c1 ff ff 
	ret		# 4ff6 c3 
;/
;/: SET-ORDER
;/  DUP -1 = IF DROP ONLY BREAK


SETsubORDER:
	call	dup	# 4ff7 e8 6c b1 ff ff 
/*	sub	$0x04,%esi	# 4ffc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fff 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5002 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	equ	# 5007 e8 9a c0 ff ff 
	test	%eax,%eax	# 500c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 500e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5011 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SETsubORDER+0x2f 	# 5015 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	drop	# 501b e8 5c b1 ff ff 
	call	ONLY	# 5020 e8 85 ff ff ff 
	ret		# 5025 c3 
;/  DUP 0= IF CONTEXT ! BREAK
	call	dup	# 5026 e8 3d b1 ff ff 
/*	sub	$0x01,%eax	# 502b 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 502e 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 5030 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5032 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5035 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SETsubORDER+0x59 	# 5039 	*/.byte 0xF,0x84,0x11,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 503f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5042 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5045 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 504a e8 91 b1 ff ff 
	ret		# 504f c3 
;/  0
/*	sub	$0x04,%esi	# 5050 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5053 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5056 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/  DO CONTEXT I CELLS +
	call	cbigDOcend	# 505b e8 f0 c1 ff ff 
/*	sub	$0x04,%esi	# 5060 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5063 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5066 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	dup	# 506b e8 f8 b0 ff ff 
/*	mov	(%rsp),%eax	# 5070 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 5073 	*/.byte 0x3,0x44,0x24,0x8
	call	CELLS	# 5077 e8 3d c2 ff ff 
	call	add	# 507c e8 3b b0 ff ff 
;/     DUP CELL+ 0!  !
	call	dup	# 5081 e8 e2 b0 ff ff 
/*	inc	%eax	# 5086 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 5088 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 508a 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 508c 	*/.byte 0xFF,0xC0
	call	OFF	# 508e e8 de bf ff ff 
	call	save	# 5093 e8 48 b1 ff ff 
;/  LOOP
/*	inc	(%rsp)	# 5098 	*/.byte 0xFF,0x4,0x24
/*	jNo	SETsubORDER+0x69 	# 509b 	*/.byte 0xF,0x81,0xBF,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 50a1 	*/.byte 0x8D,0x64,0x24,0x10
;/;
	ret		# 50a5 c3 
;/
;/T: ORDER ( -- ) \ 94 SEARCH EXT
;/  GET-ORDER ." Context: " .S


ORDER:
	call	GETsubORDER	# 50a6 e8 11 fb ff ff 
/*	jmp	ORDER+0x14 	# 50ab 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x6E6F4309
	DB 0x74,0x65,0x78,0x74
	DB 0x3A,0x20

/*	sub	$0x04,%esi	# 50ba 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 50bd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x50B0,%eax	# 50c0 	*/.byte 0xB8,0xB0,0x50,0x0,0x0
	call	COUNT	# 50c5 e8 c3 bf ff ff 
	call	TYPE	# 50ca e8 3e c2 ff ff 
	call	dotS	# 50cf e8 51 cd ff ff 
;/  0 ?DO  DUP H. VOC-NAME. SPACE LOOP CR
/*	sub	$0x04,%esi	# 50d4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 50d7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 50da 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 50df e8 2e c1 ff ff 
/*	and	(%rax),%eax	# 50e4 	*/.byte 0x23,0x0
	call	dup	# 50e6 e8 7d b0 ff ff 
	call	Hdot	# 50eb e8 40 cd ff ff 
	call	VOCsubNAMEdot	# 50f0 e8 4 fd ff ff 
	call	SPACE	# 50f5 e8 d c4 ff ff 
/*	inc	(%rsp)	# 50fa 	*/.byte 0xFF,0x4,0x24
/*	jNo	ORDER+0x40 	# 50fd 	*/.byte 0xF,0x81,0xE3,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 5103 	*/.byte 0x8D,0x64,0x24,0x10
	call	CR	# 5107 e8 a1 c7 ff ff 
;/  ." Current: " GET-CURRENT VOC-NAME. CR
/*	jmp	ORDER+0x75 	# 510c 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x72754309
	DB 0x72,0x65,0x6E
	DB 0x74,0x3A,0x20

/*	sub	$0x04,%esi	# 511b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 511e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5111,%eax	# 5121 	*/.byte 0xB8,0x11,0x51,0x0,0x0
	call	COUNT	# 5126 e8 62 bf ff ff 
	call	TYPE	# 512b e8 dd c1 ff ff 
	call	GETsubCURRENT	# 5130 e8 f f5 ff ff 
	call	VOCsubNAMEdot	# 5135 e8 bf fc ff ff 
	call	CR	# 513a e8 6e c7 ff ff 
;/;
	ret		# 513f c3 
;/
;/T: HEX HEX ;


HEX:
/*	sub	$0x04,%esi	# 5140 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5143 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 5146 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 514b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 514e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 5151 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 5156 e8 85 b0 ff ff 
	ret		# 515b c3 
;/
;/: ALIAS  ( cfa -- ) 
;/ PARSE-NAME SHEADER


ALIAS:
	call	PARSEsubNAME	# 515c e8 40 dd ff ff 
	call	SHEADER	# 5161 e8 1c f7 ff ff 
;/ LAST @  NAME>C !
/*	sub	$0x04,%esi	# 5166 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5169 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 516c 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 5171 e8 4e b0 ff ff 
/*	sub	$0x0C,%eax	# 5176 	*/.byte 0x83,0xE8,0xC
	call	save	# 5179 e8 62 b0 ff ff 
;/;
	ret		# 517e c3 
;/
;/T: : BUILD  ] ;


dcoma:
	call	BUILD	# 517f e8 14 f7 ff ff 
	call	yc	# 5184 e8 ee e3 ff ff 
	ret		# 5189 c3 
;/
;/T: ; ?COMP  EXIT,


end:
	call	queCOMP	# 518a e8 88 ed ff ff 
	call	EXITcom	# 518f e8 d9 ed ff ff 
;/ SMUDGE
	call	SMUDGE	# 5194 e8 c3 f6 ff ff 
;/ [COMPILE] [ ; IMMEDIATE
	call	xc	# 5199 e8 ea e3 ff ff 
	ret		# 519e c3 
;/
;/1 [IF]
;/T: FIELD  ( offset size "new-name< >" -- offset+size )
;/      : OVER


FIELD:
	call	dcoma	# 519f e8 db ff ff ff 
	call	over	# 51a4 e8 f7 af ff ff 
;/        DUP IF   DUP  LIT,  ['] + COMPILE,
	call	dup	# 51a9 e8 ba af ff ff 
	test	%eax,%eax	# 51ae 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 51b0 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 51b3 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FIELD+0x38 	# 51b7 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	dup	# 51bd e8 a6 af ff ff 
	call	LITcom	# 51c2 e8 5b d4 ff ff 
/*	sub	$0x04,%esi	# 51c7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 51ca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xBC,%eax	# 51cd 	*/.byte 0xB8,0xBC,0x0,0x0,0x0
	call	COMPILEcom	# 51d2 e8 56 d3 ff ff 
;/            THEN DROP
	call	drop	# 51d7 e8 a0 af ff ff 
;/       [COMPILE] ;
	call	end	# 51dc e8 a9 ff ff ff 
;/       + ;  
	call	add	# 51e1 e8 d6 ae ff ff 
	ret		# 51e6 c3 
;/[ELSE]
;/T: FIELD
;/  CREATE OVER , + 
;/  DOES> @ +
;/;
;/[THEN]
;/
;/1 CONSTANT &IMMEDIATE
;/
;/T: IMMEDIATE
;/  &IMMEDIATE LAST @ NAME>F OR!


IMMEDIATE:
/*	sub	$0x04,%esi	# 51e7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 51ea 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 51ed 	*/.byte 0xB8,0x1,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 51f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 51f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 51f8 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 51fd e8 c2 af ff ff 
/*	sub	$0x08,%eax	# 5202 	*/.byte 0x83,0xE8,0x8
	call	ORsave	# 5205 e8 81 bd ff ff 
;/;
	ret		# 520a c3 
;/
;/1 VALUE R/O ( -- fam ) \ 94 FILE


RrslO:
	call	DOVALUE	# 520b e8 4b be ff ff 

	DB 0x1,0x0,0x0,0x0
;/2 VALUE W/O ( -- fam ) \ 94 FILE

WrslO:
	call	DOVALUE	# 5214 e8 42 be ff ff 

	DB 0x2,0x0,0x0,0x0
;/3 VALUE R/W ( -- fam ) \ 94 FILE

RrslW:
	call	DOVALUE	# 521d e8 39 be ff ff 

	DB 0x3,0x0,0x0,0x0
;/
;/VARIABLE EMITVAR
	DB 0x0,0x0
	DB 0x0,0x0
;/
;/DEFER _OPEN-FILE

_OPENsubFILE:
	call	DOVECT	# 522a e8 24 be ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0,0x0
;/DEFER CLOSE-FILE-DROP

CLOSEsubFILEsubDROP:
	call	DOVECT	# 5237 e8 17 be ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0,0x0
;/DEFER _READ-FILE ( a n st -- read-n ) 

_READsubFILE:
	call	DOVECT	# 5244 e8 a be ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0
	DB 0x0
;/
;/: CLOSE-FILE CLOSE-FILE-DROP 0 ;

CLOSEsubFILE:
	call	CLOSEsubFILEsubDROP	# 5251 e8 e1 ff ff ff 
/*	sub	$0x04,%esi	# 5256 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5259 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 525c 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 5261 c3 
;/
;/CREATE FILENAMEBUF $101 ALLOT

	DD 0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DB 0x0,0x0
	DB 0x0,0x0,0x0
;/
;/: >EFIFILENAME0 ( adr1 len -- adr ) FILENAMEBUF $! FILENAMEBUF ; 

greatEFIFILENAME0:
/*	sub	$0x04,%esi	# 5363 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5366 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5262,%eax	# 5369 	*/.byte 0xB8,0x62,0x52,0x0,0x0
	call	dolsave	# 536e e8 ad c3 ff ff 
/*	sub	$0x04,%esi	# 5373 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5376 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5262,%eax	# 5379 	*/.byte 0xB8,0x62,0x52,0x0,0x0
	ret		# 537e c3 
;/' >EFIFILENAME0 ->DEFER >EFIFILENAME


greatEFIFILENAME:
	call	DOVECT	# 537f e8 cf bc ff ff 

	DD 0x5363
	DB 0x0,0x0,0x0,0x0
;/
;/: OPEN-FILE ( c-addr u fam -- fileid ior )
;/ DROP >EFIFILENAME _OPEN-FILE 0 ;

OPENsubFILE:
	call	drop	# 538c e8 eb ad ff ff 
	call	greatEFIFILENAME	# 5391 e8 e9 ff ff ff 
	call	_OPENsubFILE	# 5396 e8 8f fe ff ff 
/*	sub	$0x04,%esi	# 539b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 539e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 53a1 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 53a6 c3 
;/
;/: READ-FILE ( c-addr u1 fileid -- u2 ior ) \ 94 FILE
;/  _READ-FILE  0 ;


READsubFILE:
	call	_READsubFILE	# 53a7 e8 98 fe ff ff 
/*	sub	$0x04,%esi	# 53ac 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53af 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 53b2 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 53b7 c3 
;/
;/0 VALUE c-addr


csubaddr:
	call	DOVALUE	# 53b8 e8 9e bc ff ff 

	DB 0x0,0x0,0x0
	DB 0x0
;/0 VALUE u1

u1:
	call	DOVALUE	# 53c1 e8 95 bc ff ff 

	DB 0x0,0x0
	DB 0x0,0x0
;/0 VALUE fileid

fileid:
	call	DOVALUE	# 53ca e8 8c bc ff ff 

	DB 0x0
	DB 0x0,0x0,0x0
;/
;/DEFER READ-CHAR

READsubCHAR:
	call	DOVECT	# 53d3 e8 7b bc ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0,0x0
;/
;/: READ-LINE ( c-addr u1 fileid -- u2 flg ior ) \ 94 FILE
;/\ CR ." READ-LINE=<" 3DUP H. H. H. ." >"
;/ TO fileid

READsubLINE:
/*	sub	$0x04,%esi	# 53e0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53e3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x53CF,%eax	# 53e6 	*/.byte 0xB8,0xCF,0x53,0x0,0x0
	call	save	# 53eb e8 f0 ad ff ff 
;/ TO u1
/*	sub	$0x04,%esi	# 53f0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53f3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x53C6,%eax	# 53f6 	*/.byte 0xB8,0xC6,0x53,0x0,0x0
	call	save	# 53fb e8 e0 ad ff ff 
;/ DUP
	call	dup	# 5400 e8 63 ad ff ff 
;/ TO c-addr
/*	sub	$0x04,%esi	# 5405 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5408 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x53BD,%eax	# 540b 	*/.byte 0xB8,0xBD,0x53,0x0,0x0
	call	save	# 5410 e8 cb ad ff ff 
;/  BEGIN DUP c-addr - u1 U< 
	call	dup	# 5415 e8 4e ad ff ff 
	call	csubaddr	# 541a e8 99 ff ff ff 
	call	sub	# 541f e8 ac ac ff ff 
	call	u1	# 5424 e8 98 ff ff ff 
	call	Uless	# 5429 e8 c1 bc ff ff 
;/  WHILE fileid READ-CHAR
	test	%eax,%eax	# 542e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5430 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5433 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0x156 	# 5437 	*/.byte 0xF,0x84,0xF9,0x0,0x0,0x0
	call	fileid	# 543d e8 88 ff ff ff 
	call	READsubCHAR	# 5442 e8 8c ff ff ff 
;/   DUP  -1  = IF DROP c-addr -   0  0  BREAK
	call	dup	# 5447 e8 1c ad ff ff 
/*	sub	$0x04,%esi	# 544c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 544f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5452 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	equ	# 5457 e8 4a bc ff ff 
	test	%eax,%eax	# 545c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 545e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5461 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0xb1 	# 5465 	*/.byte 0xF,0x84,0x26,0x0,0x0,0x0
	call	drop	# 546b e8 c ad ff ff 
	call	csubaddr	# 5470 e8 43 ff ff ff 
	call	sub	# 5475 e8 56 ac ff ff 
/*	sub	$0x04,%esi	# 547a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 547d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5480 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 5485 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5488 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 548b 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 5490 c3 
;/   DUP  0xA = IF DROP c-addr -  -1  0  BREAK
	call	dup	# 5491 e8 d2 ac ff ff 
/*	sub	$0x04,%esi	# 5496 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5499 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 549c 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	equ	# 54a1 e8 0 bc ff ff 
	test	%eax,%eax	# 54a6 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 54a8 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 54ab 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0xfb 	# 54af 	*/.byte 0xF,0x84,0x26,0x0,0x0,0x0
	call	drop	# 54b5 e8 c2 ac ff ff 
	call	csubaddr	# 54ba e8 f9 fe ff ff 
	call	sub	# 54bf e8 c ac ff ff 
/*	sub	$0x04,%esi	# 54c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 54c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 54ca 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 54cf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 54d2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 54d5 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 54da c3 
;/   DUP  0xD = IF DROP c-addr -  -1  0  BREAK
	call	dup	# 54db e8 88 ac ff ff 
/*	sub	$0x04,%esi	# 54e0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 54e3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 54e6 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	equ	# 54eb e8 b6 bb ff ff 
	test	%eax,%eax	# 54f0 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 54f2 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 54f5 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0x145 	# 54f9 	*/.byte 0xF,0x84,0x26,0x0,0x0,0x0
	call	drop	# 54ff e8 78 ac ff ff 
	call	csubaddr	# 5504 e8 af fe ff ff 
	call	sub	# 5509 e8 c2 ab ff ff 
/*	sub	$0x04,%esi	# 550e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5511 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5514 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 5519 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 551c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 551f 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 5524 c3 
;/   OVER C! 1+
	call	over	# 5525 e8 76 ac ff ff 
	call	csave	# 552a e8 c9 ac ff ff 
/*	inc	%eax	# 552f 	*/.byte 0xFF,0xC0
;/  REPEAT
/*	jmp	READsubLINE+0x35 	# 5531 	*/.byte 0xE9,0xDF,0xFE,0xFF,0xFF
;/  c-addr -  -1 0
	call	csubaddr	# 5536 e8 7d fe ff ff 
	call	sub	# 553b e8 90 ab ff ff 
/*	sub	$0x04,%esi	# 5540 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5543 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5546 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 554b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 554e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5551 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/;
	ret		# 5556 c3 
;/
;/DEFER MALLOC


MALLOC:
	call	DOVECT	# 5557 e8 f7 ba ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0,0x0
;/DEFER FREEDROP

FREEDROP:
	call	DOVECT	# 5564 e8 ea ba ff ff 

	DD 0x3EC8
	DB 0x0,0x0,0x0
	DB 0x0
;/
;/: ALLOCATE MALLOC DUP 0< ;

ALLOCATE:
	call	MALLOC	# 5571 e8 e1 ff ff ff 
	call	dup	# 5576 e8 ed ab ff ff 
/*	sar	$0x1F,%eax	# 557b 	*/.byte 0xC1,0xF8,0x1F
	ret		# 557e c3 
;/: FREE FREEDROP 0 ;


FREE:
	call	FREEDROP	# 557f e8 e0 ff ff ff 
/*	sub	$0x04,%esi	# 5584 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5587 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 558a 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 558f c3 
;/
;/: FREFILL ( h -- flag )
;/  TIB TC/L ROT


FREFILL:
	call	TIB	# 5590 e8 13 d7 ff ff 
/*	sub	$0x04,%esi	# 5595 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5598 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFF,%eax	# 559b 	*/.byte 0xB8,0xFF,0x0,0x0,0x0
	call	rot	# 55a0 e8 f ac ff ff 
;/ READ-LINE
	call	READsubLINE	# 55a5 e8 36 fe ff ff 
;/ THROW
	call	THROW	# 55aa e8 47 c2 ff ff 
;/  SWAP
	call	swap	# 55af e8 dc ab ff ff 
;/  #TIB !  0 >IN ! CURSTR 1+!
/*	sub	$0x04,%esi	# 55b4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55b7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 55ba 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 55bf e8 1c ac ff ff 
/*	sub	$0x04,%esi	# 55c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 55ca 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 55cf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55d2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 55d5 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 55da e8 1 ac ff ff 
/*	sub	$0x04,%esi	# 55df 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55e2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B23,%eax	# 55e5 	*/.byte 0xB8,0x23,0x3B,0x0,0x0
	call	_1addsave	# 55ea e8 6b b9 ff ff 
;/  0 SOURCE + C!
/*	sub	$0x04,%esi	# 55ef 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55f2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 55f5 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	SOURCE	# 55fa e8 b2 d6 ff ff 
	call	add	# 55ff e8 b8 aa ff ff 
	call	csave	# 5604 e8 ef ab ff ff 
;/ DUP IF <PRE> THEN
	call	dup	# 5609 e8 5a ab ff ff 
	test	%eax,%eax	# 560e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5610 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5613 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FREFILL+0x92 	# 5617 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	lessPREgreat	# 561d e8 6f de ff ff 
;/;
	ret		# 5622 c3 
;/
;/: REFILL ( -- flag ) \ 94 FILE EXT
;/  SOURCE-ID  0 > IF ( included text )


REFILL:
	call	SOURCEsubID	# 5623 e8 77 d6 ff ff 
/*	sub	$0x04,%esi	# 5628 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 562b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 562e 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	great	# 5633 e8 97 ba ff ff 
	test	%eax,%eax	# 5638 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 563a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 563d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	REFILL+0x2f 	# 5641 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
;/  SOURCE-ID
	call	SOURCEsubID	# 5647 e8 53 d6 ff ff 
;/ FREFILL
	call	FREFILL	# 564c e8 3f ff ff ff 
;/  EXIT  THEN
	ret		# 5651 c3 
;/  QUERY TRUE
	call	QUERY	# 5652 e8 af dd ff ff 
/*	sub	$0x04,%esi	# 5657 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 565a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 565d 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
;/;
	ret		# 5662 c3 
;/
;/: FQUIT
;/ BEGIN  REFILL


FQUIT:
	call	REFILL	# 5663 e8 bb ff ff ff 
;/
;/ WHILE  INTERPRET
	test	%eax,%eax	# 5668 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 566a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 566d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FQUIT+0x1b 	# 5671 	*/.byte 0xF,0x84,0x7,0x0,0x0,0x0
	call	INTERPRET	# 5677 e8 3e db ff ff 
;/ REPEAT ;
	jmp	FQUIT	# 567c eb e5 
	ret		# 567e c3 
