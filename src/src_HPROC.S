;/
;/\ VARIABLE SP0
;/oCURALLOC SYSVARSOFFSET + CONSTANT &DP
;/: DP &DP @ ;

DP:
/*	sub	$0x04,%esi	# 12a8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 12ab 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20008,%eax	# 12ae 	*/.byte 0xB8,0x8,0x0,0x2,0x0
	call	load	# 12b3 e8 c ef ff ff 
	ret		# 12b8 c3 
;/oPSORIGIN SYSVARSOFFSET + CONSTANT SP0 \ PSORIGIN
;/oCOMPILING SYSVARSOFFSET + CONSTANT CCCP \ PSORIGIN
;/
;/4 CONSTANT CELL
;/: CELLS 2 lshift ;


CELLS:
/*	sub	$0x04,%esi	# 12b9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 12bc 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2,%eax	# 12bf 	*/.byte 0xB8,0x2,0x0,0x0,0x0
	call	lshift	# 12c4 e8 73 ee ff ff 
	ret		# 12c9 c3 
;/
;/: DEPTH ( -- n ) \ 94
;/  SP@ SP0 @ - NEGATE 2 ARSHIFT ;


DEPTH:
	call	SPload	# 12ca e8 4 ff ff ff 
/*	sub	$0x04,%esi	# 12cf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 12d2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 12d5 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 12da e8 e5 ee ff ff 
	call	sub	# 12df e8 ec ed ff ff 
/*		neg	%eax	# 12e4 	*/.byte 0xF7,0xD8
/*	sub	$0x04,%esi	# 12e6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 12e9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2,%eax	# 12ec 	*/.byte 0xB8,0x2,0x0,0x0,0x0
	call	ARSHIFT	# 12f1 e8 3d fd ff ff 
	ret		# 12f6 c3 
;/
;/\ SP0 @  SP@ -  2 ARSHIFT 3 - ;
;/
;/: MOD /MOD DROP ;


MOD:
	call	rslMOD	# 12f7 e8 4b fe ff ff 
	call	drop	# 12fc e8 7b ee ff ff 
	ret		# 1301 c3 
;/: / /MOD NIP ;


rsl:
	call	rslMOD	# 1302 e8 40 fe ff ff 
	call	NIP	# 1307 e8 bf fd ff ff 
	ret		# 130c c3 
;/
;/DEFER TYPE


TYPE:
	call	DOVECT	# 130d e8 41 fd ff ff 

	DD 0x0
	DB 0x0,0x0
	DB 0x0,0x0
;/DEFER EMIT

EMIT:
	call	DOVECT	# 131a e8 34 fd ff ff 

	DD 0x0
	DB 0x0,0x0,0x0,0x0
;/DEFER KEY

KEY:
	call	DOVECT	# 1327 e8 27 fd ff ff 

	DD 0x0
	DB 0x0,0x0,0x0,0x0
;/
;/' TYPE T>BODY xconst &type

/*	add	%al,(%rax)	# 1334 	*/.byte 0x0,0x0
/*	and	$0x74,%al	# 1336 	*/.byte 0x26,0x74
	jNs	UZTYPE+0xd 	# 1338 79 70 
	.byte	0x65	# 133a 65 
/*	add	$0xA8C,%eax	# 133b 	*/.byte 0x5,0x8C,0xA,0x0,0x0

	DD 0x8904EE83,0x12B82E04
	DB 0x13,0x0,0x0,0xC3
;/' EMIT T>BODY xconst &emit

/*	add	%al,(%rax)	# 134c 	*/.byte 0x0,0x0
/*	and	$0x65,%al	# 134e 	*/.byte 0x26,0x65
	insl	(%dx),%es:(%rdi)		# 1350 6d 
	imul	$0x133C05,0x3C(%rbp,%rax,1),%esi	# 1351 69 74 5 3c 13 0 
/*	add	%al,0x48904EE(%rbx)	# 1357 	*/.byte 0x0,0x83,0xEE,0x4,0x89,0x4

	DB 0x2E,0xB8,0x1F
	DB 0x13,0x0,0x0,0xC3
