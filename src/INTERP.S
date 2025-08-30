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
;/CREATE VOC-LIST FORTH-WORDLIST TCELL+ L,
	DB 0xC9,0x2B,0x0,0x0
;/
;/CREATE CWWW FORTH-WORDLIST L,
	DB 0xC5
	DB 0x2B,0x0,0x0
;/
;/CREATE VWWW FORTH-WORDLIST TCELL+ L,
	DB 0xC9,0x2B,0x0,0x0
;/
;/: DO-VOC R> 1 ANDC

DOsubVOC:
	call	dup	# 2c1f e8 44 d5 ff ff 
	pop	%rax	# 2c24 58 
/*	sub	$0x04,%esi	# 2c25 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c28 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 2c2b 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	ANDC	# 2c30 e8 65 e3 ff ff 
;/ CONTEXT ! ;
/*	sub	$0x04,%esi	# 2c35 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c38 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 2c3b 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 2c40 e8 9b d5 ff ff 
	ret		# 2c45 c3 
;/
;/: ?PAIRS        \ x1 x1 --
;/  XOR -22 ?THROW ;


quePAIRS:
	call	xor	# 2c46 e8 d9 d4 ff ff 
/*	sub	$0x04,%esi	# 2c4b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c4e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 2c51 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	queTHROW	# 2c56 e8 ec eb ff ff 
	ret		# 2c5b c3 
;/
;/
;/T: DEFINITIONS  ( --- )
;/\ Set the definitions wordlist to the last wordlist in the search order.
;/  CONTEXT @ CURRENT ! ;


DEFINITIONS:
/*	sub	$0x04,%esi	# 2c5c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c5f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 2c62 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	load	# 2c67 e8 58 d5 ff ff 
/*	sub	$0x04,%esi	# 2c6c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2c6f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 2c72 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	save	# 2c77 e8 64 d5 ff ff 
	ret		# 2c7c c3 
;/
;/T: ALIGN HERE ALIGNED DP ! ;


ALIGN:
	call	HERE	# 2c7d e8 a0 f8 ff ff 
	call	ALIGNED	# 2c82 e8 f0 e7 ff ff 
	call	DP	# 2c87 e8 1c e6 ff ff 
	call	save	# 2c8c e8 4f d5 ff ff 
	ret		# 2c91 c3 
;/T: HALIGN HERE HALIGNED DP ! ;


HALIGN:
	call	HERE	# 2c92 e8 8b f8 ff ff 
	call	HALIGNED	# 2c97 e8 7e e7 ff ff 
	call	DP	# 2c9c e8 7 e6 ff ff 
	call	save	# 2ca1 e8 3a d5 ff ff 
	ret		# 2ca6 c3 
;/
;/0 VALUE SOURCE-ID


SOURCEsubID:
	call	DOVALUE	# 2ca7 e8 af e3 ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/ATIB VALUE TIB

TIB:
	call	DOVALUE	# 2cb0 e8 a6 e3 ff ff 

	DB 0x13,0xB,0x0
	DB 0x0
;/: SOURCE TIB  #TIB @ ;

SOURCE:
	call	TIB	# 2cb9 e8 f2 ff ff ff 
/*	sub	$0x04,%esi	# 2cbe 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cc1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2cc4 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	load	# 2cc9 e8 f6 d4 ff ff 
	ret		# 2cce c3 
;/
;/: SOURCE! ( c-addr u -- ) 
;/  #TIB ! TO TIB ;


SOURCEsave:
/*	sub	$0x04,%esi	# 2ccf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cd2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2cd5 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 2cda e8 1 d5 ff ff 
/*	sub	$0x04,%esi	# 2cdf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2ce2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CB5,%eax	# 2ce5 	*/.byte 0xB8,0xB5,0x2C,0x0,0x0
	call	save	# 2cea e8 f1 d4 ff ff 
	ret		# 2cef c3 
;/
;/: EndOfChunk ( -- flag )
;/ >IN @ SOURCE NIP < 0=        \ >IN 


EndOfChunk:
/*	sub	$0x04,%esi	# 2cf0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2cf3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2cf6 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2cfb e8 c4 d4 ff ff 
	call	SOURCE	# 2d00 e8 b4 ff ff ff 
	call	NIP	# 2d05 e8 c1 e3 ff ff 
	call	less	# 2d0a e8 b1 e3 ff ff 
/*	sub	$0x01,%eax	# 2d0f 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2d12 	*/.byte 0x19,0xC0
;/;
	ret		# 2d14 c3 
;/
;/: IsDelimiter ( char -- flag )
;/ $20 1+ < ;


IsDelimiter:
/*	sub	$0x04,%esi	# 2d15 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d18 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 2d1b 	*/.byte 0xB8,0x20,0x0,0x0,0x0
/*	inc	%eax	# 2d20 	*/.byte 0xFF,0xC0
	call	less	# 2d22 e8 99 e3 ff ff 
	ret		# 2d27 c3 
;/
;/: CharAddr ( -- c-addr )
;/  SOURCE DROP >IN @ +


CharAddr:
	call	SOURCE	# 2d28 e8 8c ff ff ff 
	call	drop	# 2d2d e8 4a d4 ff ff 
/*	sub	$0x04,%esi	# 2d32 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d35 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2d38 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2d3d e8 82 d4 ff ff 
	call	add	# 2d42 e8 75 d3 ff ff 
;/;
	ret		# 2d47 c3 
;/
;/: PeekChar ( -- char )
;/  CharAddr C@


PeekChar:
	call	CharAddr	# 2d48 e8 db ff ff ff 
	call	cload	# 2d4d e8 7e d4 ff ff 
;/;
	ret		# 2d52 c3 
;/
;/: GetChar ( -- char flag )
;/ EndOfChunk


GetChar:
	call	EndOfChunk	# 2d53 e8 98 ff ff ff 
;/ IF 0 FALSE
	test	%eax,%eax	# 2d58 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2d5a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2d5d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GetChar+0x2f 	# 2d61 	*/.byte 0xF,0x84,0x1B,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2d67 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d6a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2d6d 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2d72 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d75 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2d78 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/	ELSE PeekChar TRUE THEN ;
/*	jmp	GetChar+0x3f 	# 2d7d 	*/.byte 0xE9,0x10,0x0,0x0,0x0
	call	PeekChar	# 2d82 e8 c1 ff ff ff 
/*	sub	$0x04,%esi	# 2d87 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2d8a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 2d8d 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	ret		# 2d92 c3 
;/
;/: OnDelimiter ( -- flag )
;/	GetChar SWAP IsDelimiter AND ;


OnDelimiter:
	call	GetChar	# 2d93 e8 bb ff ff ff 
	call	swap	# 2d98 e8 f3 d3 ff ff 
	call	IsDelimiter	# 2d9d e8 73 ff ff ff 
	call	and	# 2da2 e8 3d d3 ff ff 
	ret		# 2da7 c3 
;/
;/: SkipDelimiters ( -- ) \ 
;/	BEGIN	OnDelimiter


SkipDelimiters:
	call	OnDelimiter	# 2da8 e8 e6 ff ff ff 
;/	WHILE	>IN 1+!
	test	%eax,%eax	# 2dad 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2daf 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2db2 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipDelimiters+0x26 	# 2db6 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2dbc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2dbf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2dc2 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2dc7 e8 8e e1 ff ff 
;/	REPEAT >IN @   >IN_WORD ! ;
	jmp	SkipDelimiters	# 2dcc eb da 
/*	sub	$0x04,%esi	# 2dce 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2dd1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2dd4 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2dd9 e8 e6 d3 ff ff 
/*	sub	$0x04,%esi	# 2dde 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2de1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD15,%eax	# 2de4 	*/.byte 0xB8,0x15,0xD,0x0,0x0
	call	save	# 2de9 e8 f2 d3 ff ff 
	ret		# 2dee c3 
;/
;/: OnNotDelimiter ( -- flag )
;/  GetChar SWAP IsDelimiter 0= AND ;


OnNotDelimiter:
	call	GetChar	# 2def e8 5f ff ff ff 
	call	swap	# 2df4 e8 97 d3 ff ff 
	call	IsDelimiter	# 2df9 e8 17 ff ff ff 
/*	sub	$0x01,%eax	# 2dfe 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2e01 	*/.byte 0x19,0xC0
	call	and	# 2e03 e8 dc d2 ff ff 
	ret		# 2e08 c3 
;/
;/: SkipWord ( -- ) \ 
;/ BEGIN	OnNotDelimiter


SkipWord:
	call	OnNotDelimiter	# 2e09 e8 e1 ff ff ff 
;/ WHILE	>IN 1+!
	test	%eax,%eax	# 2e0e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2e10 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2e13 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipWord+0x26 	# 2e17 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2e1d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e20 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e23 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2e28 e8 2d e1 ff ff 
;/ REPEAT ;
	jmp	SkipWord	# 2e2d eb da 
	ret		# 2e2f c3 
;/
;/
;/: ParseWord ( -- c-addr u )
;/ CharAddr


ParseWord:
	call	CharAddr	# 2e30 e8 f3 fe ff ff 
;/ >IN @ 
/*	sub	$0x04,%esi	# 2e35 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e38 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e3b 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2e40 e8 7f d3 ff ff 
;/ SkipWord
	call	SkipWord	# 2e45 e8 bf ff ff ff 
;/ >IN @ - NEGATE ;
/*	sub	$0x04,%esi	# 2e4a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e4d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e50 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2e55 e8 6a d3 ff ff 
	call	sub	# 2e5a e8 71 d2 ff ff 
/*		neg	%eax	# 2e5f 	*/.byte 0xF7,0xD8
	ret		# 2e61 c3 
;/
;/: PSKIP ( char "ccc<char>" -- )
;/\ 
;/  BEGIN
;/    DUP GetChar >R = R> AND


PSKIP:
	call	dup	# 2e62 e8 1 d3 ff ff 
	call	GetChar	# 2e67 e8 e7 fe ff ff 
	Push	%rax	# 2e6c 50 
	call	drop	# 2e6d e8 a d3 ff ff 
	call	equ	# 2e72 e8 2f e2 ff ff 
	call	dup	# 2e77 e8 ec d2 ff ff 
	pop	%rax	# 2e7c 58 
	call	and	# 2e7d e8 62 d2 ff ff 
;/  WHILE
	test	%eax,%eax	# 2e82 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2e84 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2e87 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	PSKIP+0x41 	# 2e8b 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
;/    >IN 1+!
/*	sub	$0x04,%esi	# 2e91 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2e94 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2e97 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2e9c e8 b9 e0 ff ff 
;/  REPEAT DROP
	jmp	PSKIP	# 2ea1 eb bf 
	call	drop	# 2ea3 e8 d4 d2 ff ff 
;/;
	ret		# 2ea8 c3 
;/
;/: PARSE-NAME ( -- c-addr u )
;/  SkipDelimiters


PARSEsubNAME:
	call	SkipDelimiters	# 2ea9 e8 fa fe ff ff 
;/  ParseWord
	call	ParseWord	# 2eae e8 7d ff ff ff 
;/  >IN @ 1+ #TIB @ MIN >IN !   \ 
/*	sub	$0x04,%esi	# 2eb3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2eb6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2eb9 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2ebe e8 1 d3 ff ff 
/*	inc	%eax	# 2ec3 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 2ec5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2ec8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 2ecb 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	load	# 2ed0 e8 ef d2 ff ff 
	call	MIN	# 2ed5 e8 ea e0 ff ff 
/*	sub	$0x04,%esi	# 2eda 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2edd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2ee0 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 2ee5 e8 f6 d2 ff ff 
;/;
	ret		# 2eea c3 
;/
;/: SkipUpTo ( char -- ) \ 
;/  BEGIN
;/    DUP GetChar >R <> R> AND


SkipUpTo:
	call	dup	# 2eeb e8 78 d2 ff ff 
	call	GetChar	# 2ef0 e8 5e fe ff ff 
	Push	%rax	# 2ef5 50 
	call	drop	# 2ef6 e8 81 d2 ff ff 
	call	lessgreat	# 2efb e8 de e1 ff ff 
	call	dup	# 2f00 e8 63 d2 ff ff 
	pop	%rax	# 2f05 58 
	call	and	# 2f06 e8 d9 d1 ff ff 
;/  WHILE
	test	%eax,%eax	# 2f0b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2f0d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2f10 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SkipUpTo+0x41 	# 2f14 	*/.byte 0xF,0x84,0x12,0x0,0x0,0x0
;/    >IN 1+!
/*	sub	$0x04,%esi	# 2f1a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f1d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f20 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2f25 e8 30 e0 ff ff 
;/  REPEAT DROP
	jmp	SkipUpTo	# 2f2a eb bf 
	call	drop	# 2f2c e8 4b d2 ff ff 
;/;
	ret		# 2f31 c3 
;/
;/: PARSE ( char "ccc<char>" -- c-addr u ) \ 94 CORE EXT
;/  CharAddr >IN @


PARSE:
	call	CharAddr	# 2f32 e8 f1 fd ff ff 
/*	sub	$0x04,%esi	# 2f37 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f3a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f3d 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2f42 e8 7d d2 ff ff 
;/  ROT SkipUpTo
	call	rot	# 2f47 e8 68 d2 ff ff 
	call	SkipUpTo	# 2f4c e8 9a ff ff ff 
;/  >IN @ - NEGATE
/*	sub	$0x04,%esi	# 2f51 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f54 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f57 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 2f5c e8 63 d2 ff ff 
	call	sub	# 2f61 e8 6a d1 ff ff 
/*		neg	%eax	# 2f66 	*/.byte 0xF7,0xD8
;/  >IN 1+!
/*	sub	$0x04,%esi	# 2f68 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2f6b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 2f6e 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	_1addsave	# 2f73 e8 e2 df ff ff 
;/;
	ret		# 2f78 c3 
;/
;/: SEARCH-NFA1 ( c-addr u wid --- 0 | nfa )
;/	@


SEARCHsubNFA1:
	call	load	# 2f79 e8 46 d2 ff ff 
;/	BEGIN   DUP \  CR ." S=" DUP H.  DUP COUNT TYPE
	call	dup	# 2f7e e8 e5 d1 ff ff 
;/	WHILE
	test	%eax,%eax	# 2f83 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2f85 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2f88 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubNFA1+0x63 	# 2f8c 	*/.byte 0xF,0x84,0x4A,0x0,0x0,0x0
;/	>R 2DUP	R@ COUNT COMPARE 0= 
	Push	%rax	# 2f92 50 
	call	drop	# 2f93 e8 e4 d1 ff ff 
	call	_2DUP	# 2f98 e8 ea e3 ff ff 
	call	dup	# 2f9d e8 c6 d1 ff ff 
/*	mov	(%rsp),%eax	# 2fa2 	*/.byte 0x8B,0x4,0x24
	call	COUNT	# 2fa5 e8 e3 e0 ff ff 
	call	COMPARE	# 2faa e8 7a e5 ff ff 
/*	sub	$0x01,%eax	# 2faf 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2fb2 	*/.byte 0x19,0xC0
;/		IF 2DROP R>
	test	%eax,%eax	# 2fb4 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2fb6 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2fb9 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubNFA1+0x56 	# 2fbd 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	_2DROP	# 2fc3 e8 b4 e3 ff ff 
	call	dup	# 2fc8 e8 9b d1 ff ff 
	pop	%rax	# 2fcd 58 
;/		BREAK
	ret		# 2fce c3 
;/ 	R> CDR
	call	dup	# 2fcf e8 94 d1 ff ff 
	pop	%rax	# 2fd4 58 
	call	CDR	# 2fd5 e8 bc e2 ff ff 
;/	REPEAT
	jmp	SEARCHsubNFA1+0x5 	# 2fda eb a2 
;/	2DROP DROP 0
	call	_2DROP	# 2fdc e8 9b e3 ff ff 
	call	drop	# 2fe1 e8 96 d1 ff ff 
/*	sub	$0x04,%esi	# 2fe6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2fe9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2fec 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/;
	ret		# 2ff1 c3 
;/
;/' SEARCH-NFA1 ->DEFER SEARCH-NFA


SEARCHsubNFA:
	call	DOVECT	# 2ff2 e8 5c e0 ff ff 

	DD 0x2F79
	DB 0x0,0x0,0x0,0x0
;/
;/: SEARCH-WORDLIST1 ( c-addr u wid --- 0 | xt 1 xt -1)
;/\ Search the wordlist with address wid for the name c-addr u.
;/\ Return 0 if not found, the execution token xt and -1 for non-immediate
;/\ words and xt and 1 for immediate words.
;/        SEARCH-NFA DUP

SEARCHsubWORDLIST1:
	call	SEARCHsubNFA	# 2fff e8 ee ff ff ff 
	call	dup	# 3004 e8 5f d1 ff ff 
;/	IF	DUP NAME> SWAP
	test	%eax,%eax	# 3009 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 300b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 300e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SEARCHsubWORDLIST1+0x52 	# 3012 	*/.byte 0xF,0x84,0x39,0x0,0x0,0x0
	call	dup	# 3018 e8 4b d1 ff ff 
	call	NAMEgreat	# 301d e8 7d e2 ff ff 
	call	swap	# 3022 e8 69 d1 ff ff 
;/		NAME>F C@ 1 AND 1- 1 OR
/*	sub	$0x08,%eax	# 3027 	*/.byte 0x83,0xE8,0x8
	call	cload	# 302a e8 a1 d1 ff ff 
/*	sub	$0x04,%esi	# 302f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3032 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 3035 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	and	# 303a e8 a5 d0 ff ff 
/*	dec	%eax	# 303f 	*/.byte 0xFF,0xC8
/*	sub	$0x04,%esi	# 3041 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3044 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 3047 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	or	# 304c e8 bf d0 ff ff 
;/	THEN
;/
;/;
	ret		# 3051 c3 
;/
;/' SEARCH-WORDLIST1 ->DEFER SEARCH-WORDLIST


SEARCHsubWORDLIST:
	call	DOVECT	# 3052 e8 fc df ff ff 

	DD 0x2FFF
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
/*	sub	$0x04,%esi	# 305f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3062 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 3065 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
;/  BEGIN	DUP @ \ DUP H.
	call	dup	# 306a e8 f9 d0 ff ff 
	call	load	# 306f e8 50 d1 ff ff 
;/  WHILE	>R
	test	%eax,%eax	# 3074 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3076 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3079 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SFIND+0x70 	# 307d 	*/.byte 0xF,0x84,0x4C,0x0,0x0,0x0
	Push	%rax	# 3083 50 
	call	drop	# 3084 e8 f3 d0 ff ff 
