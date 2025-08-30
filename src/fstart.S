;/
;/: FSTART
;/    S" autoexec.4th" ['] INCLUDED CATCH    ?DUP

FSTART:
/*	jmp	FSTART+0x12 	# 5aa3 	*/.byte 0xE9,0xD,0x0,0x0,0x0

	DD 0x7475610C,0x6578656F
	DB 0x63,0x2E,0x34,0x74,0x68

/*	sub	$0x04,%esi	# 5ab5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5ab8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5AA8,%eax	# 5abb 	*/.byte 0xB8,0xA8,0x5A,0x0,0x0
	call	COUNT	# 5ac0 e8 c8 b5 ff ff 
/*	sub	$0x04,%esi	# 5ac5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5ac8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5A3C,%eax	# 5acb 	*/.byte 0xB8,0x3C,0x5A,0x0,0x0
	call	CATCH	# 5ad0 e8 f1 bc ff ff 
	call	queDUP	# 5ad5 e8 d1 b4 ff ff 
;/    IF ERROR_DO
	test	%eax,%eax	# 5ada 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5adc 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5adf 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	FSTART+0x4b 	# 5ae3 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	ERROR_DO	# 5ae9 e8 5c e2 ff ff 
;/    THEN
;/  MAIN_CYCLE
	call	MAIN_CYCLE	# 5aee e8 64 e2 ff ff 
;/;
	ret		# 5af3 c3 
;/
;/: WORDS0
;/  CONTEXT @ @


WORDS0:
/*	sub	$0x04,%esi	# 5af4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5af7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2BD7,%eax	# 5afa 	*/.byte 0xB8,0xD7,0x2B,0x0,0x0
	call	load	# 5aff e8 c0 a6 ff ff 
	call	load	# 5b04 e8 bb a6 ff ff 
;/ BEGIN DUP
	call	dup	# 5b09 e8 5a a6 ff ff 
;/ WHILE DUP ID. SPACE CDR
	test	%eax,%eax	# 5b0e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 5b10 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 5b13 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	WORDS0+0x3f 	# 5b17 	*/.byte 0xF,0x84,0x16,0x0,0x0,0x0
	call	dup	# 5b1d e8 46 a6 ff ff 
	call	IDdot	# 5b22 e8 2c f1 ff ff 
	call	SPACE	# 5b27 e8 db b9 ff ff 
	call	CDR	# 5b2c e8 65 b7 ff ff 
;/ REPEAT DROP ;
	jmp	WORDS0+0x15 	# 5b31 eb d6 
	call	drop	# 5b33 e8 44 a6 ff ff 
	ret		# 5b38 c3 
;/
;/VARIABLE loaded_image

	DB 0x0,0x0,0x0,0x0
;/VARIABLE IOVolume
	DB 0x0,0x0,0x0
	DB 0x0
;/VARIABLE &VOLUME
	DB 0x0,0x0,0x0,0x0
;/-1 VALUE AUTOEXEC?

AUTOEXECque:
	call	DOVALUE	# 5b45 e8 11 b5 ff ff 

	DB 0xFF,0xFF,0xFF,0xFF
;/
;/: FMAIN
;/\ DP !
;/    ." Forth run" CR

FMAIN:
/*	jmp	FMAIN+0xf 	# 5b4e 	*/.byte 0xE9,0xA,0x0,0x0,0x0

	DD 0x726F4609
	DB 0x74
	DB 0x68,0x20,0x72,0x75,0x6E

/*	sub	$0x04,%esi	# 5b5d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5b60 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5B53,%eax	# 5b63 	*/.byte 0xB8,0x53,0x5B,0x0,0x0
	call	COUNT	# 5b68 e8 20 b5 ff ff 
	call	TYPE	# 5b6d e8 9b b7 ff ff 
	call	CR	# 5b72 e8 36 bd ff ff 
;/ WORDS0
	call	WORDS0	# 5b77 e8 78 ff ff ff 
;/ FSTART
	call	FSTART	# 5b7c e8 22 ff ff ff 
;/;
	ret		# 5b81 c3 
;/
;/\EOF
;/77 CONSTANT SSS SSS .
;/: XXX 666 . ; XXX
;/