;/' KEY  T>BODY xconst &key

/*	add	%al,(%rax)	# 1364 	*/.byte 0x0,0x0
/*	add	%ah,(%rsi)	# 1366 	*/.byte 0x0,0x26
	imul	$0x79,0x79(%rbp),%esp	# 1368 6b 65 79 
/*	add	$0x54,%al	# 136b 	*/.byte 0x4,0x54
/*	adc	(%rax),%eax	# 136d 	*/.byte 0x13,0x0
/*	add	%al,0x48904EE(%rbx)	# 136f 	*/.byte 0x0,0x83,0xEE,0x4,0x89,0x4

	DB 0x2E,0xB8,0x2C
	DB 0x13,0x0,0x0,0xC3
;/
;/
;/
;/: 2DROP NIP DROP ;

_2DROP:
	call	NIP	# 137c e8 4a fd ff ff 
	call	drop	# 1381 e8 f6 ed ff ff 
	ret		# 1386 c3 
;/: 2DUP OVER OVER ;


_2DUP:
	call	over	# 1387 e8 14 ee ff ff 
	call	over	# 138c e8 f ee ff ff 
	ret		# 1391 c3 
;/: TUCK SWAP OVER ;


TUCK:
	call	swap	# 1392 e8 f9 ed ff ff 
	call	over	# 1397 e8 4 ee ff ff 
	ret		# 139c c3 
;/
;/[IFNDEF] UZTYPE
;/DEFER UZTYPE ( uzadr -- )


UZTYPE:
	call	DOVECT	# 139d e8 b1 fc ff ff 

	DD 0x0
	DB 0x0,0x0
	DB 0x0,0x0
;/[THEN]
;/
;/CREATE EMIT_BUF 0 L,
	DB 0x0,0x0,0x0,0x0
;/
;/: UZEMIT ( ucod -- ) EMIT_BUF C! EMIT_BUF UZTYPE ;

UZEMIT:
/*	sub	$0x04,%esi	# 13ae 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 13b1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x13AA,%eax	# 13b4 	*/.byte 0xB8,0xAA,0x13,0x0,0x0
	call	csave	# 13b9 e8 3a ee ff ff 
/*	sub	$0x04,%esi	# 13be 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 13c1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x13AA,%eax	# 13c4 	*/.byte 0xB8,0xAA,0x13,0x0,0x0
	call	UZTYPE	# 13c9 e8 cf ff ff ff 
	ret		# 13ce c3 
;/
;/: TYPE_M ( c-addr1 u --- )
;/\ Output the string starting at c-addr and length u to the terminal.
;/\ CC_LINES
;/  0 ?DO COUNT EMIT LOOP DROP


TYPE_M:
/*	sub	$0x04,%esi	# 13cf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 13d2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 13d5 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 13da e8 33 fe ff ff 
/*	sbb	%eax,(%rax)	# 13df 	*/.byte 0x19,0x0
	call	COUNT	# 13e1 e8 a7 fc ff ff 
	call	EMIT	# 13e6 e8 2f ff ff ff 
/*	inc	(%rsp)	# 13eb 	*/.byte 0xFF,0x4,0x24
/*	jNo	TYPE_M+0x12 	# 13ee 	*/.byte 0xF,0x81,0xED,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 13f4 	*/.byte 0x8D,0x64,0x24,0x10
	call	drop	# 13f8 e8 7f ed ff ff 
;/;
	ret		# 13fd c3 
;/
;/: TAB	9  EMIT ;


TAB:
/*	sub	$0x04,%esi	# 13fe 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1401 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x9,%eax	# 1404 	*/.byte 0xB8,0x9,0x0,0x0,0x0
	call	EMIT	# 1409 e8 c ff ff ff 
	ret		# 140e c3 
;/
;/T: ALLOT DP +! ;


ALLOT:
	call	DP	# 140f e8 94 fe ff ff 
	call	addsave	# 1414 e8 63 fb ff ff 
	ret		# 1419 c3 
;/
;/T: HALIGNED  1+  1 ANDC ;