;/	2DUP  R@  @  SEARCH-WORDLIST ?DUP
	call	_2DUP	# 3089 e8 f9 e2 ff ff 
	call	dup	# 308e e8 d5 d0 ff ff 
/*	mov	(%rsp),%eax	# 3093 	*/.byte 0x8B,0x4,0x24
	call	load	# 3096 e8 29 d1 ff ff 
	call	SEARCHsubWORDLIST	# 309b e8 b2 ff ff ff 
	call	queDUP	# 30a0 e8 6 df ff ff 
;/	IF    RDROP 2NIP EXIT \ Exit if found.
	test	%eax,%eax	# 30a5 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 30a7 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 30aa 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SFIND+0x60 	# 30ae 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 30b4 	*/.byte 0x48,0x8D,0x64,0x24,0x8
	call	_2NIP	# 30b9 e8 40 df ff ff 
	ret		# 30be c3 
;/	THEN
;/	R> CELL+
	call	dup	# 30bf e8 a4 d0 ff ff 
	pop	%rax	# 30c4 58 
/*	inc	%eax	# 30c5 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30c7 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30c9 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 30cb 	*/.byte 0xFF,0xC0
;/  REPEAT @
	jmp	SFIND+0xb 	# 30cd eb 9b 
	call	load	# 30cf e8 f0 d0 ff ff 
;/;
	ret		# 30d4 c3 
;/
;/: ?STACK ( -> ) \ 
;/ SP@ SP0 @ SWAP U< IF SP0 @ SP! -4 THROW THEN


queSTACK:
	call	SPload	# 30d5 e8 f9 e0 ff ff 
/*	sub	$0x04,%esi	# 30da 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 30dd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 30e0 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 30e5 e8 da d0 ff ff 
	call	swap	# 30ea e8 a1 d0 ff ff 
	call	Uless	# 30ef e8 fb df ff ff 
	test	%eax,%eax	# 30f4 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 30f6 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 30f9 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queSTACK+0x53 	# 30fd 	*/.byte 0xF,0x84,0x25,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3103 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3106 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 3109 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 310e e8 b1 d0 ff ff 
	call	SPsave	# 3113 e8 c7 e0 ff ff 
/*	sub	$0x04,%esi	# 3118 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 311b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFC,%eax	# 311e 	*/.byte 0xB8,0xFC,0xFF,0xFF,0xFF
	call	THROW	# 3123 e8 ce e6 ff ff 
;/\  SP@ HERE - 0xE00 U< IF ." STACK: MAM" ABORT THEN
;/;
	ret		# 3128 c3 
;/
;/' NOOP ->DEFER MEM_TST


MEM_TST:
	call	DOVECT	# 3129 e8 25 df ff ff 

	DD 0xFB3
	DB 0x0,0x0,0x0,0x0
;/
;/: INTERPRET_ ( -> ) \ 
;/  SAVEERR? ON

INTERPRET_:
/*	sub	$0x04,%esi	# 3136 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3139 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 313c 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	ON	# 3141 e8 39 df ff ff 
;/  BEGIN	PARSE-NAME DUP
	call	PARSEsubNAME	# 3146 e8 5e fd ff ff 
	call	dup	# 314b e8 18 d0 ff ff 
;/  WHILE
	test	%eax,%eax	# 3150 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3152 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3155 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x86 	# 3159 	*/.byte 0xF,0x84,0x5D,0x0,0x0,0x0
;/ SFIND ?DUP
	call	SFIND	# 315f e8 fb fe ff ff 
	call	queDUP	# 3164 e8 42 de ff ff 
;/	IF     STATE @ =
	test	%eax,%eax	# 3169 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 316b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 316e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x7a 	# 3172 	*/.byte 0xF,0x84,0x38,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3178 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 317b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 317e 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 3183 e8 3c d0 ff ff 
	call	equ	# 3188 e8 19 df ff ff 
;/		IF COMPILE,
	test	%eax,%eax	# 318d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 318f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3192 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INTERPRET_+0x70 	# 3196 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COMPILEcom	# 319c e8 8c f3 ff ff 
;/		ELSE EXECUTE
/*	jmp	INTERPRET_+0x75 	# 31a1 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	execute	# 31a6 e8 b1 d2 ff ff 
;/		THEN
;/	ELSE
/*	jmp	INTERPRET_+0x7f 	# 31ab 	*/.byte 0xE9,0x5,0x0,0x0,0x0
;/ 	?SLITERAL
	call	queSLITERAL	# 31b0 e8 93 f9 ff ff 
;/        THEN
;/
;/    ?STACK \  MEM_TST \  CACHBREAK
	call	queSTACK	# 31b5 e8 1b ff ff ff 
;/  REPEAT 2DROP
	jmp	INTERPRET_+0x10 	# 31ba eb 8a 
	call	_2DROP	# 31bc e8 bb e1 ff ff 
;/;
	ret		# 31c1 c3 
;/
;/
;/\ - &INTERPRET_ VARIABLE  &INTERPRET_
;/
;/\ CREATE IIII ' INTERPRET_ ,
;/\ CREATE &INTERPRET ' INTERPRET_ ,
;/\ : INTERPRET &INTERPRET PERFORM ;
;/' INTERPRET_ ->DEFER INTERPRET


INTERPRET:
	call	DOVECT	# 31c2 e8 8c de ff ff 

	DD 0x3136
	DB 0x0,0x0,0x0,0x0
;/
;/: .ID ( NFA -- )   COUNT TYPE ;

dotID:
	call	COUNT	# 31cf e8 b9 de ff ff 
	call	TYPE	# 31d4 e8 34 e1 ff ff 
	ret		# 31d9 c3 
;/
;/VARIABLE ID_SHIFT

	DB 0x0,0x0,0x0,0x0
;/: ID_SHIFT@ ID_SHIFT @ ;

ID_SHIFTload:
/*	sub	$0x04,%esi	# 31de 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 31e1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x31DA,%eax	# 31e4 	*/.byte 0xB8,0xDA,0x31,0x0,0x0
	call	load	# 31e9 e8 d6 cf ff ff 
	ret		# 31ee c3 
;/
;/\ : JKEY#  #JKEY >CPF WPF> ;
;/\ : GKEY#  JKEY#  DUP $200 AND ID_SHIFT ! $1FF AND ;
;/\ : GKEY?#  #GKEY? >CPF PF> ;
;/
;/0 VALUE UTT?


UTTque:
	call	DOVALUE	# 31ef e8 67 de ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/: ACCEPT1 ( C-ADDR +N -- +N' ) \ GET LINE FROM TERM'L
;/   OVER + 1- OVER      \ SA EA A

ACCEPT1:
	call	over	# 31f8 e8 a3 cf ff ff 
	call	add	# 31fd e8 ba ce ff ff 
/*	dec	%eax	# 3202 	*/.byte 0xFF,0xC8
	call	over	# 3204 e8 97 cf ff ff 
;/   BEGIN
;/ KEY       \ SA EA A C
	call	KEY	# 3209 e8 19 e1 ff ff 
;/   DUP $D <>
	call	dup	# 320e e8 55 cf ff ff 
/*	sub	$0x04,%esi	# 3213 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3216 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 3219 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	lessgreat	# 321e e8 bb de ff ff 
;/  OVER $A <> AND
	call	over	# 3223 e8 78 cf ff ff 
/*	sub	$0x04,%esi	# 3228 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 322b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 322e 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	lessgreat	# 3233 e8 a6 de ff ff 
	call	and	# 3238 e8 a7 ce ff ff 
;/  WHILE
	test	%eax,%eax	# 323d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 323f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3242 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x1ef 	# 3246 	*/.byte 0xF,0x84,0x9B,0x1,0x0,0x0
;/       DUP 27 = IF  DROP DUP C@ EMIT  ELSE
	call	dup	# 324c e8 17 cf ff ff 
/*	sub	$0x04,%esi	# 3251 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3254 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1B,%eax	# 3257 	*/.byte 0xB8,0x1B,0x0,0x0,0x0
	call	equ	# 325c e8 45 de ff ff 
	test	%eax,%eax	# 3261 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3263 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3266 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x91 	# 326a 	*/.byte 0xF,0x84,0x19,0x0,0x0,0x0
	call	drop	# 3270 e8 7 cf ff ff 
	call	dup	# 3275 e8 ee ce ff ff 
	call	cload	# 327a e8 51 cf ff ff 
	call	EMIT	# 327f e8 96 e0 ff ff 
/*	jmp	ACCEPT1+0x1de 	# 3284 	*/.byte 0xE9,0x4D,0x1,0x0,0x0
;/       DUP EMIT
	call	dup	# 3289 e8 da ce ff ff 
	call	EMIT	# 328e e8 87 e0 ff ff 
;/       DUP   8  = IF $20 EMIT EMIT
	call	dup	# 3293 e8 d0 ce ff ff 
/*	sub	$0x04,%esi	# 3298 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 329b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 329e 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	equ	# 32a3 e8 fe dd ff ff 
	test	%eax,%eax	# 32a8 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 32aa 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 32ad 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0xf5 	# 32b1 	*/.byte 0xF,0x84,0x36,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 32b7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 32ba 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 32bd 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	EMIT	# 32c2 e8 53 e0 ff ff 
	call	EMIT	# 32c7 e8 4e e0 ff ff 
;/                     2- >R OVER 1- R> UMAX ELSE
/*	dec	%eax	# 32cc 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 32ce 	*/.byte 0xFF,0xC8
	Push	%rax	# 32d0 50 
	call	drop	# 32d1 e8 a6 ce ff ff 
	call	over	# 32d6 e8 c5 ce ff ff 
/*	dec	%eax	# 32db 	*/.byte 0xFF,0xC8
	call	dup	# 32dd e8 86 ce ff ff 
	pop	%rax	# 32e2 58 
	call	UMAX	# 32e3 e8 fd dc ff ff 
/*	jmp	ACCEPT1+0x1de 	# 32e8 	*/.byte 0xE9,0xE9,0x0,0x0,0x0
;/       DUP   $7F  = IF $20 EMIT EMIT
	call	dup	# 32ed e8 76 ce ff ff 
/*	sub	$0x04,%esi	# 32f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 32f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7F,%eax	# 32f8 	*/.byte 0xB8,0x7F,0x0,0x0,0x0
	call	equ	# 32fd e8 a4 dd ff ff 
	test	%eax,%eax	# 3302 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3304 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3307 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x14f 	# 330b 	*/.byte 0xF,0x84,0x36,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3311 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3314 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 3317 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	EMIT	# 331c e8 f9 df ff ff 
	call	EMIT	# 3321 e8 f4 df ff ff 
;/                     2- >R OVER 1- R> UMAX ELSE
/*	dec	%eax	# 3326 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 3328 	*/.byte 0xFF,0xC8
	Push	%rax	# 332a 50 
	call	drop	# 332b e8 4c ce ff ff 
	call	over	# 3330 e8 6b ce ff ff 
/*	dec	%eax	# 3335 	*/.byte 0xFF,0xC8
	call	dup	# 3337 e8 2c ce ff ff 
	pop	%rax	# 333c 58 
	call	UMAX	# 333d e8 a3 dc ff ff 
/*	jmp	ACCEPT1+0x1de 	# 3342 	*/.byte 0xE9,0x8F,0x0,0x0,0x0
;/
;/       DUP 9  = IF  DROP DUP 8 SPACE
	call	dup	# 3347 e8 1c ce ff ff 
/*	sub	$0x04,%esi	# 334c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 334f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 3352 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	equ	# 3357 e8 4a dd ff ff 
	test	%eax,%eax	# 335c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 335e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3361 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ACCEPT1+0x1d4 	# 3365 	*/.byte 0xF,0x84,0x61,0x0,0x0,0x0
	call	drop	# 336b e8 c ce ff ff 
	call	dup	# 3370 e8 f3 cd ff ff 
/*	sub	$0x04,%esi	# 3375 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3378 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 337b 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	SPACE	# 3380 e8 82 e1 ff ff 
;/                    >R OVER R>    \ SA EA SA A
	Push	%rax	# 3385 50 
	call	drop	# 3386 e8 f1 cd ff ff 
	call	over	# 338b e8 10 ce ff ff 
	call	dup	# 3390 e8 d3 cd ff ff 
	pop	%rax	# 3395 58 
;/                    TUCK  -   \ SA EA SA A-SA
	call	TUCK	# 3396 e8 f7 df ff ff 
	call	sub	# 339b e8 30 cd ff ff 
;/                    8 / 1+ 8 * +  ELSE
/*	sub	$0x04,%esi	# 33a0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 33a3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 33a6 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	rsl	# 33ab e8 52 df ff ff 
/*	inc	%eax	# 33b0 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 33b2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 33b5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 33b8 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	mul	# 33bd e8 52 dd ff ff 
	call	add	# 33c2 e8 f5 cc ff ff 
/*	jmp	ACCEPT1+0x1de 	# 33c7 	*/.byte 0xE9,0xA,0x0,0x0,0x0
;/	OVER  C! THEN THEN THEN   THEN
	call	over	# 33cc e8 cf cd ff ff 
	call	csave	# 33d1 e8 22 ce ff ff 
;/	1+ OVER UMIN  \ SA EA A
/*	inc	%eax	# 33d6 	*/.byte 0xFF,0xC0
	call	over	# 33d8 e8 c3 cd ff ff 
	call	UMIN	# 33dd e8 ed db ff ff 
;/   REPEAT                          \ SA EA A C
/*	jmp	ACCEPT1+0x11 	# 33e2 	*/.byte 0xE9,0x22,0xFE,0xFF,0xFF
;/
;/   DROP NIP SWAP -
	call	drop	# 33e7 e8 90 cd ff ff 
	call	NIP	# 33ec e8 da dc ff ff 
	call	swap	# 33f1 e8 9a cd ff ff 
	call	sub	# 33f6 e8 d5 cc ff ff 
;/
;/ CR ;
	call	CR	# 33fb e8 ad e4 ff ff 
	ret		# 3400 c3 
;/
;/' ACCEPT1 ->DEFER ACCEPT


ACCEPT:
	call	DOVECT	# 3401 e8 4d dc ff ff 

	DD 0x31F8
	DB 0x0,0x0,0x0,0x0
;/
;/: QUERY	( -- )
;/
;/	TIB 180 ACCEPT #TIB !

QUERY:
	call	TIB	# 340e e8 9d f8 ff ff 
/*	sub	$0x04,%esi	# 3413 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3416 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB4,%eax	# 3419 	*/.byte 0xB8,0xB4,0x0,0x0,0x0
	call	ACCEPT	# 341e e8 de ff ff ff 
/*	sub	$0x04,%esi	# 3423 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3426 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 3429 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 342e e8 ad cd ff ff 
;/	0 >IN !  0 SOURCE + C! ;
/*	sub	$0x04,%esi	# 3433 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3436 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 3439 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 343e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3441 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 3444 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 3449 e8 92 cd ff ff 
/*	sub	$0x04,%esi	# 344e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3451 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 3454 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	SOURCE	# 3459 e8 5b f8 ff ff 
	call	add	# 345e e8 59 cc ff ff 
	call	csave	# 3463 e8 90 cd ff ff 
	ret		# 3468 c3 
;/
;/
;/: OK..  ." OK" CR ;


OKdotdot:
/*	jmp	OKdotdot+0x8 	# 3469 	*/.byte 0xE9,0x3,0x0,0x0,0x0

	DB 0x2,0x4F
	DB 0x4B

/*	sub	$0x04,%esi	# 3471 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3474 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x346E,%eax	# 3477 	*/.byte 0xB8,0x6E,0x34,0x0,0x0
	call	COUNT	# 347c e8 c dc ff ff 
	call	TYPE	# 3481 e8 87 de ff ff 
	call	CR	# 3486 e8 22 e4 ff ff 
	ret		# 348b c3 
;/' OK.. ->DEFER OK.


OKdot:
	call	DOVECT	# 348c e8 c2 db ff ff 

	DD 0x3469
	DB 0x0,0x0,0x0
	DB 0x0
;/
;/' NOOP ->DEFER <PRE>

lessPREgreat:
	call	DOVECT	# 3499 e8 b5 db ff ff 

	DD 0xFB3
	DB 0x0,0x0,0x0,0x0
;/
;/: REFILL ( -- flag ) \ 94 FILE EXT
;/  QUERY TRUE

REFILL:
	call	QUERY	# 34a6 e8 63 ff ff ff 
/*	sub	$0x04,%esi	# 34ab 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34ae 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 34b1 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
;/;
	ret		# 34b6 c3 
;/
;/: EVALUATE ( i*x c-addr u -- j*x ) \ 94
;/  SOURCE-ID >R SOURCE 2>R >IN @ >R


EVALUATE:
	call	SOURCEsubID	# 34b7 e8 eb f7 ff ff 
	Push	%rax	# 34bc 50 
	call	drop	# 34bd e8 ba cc ff ff 
	call	SOURCE	# 34c2 e8 f2 f7 ff ff 
	call	_2greatR	# 34c7 e8 b9 dc ff ff 
/*	sub	$0x04,%esi	# 34cc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34cf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 34d2 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 34d7 e8 e8 cc ff ff 
	Push	%rax	# 34dc 50 
	call	drop	# 34dd e8 9a cc ff ff 
;/  -1 TO SOURCE-ID
/*	sub	$0x04,%esi	# 34e2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34e5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 34e8 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 34ed 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 34f0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CAC,%eax	# 34f3 	*/.byte 0xB8,0xAC,0x2C,0x0,0x0
	call	save	# 34f8 e8 e3 cc ff ff 