HALIGNED:
/*	inc	%eax	# 141a 	*/.byte 0xFF,0xC0
/*	sub	$0x04,%esi	# 141c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 141f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 1422 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	ANDC	# 1427 e8 6e fb ff ff 
	ret		# 142c c3 
;/T: IALIGNED  3 + 3 ANDC ;


IALIGNED:
/*	sub	$0x04,%esi	# 142d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1430 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 1433 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	add	# 1438 e8 7f ec ff ff 
/*	sub	$0x04,%esi	# 143d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1440 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3,%eax	# 1443 	*/.byte 0xB8,0x3,0x0,0x0,0x0
	call	ANDC	# 1448 e8 4d fb ff ff 
	ret		# 144d c3 
;/T: QALIGNED  7 + 7 ANDC ;


QALIGNED:
/*	sub	$0x04,%esi	# 144e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1451 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 1454 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	add	# 1459 e8 5e ec ff ff 
/*	sub	$0x04,%esi	# 145e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1461 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 1464 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	ANDC	# 1469 e8 2c fb ff ff 
	ret		# 146e c3 
;/
;/CREATE ALIGN-BYTES 8 ,

	DD 0x8
	DB 0x0,0x0,0x0,0x0
;/
;/T: ALIGNED ( addr -- a-addr ) \ 94
;/\ a-addr - первый выровненный адрес, больший или равный addr.
;/  ALIGN-BYTES @ DUP 0= IF 1+ DUP ALIGN-BYTES ! THEN

ALIGNED:
/*	sub	$0x04,%esi	# 1477 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 147a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x146F,%eax	# 147d 	*/.byte 0xB8,0x6F,0x14,0x0,0x0
	call	load	# 1482 e8 3d ed ff ff 
	call	dup	# 1487 e8 dc ec ff ff 
/*	sub	$0x01,%eax	# 148c 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 148f 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 1491 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1493 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1496 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ALIGNED+0x40 	# 149a 	*/.byte 0xF,0x84,0x17,0x0,0x0,0x0
/*	inc	%eax	# 14a0 	*/.byte 0xFF,0xC0
	call	dup	# 14a2 e8 c1 ec ff ff 
/*	sub	$0x04,%esi	# 14a7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 14aa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x146F,%eax	# 14ad 	*/.byte 0xB8,0x6F,0x14,0x0,0x0
	call	save	# 14b2 e8 29 ed ff ff 
;/  2DUP
	call	_2DUP	# 14b7 e8 cb fe ff ff 
;/  MOD DUP IF - + ELSE 2DROP THEN ;
	call	MOD	# 14bc e8 36 fe ff ff 
	call	dup	# 14c1 e8 a2 ec ff ff 
	test	%eax,%eax	# 14c6 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 14c8 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 14cb 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	ALIGNED+0x6d 	# 14cf 	*/.byte 0xF,0x84,0xF,0x0,0x0,0x0
	call	sub	# 14d5 e8 f6 eb ff ff 
	call	add	# 14da e8 dd eb ff ff 
/*	jmp	ALIGNED+0x72 	# 14df 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	_2DROP	# 14e4 e8 93 fe ff ff 
	ret		# 14e9 c3 
;/
;/: DABS     ( d -- ud )         DUP 0< IF DNEGATE THEN  ;


DABS:
	call	dup	# 14ea e8 79 ec ff ff 
/*	sar	$0x1F,%eax	# 14ef 	*/.byte 0xC1,0xF8,0x1F
	test	%eax,%eax	# 14f2 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 14f4 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 14f7 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DABS+0x1c 	# 14fb 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	DNEGATE	# 1501 e8 ea fa ff ff 
	ret		# 1506 c3 
;/
;/: SPACE $20 EMIT ;


SPACE:
/*	sub	$0x04,%esi	# 1507 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 150a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 150d 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	EMIT	# 1512 e8 3 fe ff ff 
	ret		# 1517 c3 
;/
;/: 0MAX 0 MAX ;


_0MAX:
/*	sub	$0x04,%esi	# 1518 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 151b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 151e 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	MAX	# 1523 e8 b2 fa ff ff 
	ret		# 1528 c3 
;/
;/: COMPARE ( addr1 u1 addr2 u2 --- diff )
;/\ Compare two strings. diff is negative if addr1 u1 is smaller, 0 if it
;/\ is equal and positive if it is greater than addr2 u2.
;/
;/  ROT 2DUP - >R        


COMPARE:
	call	rot	# 1529 e8 86 ec ff ff 
	call	_2DUP	# 152e e8 54 fe ff ff 
	call	sub	# 1533 e8 98 eb ff ff 
	Push	%rax	# 1538 50 
	call	drop	# 1539 e8 3e ec ff ff 
;/  MIN DUP IF
	call	MIN	# 153e e8 81 fa ff ff 
	call	dup	# 1543 e8 20 ec ff ff 
	test	%eax,%eax	# 1548 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 154a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 154d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	COMPARE+0xb6 	# 1551 	*/.byte 0xF,0x84,0x88,0x0,0x0,0x0
;/   >R
	Push	%rax	# 1557 50 
	call	drop	# 1558 e8 1f ec ff ff 
;/   BEGIN
;/    OVER C@ OVER C@ - IF
	call	over	# 155d e8 3e ec ff ff 
	call	cload	# 1562 e8 69 ec ff ff 
	call	over	# 1567 e8 34 ec ff ff 
	call	cload	# 156c e8 5f ec ff ff 
	call	sub	# 1571 e8 5a eb ff ff 
	test	%eax,%eax	# 1576 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1578 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 157b 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	COMPARE+0x7b 	# 157f 	*/.byte 0xF,0x84,0x1F,0x0,0x0,0x0
;/     SWAP C@ SWAP C@ -
	call	swap	# 1585 e8 6 ec ff ff 
	call	cload	# 158a e8 41 ec ff ff 
	call	swap	# 158f e8 fc eb ff ff 
	call	cload	# 1594 e8 37 ec ff ff 
	call	sub	# 1599 e8 32 eb ff ff 
;/		 2RDROP	EXIT
/*	lea	0x10(%rsp),%rsp	# 159e 	*/.byte 0x48,0x8D,0x64,0x24,0x10
	ret		# 15a3 c3 
;/    THEN 
;/    1+ SWAP 1+ SWAP
/*	inc	%eax	# 15a4 	*/.byte 0xFF,0xC0
	call	swap	# 15a6 e8 e5 eb ff ff 
/*	inc	%eax	# 15ab 	*/.byte 0xFF,0xC0
	call	swap	# 15ad e8 de eb ff ff 
;/    R> 1- DUP >R 0=
	call	dup	# 15b2 e8 b1 eb ff ff 
	pop	%rax	# 15b7 58 
/*	dec	%eax	# 15b8 	*/.byte 0xFF,0xC8
	call	dup	# 15ba e8 a9 eb ff ff 
	Push	%rax	# 15bf 50 
	call	drop	# 15c0 e8 b7 eb ff ff 
/*	sub	$0x01,%eax	# 15c5 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 15c8 	*/.byte 0x19,0xC0
;/   UNTIL R>
	test	%eax,%eax	# 15ca 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 15cc 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 15cf 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	COMPARE+0x34 	# 15d3 	*/.byte 0xF,0x84,0x84,0xFF,0xFF,0xFF
	call	dup	# 15d9 e8 8a eb ff ff 
	pop	%rax	# 15de 58 
;/  THEN DROP
	call	drop	# 15df e8 98 eb ff ff 
;/  2DROP R> NEGATE
	call	_2DROP	# 15e4 e8 93 fd ff ff 
	call	dup	# 15e9 e8 7a eb ff ff 
	pop	%rax	# 15ee 58 
/*		neg	%eax	# 15ef 	*/.byte 0xF7,0xD8
;/;
	ret		# 15f1 c3 
;/
;/: CMOVE>	\ addr1 addr2 len --
;/  dup if


CMOVEgreat:
	call	dup	# 15f2 e8 71 eb ff ff 
	test	%eax,%eax	# 15f7 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 15f9 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 15fc 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	CMOVEgreat+0x7b 	# 1600 	*/.byte 0xF,0x84,0x67,0x0,0x0,0x0