;/  SOURCE! >IN 0!
	call	SOURCEsave	# 34fd e8 cd f7 ff ff 
/*	sub	$0x04,%esi	# 3502 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3505 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 3508 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	OFF	# 350d e8 5f db ff ff 
;/    ['] INTERPRET CATCH
/*	sub	$0x04,%esi	# 3512 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3515 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x31C2,%eax	# 3518 	*/.byte 0xB8,0xC2,0x31,0x0,0x0
	call	CATCH	# 351d e8 a4 e2 ff ff 
;/  R> >IN ! 2R> SOURCE! R> TO SOURCE-ID
	call	dup	# 3522 e8 41 cc ff ff 
	pop	%rax	# 3527 58 
/*	sub	$0x04,%esi	# 3528 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 352b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 352e 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 3533 e8 a8 cc ff ff 
	call	_2Rgreat	# 3538 e8 16 dc ff ff 
	call	SOURCEsave	# 353d e8 8d f7 ff ff 
	call	dup	# 3542 e8 21 cc ff ff 
	pop	%rax	# 3547 58 
/*	sub	$0x04,%esi	# 3548 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 354b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CAC,%eax	# 354e 	*/.byte 0xB8,0xAC,0x2C,0x0,0x0
	call	save	# 3553 e8 88 cc ff ff 
;/  THROW
	call	THROW	# 3558 e8 99 e2 ff ff 
;/;
	ret		# 355d c3 
;/
;/: QUIT
;/ BEGIN  REFILL


QUIT:
	call	REFILL	# 355e e8 43 ff ff ff 
;/ WHILE  INTERPRET OK.
	test	%eax,%eax	# 3563 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3565 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3568 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	QUIT+0x20 	# 356c 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	INTERPRET	# 3572 e8 4b fc ff ff 
	call	OKdot	# 3577 e8 10 ff ff ff 
;/ REPEAT ;
	jmp	QUIT	# 357c eb e0 
	ret		# 357e c3 
;/
;/T: ] STATE ON ;


yc:
/*	sub	$0x04,%esi	# 357f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3582 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3585 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	ON	# 358a e8 f0 da ff ff 
	ret		# 358f c3 
;/T: [ STATE OFF ; IMMEDIATE


xc:
/*	sub	$0x04,%esi	# 3590 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3593 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3596 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	OFF	# 359b e8 d1 da ff ff 
	ret		# 35a0 c3 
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
	DD 0x0,0x0,0x0,0x0,0x0,0x0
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
	DD  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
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
	call	dup	# 3b2f e8 34 c6 ff ff 
/*	sub	$0x04,%esi	# 3b34 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b37 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 3b3a 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	load	# 3b3f e8 80 c6 ff ff 
	call	and	# 3b44 e8 9b c5 ff ff 
;/	IF 	SOURCE ERRTIB $! >IN_WORD @ ER>IN !
	test	%eax,%eax	# 3b49 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3b4b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3b4e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SAVEERR+0xc3 	# 3b52 	*/.byte 0xF,0x84,0x9A,0x0,0x0,0x0
	call	SOURCE	# 3b58 e8 5c f1 ff ff 
/*	sub	$0x04,%esi	# 3b5d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b60 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3b63 	*/.byte 0xB8,0x12,0xC,0x0,0x0
	call	dolsave	# 3b68 e8 b3 db ff ff 
/*	sub	$0x04,%esi	# 3b6d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b70 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD15,%eax	# 3b73 	*/.byte 0xB8,0x15,0xD,0x0,0x0
	call	load	# 3b78 e8 47 c6 ff ff 
/*	sub	$0x04,%esi	# 3b7d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b80 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD19,%eax	# 3b83 	*/.byte 0xB8,0x19,0xD,0x0,0x0
	call	save	# 3b88 e8 53 c6 ff ff 
;/		SOURCE-ID ERR&S-ID ! CURSTR @ ERR-LINE ! SAVEERR? OFF
	call	SOURCEsubID	# 3b8d e8 15 f1 ff ff 
/*	sub	$0x04,%esi	# 3b92 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3b95 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD1D,%eax	# 3b98 	*/.byte 0xB8,0x1D,0xD,0x0,0x0
	call	save	# 3b9d e8 3e c6 ff ff 
/*	sub	$0x04,%esi	# 3ba2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ba5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 3ba8 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	load	# 3bad e8 12 c6 ff ff 
/*	sub	$0x04,%esi	# 3bb2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bb5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD25,%eax	# 3bb8 	*/.byte 0xB8,0x25,0xD,0x0,0x0
	call	save	# 3bbd e8 1e c6 ff ff 
/*	sub	$0x04,%esi	# 3bc2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bc5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD21,%eax	# 3bc8 	*/.byte 0xB8,0x21,0xD,0x0,0x0
	call	OFF	# 3bcd e8 9f d4 ff ff 
;/		CURFILENAME COUNT ERRFILENAME $!
/*	sub	$0x04,%esi	# 3bd2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3bd5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 3bd8 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	COUNT	# 3bdd e8 ab d4 ff ff 
/*	sub	$0x04,%esi	# 3be2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3be5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3868,%eax	# 3be8 	*/.byte 0xB8,0x68,0x38,0x0,0x0
	call	dolsave	# 3bed e8 2e db ff ff 
;/	THEN
;/;
	ret		# 3bf2 c3 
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
	call	DOVALUE	# 3bff e8 57 d4 ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/: ERROR_DO1
;/
;/	DUP 0= IF DROP BREAK

ERROR_DO1:
	call	dup	# 3c08 e8 5b c5 ff ff 
/*	sub	$0x01,%eax	# 3c0d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3c10 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3c12 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3c14 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3c17 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ERROR_DO1+0x1f 	# 3c1b 	*/.byte 0xF,0x84,0x6,0x0,0x0,0x0
	call	drop	# 3c21 e8 56 c5 ff ff 
	ret		# 3c26 c3 
;/	SAVEERR
	call	SAVEERR	# 3c27 e8 3 ff ff ff 
;/	CR ERRTIB COUNT TYPE CR
	call	CR	# 3c2c e8 7c dc ff ff 
/*	sub	$0x04,%esi	# 3c31 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c34 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3c37 	*/.byte 0xB8,0x12,0xC,0x0,0x0
	call	COUNT	# 3c3c e8 4c d4 ff ff 
	call	TYPE	# 3c41 e8 c7 d6 ff ff 
	call	CR	# 3c46 e8 62 dc ff ff 
;/\ ER>IN @ BEGIN SPACE 1- DUP 0 MAX 0= UNTIL
;/	ERRTIB 1+ ER>IN @ $3F AND 0
/*	sub	$0x04,%esi	# 3c4b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c4e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC12,%eax	# 3c51 	*/.byte 0xB8,0x12,0xC,0x0,0x0
/*	inc	%eax	# 3c56 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 3c58 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c5b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD19,%eax	# 3c5e 	*/.byte 0xB8,0x19,0xD,0x0,0x0
	call	load	# 3c63 e8 5c c5 ff ff 
/*	sub	$0x04,%esi	# 3c68 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c6b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3F,%eax	# 3c6e 	*/.byte 0xB8,0x3F,0x0,0x0,0x0
	call	and	# 3c73 e8 6c c4 ff ff 
/*	sub	$0x04,%esi	# 3c78 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c7b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 3c7e 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/   ?DO COUNT 9 = IF 9 EMIT ELSE SPACE THEN  LOOP DROP
	call	cbigqueDOcend	# 3c83 e8 8a d5 ff ff 
/*	add	%r13lB,%r8lB	# 3c88 	*/.byte 0x4D,0x0,0xE8
/*	call	*%bl	# 3c8b 	*/.byte 0xFE,0xD3
/*	g4??	%edi	# 3c8d 	*/.byte 0xFF,0xFF
/*	sub	$0x04,%esi	# 3c8f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3c92 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 3c95 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	equ	# 3c9a e8 7 d4 ff ff 
	test	%eax,%eax	# 3c9f 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3ca1 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3ca4 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ERROR_DO1+0xbb 	# 3ca8 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3cae 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3cb1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 3cb4 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	EMIT	# 3cb9 e8 5c d6 ff ff 
/*	jmp	ERROR_DO1+0xc0 	# 3cbe 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	SPACE	# 3cc3 e8 3f d8 ff ff 
/*	inc	(%rsp)	# 3cc8 	*/.byte 0xFF,0x4,0x24
/*	jNo	ERROR_DO1+0x82 	# 3ccb 	*/.byte 0xF,0x81,0xB9,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 3cd1 	*/.byte 0x8D,0x64,0x24,0x10
	call	drop	# 3cd5 e8 a2 c4 ff ff 
;/ ." ^" \ DROP
/*	jmp	ERROR_DO1+0xd9 	# 3cda 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1
	DB 0x5E

/*	sub	$0x04,%esi	# 3ce1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ce4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3CDF,%eax	# 3ce7 	*/.byte 0xB8,0xDF,0x3C,0x0,0x0
	call	COUNT	# 3cec e8 9c d3 ff ff 
	call	TYPE	# 3cf1 e8 17 d6 ff ff 
;/	CR ." ERR=" . 
	call	CR	# 3cf6 e8 b2 db ff ff 
/*	jmp	ERROR_DO1+0xfd 	# 3cfb 	*/.byte 0xE9,0x5,0x0,0x0,0x0

	DB 0x4,0x45,0x52,0x52,0x3D

/*	sub	$0x04,%esi	# 3d05 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d08 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3D00,%eax	# 3d0b 	*/.byte 0xB8,0x0,0x3D,0x0,0x0
	call	COUNT	# 3d10 e8 78 d3 ff ff 
	call	TYPE	# 3d15 e8 f3 d5 ff ff 
	call	dot	# 3d1a e8 e5 de ff ff 
;/	CR  SP0 @ SP!   STATE 0!
	call	CR	# 3d1f e8 89 db ff ff 
/*	sub	$0x04,%esi	# 3d24 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d27 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 3d2a 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 3d2f e8 90 c4 ff ff 
	call	SPsave	# 3d34 e8 a6 d4 ff ff 
/*	sub	$0x04,%esi	# 3d39 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d3c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3d3f 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	OFF	# 3d44 e8 28 d3 ff ff 
;/;
	ret		# 3d49 c3 
;/
;/' ERROR_DO1 ->DEFER ERROR_DO


ERROR_DO:
	call	DOVECT	# 3d4a e8 4 d3 ff ff 

	DD 0x3C08
	DB 0x0,0x0,0x0,0x0
;/
;/: MAIN_CYCLE
;/ BEGIN	[COMPILE] [

MAIN_CYCLE:
	call	xc	# 3d57 e8 34 f8 ff ff 
;/	&?MINUS 0!
/*	sub	$0x04,%esi	# 3d5c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d5f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x231A,%eax	# 3d62 	*/.byte 0xB8,0x1A,0x23,0x0,0x0
	call	OFF	# 3d67 e8 5 d3 ff ff 