;/    tuck over + 1-			\ -- addr1 len addr2 addr2+len-1
	call	TUCK	# 1606 e8 87 fd ff ff 
	call	over	# 160b e8 90 eb ff ff 
	call	add	# 1610 e8 a7 ea ff ff 
/*	dec	%eax	# 1615 	*/.byte 0xFF,0xC8
;/    2swap + -rot			\ -- addr1+len addr2 addr2+len-1
	call	_2SWAP	# 1617 e8 ee f9 ff ff 
	call	add	# 161c e8 9b ea ff ff 
	call	subROT	# 1621 e8 5 fa ff ff 
;/    do  1- dup c@ i  c!  -1 +loop
	call	cbigDOcend	# 1626 e8 25 fc ff ff 
/*	dec	%eax	# 162b 	*/.byte 0xFF,0xC8
	call	dup	# 162d e8 36 eb ff ff 
	call	cload	# 1632 e8 99 eb ff ff 
	call	dup	# 1637 e8 2c eb ff ff 
/*	mov	(%rsp),%eax	# 163c 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 163f 	*/.byte 0x3,0x44,0x24,0x8
	call	csave	# 1643 e8 b0 eb ff ff 
/*	sub	$0x04,%esi	# 1648 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 164b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 164e 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	add	%eax,(%rsp)	# 1653 	*/.byte 0x1,0x4,0x24
/*	mov	(%rsi,%rbp,1),%eax	# 1656 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1659 	*/.byte 0x67,0x8D,0x76,0x4
/*	jNo	CMOVEgreat+0x39 	# 165d 	*/.byte 0xF,0x81,0xC8,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1663 	*/.byte 0x8D,0x64,0x24,0x10
;/    drop  exit
	call	drop	# 1667 e8 10 eb ff ff 
	ret		# 166c c3 
;/  THEN
;/  2drop drop
	call	_2DROP	# 166d e8 a fd ff ff 
	call	drop	# 1672 e8 5 eb ff ff 
;/;
	ret		# 1677 c3 
;/
;/: MOVE ( addr1 addr2 u -- ) \ 94
;/  >R 2DUP SWAP R@ + U<


MOVE:
	Push	%rax	# 1678 50 
	call	drop	# 1679 e8 fe ea ff ff 
	call	_2DUP	# 167e e8 4 fd ff ff 
	call	swap	# 1683 e8 8 eb ff ff 
	call	dup	# 1688 e8 db ea ff ff 
/*	mov	(%rsp),%eax	# 168d 	*/.byte 0x8B,0x4,0x24
	call	add	# 1690 e8 27 ea ff ff 
	call	Uless	# 1695 e8 55 fa ff ff 
;/  IF 2DUP U<
	test	%eax,%eax	# 169a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 169c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 169f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	MOVE+0x6a 	# 16a3 	*/.byte 0xF,0x84,0x39,0x0,0x0,0x0
	call	_2DUP	# 16a9 e8 d9 fc ff ff 
	call	Uless	# 16ae e8 3c fa ff ff 
;/     IF R> CMOVE> ELSE R> CMOVE THEN
	test	%eax,%eax	# 16b3 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 16b5 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 16b8 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	MOVE+0x5a 	# 16bc 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
	call	dup	# 16c2 e8 a1 ea ff ff 
	pop	%rax	# 16c7 58 
	call	CMOVEgreat	# 16c8 e8 25 ff ff ff 
/*	jmp	MOVE+0x65 	# 16cd 	*/.byte 0xE9,0xB,0x0,0x0,0x0
	call	dup	# 16d2 e8 91 ea ff ff 
	pop	%rax	# 16d7 58 
	call	CMOVE	# 16d8 e8 f fb ff ff 
;/  ELSE R> CMOVE THEN ;
/*	jmp	MOVE+0x75 	# 16dd 	*/.byte 0xE9,0xB,0x0,0x0,0x0
	call	dup	# 16e2 e8 81 ea ff ff 
	pop	%rax	# 16e7 58 
	call	CMOVE	# 16e8 e8 ff fa ff ff 
	ret		# 16ed c3 
;/
;/T: ERASE 0 FILL ;


ERASE:
/*	sub	$0x04,%esi	# 16ee 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 16f1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 16f4 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	FILL	# 16f9 e8 97 fa ff ff 
	ret		# 16fe c3 
;/
;/\- MAX$@ $FF CONSTANT MAX$@
;/
;/: "CLIP"        ( a1 n1 -- a1 n1' )   \ clip a string to between 0 and MAXCOUNTED
;/                0 MAX MAX$@ AND ( UMIN ) ;


dticCLIPdtic:
/*	sub	$0x04,%esi	# 16ff 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1702 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1705 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	MAX	# 170a e8 cb f8 ff ff 
/*	sub	$0x04,%esi	# 170f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1712 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFF,%eax	# 1715 	*/.byte 0xB8,0xFF,0x0,0x0,0x0
	call	and	# 171a e8 c5 e9 ff ff 
	ret		# 171f c3 
;/
;/
;/T: $!         ( addr len dest -- )
;/\        SWAP "CLIP" SWAP
;/	2DUP C! CHAR+ SWAP CMOVE ;


dolsave:
	call	_2DUP	# 1720 e8 62 fc ff ff 
	call	csave	# 1725 e8 ce ea ff ff 
/*	inc	%eax	# 172a 	*/.byte 0xFF,0xC0
	call	swap	# 172c e8 5f ea ff ff 
	call	CMOVE	# 1731 e8 b6 fa ff ff 
	ret		# 1736 c3 
;/
;/
;/: $+!       ( addr len dest -- ) \ append string addr,len to counted
;/                                     \ string dest
;/                >R "CLIP" MAX$@  R@ C@ -  MIN R>


doladdsave:
	Push	%rax	# 1737 50 
	call	drop	# 1738 e8 3f ea ff ff 
	call	dticCLIPdtic	# 173d e8 bd ff ff ff 
/*	sub	$0x04,%esi	# 1742 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1745 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFF,%eax	# 1748 	*/.byte 0xB8,0xFF,0x0,0x0,0x0
	call	dup	# 174d e8 16 ea ff ff 
/*	mov	(%rsp),%eax	# 1752 	*/.byte 0x8B,0x4,0x24
	call	cload	# 1755 e8 76 ea ff ff 
	call	sub	# 175a e8 71 e9 ff ff 
	call	MIN	# 175f e8 60 f8 ff ff 
	call	dup	# 1764 e8 ff e9 ff ff 
	pop	%rax	# 1769 58 
;/                                        \ clip total to MAXCOUNTED string
;/	2DUP 2>R
	call	_2DUP	# 176a e8 18 fc ff ff 
	call	_2greatR	# 176f e8 11 fa ff ff 
;/	COUNT  + SWAP CMOVE
	call	COUNT	# 1774 e8 14 f9 ff ff 
	call	add	# 1779 e8 3e e9 ff ff 
	call	swap	# 177e e8 d ea ff ff 
	call	CMOVE	# 1783 e8 64 fa ff ff 
;/	2R> C+! ;
	call	_2Rgreat	# 1788 e8 c6 f9 ff ff 
	call	Caddsave	# 178d e8 db f7 ff ff 
	ret		# 1792 c3 
;/
;/: $C+!       ( c1 a1 -- )    \ append char c1 to the counted string at a1
;/	DUP 1+! COUNT + 1- C! ;


dolCaddsave:
	call	dup	# 1793 e8 d0 e9 ff ff 
	call	_1addsave	# 1798 e8 bd f7 ff ff 
	call	COUNT	# 179d e8 eb f8 ff ff 
	call	add	# 17a2 e8 15 e9 ff ff 
/*	dec	%eax	# 17a7 	*/.byte 0xFF,0xC8
	call	csave	# 17a9 e8 4a ea ff ff 
	ret		# 17ae c3 
;/
;/: C+PLACE $C+! ;


CaddPLACE:
	call	dolCaddsave	# 17af e8 df ff ff ff 
	ret		# 17b4 c3 