;/	['] QUIT CATCH
/*	sub	$0x04,%esi	# 3d6c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d6f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x355E,%eax	# 3d72 	*/.byte 0xB8,0x5E,0x35,0x0,0x0
	call	CATCH	# 3d77 e8 4a da ff ff 
;/	DUP $2BAE = IF DROP BREAK
	call	dup	# 3d7c e8 e7 c3 ff ff 
/*	sub	$0x04,%esi	# 3d81 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3d84 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BAE,%eax	# 3d87 	*/.byte 0xB8,0xAE,0x2B,0x0,0x0
	call	equ	# 3d8c e8 15 d3 ff ff 
	test	%eax,%eax	# 3d91 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3d93 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3d96 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	MAIN_CYCLE+0x4f 	# 3d9a 	*/.byte 0xF,0x84,0x6,0x0,0x0,0x0
	call	drop	# 3da0 e8 d7 c3 ff ff 
	ret		# 3da5 c3 
;/	ERROR_DO
	call	ERROR_DO	# 3da6 e8 9f ff ff ff 
;/ AGAIN
	jmp	MAIN_CYCLE	# 3dab eb aa 
;/;
	ret		# 3dad c3 
;/
;/T: BYE $2BAE THROW ;


BYE:
/*	sub	$0x04,%esi	# 3dae 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3db1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BAE,%eax	# 3db4 	*/.byte 0xB8,0xAE,0x2B,0x0,0x0
	call	THROW	# 3db9 e8 38 da ff ff 
	ret		# 3dbe c3 
;/
;/
;/T: ' PARSE-NAME SFIND 0= IF -13 THROW THEN  ; \ ???????


tic:
	call	PARSEsubNAME	# 3dbf e8 e5 f0 ff ff 
	call	SFIND	# 3dc4 e8 96 f2 ff ff 
/*	sub	$0x01,%eax	# 3dc9 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3dcc 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3dce 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3dd0 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3dd3 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	tic+0x2e 	# 3dd7 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3ddd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3de0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF3,%eax	# 3de3 	*/.byte 0xB8,0xF3,0xFF,0xFF,0xFF
	call	THROW	# 3de8 e8 9 da ff ff 
	ret		# 3ded c3 
;/
;/T: ['] '  LIT, ; IMMEDIATE


xcticyc:
	call	tic	# 3dee e8 cc ff ff ff 
	call	LITcom	# 3df3 e8 2a e8 ff ff 
	ret		# 3df8 c3 
;/
;/: CHAR ( "<spaces>name" -- char ) \ 94
;/ PARSE-NAME DROP C@ ;


CHAR:
	call	PARSEsubNAME	# 3df9 e8 ab f0 ff ff 
	call	drop	# 3dfe e8 79 c3 ff ff 
	call	cload	# 3e03 e8 c8 c3 ff ff 
	ret		# 3e08 c3 
;/
;/: >S, ( addr u -- addr addr1 u )
;/  DP @ SWAP DUP ALLOT ;


greatScom:
	call	DP	# 3e09 e8 9a d4 ff ff 
	call	load	# 3e0e e8 b1 c3 ff ff 
	call	swap	# 3e13 e8 78 c3 ff ff 
	call	dup	# 3e18 e8 4b c3 ff ff 
	call	ALLOT	# 3e1d e8 ed d5 ff ff 
	ret		# 3e22 c3 
;/
;/T: S, ( addr u -- ) >S, CMOVE ;


Scom:
	call	greatScom	# 3e23 e8 e1 ff ff ff 
	call	CMOVE	# 3e28 e8 bf d3 ff ff 
	ret		# 3e2d c3 
;/
;/: >S", ( addr u -- addr addr1 u ) 
;/ DUP C, >S,   ;


greatSdticcom:
	call	dup	# 3e2e e8 35 c3 ff ff 
	call	ccom	# 3e33 e8 3c c4 ff ff 
	call	greatScom	# 3e38 e8 cc ff ff ff 
	ret		# 3e3d c3 
;/
;/T: S", ( addr u -- ) 
;/  >S", CMOVE ;


Sdticcom:
	call	greatSdticcom	# 3e3e e8 eb ff ff ff 
	call	CMOVE	# 3e43 e8 a4 d3 ff ff 
	ret		# 3e48 c3 
;/
;/DEFER SLIT,


SLITcom:
	call	DOVECT	# 3e49 e8 5 d2 ff ff 

	DD 0x45FE
	DB 0x0,0x0,0x0,0x0
;/T: S"	[CHAR] " PARSE

Sdtic:
/*	sub	$0x04,%esi	# 3e56 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3e59 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x22,%eax	# 3e5c 	*/.byte 0xB8,0x22,0x0,0x0,0x0
	call	PARSE	# 3e61 e8 cc f0 ff ff 
;/	STATE @ IF SLIT, THEN ; IMMEDIATE
/*	sub	$0x04,%esi	# 3e66 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3e69 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3e6c 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 3e71 e8 4e c3 ff ff 
	test	%eax,%eax	# 3e76 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3e78 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3e7b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	Sdtic+0x34 	# 3e7f 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	SLITcom	# 3e85 e8 bf ff ff ff 
	ret		# 3e8a c3 
;/
;/: (ABORT'') ROT


cbigABORTticticcend:
	call	rot	# 3e8b e8 24 c3 ff ff 
;/ IF TYPE -2 THROW THEN
	test	%eax,%eax	# 3e90 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3e92 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3e95 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	cbigABORTticticcend+0x29 	# 3e99 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
	call	TYPE	# 3e9f e8 69 d4 ff ff 
/*	sub	$0x04,%esi	# 3ea4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ea7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFE,%eax	# 3eaa 	*/.byte 0xB8,0xFE,0xFF,0xFF,0xFF
	call	THROW	# 3eaf e8 42 d9 ff ff 
;/ 2DROP
	call	_2DROP	# 3eb4 e8 c3 d4 ff ff 
;/;
	ret		# 3eb9 c3 
;/
;/T: ABORT"
;/	[COMPILE] S" ['] (ABORT'') COMPILE, ; IMMEDIATE


ABORTdtic:
	call	Sdtic	# 3eba e8 97 ff ff ff 
/*	sub	$0x04,%esi	# 3ebf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ec2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3E8B,%eax	# 3ec5 	*/.byte 0xB8,0x8B,0x3E,0x0,0x0
	call	COMPILEcom	# 3eca e8 5e e6 ff ff 
	ret		# 3ecf c3 
;/
;/: CRASH         ( -- ) 
;/ TRUE                ABORT" <- is an Uninitialized execution vector." 


CRASH:
/*	sub	$0x04,%esi	# 3ed0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3ed3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 3ed6 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	jmp	CRASH+0x39 	# 3edb 	*/.byte 0xE9,0x29,0x0,0x0,0x0

	DD 0x202D3C28,0x61207369,0x6E55206E,0x74696E69,0x696C6169,0x2064657A,0x63657865,0x6F697475
	DD  0x6576206E
	DB 0x63,0x74,0x6F,0x72
	DB 0x2E

/*	sub	$0x04,%esi	# 3f09 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f0c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3EE0,%eax	# 3f0f 	*/.byte 0xB8,0xE0,0x3E,0x0,0x0
	call	COUNT	# 3f14 e8 74 d1 ff ff 
	call	cbigABORTticticcend	# 3f19 e8 6d ff ff ff 
;/ ;
	ret		# 3f1e c3 
;/
;/' CRASH TO 'CRASH
;/
;/: ?COMP ( -> )
;/  STATE @ 0= IF -14 THROW THEN


queCOMP:
/*	sub	$0x04,%esi	# 3f1f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f22 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 3f25 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 3f2a e8 95 c2 ff ff 
/*	sub	$0x01,%eax	# 3f2f 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 3f32 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 3f34 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3f36 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3f39 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queCOMP+0x34 	# 3f3d 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 3f43 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f46 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF2,%eax	# 3f49 	*/.byte 0xB8,0xF2,0xFF,0xFF,0xFF
	call	THROW	# 3f4e e8 a3 d8 ff ff 
;/;
	ret		# 3f53 c3 
;/
;/: WORD ( char "<chars>ccc<char>" -- c-addr ) \ 94
;/  PARSE PAD $!  PAD ;


WORD:
	call	PARSE	# 3f54 e8 d9 ef ff ff 
/*	sub	$0x04,%esi	# 3f59 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f5c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 3f5f 	*/.byte 0xB8,0x35,0xE,0x0,0x0
	call	dolsave	# 3f64 e8 b7 d7 ff ff 
/*	sub	$0x04,%esi	# 3f69 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f6c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 3f6f 	*/.byte 0xB8,0x35,0xE,0x0,0x0
	ret		# 3f74 c3 
;/
;/
;/T: EXIT, $C3 C, ;


EXITcom:
/*	sub	$0x04,%esi	# 3f75 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f78 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC3,%eax	# 3f7b 	*/.byte 0xB8,0xC3,0x0,0x0,0x0
	call	ccom	# 3f80 e8 ef c2 ff ff 
	ret		# 3f85 c3 
;/
;/THS> CR  .( $18b ' EXIT, #THEADER EXIT ) 1 TO TLASTFLG
;/
;/: BRANCH, ( A -- ) \ ZZZZ IF  THEN
;/   0xE9 C,


BRANCHcom:
/*	sub	$0x04,%esi	# 3f86 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3f89 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE9,%eax	# 3f8c 	*/.byte 0xB8,0xE9,0x0,0x0,0x0
	call	ccom	# 3f91 e8 de c2 ff ff 
;/  DUP IF HERE 4 + - THEN ,  \  DP @ TO LAST-HERE
	call	dup	# 3f96 e8 cd c1 ff ff 
	test	%eax,%eax	# 3f9b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3f9d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3fa0 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	BRANCHcom+0x3e 	# 3fa4 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	HERE	# 3faa e8 73 e5 ff ff 
/*	sub	$0x04,%esi	# 3faf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3fb2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 3fb5 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	add	# 3fba e8 fd c0 ff ff 
	call	sub	# 3fbf e8 c c1 ff ff 
	call	com	# 3fc4 e8 63 c2 ff ff 
;/;
	ret		# 3fc9 c3 
;/
;/T: ?BRANCH, ( A -- )
;/   DROPZ,


queBRANCHcom:
	call	DROPZcom	# 3fca e8 2c d9 ff ff 
;/     0x0F C,  0x84 C,
/*	sub	$0x04,%esi	# 3fcf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3fd2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 3fd5 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 3fda e8 95 c2 ff ff 
/*	sub	$0x04,%esi	# 3fdf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 3fe2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x84,%eax	# 3fe5 	*/.byte 0xB8,0x84,0x0,0x0,0x0
	call	ccom	# 3fea e8 85 c2 ff ff 
;/  DUP IF HERE 4 + - THEN , \ DP @ TO LAST-HERE
	call	dup	# 3fef e8 74 c1 ff ff 
	test	%eax,%eax	# 3ff4 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 3ff6 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 3ff9 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queBRANCHcom+0x53 	# 3ffd 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	HERE	# 4003 e8 1a e5 ff ff 
/*	sub	$0x04,%esi	# 4008 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 400b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 400e 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	add	# 4013 e8 a4 c0 ff ff 
	call	sub	# 4018 e8 b3 c0 ff ff 
	call	com	# 401d e8 a c2 ff ff 
;/;
	ret		# 4022 c3 
;/
;/: >ORESOLVE1 ( A, N -- )
;/    HERE


greatORESOLVE1:
	call	HERE	# 4023 e8 fa e4 ff ff 
;/    OVER -
	call	over	# 4028 e8 73 c1 ff ff 
	call	sub	# 402d e8 9e c0 ff ff 
;/    SWAP 4 - !
	call	swap	# 4032 e8 59 c1 ff ff 
/*	sub	$0x04,%esi	# 4037 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 403a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 403d 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	sub	# 4042 e8 89 c0 ff ff 
	call	save	# 4047 e8 94 c1 ff ff 
;/;
	ret		# 404c c3 
;/
;/: >ORESOLVE ( A, N -- )
;/ DUP	IF_FLAG =	IF   DROP >ORESOLVE1 BREAK


greatORESOLVE:
	call	dup	# 404d e8 16 c1 ff ff 
/*	sub	$0x04,%esi	# 4052 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4055 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4058 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	equ	# 405d e8 44 d0 ff ff 
	test	%eax,%eax	# 4062 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4064 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4067 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatORESOLVE+0x2f 	# 406b 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	drop	# 4071 e8 6 c1 ff ff 
	call	greatORESOLVE1	# 4076 e8 a8 ff ff ff 
	ret		# 407b c3 
;/	HEAD_FLAG <>	IF -2007 THROW THEN \ ABORT" Conditionals not paired"
/*	sub	$0x04,%esi	# 407c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 407f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 4082 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	lessgreat	# 4087 e8 52 d0 ff ff 
	test	%eax,%eax	# 408c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 408e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4091 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatORESOLVE+0x5e 	# 4095 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 409b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 409e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFF829,%eax	# 40a1 	*/.byte 0xB8,0x29,0xF8,0xFF,0xFF
	call	THROW	# 40a6 e8 4b d7 ff ff 
;/		>ORESOLVE1
	call	greatORESOLVE1	# 40ab e8 73 ff ff ff 
;/;
	ret		# 40b0 c3 
;/
;/T: ." [COMPILE] S" ['] TYPE COMPILE, ; IMMEDIATE


dotdtic:
	call	Sdtic	# 40b1 e8 a0 fd ff ff 
/*	sub	$0x04,%esi	# 40b6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 40b9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x130D,%eax	# 40bc 	*/.byte 0xB8,0xD,0x13,0x0,0x0
	call	COMPILEcom	# 40c1 e8 67 e4 ff ff 
	ret		# 40c6 c3 
;/
;/: ALIGN-NOP ( n -- )
;/\ выровнять HERE на n и заполнить NOP
;/  HERE DUP ROT 2DUP


ALIGNsubNOP:
	call	HERE	# 40c7 e8 56 e4 ff ff 
	call	dup	# 40cc e8 97 c0 ff ff 
	call	rot	# 40d1 e8 de c0 ff ff 
	call	_2DUP	# 40d6 e8 ac d2 ff ff 
;/  MOD DUP IF - + ELSE 2DROP THEN
	call	MOD	# 40db e8 17 d2 ff ff 
	call	dup	# 40e0 e8 83 c0 ff ff 
	test	%eax,%eax	# 40e5 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 40e7 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 40ea 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ALIGNsubNOP+0x3c 	# 40ee 	*/.byte 0xF,0x84,0xF,0x0,0x0,0x0
	call	sub	# 40f4 e8 d7 bf ff ff 
	call	add	# 40f9 e8 be bf ff ff 
/*	jmp	ALIGNsubNOP+0x41 	# 40fe 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	_2DROP	# 4103 e8 74 d2 ff ff 
;/  OVER - DUP ALLOT 0x90 FILL
	call	over	# 4108 e8 93 c0 ff ff 
	call	sub	# 410d e8 be bf ff ff 
	call	dup	# 4112 e8 51 c0 ff ff 
	call	ALLOT	# 4117 e8 f3 d2 ff ff 
/*	sub	$0x04,%esi	# 411c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 411f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x90,%eax	# 4122 	*/.byte 0xB8,0x90,0x0,0x0,0x0
	call	FILL	# 4127 e8 69 d0 ff ff 
;/;
	ret		# 412c c3 
;/
;/T: BEGIN ?COMP HERE BEGIN_FLAG ; IMMEDIATE


BEGIN:
	call	queCOMP	# 412d e8 ed fd ff ff 
	call	HERE	# 4132 e8 eb e3 ff ff 
/*	sub	$0x04,%esi	# 4137 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 413a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 413d 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	ret		# 4142 c3 
;/T: UNTIL ?COMP BEGIN_FLAG <> IF -22 THROW THEN  ?BRANCH, ; IMMEDIATE


UNTIL:
	call	queCOMP	# 4143 e8 d7 fd ff ff 
/*	sub	$0x04,%esi	# 4148 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 414b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 414e 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	lessgreat	# 4153 e8 86 cf ff ff 
	test	%eax,%eax	# 4158 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 415a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 415d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	UNTIL+0x34 	# 4161 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4167 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 416a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 416d 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	THROW	# 4172 e8 7f d6 ff ff 
	call	queBRANCHcom	# 4177 e8 4e fe ff ff 
	ret		# 417c c3 
;/T: AGAIN ?COMP BEGIN_FLAG <> IF -22 THROW THEN   BRANCH, ; IMMEDIATE


AGAIN:
	call	queCOMP	# 417d e8 9d fd ff ff 
/*	sub	$0x04,%esi	# 4182 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4185 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 4188 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	lessgreat	# 418d e8 4c cf ff ff 
	test	%eax,%eax	# 4192 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4194 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4197 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	AGAIN+0x34 	# 419b 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 41a1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 41a4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFEA,%eax	# 41a7 	*/.byte 0xB8,0xEA,0xFF,0xFF,0xFF
	call	THROW	# 41ac e8 45 d6 ff ff 
	call	BRANCHcom	# 41b1 e8 d0 fd ff ff 
	ret		# 41b6 c3 
;/: AHEAD, HERE BRANCH,	HERE HEAD_FLAG ;


AHEADcom:
	call	HERE	# 41b7 e8 66 e3 ff ff 
	call	BRANCHcom	# 41bc e8 c5 fd ff ff 
	call	HERE	# 41c1 e8 5c e3 ff ff 
/*	sub	$0x04,%esi	# 41c6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 41c9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 41cc 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	ret		# 41d1 c3 
;/T: AHEAD ?COMP	AHEAD, ; IMMEDIATE


AHEAD:
	call	queCOMP	# 41d2 e8 48 fd ff ff 
	call	AHEADcom	# 41d7 e8 db ff ff ff 
	ret		# 41dc c3 
;/T: IF	?COMP	HERE ?BRANCH,	HERE  IF_FLAG ; IMMEDIATE


IF:
	call	queCOMP	# 41dd e8 3d fd ff ff 
	call	HERE	# 41e2 e8 3b e3 ff ff 
	call	queBRANCHcom	# 41e7 e8 de fd ff ff 
	call	HERE	# 41ec e8 31 e3 ff ff 
/*	sub	$0x04,%esi	# 41f1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 41f4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 41f7 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	ret		# 41fc c3 
;/T: THEN ( A, N -- ) ?COMP   >ORESOLVE ; IMMEDIATE


THEN:
	call	queCOMP	# 41fd e8 1d fd ff ff 
	call	greatORESOLVE	# 4202 e8 46 fe ff ff 
	ret		# 4207 c3 
;/T: ELSE   ( BO BI ADDR ? -- 0 0 ADDR1 ?1 )
;/  [COMPILE] AHEAD CS-SWAP [COMPILE] THEN ; IMMEDIATE


ELSE:
	call	AHEAD	# 4208 e8 c5 ff ff ff 
	call	CSsubSWAP	# 420d e8 f7 cd ff ff 
	call	THEN	# 4212 e8 e6 ff ff ff 
	ret		# 4217 c3 
;/
;/T: WHILE  [COMPILE] IF  CS-SWAP ; IMMEDIATE


WHILE:
	call	IF	# 4218 e8 c0 ff ff ff 
	call	CSsubSWAP	# 421d e8 e7 cd ff ff 
	ret		# 4222 c3 
;/T: REPEAT [COMPILE] AGAIN [COMPILE] THEN ; IMMEDIATE


REPEAT:
	call	AGAIN	# 4223 e8 55 ff ff ff 
	call	THEN	# 4228 e8 d0 ff ff ff 
	ret		# 422d c3 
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
/*	sub	$0x04,%esi	# 4232 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4235 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1242,%eax	# 4238 	*/.byte 0xB8,0x42,0x12,0x0,0x0
	call	COMPILEcom	# 423d e8 eb e2 ff ff 
;/	HERE 'LEAVE @ DUP IF OVER - NEGATE THEN
	call	HERE	# 4242 e8 db e2 ff ff 
/*	sub	$0x04,%esi	# 4247 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 424a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 424d 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	load	# 4252 e8 6d bf ff ff 
	call	dup	# 4257 e8 c bf ff ff 
	test	%eax,%eax	# 425c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 425e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4261 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	LEAVE+0x45 	# 4265 	*/.byte 0xF,0x84,0xC,0x0,0x0,0x0
	call	over	# 426b e8 30 bf ff ff 
	call	sub	# 4270 e8 5b be ff ff 
/*		neg	%eax	# 4275 	*/.byte 0xF7,0xD8
;/	W, 'LEAVE ! \   0 TO LASTPTC 
	call	wcom	# 4277 e8 d4 bf ff ff 
/*	sub	$0x04,%esi	# 427c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 427f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 4282 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	save	# 4287 e8 54 bf ff ff 
;/; IMMEDIATE
	ret		# 428c c3 
;/
;/T: DO            \ Run: n1|u1 n2|u2 -- ; R: -- loop-sys           6.1.1240
;/\ *G Begin a *\fo{DO ... LOOP} construct. Takes the end-value and
;/\ ** start-value from the stack.
;/  ['] (DO) COMPILE,


DO:
/*	sub	$0x04,%esi	# 428d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4290 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1250,%eax	# 4293 	*/.byte 0xB8,0x50,0x12,0x0,0x0
	call	COMPILEcom	# 4298 e8 90 e2 ff ff 
;/  'LEAVE @ 'LEAVE 0!
/*	sub	$0x04,%esi	# 429d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42a0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 42a3 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	load	# 42a8 e8 17 bf ff ff 
/*	sub	$0x04,%esi	# 42ad 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42b0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 42b3 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	OFF	# 42b8 e8 b4 cd ff ff 
;/ HERE 3
	call	HERE	# 42bd e8 60 e2 ff ff 
/*	sub	$0x04,%esi	# 42c2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42c5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 42c8 	*/.byte 0xB8,0x3,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 42cd c3 
;/
;/T: ?DO           \ Run: n1|u1 n2|u2 -- ; R: -- | loop-sys ; 6.2.0620
;/\ *G Compile a *\fo{DO} which will only begin loop execution if
;/\ ** the loop parameters do not specify an interation count of 0.
;/  ['] (?DO) COMPILE,


queDO:
/*	sub	$0x04,%esi	# 42ce 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42d1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1212,%eax	# 42d4 	*/.byte 0xB8,0x12,0x12,0x0,0x0
	call	COMPILEcom	# 42d9 e8 4f e2 ff ff 
;/  'LEAVE @ HERE 0 W, 'LEAVE ! HERE 3
/*	sub	$0x04,%esi	# 42de 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42e1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 42e4 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	load	# 42e9 e8 d6 be ff ff 
	call	HERE	# 42ee e8 2f e2 ff ff 
/*	sub	$0x04,%esi	# 42f3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 42f6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 42f9 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	wcom	# 42fe e8 4d bf ff ff 
/*	sub	$0x04,%esi	# 4303 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4306 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 4309 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	save	# 430e e8 cd be ff ff 
	call	HERE	# 4313 e8 a e2 ff ff 
/*	sub	$0x04,%esi	# 4318 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 431b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 431e 	*/.byte 0xB8,0x3,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 4323 c3 
;/
;/: RESOLVE-LEAVE
;/\ Resolve the references to the leave addresses of the loop.
;/\ EXIT
;/          'LEAVE @


RESOLVEsubLEAVE:
/*	sub	$0x04,%esi	# 4324 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4327 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 432a 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	load	# 432f e8 90 be ff ff 
;/        BEGIN DUP
	call	dup	# 4334 e8 2f be ff ff 
;/	WHILE
	test	%eax,%eax	# 4339 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 433b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 433e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	RESOLVEsubLEAVE+0x73 	# 4342 	*/.byte 0xF,0x84,0x4F,0x0,0x0,0x0
;/    DUP DUP
	call	dup	# 4348 e8 1b be ff ff 
	call	dup	# 434d e8 16 be ff ff 
;/    W@ DUP      \ alv alv alv@ alv@
	call	Wload	# 4352 e8 ee cb ff ff 
	call	dup	# 4357 e8 c be ff ff 
;/    IF -  OVER	\ alv alv@-alv	alv
	test	%eax,%eax	# 435c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 435e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4361 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	RESOLVEsubLEAVE+0x56 	# 4365 	*/.byte 0xF,0x84,0xF,0x0,0x0,0x0
	call	sub	# 436b e8 60 bd ff ff 
	call	over	# 4370 e8 2b be ff ff 
;/    ELSE  SWAP  \ alv  0	alv
/*	jmp	RESOLVEsubLEAVE+0x5b 	# 4375 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	swap	# 437a e8 11 be ff ff 
;/    THEN  HERE - NEGATE  \ alv  alv' here-alv
	call	HERE	# 437f e8 9e e1 ff ff 
	call	sub	# 4384 e8 47 bd ff ff 
/*		neg	%eax	# 4389 	*/.byte 0xF7,0xD8
;/    ROT W!  \ alv'
	call	rot	# 438b e8 24 be ff ff 
	call	Wsave	# 4390 e8 b5 cb ff ff 
;/
;/	REPEAT DROP ;
	jmp	RESOLVEsubLEAVE+0x10 	# 4395 eb 9d 
	call	drop	# 4397 e8 e0 bd ff ff 
	ret		# 439c c3 
;/
;/T: LOOP          \ Run: -- ; R: loop-sys1 -- | loop-sys2         6.1.1800
;/\ *G The closing statement of a *\fo{DO ... LOOP} construct.
;/\ ** Increments the index and terminates when the index crosses
;/\ ** the limit.
;/  3 ?PAIRS


LOOP:
/*	sub	$0x04,%esi	# 439d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43a0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 43a3 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	quePAIRS	# 43a8 e8 99 e8 ff ff 
;/  $4FF W, $24 C, \ inc dword [esp]
/*	sub	$0x04,%esi	# 43ad 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43b0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4FF,%eax	# 43b3 	*/.byte 0xB8,0xFF,0x4,0x0,0x0
	call	wcom	# 43b8 e8 93 be ff ff 
/*	sub	$0x04,%esi	# 43bd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43c0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 43c3 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 43c8 e8 a7 be ff ff 
;/  HERE -
	call	HERE	# 43cd e8 50 e1 ff ff 
	call	sub	# 43d2 e8 f9 bc ff ff 
;/  6 - $F C, $81 C, , \ jno near
/*	sub	$0x04,%esi	# 43d7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43da 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x6,%eax	# 43dd 	*/.byte 0xB8,0x6,0x0,0x0,0x0
	call	sub	# 43e2 e8 e9 bc ff ff 
/*	sub	$0x04,%esi	# 43e7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43ea 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 43ed 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 43f2 e8 7d be ff ff 
/*	sub	$0x04,%esi	# 43f7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 43fa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x81,%eax	# 43fd 	*/.byte 0xB8,0x81,0x0,0x0,0x0
	call	ccom	# 4402 e8 6d be ff ff 
	call	com	# 4407 e8 20 be ff ff 
;/  $1024648D , \ lea rsp, 16 [rsp]
/*	sub	$0x04,%esi	# 440c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 440f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1024648D,%eax	# 4412 	*/.byte 0xB8,0x8D,0x64,0x24,0x10
	call	com	# 4417 e8 10 be ff ff 
;/	RESOLVE-LEAVE
	call	RESOLVEsubLEAVE	# 441c e8 3 ff ff ff 
;/	'LEAVE !
/*	sub	$0x04,%esi	# 4421 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4424 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 4427 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	save	# 442c e8 af bd ff ff 
;/ ; IMMEDIATE
	ret		# 4431 c3 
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
/*	sub	$0x04,%esi	# 4432 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4435 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 4438 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	quePAIRS	# 443d e8 4 e8 ff ff 
;/  1 C, 4 C, $24 C,  \ add	%eax,(%rsp)
/*	sub	$0x04,%esi	# 4442 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4445 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4448 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	ccom	# 444d e8 22 be ff ff 
/*	sub	$0x04,%esi	# 4452 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4455 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4458 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 445d e8 12 be ff ff 
/*	sub	$0x04,%esi	# 4462 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4465 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 4468 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 446d e8 2 be ff ff 
;/  dropl,
	call	DROPLcom	# 4472 e8 43 d4 ff ff 
;/  HERE - 6 - $F C, $81 C, , \ jno near
	call	HERE	# 4477 e8 a6 e0 ff ff 
	call	sub	# 447c e8 4f bc ff ff 
/*	sub	$0x04,%esi	# 4481 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4484 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x6,%eax	# 4487 	*/.byte 0xB8,0x6,0x0,0x0,0x0
	call	sub	# 448c e8 3f bc ff ff 
/*	sub	$0x04,%esi	# 4491 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4494 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 4497 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	ccom	# 449c e8 d3 bd ff ff 
/*	sub	$0x04,%esi	# 44a1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44a4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x81,%eax	# 44a7 	*/.byte 0xB8,0x81,0x0,0x0,0x0
	call	ccom	# 44ac e8 c3 bd ff ff 
	call	com	# 44b1 e8 76 bd ff ff 
;/  $1024648D , \ lea esp, 16 [esp]
/*	sub	$0x04,%esi	# 44b6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44b9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1024648D,%eax	# 44bc 	*/.byte 0xB8,0x8D,0x64,0x24,0x10
	call	com	# 44c1 e8 66 bd ff ff 
;/	." <"  RESOLVE-LEAVE ." >"
/*	jmp	addLOOP+0x9b 	# 44c6 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3C

/*	sub	$0x04,%esi	# 44cd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44d0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x44CB,%eax	# 44d3 	*/.byte 0xB8,0xCB,0x44,0x0,0x0
	call	COUNT	# 44d8 e8 b0 cb ff ff 
	call	TYPE	# 44dd e8 2b ce ff ff 
	call	RESOLVEsubLEAVE	# 44e2 e8 3d fe ff ff 
/*	jmp	addLOOP+0xbc 	# 44e7 	*/.byte 0xE9,0x2,0x0,0x0,0x0

	DB 0x1,0x3E

/*	sub	$0x04,%esi	# 44ee 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 44f1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x44EC,%eax	# 44f4 	*/.byte 0xB8,0xEC,0x44,0x0,0x0
	call	COUNT	# 44f9 e8 8f cb ff ff 
	call	TYPE	# 44fe e8 a ce ff ff 
;/	 'LEAVE !
/*	sub	$0x04,%esi	# 4503 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4506 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x422E,%eax	# 4509 	*/.byte 0xB8,0x2E,0x42,0x0,0x0
	call	save	# 450e e8 cd bc ff ff 
;/; IMMEDIATE
	ret		# 4513 c3 
;/
;/T: I
;/ XDUP,


I:
	call	XDUPcom	# 4514 e8 33 d4 ff ff 
;/ 0x8B C, 0x4 C, 0x24 C,		\ mov     (%rsp),%eax
/*	sub	$0x04,%esi	# 4519 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 451c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8B,%eax	# 451f 	*/.byte 0xB8,0x8B,0x0,0x0,0x0
	call	ccom	# 4524 e8 4b bd ff ff 
/*	sub	$0x04,%esi	# 4529 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 452c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 452f 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 4534 e8 3b bd ff ff 
/*	sub	$0x04,%esi	# 4539 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 453c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 453f 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 4544 e8 2b bd ff ff 
;/ 0x3 C, 0x44 C, 0x24 C, 0x8 C,	\ add     0x08(%rsp),%eax
/*	sub	$0x04,%esi	# 4549 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 454c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 454f 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	ccom	# 4554 e8 1b bd ff ff 
/*	sub	$0x04,%esi	# 4559 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 455c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x44,%eax	# 455f 	*/.byte 0xB8,0x44,0x0,0x0,0x0
	call	ccom	# 4564 e8 b bd ff ff 
/*	sub	$0x04,%esi	# 4569 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 456c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x24,%eax	# 456f 	*/.byte 0xB8,0x24,0x0,0x0,0x0
	call	ccom	# 4574 e8 fb bc ff ff 
/*	sub	$0x04,%esi	# 4579 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 457c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8,%eax	# 457f 	*/.byte 0xB8,0x8,0x0,0x0,0x0
	call	ccom	# 4584 e8 eb bc ff ff 
;/
;/ ; IMMEDIATE
	ret		# 4589 c3 
;/
;/T: CLIT, ( adr len -- [ adr len ] )
;/	2>R  HERE 5 + 


CLITcom:
	call	_2greatR	# 458a e8 f6 cb ff ff 
	call	HERE	# 458f e8 8e df ff ff 
/*	sub	$0x04,%esi	# 4594 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4597 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5,%eax	# 459a 	*/.byte 0xB8,0x5,0x0,0x0,0x0
	call	add	# 459f e8 18 bb ff ff 
;/	AHEAD,    \ 0if
	call	AHEADcom	# 45a4 e8 e fc ff ff 
;/	2R> S",
	call	_2Rgreat	# 45a9 e8 a5 cb ff ff 
	call	Sdticcom	# 45ae e8 8b f8 ff ff 
;/	>ORESOLVE \ then
	call	greatORESOLVE	# 45b3 e8 95 fa ff ff 
;/	LIT,
	call	LITcom	# 45b8 e8 65 e0 ff ff 
;/;
	ret		# 45bd c3 
;/
;/T: CLITERAL ( addr -- ) 
;/  STATE @ IF COUNT CLIT, THEN ; IMMEDIATE


CLITERAL:
/*	sub	$0x04,%esi	# 45be 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 45c1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 45c4 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 45c9 e8 f6 bb ff ff 
	test	%eax,%eax	# 45ce 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 45d0 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 45d3 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	CLITERAL+0x29 	# 45d7 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COUNT	# 45dd e8 ab ca ff ff 
	call	CLITcom	# 45e2 e8 a3 ff ff ff 
	ret		# 45e7 c3 
;/
;/T: C"
;/  [CHAR] " WORD [COMPILE] CLITERAL


Cdtic:
/*	sub	$0x04,%esi	# 45e8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 45eb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x22,%eax	# 45ee 	*/.byte 0xB8,0x22,0x0,0x0,0x0
	call	WORD	# 45f3 e8 5c f9 ff ff 
	call	CLITERAL	# 45f8 e8 c1 ff ff ff 
;/; IMMEDIATE
	ret		# 45fd c3 
;/
;/T: SLIT,0 ( adr len -- [ adr len ] )
;/	CLIT, ['] COUNT COMPILE, ;


SLITcom0:
	call	CLITcom	# 45fe e8 87 ff ff ff 
/*	sub	$0x04,%esi	# 4603 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4606 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x108D,%eax	# 4609 	*/.byte 0xB8,0x8D,0x10,0x0,0x0
	call	COMPILEcom	# 460e e8 1a df ff ff 
	ret		# 4613 c3 
;/
;/' SLIT,0 ' SLIT, 5 + L! \  >BODY L!
;/
;/
;/
;/: GET-CURRENT ( -- wid ) \ 94 SEARCH
;/  CURRENT @ ;


GETsubCURRENT:
/*	sub	$0x04,%esi	# 4614 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4617 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 461a 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 461f e8 a0 bb ff ff 
	ret		# 4624 c3 
;/
;/: SET-CURRENT ( wid -- ) \ 94 SEARCH
;/  CURRENT ! ;


SETsubCURRENT:
/*	sub	$0x04,%esi	# 4625 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4628 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 462b 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	save	# 4630 e8 ab bb ff ff 
	ret		# 4635 c3 
;/
;/0 VALUE YDP_FL


YDP_FL:
	call	DOVALUE	# 4636 e8 20 ca ff ff 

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
/*	sub	$0x04,%esi	# 4647 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 464a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x463F,%eax	# 464d 	*/.byte 0xB8,0x3F,0x46,0x0,0x0
	call	load	# 4652 e8 6d bb ff ff 
	call	DP	# 4657 e8 4c cc ff ff 
	call	load	# 465c e8 63 bb ff ff 
;/  YDP ! DP ! ;
/*	sub	$0x04,%esi	# 4661 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4664 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x463F,%eax	# 4667 	*/.byte 0xB8,0x3F,0x46,0x0,0x0
	call	save	# 466c e8 6f bb ff ff 
	call	DP	# 4671 e8 32 cc ff ff 
	call	save	# 4676 e8 65 bb ff ff 
	ret		# 467b c3 
;/
;/: ?YDP><DP
;/ YDP_FL \ IS-TEMP-WL 0= AND


queYDPgreatlessDP:
	call	YDP_FL	# 467c e8 b5 ff ff ff 
;/ IF YDP><DP
	test	%eax,%eax	# 4681 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4683 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4686 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queYDPgreatlessDP+0x19 	# 468a 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	YDPgreatlessDP	# 4690 e8 b2 ff ff ff 
;/ THEN ;
	ret		# 4695 c3 
;/
;/0 VALUE VIEW_LINK


VIEW_LINK:
	call	DOVALUE	# 4696 e8 c0 c9 ff ff 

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
	call	queYDPgreatlessDP	# 46b3 e8 c4 ff ff ff 
;/	HERE 0 , DUP LAST-CFA !
	call	HERE	# 46b8 e8 65 de ff ff 
/*	sub	$0x04,%esi	# 46bd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 46c0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 46c3 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 46c8 e8 5f bb ff ff 
	call	dup	# 46cd e8 96 ba ff ff 
/*	sub	$0x04,%esi	# 46d2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 46d5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x469F,%eax	# 46d8 	*/.byte 0xB8,0x9F,0x46,0x0,0x0
	call	save	# 46dd e8 fe ba ff ff 
;/	0 W,   ( flags )
/*	sub	$0x04,%esi	# 46e2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 46e5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 46e8 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	wcom	# 46ed e8 5e bb ff ff 
;/	CURSTR @ W,
/*	sub	$0x04,%esi	# 46f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 46f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 46f8 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	load	# 46fd e8 c2 ba ff ff 
	call	wcom	# 4702 e8 49 bb ff ff 
;/	-ROT WARNING @ NEEDUNIQUE @ OR
	call	subROT	# 4707 e8 1f c9 ff ff 
/*	sub	$0x04,%esi	# 470c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 470f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46A3,%eax	# 4712 	*/.byte 0xB8,0xA3,0x46,0x0,0x0
	call	load	# 4717 e8 a8 ba ff ff 
/*	sub	$0x04,%esi	# 471c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 471f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46AB,%eax	# 4722 	*/.byte 0xB8,0xAB,0x46,0x0,0x0
	call	load	# 4727 e8 98 ba ff ff 
	call	or	# 472c e8 df b9 ff ff 
;/	IF 2DUP GET-CURRENT SEARCH-WORDLIST
	test	%eax,%eax	# 4731 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4733 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4736 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SBUILD+0x12b 	# 473a 	*/.byte 0xF,0x84,0x9E,0x0,0x0,0x0
	call	_2DUP	# 4740 e8 42 cc ff ff 
	call	GETsubCURRENT	# 4745 e8 ca fe ff ff 
	call	SEARCHsubWORDLIST	# 474a e8 3 e9 ff ff 
;/	   DUP NEEDUNIQUE @ AND
	call	dup	# 474f e8 14 ba ff ff 
/*	sub	$0x04,%esi	# 4754 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4757 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x46AB,%eax	# 475a 	*/.byte 0xB8,0xAB,0x46,0x0,0x0
	call	load	# 475f e8 60 ba ff ff 
	call	and	# 4764 e8 7b b9 ff ff 
;/	   ABORT"  unique is need"
/*	jmp	SBUILD+0xcb 	# 4769 	*/.byte 0xE9,0x10,0x0,0x0,0x0

	DD 0x6E75200F,0x65757169,0x20736920
	DB 0x6E,0x65,0x65,0x64

/*	sub	$0x04,%esi	# 477e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4781 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x476E,%eax	# 4784 	*/.byte 0xB8,0x6E,0x47,0x0,0x0
	call	COUNT	# 4789 e8 ff c8 ff ff 
	call	cbigABORTticticcend	# 478e e8 f8 f6 ff ff 
;/	   IF ( NOUNIQUE ) DROP 2DUP TYPE ."  isn't unique" CR THEN
	test	%eax,%eax	# 4793 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4795 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4798 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SBUILD+0x12b 	# 479c 	*/.byte 0xF,0x84,0x3C,0x0,0x0,0x0
	call	drop	# 47a2 e8 d5 b9 ff ff 
	call	_2DUP	# 47a7 e8 db cb ff ff 
	call	TYPE	# 47ac e8 5c cb ff ff 
/*	jmp	SBUILD+0x111 	# 47b1 	*/.byte 0xE9,0xE,0x0,0x0,0x0

	DD 0x7369200D,0x2074276E
	DB 0x75,0x6E
	DB 0x69,0x71,0x75,0x65

/*	sub	$0x04,%esi	# 47c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 47c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x47B6,%eax	# 47ca 	*/.byte 0xB8,0xB6,0x47,0x0,0x0
	call	COUNT	# 47cf e8 b9 c8 ff ff 
	call	TYPE	# 47d4 e8 34 cb ff ff 
	call	CR	# 47d9 e8 cf d0 ff ff 
;/	THEN
;/	 CURRENT @ @ ,
/*	sub	$0x04,%esi	# 47de 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 47e1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 47e4 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 47e9 e8 d6 b9 ff ff 
	call	load	# 47ee e8 d1 b9 ff ff 
	call	com	# 47f3 e8 34 ba ff ff 
;/	HERE LAST !
	call	HERE	# 47f8 e8 25 dd ff ff 
/*	sub	$0x04,%esi	# 47fd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4800 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4803 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	save	# 4808 e8 d3 b9 ff ff 
;/	S", 
	call	Sdticcom	# 480d e8 2c f6 ff ff 
;/	ALIGN
	call	ALIGN	# 4812 e8 66 e4 ff ff 
;/	?YDP><DP
	call	queYDPgreatlessDP	# 4817 e8 60 fe ff ff 
;/    HERE SWAP ! ( ......... cfa )
	call	HERE	# 481c e8 1 dd ff ff 
	call	swap	# 4821 e8 6a b9 ff ff 
	call	save	# 4826 e8 b5 b9 ff ff 
;/;
	ret		# 482b c3 
;/
;/: SMUDGE LAST @ CURRENT @ ! ;


SMUDGE:
/*	sub	$0x04,%esi	# 482c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 482f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4832 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4837 e8 88 b9 ff ff 
/*	sub	$0x04,%esi	# 483c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 483f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 4842 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 4847 e8 78 b9 ff ff 
	call	save	# 484c e8 8f b9 ff ff 
	ret		# 4851 c3 
;/
;/T: SHEADER  SBUILD SMUDGE ;


SHEADER:
	call	SBUILD	# 4852 e8 5c fe ff ff 
	call	SMUDGE	# 4857 e8 d0 ff ff ff 
	ret		# 485c c3 
;/
;/T: HEADER  PARSE-NAME SHEADER ;


HEADER:
	call	PARSEsubNAME	# 485d e8 47 e6 ff ff 
	call	SHEADER	# 4862 e8 eb ff ff ff 
	ret		# 4867 c3 
;/
;/T: BUILD  PARSE-NAME SBUILD ;


BUILD:
	call	PARSEsubNAME	# 4868 e8 3c e6 ff ff 
	call	SBUILD	# 486d e8 41 fe ff ff 
	ret		# 4872 c3 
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
	call	HEADER	# 4893 e8 c5 ff ff ff 
/*	sub	$0x04,%esi	# 4898 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 489b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4873,%eax	# 489e 	*/.byte 0xB8,0x73,0x48,0x0,0x0
	call	load	# 48a3 e8 1c b9 ff ff 
	call	COMPILEcom	# 48a8 e8 80 dc ff ff 
	call	com	# 48ad e8 7a b9 ff ff 
	ret		# 48b2 c3 
;/
;/T: VALUE ( n -- )	HEADER &DOVALUE	@ COMPILE, , ;


VALUE:
	call	HEADER	# 48b3 e8 a5 ff ff ff 
/*	sub	$0x04,%esi	# 48b8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 48bb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x487B,%eax	# 48be 	*/.byte 0xB8,0x7B,0x48,0x0,0x0
	call	load	# 48c3 e8 fc b8 ff ff 
	call	COMPILEcom	# 48c8 e8 60 dc ff ff 
	call	com	# 48cd e8 5a b9 ff ff 
	ret		# 48d2 c3 
;/
;/: CREATED  SHEADER


CREATED:
	call	SHEADER	# 48d3 e8 7a ff ff ff 
;/  HERE 3 - ALIGNED 3 + DP ! HERE LAST @ NAME>C !
	call	HERE	# 48d8 e8 45 dc ff ff 
/*	sub	$0x04,%esi	# 48dd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 48e0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 48e3 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	sub	# 48e8 e8 e3 b7 ff ff 
	call	ALIGNED	# 48ed e8 85 cb ff ff 
/*	sub	$0x04,%esi	# 48f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 48f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 48f8 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	add	# 48fd e8 ba b7 ff ff 
	call	DP	# 4902 e8 a1 c9 ff ff 
	call	save	# 4907 e8 d4 b8 ff ff 
	call	HERE	# 490c e8 11 dc ff ff 
/*	sub	$0x04,%esi	# 4911 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4914 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4917 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 491c e8 a3 b8 ff ff 
/*	sub	$0x0C,%eax	# 4921 	*/.byte 0x83,0xE8,0xC
	call	save	# 4924 e8 b7 b8 ff ff 
;/ &DOCREATE @ COMPILE, ;
/*	sub	$0x04,%esi	# 4929 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 492c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4883,%eax	# 492f 	*/.byte 0xB8,0x83,0x48,0x0,0x0
	call	load	# 4934 e8 8b b8 ff ff 
	call	COMPILEcom	# 4939 e8 ef db ff ff 
	ret		# 493e c3 
;/
;/
;/T: CREATE	PARSE-NAME CREATED ;


CREATE:
	call	PARSEsubNAME	# 493f e8 65 e5 ff ff 
	call	CREATED	# 4944 e8 8a ff ff ff 
	ret		# 4949 c3 
;/
;/T: VARIABLE	CREATE 0 , ;


VARIABLE:
	call	CREATE	# 494a e8 f0 ff ff ff 
/*	sub	$0x04,%esi	# 494f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4952 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4955 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 495a e8 cd b8 ff ff 
	ret		# 495f c3 
;/
;/T: ->DEFER ( cfa -- )	HEADER 	&DOVECT @ COMPILE, , ;


subgreatDEFER:
	call	HEADER	# 4960 e8 f8 fe ff ff 
/*	sub	$0x04,%esi	# 4965 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4968 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x488B,%eax	# 496b 	*/.byte 0xB8,0x8B,0x48,0x0,0x0
	call	load	# 4970 e8 4f b8 ff ff 
	call	COMPILEcom	# 4975 e8 b3 db ff ff 
	call	com	# 497a e8 ad b8 ff ff 
	ret		# 497f c3 
;/
;/T: DEFER	( -- )  ['] CRASH  ->DEFER ;


DEFER:
/*	sub	$0x04,%esi	# 4980 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4983 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3ED0,%eax	# 4986 	*/.byte 0xB8,0xD0,0x3E,0x0,0x0
	call	subgreatDEFER	# 498b e8 d0 ff ff ff 
	ret		# 4990 c3 
;/
;/T: #DEFINE  BUILD SMUDGE &DOCONSTANT @ COMPILE, INTERPRET , ; 


hashDEFINE:
	call	BUILD	# 4991 e8 d2 fe ff ff 
	call	SMUDGE	# 4996 e8 91 fe ff ff 
/*	sub	$0x04,%esi	# 499b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 499e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4873,%eax	# 49a1 	*/.byte 0xB8,0x73,0x48,0x0,0x0
	call	load	# 49a6 e8 19 b8 ff ff 
	call	COMPILEcom	# 49ab e8 7d db ff ff 
	call	INTERPRET	# 49b0 e8 d e8 ff ff 
	call	com	# 49b5 e8 72 b8 ff ff 
	ret		# 49ba c3 
;/
;/
;/: DEFER@ ( xt1 i?? i?? xt2 )
;/\ xt2 is the execution token xt1 is set to execute. An ambiguous condition exists if xt1 is not
;/\ the execution token of a word defined by DEFER, or if xt1 has not been set to execute an
;/  >BODY @ ;


DEFERload:
	call	greatBODY	# 49bb e8 f5 cd ff ff 
	call	load	# 49c0 e8 ff b7 ff ff 
	ret		# 49c5 c3 
;/: DEFER! ( xt2 xt1 i?? i?? )
;/\ Set the word xt1 to execute xt2. An ambiguous condition exists if xt1 is not for a word
;/\ defined by DEFER.
;/  >BODY ! ;


DEFERsave:
	call	greatBODY	# 49c6 e8 ea cd ff ff 
	call	save	# 49cb e8 10 b8 ff ff 
	ret		# 49d0 c3 
;/
;/T: TO '


TO:
	call	tic	# 49d1 e8 e9 f3 ff ff 
;/ STATE @
/*	sub	$0x04,%esi	# 49d6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 49d9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xAFF,%eax	# 49dc 	*/.byte 0xB8,0xFF,0xA,0x0,0x0
	call	load	# 49e1 e8 de b7 ff ff 
;/ IF
	test	%eax,%eax	# 49e6 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 49e8 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 49eb 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	TO+0x3f 	# 49ef 	*/.byte 0xF,0x84,0x1B,0x0,0x0,0x0
;/  >BODY  LIT, ['] !
	call	greatBODY	# 49f5 e8 bb cd ff ff 
	call	LITcom	# 49fa e8 23 dc ff ff 
/*	sub	$0x04,%esi	# 49ff 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a02 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1E0,%eax	# 4a05 	*/.byte 0xB8,0xE0,0x1,0x0,0x0
;/   COMPILE,
	call	COMPILEcom	# 4a0a e8 1e db ff ff 
;/ BREAK
	ret		# 4a0f c3 
;/ DEFER!  ; IMMEDIATE
	call	DEFERsave	# 4a10 e8 b1 ff ff ff 
	ret		# 4a15 c3 
;/
;/: (DOES>)
;/ R> reladdr HERE >R


cbigDOESgreatcend:
	call	dup	# 4a16 e8 4d b7 ff ff 
	pop	%rax	# 4a1b 58 
	call	reladdr	# 4a1c e8 17 be ff ff 
	call	HERE	# 4a21 e8 fc da ff ff 
	Push	%rax	# 4a26 50 
	call	drop	# 4a27 e8 50 b7 ff ff 
;/	LAST @ NAME>  DP !
/*	sub	$0x04,%esi	# 4a2c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a2f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4a32 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4a37 e8 88 b7 ff ff 
	call	NAMEgreat	# 4a3c e8 5e c8 ff ff 
	call	DP	# 4a41 e8 62 c8 ff ff 
	call	save	# 4a46 e8 95 b7 ff ff 
;/	COMPILE,
	call	COMPILEcom	# 4a4b e8 dd da ff ff 
;/ R> DP !
	call	dup	# 4a50 e8 13 b7 ff ff 
	pop	%rax	# 4a55 58 
	call	DP	# 4a56 e8 4d c8 ff ff 
	call	save	# 4a5b e8 80 b7 ff ff 
;/;
	ret		# 4a60 c3 
;/
;/T: DOES>
;/ ['] (DOES>)	COMPILE,


DOESgreat:
/*	sub	$0x04,%esi	# 4a61 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a64 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4A16,%eax	# 4a67 	*/.byte 0xB8,0x16,0x4A,0x0,0x0
	call	COMPILEcom	# 4a6c e8 bc da ff ff 
;/ [COMPILE] R> ['] reladdr COMPILE,
	call	Rgreat	# 4a71 e8 e db ff ff 
/*	sub	$0x04,%esi	# 4a76 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a79 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x838,%eax	# 4a7c 	*/.byte 0xB8,0x38,0x8,0x0,0x0
	call	COMPILEcom	# 4a81 e8 a7 da ff ff 
;/; IMMEDIATE
	ret		# 4a86 c3 
;/
;/T: \ SOURCE NIP >IN ! ; IMMEDIATE


sl:
	call	SOURCE	# 4a87 e8 2d e2 ff ff 
	call	NIP	# 4a8c e8 3a c6 ff ff 
/*	sub	$0x04,%esi	# 4a91 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4a94 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 4a97 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 4a9c e8 3f b7 ff ff 
	ret		# 4aa1 c3 
;/
;/T: ( [CHAR] ) PARSE 2DROP ; IMMEDIATE


cbig:
/*	sub	$0x04,%esi	# 4aa2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4aa5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x29,%eax	# 4aa8 	*/.byte 0xB8,0x29,0x0,0x0,0x0
	call	PARSE	# 4aad e8 80 e4 ff ff 
	call	_2DROP	# 4ab2 e8 c5 c8 ff ff 
	ret		# 4ab7 c3 
;/T: .( [CHAR] ) PARSE TYPE ; IMMEDIATE


dotcbig:
/*	sub	$0x04,%esi	# 4ab8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4abb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x29,%eax	# 4abe 	*/.byte 0xB8,0x29,0x0,0x0,0x0
	call	PARSE	# 4ac3 e8 6a e4 ff ff 
	call	TYPE	# 4ac8 e8 40 c8 ff ff 
	ret		# 4acd c3 
;/
;/T: [CHAR] ?COMP CHAR LIT, ; IMMEDIATE


xcCHARyc:
	call	queCOMP	# 4ace e8 4c f4 ff ff 
	call	CHAR	# 4ad3 e8 21 f3 ff ff 
	call	LITcom	# 4ad8 e8 45 db ff ff 
	ret		# 4add c3 
;/
;/: [DEFINED] ( -- f ) \ "name"
;/  PARSE-NAME SFIND  IF DROP TRUE ELSE 2DROP FALSE THEN


xcDEFINEDyc:
	call	PARSEsubNAME	# 4ade e8 c6 e3 ff ff 
	call	SFIND	# 4ae3 e8 77 e5 ff ff 
	test	%eax,%eax	# 4ae8 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4aea 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4aed 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	xcDEFINEDyc+0x2e 	# 4af1 	*/.byte 0xF,0x84,0x15,0x0,0x0,0x0
	call	drop	# 4af7 e8 80 b6 ff ff 
/*	sub	$0x04,%esi	# 4afc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4aff 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 4b02 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	jmp	xcDEFINEDyc+0x3e 	# 4b07 	*/.byte 0xE9,0x10,0x0,0x0,0x0
	call	_2DROP	# 4b0c e8 6b c8 ff ff 
/*	sub	$0x04,%esi	# 4b11 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4b14 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4b17 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/; IMMEDIATE
	ret		# 4b1c c3 
;/
;/: [UNDEFINED]  ( -- f )   [COMPILE] [DEFINED] 0= ; IMMEDIATE


xcUNDEFINEDyc:
	call	xcDEFINEDyc	# 4b1d e8 bc ff ff ff 
/*	sub	$0x01,%eax	# 4b22 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4b25 	*/.byte 0x19,0xC0
	ret		# 4b27 c3 
;/: \? ( f -- ) IF [COMPILE] \ THEN ; IMMEDIATE


slque:
	test	%eax,%eax	# 4b28 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4b2a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4b2d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	slque+0x14 	# 4b31 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	sl	# 4b37 e8 4b ff ff ff 
	ret		# 4b3c c3 
;/T: \+ [COMPILE] [UNDEFINED]	[COMPILE] \? ; IMMEDIATE


sladd:
	call	xcUNDEFINEDyc	# 4b3d e8 db ff ff ff 
	call	slque	# 4b42 e8 e1 ff ff ff 
	ret		# 4b47 c3 
;/T: \- [COMPILE] [DEFINED]	[COMPILE] \? ; IMMEDIATE


slsub:
	call	xcDEFINEDyc	# 4b48 e8 91 ff ff ff 
	call	slque	# 4b4d e8 d6 ff ff ff 
	ret		# 4b52 c3 
;/
;/: FIND ( c-addr -- c-addr 0 | xt 1 | xt -1 ) \ 94 SEARCH
;/  DUP >R COUNT SFIND


FIND:
	call	dup	# 4b53 e8 10 b6 ff ff 
	Push	%rax	# 4b58 50 
	call	drop	# 4b59 e8 1e b6 ff ff 
	call	COUNT	# 4b5e e8 2a c5 ff ff 
	call	SFIND	# 4b63 e8 f7 e4 ff ff 
;/  DUP 0= IF NIP NIP R> SWAP ELSE RDROP THEN
	call	dup	# 4b68 e8 fb b5 ff ff 
/*	sub	$0x01,%eax	# 4b6d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4b70 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 4b72 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4b74 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4b77 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FIND+0x48 	# 4b7b 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	NIP	# 4b81 e8 45 c5 ff ff 
	call	NIP	# 4b86 e8 40 c5 ff ff 
	call	dup	# 4b8b e8 d8 b5 ff ff 
	pop	%rax	# 4b90 58 
	call	swap	# 4b91 e8 fa b5 ff ff 
/*	jmp	FIND+0x4d 	# 4b96 	*/.byte 0xE9,0x5,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 4b9b 	*/.byte 0x48,0x8D,0x64,0x24,0x8
;/;
	ret		# 4ba0 c3 
;/
;/: GET-ORDER ( -- widn ... wid1 n ) \ 94 SEARCH
;/  SP@ >R 0 >R


GETsubORDER:
	call	SPload	# 4ba1 e8 2d c6 ff ff 
	Push	%rax	# 4ba6 50 
	call	drop	# 4ba7 e8 d0 b5 ff ff 
/*	sub	$0x04,%esi	# 4bac 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4baf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4bb2 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	Push	%rax	# 4bb7 50 
	call	drop	# 4bb8 e8 bf b5 ff ff 
;/  CONTEXT
/*	sub	$0x04,%esi	# 4bbd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4bc0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4bc3 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
;/  BEGIN DUP @ ?DUP
	call	dup	# 4bc8 e8 9b b5 ff ff 
	call	load	# 4bcd e8 f2 b5 ff ff 
	call	queDUP	# 4bd2 e8 d4 c3 ff ff 
;/  WHILE >R CELL+
	test	%eax,%eax	# 4bd7 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4bd9 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4bdc 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GETsubORDER+0x55 	# 4be0 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
	Push	%rax	# 4be6 50 
	call	drop	# 4be7 e8 90 b5 ff ff 
/*	inc	%eax	# 4bec 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4bee 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4bf0 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4bf2 	*/.byte 0xFF,0xC0
;/  REPEAT  DROP
	jmp	GETsubORDER+0x27 	# 4bf4 eb d2 
	call	drop	# 4bf6 e8 81 b5 ff ff 
;/  BEGIN R>
	call	dup	# 4bfb e8 68 b5 ff ff 
	pop	%rax	# 4c00 58 
;/ DUP 0=
	call	dup	# 4c01 e8 62 b5 ff ff 
/*	sub	$0x01,%eax	# 4c06 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4c09 	*/.byte 0x19,0xC0
;/  UNTIL DROP
	test	%eax,%eax	# 4c0b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4c0d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4c10 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	GETsubORDER+0x5a 	# 4c14 	*/.byte 0xF,0x84,0xE1,0xFF,0xFF,0xFF
	call	drop	# 4c1a e8 5d b5 ff ff 
;/  R> SP@ - 4 /
	call	dup	# 4c1f e8 44 b5 ff ff 
	pop	%rax	# 4c24 58 
	call	SPload	# 4c25 e8 a9 c5 ff ff 
	call	sub	# 4c2a e8 a1 b4 ff ff 
/*	sub	$0x04,%esi	# 4c2f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c32 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 4c35 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	rsl	# 4c3a e8 c3 c6 ff ff 
;/ 1-
/*	dec	%eax	# 4c3f 	*/.byte 0xFF,0xC8
;/;
	ret		# 4c41 c3 
;/
;/: BLANK $20 FILL ;


BLANK:
/*	sub	$0x04,%esi	# 4c42 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c45 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 4c48 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	FILL	# 4c4d e8 43 c5 ff ff 
	ret		# 4c52 c3 
;/
;/: ID. ( NFA[E] -> )  COUNT TYPE ;


IDdot:
	call	COUNT	# 4c53 e8 35 c4 ff ff 
	call	TYPE	# 4c58 e8 b0 c6 ff ff 
	ret		# 4c5d c3 
;/
;/T: LATEST ( -> NFA )    CURRENT @ @ ;


LATEST:
/*	sub	$0x04,%esi	# 4c5e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4c61 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C0F,%eax	# 4c64 	*/.byte 0xB8,0xF,0x2C,0x0,0x0
	call	load	# 4c69 e8 56 b5 ff ff 
	call	load	# 4c6e e8 51 b5 ff ff 
	ret		# 4c73 c3 
;/
;/\ : [COMPILE] ' COMPILE, ; IMMEDIATE
;/
;/T: [COMPILE] ' COMPILE, ; IMMEDIATE


xcCOMPILEyc:
	call	tic	# 4c74 e8 46 f1 ff ff 
	call	COMPILEcom	# 4c79 e8 af d8 ff ff 
	ret		# 4c7e c3 
;/
;/T: POSTPONE
;/  ?COMP


POSTPONE:
	call	queCOMP	# 4c7f e8 9b f2 ff ff 
;/  PARSE-NAME SFIND DUP
	call	PARSEsubNAME	# 4c84 e8 20 e2 ff ff 
	call	SFIND	# 4c89 e8 d1 e3 ff ff 
	call	dup	# 4c8e e8 d5 b4 ff ff 
;/ 0=	IF -13 THROW THEN
/*	sub	$0x01,%eax	# 4c93 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 4c96 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 4c98 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4c9a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4c9d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	POSTPONE+0x38 	# 4ca1 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4ca7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4caa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFF3,%eax	# 4cad 	*/.byte 0xB8,0xF3,0xFF,0xFF,0xFF
	call	THROW	# 4cb2 e8 3f cb ff ff 
;/ 1 = 	IF	COMPILE,
/*	sub	$0x04,%esi	# 4cb7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4cba 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 4cbd 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	equ	# 4cc2 e8 df c3 ff ff 
	test	%eax,%eax	# 4cc7 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4cc9 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4ccc 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	POSTPONE+0x61 	# 4cd0 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	COMPILEcom	# 4cd6 e8 52 d8 ff ff 
;/	ELSE	LIT, ['] COMPILE, COMPILE,
/*	jmp	POSTPONE+0x76 	# 4cdb 	*/.byte 0xE9,0x15,0x0,0x0,0x0
	call	LITcom	# 4ce0 e8 3d d9 ff ff 
/*	sub	$0x04,%esi	# 4ce5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ce8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x252D,%eax	# 4ceb 	*/.byte 0xB8,0x2D,0x25,0x0,0x0
	call	COMPILEcom	# 4cf0 e8 38 d8 ff ff 
;/	THEN
;/; IMMEDIATE
	ret		# 4cf5 c3 
;/
;/T: BREAK  EXIT, [COMPILE] THEN ; IMMEDIATE


BREAK:
	call	EXITcom	# 4cf6 e8 7a f2 ff ff 
	call	THEN	# 4cfb e8 fd f4 ff ff 
	ret		# 4d00 c3 
;/
;/: UPPER ( A L -- )
;/         OVER + SWAP


UPPER:
	call	over	# 4d01 e8 9a b4 ff ff 
	call	add	# 4d06 e8 b1 b3 ff ff 
	call	swap	# 4d0b e8 80 b4 ff ff 
;/         ?DO I C@ DUP [CHAR] Z U>
	call	cbigqueDOcend	# 4d10 e8 fd c4 ff ff 
	.byte	0x65	# 4d15 65 
/*	add	%ch,%al	# 4d16 	*/.byte 0x0,0xE8
/*	mov	$-0x01,%spl	# 4d18 	*/.byte 0x4C,0xB4,0xFF
/*	dec	0x44032404(%rbx)	# 4d1b 	*/.byte 0xFF,0x8B,0x4,0x24,0x3,0x44
/*	and	$0x08,%al	# 4d21 	*/.byte 0x24,0x8
	call	cload	# 4d23 e8 a8 b4 ff ff 
	call	dup	# 4d28 e8 3b b4 ff ff 
/*	sub	$0x04,%esi	# 4d2d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d30 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5A,%eax	# 4d33 	*/.byte 0xB8,0x5A,0x0,0x0,0x0
	call	Ugreat	# 4d38 e8 bb c3 ff ff 
;/            IF  0xDF AND
	test	%eax,%eax	# 4d3d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4d3f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4d42 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	UPPER+0x5b 	# 4d46 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 4d4c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d4f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xDF,%eax	# 4d52 	*/.byte 0xB8,0xDF,0x0,0x0,0x0
	call	and	# 4d57 e8 88 b3 ff ff 
;/            THEN  I C!
	call	dup	# 4d5c e8 7 b4 ff ff 
/*	mov	(%rsp),%eax	# 4d61 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 4d64 	*/.byte 0x3,0x44,0x24,0x8
	call	csave	# 4d68 e8 8b b4 ff ff 
;/         LOOP ;
/*	inc	(%rsp)	# 4d6d 	*/.byte 0xFF,0x4,0x24
/*	jNo	UPPER+0x16 	# 4d70 	*/.byte 0xF,0x81,0xA1,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 4d76 	*/.byte 0x8D,0x64,0x24,0x10
	ret		# 4d7a c3 
;/
;/T: 1RP@  ['] RP@   COMPILE,


_1RPload:
/*	sub	$0x04,%esi	# 4d7b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d7e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xDA337E72,%eax	# 4d81 	*/.byte 0xB8,0x72,0x7E,0x33,0xDA
	call	COMPILEcom	# 4d86 e8 a2 d7 ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4d8b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4d8e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4d91 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4d96 e8 92 d7 ff ff 
	ret		# 4d9b c3 
;/
;/T: 2RP@  [COMPILE] 1RP@


_2RPload:
	call	_1RPload	# 4d9c e8 da ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4da1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4da4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4da7 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4dac e8 7c d7 ff ff 
	ret		# 4db1 c3 
;/
;/T: 3RP@  [COMPILE] 2RP@


_3RPload:
	call	_2RPload	# 4db2 e8 e5 ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4db7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4dba 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dbd 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4dc2 e8 66 d7 ff ff 
	ret		# 4dc7 c3 
;/
;/T: 4RP@  [COMPILE] 3RP@


_4RPload:
	call	_3RPload	# 4dc8 e8 e5 ff ff ff 
;/         ['] CELL+ COMPILE,  ; IMMEDIATE
/*	sub	$0x04,%esi	# 4dcd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4dd0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x103E,%eax	# 4dd3 	*/.byte 0xB8,0x3E,0x10,0x0,0x0
	call	COMPILEcom	# 4dd8 e8 50 d7 ff ff 
	ret		# 4ddd c3 
;/
;/T: VOC-NAME. ( wid -- )
;/  DUP CELL+ CELL+ @ DUP


VOCsubNAMEdot:
	call	dup	# 4dde e8 85 b3 ff ff 
/*	inc	%eax	# 4de3 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4de5 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4de7 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4de9 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4deb 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4ded 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4def 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4df1 	*/.byte 0xFF,0xC0
	call	load	# 4df3 e8 cc b3 ff ff 
	call	dup	# 4df8 e8 6b b3 ff ff 
;/ IF ID. DROP BREAK
	test	%eax,%eax	# 4dfd 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4dff 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4e02 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	VOCsubNAMEdot+0x39 	# 4e06 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	IDdot	# 4e0c e8 42 fe ff ff 
	call	drop	# 4e11 e8 66 b3 ff ff 
	ret		# 4e16 c3 
;/   DROP ." <NONAME>:" U. 
	call	drop	# 4e17 e8 60 b3 ff ff 
/*	jmp	VOCsubNAMEdot+0x4d 	# 4e1c 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x4F4E3C09
	DB 0x4E,0x41,0x4D
	DB 0x45,0x3E,0x3A

/*	sub	$0x04,%esi	# 4e2b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4e2e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4E21,%eax	# 4e31 	*/.byte 0xB8,0x21,0x4E,0x0,0x0
	call	COUNT	# 4e36 e8 52 c2 ff ff 
	call	TYPE	# 4e3b e8 cd c4 ff ff 
	call	Udot	# 4e40 e8 ca cd ff ff 
;/;
	ret		# 4e45 c3 
;/
;/: VOCS
;/        VOC-LIST


VOCS:
/*	sub	$0x04,%esi	# 4e46 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4e49 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4e4c 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
;/        BEGIN @ DUP WHILE
	call	load	# 4e51 e8 6e b3 ff ff 
	call	dup	# 4e56 e8 d b3 ff ff 
	test	%eax,%eax	# 4e5b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 4e5d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 4e60 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	VOCS+0x3d 	# 4e64 	*/.byte 0xF,0x84,0x19,0x0,0x0,0x0
;/               DUP CELL-  VOC-NAME. SPACE
	call	dup	# 4e6a e8 f9 b2 ff ff 
/*	dec	%eax	# 4e6f 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e71 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e73 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4e75 	*/.byte 0xFF,0xC8
	call	VOCsubNAMEdot	# 4e77 e8 62 ff ff ff 
	call	SPACE	# 4e7c e8 86 c6 ff ff 
;/        REPEAT
	jmp	VOCS+0xb 	# 4e81 eb ce 
;/        DROP
	call	drop	# 4e83 e8 f4 b2 ff ff 
;/;
	ret		# 4e88 c3 
;/
;/VARIABLE RP0

	DB 0x0,0x0,0x0,0x0
;/
;/: WORDLIST ( --- wid)
;/  HERE	0 , 

WORDLIST:
	call	HERE	# 4e8d e8 90 d6 ff ff 
/*	sub	$0x04,%esi	# 4e92 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4e95 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4e98 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 4e9d e8 8a b3 ff ff 
;/  HERE  VOC-LIST @ , VOC-LIST !
	call	HERE	# 4ea2 e8 7b d6 ff ff 
/*	sub	$0x04,%esi	# 4ea7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4eaa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4ead 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
	call	load	# 4eb2 e8 d b3 ff ff 
	call	com	# 4eb7 e8 70 b3 ff ff 
/*	sub	$0x04,%esi	# 4ebc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ebf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2C13,%eax	# 4ec2 	*/.byte 0xB8,0x13,0x2C,0x0,0x0
	call	save	# 4ec7 e8 14 b3 ff ff 
;/	0 ,
/*	sub	$0x04,%esi	# 4ecc 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4ecf 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 4ed2 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 4ed7 e8 50 b3 ff ff 
;/\ Make a new wordlist and give its address.
;/;
	ret		# 4edc c3 
;/
;/T: VOCABULARY ( "<spaces>name" -- )
;/  WORDLIST


VOCABULARY:
	call	WORDLIST	# 4edd e8 ab ff ff ff 
;/  CREATE DUP ,
	call	CREATE	# 4ee2 e8 58 fa ff ff 
	call	dup	# 4ee7 e8 7c b2 ff ff 
	call	com	# 4eec e8 3b b3 ff ff 
;/   CELL+ \ link
/*	inc	%eax	# 4ef1 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4ef3 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4ef5 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4ef7 	*/.byte 0xFF,0xC0
;/   CELL+ LAST @ SWAP ! \ 
/*	inc	%eax	# 4ef9 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4efb 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4efd 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4eff 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4f01 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f04 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4f07 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4f0c e8 b3 b2 ff ff 
	call	swap	# 4f11 e8 7a b2 ff ff 
	call	save	# 4f16 e8 c5 b2 ff ff 
;/   DOES> @ CONTEXT ! ;
	call	cbigDOESgreatcend	# 4f1b e8 f6 fa ff ff 
	call	dup	# 4f20 e8 43 b2 ff ff 
	pop	%rax	# 4f25 58 
	call	reladdr	# 4f26 e8 d b9 ff ff 
	call	load	# 4f2b e8 94 b2 ff ff 
/*	sub	$0x04,%esi	# 4f30 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f33 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4f36 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 4f3b e8 a0 b2 ff ff 
	ret		# 4f40 c3 
;/
;/VARIABLE CONTEXTT

	DB 0x0,0x0,0x0,0x0
;/
;/T: VOCABULARYY ( "<spaces>name" -- )
;/  WORDLIST

VOCABULARYY:
	call	WORDLIST	# 4f45 e8 43 ff ff ff 
;/  CREATE DUP ,
	call	CREATE	# 4f4a e8 f0 f9 ff ff 
	call	dup	# 4f4f e8 14 b2 ff ff 
	call	com	# 4f54 e8 d3 b2 ff ff 
;/   CELL+ \ link
/*	inc	%eax	# 4f59 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f5b 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f5d 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f5f 	*/.byte 0xFF,0xC0
;/   CELL+ LAST @ SWAP ! \ 
/*	inc	%eax	# 4f61 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f63 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f65 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4f67 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4f69 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f6c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 4f6f 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 4f74 e8 4b b2 ff ff 
	call	swap	# 4f79 e8 12 b2 ff ff 
	call	save	# 4f7e e8 5d b2 ff ff 
;/   DOES> @ CONTEXTT ! ;
	call	cbigDOESgreatcend	# 4f83 e8 8e fa ff ff 
	call	dup	# 4f88 e8 db b1 ff ff 
	pop	%rax	# 4f8d 58 
	call	reladdr	# 4f8e e8 a5 b8 ff ff 
	call	load	# 4f93 e8 2c b2 ff ff 
/*	sub	$0x04,%esi	# 4f98 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4f9b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4F41,%eax	# 4f9e 	*/.byte 0xB8,0x41,0x4F,0x0,0x0
	call	save	# 4fa3 e8 38 b2 ff ff 
	ret		# 4fa8 c3 
;/
;/T: ALSO ( --- )
;/\ Duplicate the last wordlist in the search order.
;/ CONTEXT CONTEXT  CELL+ CONTEXT_SIZE CELL-  CMOVE> ;


ALSO:
/*	sub	$0x04,%esi	# 4fa9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fac 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4faf 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 4fb4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fb7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4fba 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 4fbf 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fc1 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fc3 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 4fc5 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 4fc7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x34,%eax	# 4fcd 	*/.byte 0xB8,0x34,0x0,0x0,0x0
/*	dec	%eax	# 4fd2 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4fd4 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4fd6 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 4fd8 	*/.byte 0xFF,0xC8
	call	CMOVEgreat	# 4fda e8 13 c6 ff ff 
	ret		# 4fdf c3 
;/
;/
;/T: FORTH FORTH-WORDLIST CONTEXT ! ;


FORTH:
/*	sub	$0x04,%esi	# 4fe0 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fe3 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BC5,%eax	# 4fe6 	*/.byte 0xB8,0xC5,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 4feb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 4fee 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 4ff1 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 4ff6 e8 e5 b1 ff ff 
	ret		# 4ffb c3 
;/
;/T: ONLY ( --- )
;/ FORTH CONTEXT CELL+ 0! ;


ONLY:
	call	FORTH	# 4ffc e8 df ff ff ff 
/*	sub	$0x04,%esi	# 5001 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5004 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5007 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 500c 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 500e 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 5010 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 5012 	*/.byte 0xFF,0xC0
	call	OFF	# 5014 e8 58 c0 ff ff 
	ret		# 5019 c3 
;/
;/T: PREVIOUS ( --- )
;/\ Remove the last wordlist from search order.
;/ CONTEXT CELL+ CONTEXT CONTEXT_SIZE CMOVE  ;


PREVIOUS:
/*	sub	$0x04,%esi	# 501a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 501d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5020 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	inc	%eax	# 5025 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 5027 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 5029 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 502b 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 502d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5030 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5033 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
/*	sub	$0x04,%esi	# 5038 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 503b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x34,%eax	# 503e 	*/.byte 0xB8,0x34,0x0,0x0,0x0
	call	CMOVE	# 5043 e8 a4 c1 ff ff 
	ret		# 5048 c3 
;/
;/: SET-ORDER
;/  DUP -1 = IF DROP ONLY BREAK


SETsubORDER:
	call	dup	# 5049 e8 1a b1 ff ff 
/*	sub	$0x04,%esi	# 504e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5051 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5054 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	equ	# 5059 e8 48 c0 ff ff 
	test	%eax,%eax	# 505e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5060 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5063 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SETsubORDER+0x2f 	# 5067 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
	call	drop	# 506d e8 a b1 ff ff 
	call	ONLY	# 5072 e8 85 ff ff ff 
	ret		# 5077 c3 
;/  DUP 0= IF CONTEXT ! BREAK
	call	dup	# 5078 e8 eb b0 ff ff 
/*	sub	$0x01,%eax	# 507d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 5080 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 5082 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5084 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5087 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SETsubORDER+0x59 	# 508b 	*/.byte 0xF,0x84,0x11,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 5091 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5094 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5097 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	save	# 509c e8 3f b1 ff ff 
	ret		# 50a1 c3 
;/  0
/*	sub	$0x04,%esi	# 50a2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 50a5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 50a8 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/  DO CONTEXT I CELLS +
	call	cbigDOcend	# 50ad e8 9e c1 ff ff 
/*	sub	$0x04,%esi	# 50b2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 50b5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 50b8 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	dup	# 50bd e8 a6 b0 ff ff 
/*	mov	(%rsp),%eax	# 50c2 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 50c5 	*/.byte 0x3,0x44,0x24,0x8
	call	CELLS	# 50c9 e8 eb c1 ff ff 
	call	add	# 50ce e8 e9 af ff ff 
;/     DUP CELL+ 0!  !
	call	dup	# 50d3 e8 90 b0 ff ff 
/*	inc	%eax	# 50d8 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 50da 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 50dc 	*/.byte 0xFF,0xC0
/*	inc	%eax	# 50de 	*/.byte 0xFF,0xC0
	call	OFF	# 50e0 e8 8c bf ff ff 
	call	save	# 50e5 e8 f6 b0 ff ff 
;/  LOOP
/*	inc	(%rsp)	# 50ea 	*/.byte 0xFF,0x4,0x24
/*	jNo	SETsubORDER+0x69 	# 50ed 	*/.byte 0xF,0x81,0xBF,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 50f3 	*/.byte 0x8D,0x64,0x24,0x10
;/;
	ret		# 50f7 c3 
;/
;/T: ORDER ( -- ) \ 94 SEARCH EXT
;/  GET-ORDER ." Context: "


ORDER:
	call	GETsubORDER	# 50f8 e8 a4 fa ff ff 
/*	jmp	ORDER+0x14 	# 50fd 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x6E6F4309
	DB 0x74,0x65
	DB 0x78,0x74,0x3A,0x20

/*	sub	$0x04,%esi	# 510c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 510f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5102,%eax	# 5112 	*/.byte 0xB8,0x2,0x51,0x0,0x0
	call	COUNT	# 5117 e8 71 bf ff ff 
	call	TYPE	# 511c e8 ec c1 ff ff 
;/  0 ?DO VOC-NAME. SPACE LOOP CR
/*	sub	$0x04,%esi	# 5121 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5124 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5127 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 512c e8 e1 c0 ff ff 
/*	sbb	%eax,(%rax)	# 5131 	*/.byte 0x19,0x0
	call	VOCsubNAMEdot	# 5133 e8 a6 fc ff ff 
	call	SPACE	# 5138 e8 ca c3 ff ff 
/*	inc	(%rsp)	# 513d 	*/.byte 0xFF,0x4,0x24
/*	jNo	ORDER+0x3b 	# 5140 	*/.byte 0xF,0x81,0xED,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 5146 	*/.byte 0x8D,0x64,0x24,0x10
	call	CR	# 514a e8 5e c7 ff ff 
;/  ." Current: " GET-CURRENT VOC-NAME. CR
/*	jmp	ORDER+0x66 	# 514f 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x72754309
	DB 0x72,0x65,0x6E,0x74,0x3A,0x20

/*	sub	$0x04,%esi	# 515e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5161 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5154,%eax	# 5164 	*/.byte 0xB8,0x54,0x51,0x0,0x0
	call	COUNT	# 5169 e8 1f bf ff ff 
	call	TYPE	# 516e e8 9a c1 ff ff 
	call	GETsubCURRENT	# 5173 e8 9c f4 ff ff 
	call	VOCsubNAMEdot	# 5178 e8 61 fc ff ff 
	call	CR	# 517d e8 2b c7 ff ff 
;/;
	ret		# 5182 c3 
;/
;/T: HEX HEX ;


HEX:
/*	sub	$0x04,%esi	# 5183 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5186 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 5189 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 518e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5191 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 5194 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 5199 e8 42 b0 ff ff 
	ret		# 519e c3 
;/
;/: ALIAS  ( cfa -- ) 
;/ PARSE-NAME SHEADER


ALIAS:
	call	PARSEsubNAME	# 519f e8 5 dd ff ff 
	call	SHEADER	# 51a4 e8 a9 f6 ff ff 
;/ LAST @  NAME>C !
/*	sub	$0x04,%esi	# 51a9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 51ac 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 51af 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 51b4 e8 b b0 ff ff 
/*	sub	$0x0C,%eax	# 51b9 	*/.byte 0x83,0xE8,0xC
	call	save	# 51bc e8 1f b0 ff ff 
;/;
	ret		# 51c1 c3 
;/
;/T: : BUILD  ] ;


dcoma:
	call	BUILD	# 51c2 e8 a1 f6 ff ff 
	call	yc	# 51c7 e8 b3 e3 ff ff 
	ret		# 51cc c3 
;/
;/T: ; ?COMP  EXIT,


end:
	call	queCOMP	# 51cd e8 4d ed ff ff 
	call	EXITcom	# 51d2 e8 9e ed ff ff 
;/ SMUDGE
	call	SMUDGE	# 51d7 e8 50 f6 ff ff 
;/ [COMPILE] [ ; IMMEDIATE
	call	xc	# 51dc e8 af e3 ff ff 
	ret		# 51e1 c3 
;/
;/1 [IF]
;/T: FIELD  ( offset size "new-name< >" -- offset+size )
;/      : OVER


FIELD:
	call	dcoma	# 51e2 e8 db ff ff ff 
	call	over	# 51e7 e8 b4 af ff ff 
;/        DUP IF   DUP  LIT,  ['] + COMPILE,
	call	dup	# 51ec e8 77 af ff ff 
	test	%eax,%eax	# 51f1 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 51f3 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 51f6 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FIELD+0x38 	# 51fa 	*/.byte 0xF,0x84,0x1A,0x0,0x0,0x0
	call	dup	# 5200 e8 63 af ff ff 
	call	LITcom	# 5205 e8 18 d4 ff ff 
/*	sub	$0x04,%esi	# 520a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 520d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xBC,%eax	# 5210 	*/.byte 0xB8,0xBC,0x0,0x0,0x0
	call	COMPILEcom	# 5215 e8 13 d3 ff ff 
;/            THEN DROP
	call	drop	# 521a e8 5d af ff ff 
;/       [COMPILE] ;
	call	end	# 521f e8 a9 ff ff ff 
;/       + ;  
	call	add	# 5224 e8 93 ae ff ff 
	ret		# 5229 c3 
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
/*	sub	$0x04,%esi	# 522a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 522d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 5230 	*/.byte 0xB8,0x1,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 5235 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5238 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xB0F,%eax	# 523b 	*/.byte 0xB8,0xF,0xB,0x0,0x0
	call	load	# 5240 e8 7f af ff ff 
/*	sub	$0x08,%eax	# 5245 	*/.byte 0x83,0xE8,0x8
	call	ORsave	# 5248 e8 3e bd ff ff 
;/;
	ret		# 524d c3 
;/
;/1 VALUE R/O ( -- fam ) \ 94 FILE


RrslO:
	call	DOVALUE	# 524e e8 8 be ff ff 

	DB 0x1,0x0,0x0,0x0
;/2 VALUE W/O ( -- fam ) \ 94 FILE

WrslO:
	call	DOVALUE	# 5257 e8 ff bd ff ff 

	DB 0x2,0x0,0x0,0x0
;/3 VALUE R/W ( -- fam ) \ 94 FILE

RrslW:
	call	DOVALUE	# 5260 e8 f6 bd ff ff 

	DB 0x3,0x0,0x0
	DB 0x0
;/
;/VARIABLE EMITVAR
	DB 0x0,0x0,0x0,0x0
;/
;/DEFER _OPEN-FILE

_OPENsubFILE:
	call	DOVECT	# 526d e8 e1 bd ff ff 

	DD 0x3ED0
	DB 0x0,0x0
	DB 0x0,0x0
;/DEFER CLOSE-FILE-DROP

CLOSEsubFILEsubDROP:
	call	DOVECT	# 527a e8 d4 bd ff ff 

	DD 0x3ED0
	DB 0x0,0x0,0x0,0x0
;/DEFER _READ-FILE ( a n st -- read-n ) 

_READsubFILE:
	call	DOVECT	# 5287 e8 c7 bd ff ff 

	DD 0x3ED0
	DB 0x0,0x0,0x0,0x0
;/
;/: CLOSE-FILE CLOSE-FILE-DROP 0 ;

CLOSEsubFILE:
	call	CLOSEsubFILEsubDROP	# 5294 e8 e1 ff ff ff 
/*	sub	$0x04,%esi	# 5299 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 529c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 529f 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 52a4 c3 
;/
;/CREATE FILENAMEBUF $101 ALLOT

	DD 0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	DB 0x0,0x0,0x0,0x0,0x0
;/
;/: >EFIFILENAME0 ( adr1 len -- adr ) FILENAMEBUF $! FILENAMEBUF ; 

greatEFIFILENAME0:
/*	sub	$0x04,%esi	# 53a6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53a9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x52A5,%eax	# 53ac 	*/.byte 0xB8,0xA5,0x52,0x0,0x0
	call	dolsave	# 53b1 e8 6a c3 ff ff 
/*	sub	$0x04,%esi	# 53b6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53b9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x52A5,%eax	# 53bc 	*/.byte 0xB8,0xA5,0x52,0x0,0x0
	ret		# 53c1 c3 
;/' >EFIFILENAME0 ->DEFER >EFIFILENAME


greatEFIFILENAME:
	call	DOVECT	# 53c2 e8 8c bc ff ff 

	DD 0x53A6
	DB 0x0,0x0,0x0,0x0
;/
;/: OPEN-FILE ( c-addr u fam -- fileid ior )
;/ DROP >EFIFILENAME _OPEN-FILE 0 ;

OPENsubFILE:
	call	drop	# 53cf e8 a8 ad ff ff 
	call	greatEFIFILENAME	# 53d4 e8 e9 ff ff ff 
	call	_OPENsubFILE	# 53d9 e8 8f fe ff ff 
/*	sub	$0x04,%esi	# 53de 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53e1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 53e4 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 53e9 c3 
;/
;/: READ-FILE ( c-addr u1 fileid -- u2 ior ) \ 94 FILE
;/  _READ-FILE  0 ;


READsubFILE:
	call	_READsubFILE	# 53ea e8 98 fe ff ff 
/*	sub	$0x04,%esi	# 53ef 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 53f2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 53f5 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 53fa c3 
;/
;/0 VALUE c-addr


csubaddr:
	call	DOVALUE	# 53fb e8 5b bc ff ff 

	DB 0x0,0x0,0x0,0x0
;/0 VALUE u1

u1:
	call	DOVALUE	# 5404 e8 52 bc ff ff 

	DB 0x0,0x0,0x0,0x0
;/0 VALUE fileid

fileid:
	call	DOVALUE	# 540d e8 49 bc ff ff 

	DB 0x0,0x0,0x0,0x0
;/
;/DEFER READ-CHAR

READsubCHAR:
	call	DOVECT	# 5416 e8 38 bc ff ff 

	DD 0x3ED0
	DB 0x0
	DB 0x0,0x0,0x0
;/
;/: READ-LINE ( c-addr u1 fileid -- u2 flg ior ) \ 94 FILE
;/\ CR ." READ-LINE=<" 3DUP H. H. H. ." >"
;/ TO fileid

READsubLINE:
/*	sub	$0x04,%esi	# 5423 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5426 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5412,%eax	# 5429 	*/.byte 0xB8,0x12,0x54,0x0,0x0
	call	save	# 542e e8 ad ad ff ff 
;/ TO u1
/*	sub	$0x04,%esi	# 5433 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5436 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5409,%eax	# 5439 	*/.byte 0xB8,0x9,0x54,0x0,0x0
	call	save	# 543e e8 9d ad ff ff 
;/ DUP
	call	dup	# 5443 e8 20 ad ff ff 
;/ TO c-addr
/*	sub	$0x04,%esi	# 5448 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 544b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5400,%eax	# 544e 	*/.byte 0xB8,0x0,0x54,0x0,0x0
	call	save	# 5453 e8 88 ad ff ff 
;/  BEGIN DUP c-addr - u1 U< 
	call	dup	# 5458 e8 b ad ff ff 
	call	csubaddr	# 545d e8 99 ff ff ff 
	call	sub	# 5462 e8 69 ac ff ff 
	call	u1	# 5467 e8 98 ff ff ff 
	call	Uless	# 546c e8 7e bc ff ff 
;/  WHILE fileid READ-CHAR
	test	%eax,%eax	# 5471 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5473 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5476 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0x138 	# 547a 	*/.byte 0xF,0x84,0xDB,0x0,0x0,0x0
	call	fileid	# 5480 e8 88 ff ff ff 
	call	READsubCHAR	# 5485 e8 8c ff ff ff 
;/   DUP  -1  = IF DROP c-addr - DUP 0<>  0  BREAK
	call	dup	# 548a e8 d9 ac ff ff 
/*	sub	$0x04,%esi	# 548f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5492 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5495 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	equ	# 549a e8 7 bc ff ff 
	test	%eax,%eax	# 549f 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 54a1 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 54a4 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0xaf 	# 54a8 	*/.byte 0xF,0x84,0x24,0x0,0x0,0x0
	call	drop	# 54ae e8 c9 ac ff ff 
	call	csubaddr	# 54b3 e8 43 ff ff ff 
	call	sub	# 54b8 e8 13 ac ff ff 
	call	dup	# 54bd e8 a6 ac ff ff 
/*		neg	%eax	# 54c2 	*/.byte 0xF7,0xD8
/*	sbb	%eax,%eax	# 54c4 	*/.byte 0x19,0xC0
/*	sub	$0x04,%esi	# 54c6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 54c9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 54cc 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 54d1 c3 
;/   DUP  0xA = IF DROP c-addr -  -1  0  BREAK
	call	dup	# 54d2 e8 91 ac ff ff 
/*	sub	$0x04,%esi	# 54d7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 54da 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 54dd 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	equ	# 54e2 e8 bf bb ff ff 
	test	%eax,%eax	# 54e7 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 54e9 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 54ec 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0xf9 	# 54f0 	*/.byte 0xF,0x84,0x26,0x0,0x0,0x0
	call	drop	# 54f6 e8 81 ac ff ff 
	call	csubaddr	# 54fb e8 fb fe ff ff 
	call	sub	# 5500 e8 cb ab ff ff 
/*	sub	$0x04,%esi	# 5505 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5508 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 550b 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 5510 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5513 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5516 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 551b c3 
;/\   DUP  0xD = IF DROP c-addr -  -1  0  BREAK
;/    DUP  0xD = IF DROP ELSE  OVER C! 1+ THEN
	call	dup	# 551c e8 47 ac ff ff 
/*	sub	$0x04,%esi	# 5521 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5524 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 5527 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	equ	# 552c e8 75 bb ff ff 
	test	%eax,%eax	# 5531 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5533 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5536 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	READsubLINE+0x127 	# 553a 	*/.byte 0xF,0x84,0xA,0x0,0x0,0x0
	call	drop	# 5540 e8 37 ac ff ff 
/*	jmp	READsubLINE+0x133 	# 5545 	*/.byte 0xE9,0xC,0x0,0x0,0x0
	call	over	# 554a e8 51 ac ff ff 
	call	csave	# 554f e8 a4 ac ff ff 
/*	inc	%eax	# 5554 	*/.byte 0xFF,0xC0
;/  REPEAT
/*	jmp	READsubLINE+0x35 	# 5556 	*/.byte 0xE9,0xFD,0xFE,0xFF,0xFF
;/  c-addr -  -1 0
	call	csubaddr	# 555b e8 9b fe ff ff 
	call	sub	# 5560 e8 6b ab ff ff 
/*	sub	$0x04,%esi	# 5565 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5568 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 556b 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 5570 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5573 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5576 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/;
	ret		# 557b c3 
;/
;/DEFER MALLOC


MALLOC:
	call	DOVECT	# 557c e8 d2 ba ff ff 

	DD 0x3ED0
	DB 0x0,0x0,0x0
	DB 0x0
;/DEFER FREEDROP

FREEDROP:
	call	DOVECT	# 5589 e8 c5 ba ff ff 

	DD 0x3ED0
	DB 0x0,0x0,0x0,0x0
;/
;/: ALLOCATE MALLOC DUP 0< ;

ALLOCATE:
	call	MALLOC	# 5596 e8 e1 ff ff ff 
	call	dup	# 559b e8 c8 ab ff ff 
/*	sar	$0x1F,%eax	# 55a0 	*/.byte 0xC1,0xF8,0x1F
	ret		# 55a3 c3 
;/: FREE FREEDROP 0 ;


FREE:
	call	FREEDROP	# 55a4 e8 e0 ff ff ff 
/*	sub	$0x04,%esi	# 55a9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55ac 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 55af 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 55b4 c3 
;/
;/: FREFILL ( h -- flag )
;/  TIB TC/L ROT


FREFILL:
	call	TIB	# 55b5 e8 f6 d6 ff ff 
/*	sub	$0x04,%esi	# 55ba 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55bd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFF,%eax	# 55c0 	*/.byte 0xB8,0xFF,0x0,0x0,0x0
	call	rot	# 55c5 e8 ea ab ff ff 
;/ READ-LINE
	call	READsubLINE	# 55ca e8 54 fe ff ff 
;/ THROW
	call	THROW	# 55cf e8 22 c2 ff ff 
;/  SWAP
	call	swap	# 55d4 e8 b7 ab ff ff 
;/  #TIB !  0 >IN ! CURSTR 1+!
/*	sub	$0x04,%esi	# 55d9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55dc 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 55df 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 55e4 e8 f7 ab ff ff 
/*	sub	$0x04,%esi	# 55e9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55ec 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 55ef 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 55f4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 55f7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 55fa 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 55ff e8 dc ab ff ff 
/*	sub	$0x04,%esi	# 5604 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5607 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 560a 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	_1addsave	# 560f e8 46 b9 ff ff 
;/  0 SOURCE + C!
/*	sub	$0x04,%esi	# 5614 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5617 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 561a 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	SOURCE	# 561f e8 95 d6 ff ff 
	call	add	# 5624 e8 93 aa ff ff 
	call	csave	# 5629 e8 ca ab ff ff 
;/ DUP IF <PRE> THEN
	call	dup	# 562e e8 35 ab ff ff 
	test	%eax,%eax	# 5633 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5635 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5638 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FREFILL+0x92 	# 563c 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	lessPREgreat	# 5642 e8 52 de ff ff 
;/;
	ret		# 5647 c3 
;/
;/: REFILL ( -- flag ) \ 94 FILE EXT
;/  SOURCE-ID  0 > IF ( included text )


REFILL:
	call	SOURCEsubID	# 5648 e8 5a d6 ff ff 
/*	sub	$0x04,%esi	# 564d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5650 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 5653 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	great	# 5658 e8 72 ba ff ff 
	test	%eax,%eax	# 565d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 565f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5662 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	REFILL+0x2f 	# 5666 	*/.byte 0xF,0x84,0xB,0x0,0x0,0x0
;/  SOURCE-ID
	call	SOURCEsubID	# 566c e8 36 d6 ff ff 
;/ FREFILL
	call	FREFILL	# 5671 e8 3f ff ff ff 
;/  EXIT  THEN
	ret		# 5676 c3 
;/  QUERY TRUE
	call	QUERY	# 5677 e8 92 dd ff ff 
/*	sub	$0x04,%esi	# 567c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 567f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5682 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
;/;
	ret		# 5687 c3 
;/
;/: FQUIT
;/ BEGIN  REFILL


FQUIT:
	call	REFILL	# 5688 e8 bb ff ff ff 
;/
;/ WHILE  INTERPRET
	test	%eax,%eax	# 568d 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 568f 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5692 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FQUIT+0x1b 	# 5696 	*/.byte 0xF,0x84,0x7,0x0,0x0,0x0
	call	INTERPRET	# 569c e8 21 db ff ff 
;/ REPEAT ;
	jmp	FQUIT	# 56a1 eb e5 
	ret		# 56a3 c3 