;/
;/T: >BODY 5 + ;


greatBODY:
/*	sub	$0x04,%esi	# 17b5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 17b8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5,%eax	# 17bb 	*/.byte 0xB8,0x5,0x0,0x0,0x0
	call	add	# 17c0 e8 f7 e8 ff ff 
	ret		# 17c5 c3 
;/
;/: CATCH ( i*x xt -- j*x 0 | i*x n ) \ 94 EXCEPTION
;/  SP@ >R   HANDLER_PUSH


CATCH:
	call	SPload	# 17c6 e8 8 fa ff ff 
	Push	%rax	# 17cb 50 
	call	drop	# 17cc e8 ab e9 ff ff 
	call	HANDLER_PUSH	# 17d1 e8 9a fa ff ff 
;/  RP>HANDLER
	call	RPgreatHANDLER	# 17d6 e8 a7 fa ff ff 
;/  EXECUTE
	call	execute	# 17db e8 7c ec ff ff 
;/  HANDLER_POP
	call	HANDLER_POP	# 17e0 e8 94 fa ff ff 
;/  RDROP
/*	lea	0x08(%rsp),%rsp	# 17e5 	*/.byte 0x48,0x8D,0x64,0x24,0x8
;/  0
/*	sub	$0x04,%esi	# 17ea 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 17ed 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 17f0 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/;
	ret		# 17f5 c3 
;/
;/: THROW
;/  ?DUP


THROW:
	call	queDUP	# 17f6 e8 b0 f7 ff ff 
;/  IF
	test	%eax,%eax	# 17fb 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 17fd 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1800 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	THROW+0x3f 	# 1804 	*/.byte 0xF,0x84,0x2B,0x0,0x0,0x0
;/	HANDLER>RP
	call	HANDLERgreatRP	# 180a e8 7d fa ff ff 
;/        HANDLER_POP
	call	HANDLER_POP	# 180f e8 65 fa ff ff 
;/        R> SWAP >R
	call	dup	# 1814 e8 4f e9 ff ff 
	pop	%rax	# 1819 58 
	call	swap	# 181a e8 71 e9 ff ff 
	Push	%rax	# 181f 50 
	call	drop	# 1820 e8 57 e9 ff ff 
;/        SP! DROP R>
	call	SPsave	# 1825 e8 b5 f9 ff ff 
	call	drop	# 182a e8 4d e9 ff ff 
	call	dup	# 182f e8 34 e9 ff ff 
	pop	%rax	# 1834 58 
;/  THEN
;/;
	ret		# 1835 c3 
;/
;/T: ABORT -1 THROW ;


ABORT:
/*	sub	$0x04,%esi	# 1836 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1839 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 183c 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	THROW	# 1841 e8 b0 ff ff ff 
	ret		# 1846 c3 
;/
;/: ?THROW        \ k*x flag throw-code -- k*x|i*x n
;/\ *G Perform a *\fo{THROW} of value *\i{throw-code} if flag is non-zero.
;/  SWAP IF THROW THEN DROP


queTHROW:
	call	swap	# 1847 e8 44 e9 ff ff 
	test	%eax,%eax	# 184c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 184e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1851 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	queTHROW+0x19 	# 1855 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	THROW	# 185b e8 96 ff ff ff 
	call	drop	# 1860 e8 17 e9 ff ff 
;/;
	ret		# 1865 c3 
;/
;/DEFER HH.


HHdot:
	call	DOVECT	# 1866 e8 e8 f7 ff ff 

	DD 0x0
	DB 0x0
	DB 0x0,0x0,0x0
;/ ' HH. T>BODY xconst &hh.

/*	add	%al,(%rax)	# 1873 	*/.byte 0x0,0x0
/*	add	%al,(%rax)	# 1875 	*/.byte 0x0,0x0
/*	and	$0x68,%al	# 1877 	*/.byte 0x26,0x68
	push	$0x136C042E	# 1879 68 2e 4 6c 13 
/*	add	%al,(%rax)	# 187e 	*/.byte 0x0,0x0

	DD 0x8904EE83,0x6BB82E04
	DB 0x18,0x0,0x0,0xC3
;/
;/: CR_C	$D EMIT $A EMIT ;

CR_C:
/*	sub	$0x04,%esi	# 188c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 188f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD,%eax	# 1892 	*/.byte 0xB8,0xD,0x0,0x0,0x0
	call	EMIT	# 1897 e8 7e fa ff ff 
/*	sub	$0x04,%esi	# 189c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 189f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 18a2 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	EMIT	# 18a7 e8 6e fa ff ff 
	ret		# 18ac c3 
;/
;/\ : CR1 $a EMIT ;
;/
;/' CR_C ->DEFER CR 


CR:
	call	DOVECT	# 18ad e8 a1 f7 ff ff 

	DD 0x188C
	DB 0x0,0x0
	DB 0x0,0x0
;/
;/: DROPL, $8b C, $04 C, $2e C, $04768d67 , ;

DROPLcom:
/*	sub	$0x04,%esi	# 18ba 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 18bd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8B,%eax	# 18c0 	*/.byte 0xB8,0x8B,0x0,0x0,0x0
	call	ccom	# 18c5 e8 aa e9 ff ff 
/*	sub	$0x04,%esi	# 18ca 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 18cd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 18d0 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 18d5 e8 9a e9 ff ff 
/*	sub	$0x04,%esi	# 18da 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 18dd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 18e0 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
	call	ccom	# 18e5 e8 8a e9 ff ff 
/*	sub	$0x04,%esi	# 18ea 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 18ed 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4768D67,%eax	# 18f0 	*/.byte 0xB8,0x67,0x8D,0x76,0x4
	call	com	# 18f5 e8 32 e9 ff ff 
	ret		# 18fa c3 
;/: DROPZ, $c085 W, $8b C, $04 C, $2e C, $04768d67 , ;


DROPZcom:
/*	sub	$0x04,%esi	# 18fb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 18fe 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xC085,%eax	# 1901 	*/.byte 0xB8,0x85,0xC0,0x0,0x0
	call	wcom	# 1906 e8 45 e9 ff ff 
/*	sub	$0x04,%esi	# 190b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 190e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x8B,%eax	# 1911 	*/.byte 0xB8,0x8B,0x0,0x0,0x0
	call	ccom	# 1916 e8 59 e9 ff ff 
/*	sub	$0x04,%esi	# 191b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 191e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 1921 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 1926 e8 49 e9 ff ff 
/*	sub	$0x04,%esi	# 192b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 192e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 1931 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
	call	ccom	# 1936 e8 39 e9 ff ff 
/*	sub	$0x04,%esi	# 193b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 193e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4768D67,%eax	# 1941 	*/.byte 0xB8,0x67,0x8D,0x76,0x4
	call	com	# 1946 e8 e1 e8 ff ff 
	ret		# 194b c3 
;/: XDUP,  $83 C, $ee C, $04 C, $89 C, $04 C, $2e C, ;


XDUPcom:
/*	sub	$0x04,%esi	# 194c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 194f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x83,%eax	# 1952 	*/.byte 0xB8,0x83,0x0,0x0,0x0
	call	ccom	# 1957 e8 18 e9 ff ff 
/*	sub	$0x04,%esi	# 195c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 195f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xEE,%eax	# 1962 	*/.byte 0xB8,0xEE,0x0,0x0,0x0
	call	ccom	# 1967 e8 8 e9 ff ff 
/*	sub	$0x04,%esi	# 196c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 196f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 1972 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 1977 e8 f8 e8 ff ff 
/*	sub	$0x04,%esi	# 197c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 197f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x89,%eax	# 1982 	*/.byte 0xB8,0x89,0x0,0x0,0x0
	call	ccom	# 1987 e8 e8 e8 ff ff 
/*	sub	$0x04,%esi	# 198c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 198f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 1992 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	ccom	# 1997 e8 d8 e8 ff ff 
/*	sub	$0x04,%esi	# 199c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 199f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 19a2 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
	call	ccom	# 19a7 e8 c8 e8 ff ff 
	ret		# 19ac c3 
;/
;/
