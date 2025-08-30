;/
;/: CFNAME-SET  ( adr len -- )
;/ DUP 1+ >R  CURFILENAME CURFILENAME R@ + CFNAME_SIZE R> -

CFNAMEsubSET:
	call	dup	# 572e e8 35 aa ff ff 
/*	inc	%eax	# 5733 	*/.byte 0xFF,0xC0
	Push	%rax	# 5735 50 
	call	drop	# 5736 e8 41 aa ff ff 
/*	sub	$0x04,%esi	# 573b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 573e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 5741 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
/*	sub	$0x04,%esi	# 5746 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5749 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 574c 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	dup	# 5751 e8 12 aa ff ff 
/*	mov	(%rsp),%eax	# 5756 	*/.byte 0x8B,0x4,0x24
	call	add	# 5759 e8 5e a9 ff ff 
/*	sub	$0x04,%esi	# 575e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5761 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1BC,%eax	# 5764 	*/.byte 0xB8,0xBC,0x1,0x0,0x0
	call	dup	# 5769 e8 fa a9 ff ff 
	pop	%rax	# 576e 58 
	call	sub	# 576f e8 5c a9 ff ff 
;/ CMOVE> CURFILENAME $! ;
	call	CMOVEgreat	# 5774 e8 79 be ff ff 
/*	sub	$0x04,%esi	# 5779 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 577c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 577f 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	dolsave	# 5784 e8 97 bf ff ff 
	ret		# 5789 c3 
;/
;/: CFNAME-FREE  ( -- )
;/ CURFILENAME COUNT + CURFILENAME


CFNAMEsubFREE:
/*	sub	$0x04,%esi	# 578a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 578d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 5790 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	COUNT	# 5795 e8 f3 b8 ff ff 
	call	add	# 579a e8 1d a9 ff ff 
/*	sub	$0x04,%esi	# 579f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 57a2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 57a5 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
;/ CFNAME_SIZE CURFILENAME C@ - 255 +  CMOVE ;
/*	sub	$0x04,%esi	# 57aa 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 57ad 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1BC,%eax	# 57b0 	*/.byte 0xB8,0xBC,0x1,0x0,0x0
/*	sub	$0x04,%esi	# 57b5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 57b8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 57bb 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	cload	# 57c0 e8 b aa ff ff 
	call	sub	# 57c5 e8 6 a9 ff ff 
/*	sub	$0x04,%esi	# 57ca 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 57cd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFF,%eax	# 57d0 	*/.byte 0xB8,0xFF,0x0,0x0,0x0
	call	add	# 57d5 e8 e2 a8 ff ff 
	call	CMOVE	# 57da e8 d ba ff ff 
	ret		# 57df c3 
;/
;/
;/: INCLUDE-FILE ( i*x fileid -- j*x ) \ 94 FILE
;/  TIB >R >IN @ >R #TIB @ >R SOURCE-ID >R


INCLUDEsubFILE:
	call	TIB	# 57e0 e8 cb d4 ff ff 
	Push	%rax	# 57e5 50 
	call	drop	# 57e6 e8 91 a9 ff ff 
/*	sub	$0x04,%esi	# 57eb 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 57ee 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 57f1 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	load	# 57f6 e8 c9 a9 ff ff 
	Push	%rax	# 57fb 50 
	call	drop	# 57fc e8 7b a9 ff ff 
/*	sub	$0x04,%esi	# 5801 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5804 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 5807 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	load	# 580c e8 b3 a9 ff ff 
	Push	%rax	# 5811 50 
	call	drop	# 5812 e8 65 a9 ff ff 
	call	SOURCEsubID	# 5817 e8 8b d4 ff ff 
	Push	%rax	# 581c 50 
	call	drop	# 581d e8 5a a9 ff ff 
;/ CURSTR @ >R
/*	sub	$0x04,%esi	# 5822 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5825 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 5828 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	load	# 582d e8 92 a9 ff ff 
	Push	%rax	# 5832 50 
	call	drop	# 5833 e8 44 a9 ff ff 
;/  C/L 2 +  ALLOCATE THROW  TO TIB
/*	sub	$0x04,%esi	# 5838 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 583b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x101,%eax	# 583e 	*/.byte 0xB8,0x1,0x1,0x0,0x0
/*	sub	$0x04,%esi	# 5843 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5846 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2,%eax	# 5849 	*/.byte 0xB8,0x2,0x0,0x0,0x0
	call	add	# 584e e8 69 a8 ff ff 
	call	ALLOCATE	# 5853 e8 3e fd ff ff 
	call	THROW	# 5858 e8 99 bf ff ff 
/*	sub	$0x04,%esi	# 585d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5860 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CB5,%eax	# 5863 	*/.byte 0xB8,0xB5,0x2C,0x0,0x0
	call	save	# 5868 e8 73 a9 ff ff 
;/  TO SOURCE-ID
/*	sub	$0x04,%esi	# 586d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5870 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CAC,%eax	# 5873 	*/.byte 0xB8,0xAC,0x2C,0x0,0x0
	call	save	# 5878 e8 63 a9 ff ff 
;/  CURSTR 0!  
/*	sub	$0x04,%esi	# 587d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5880 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 5883 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	OFF	# 5888 e8 e4 b7 ff ff 
;/ ['] FQUIT CATCH  SAVEERR
/*	sub	$0x04,%esi	# 588d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5890 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x5688,%eax	# 5893 	*/.byte 0xB8,0x88,0x56,0x0,0x0
	call	CATCH	# 5898 e8 29 bf ff ff 
	call	SAVEERR	# 589d e8 8d e2 ff ff 
;/ DUP  IF cr ." in <" CURFILENAME COUNT TYPE ." >:" CURSTR @ . THEN
	call	dup	# 58a2 e8 c1 a8 ff ff 
	test	%eax,%eax	# 58a7 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 58a9 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 58ac 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	INCLUDEsubFILE+0x141 	# 58b0 	*/.byte 0xF,0x84,0x6B,0x0,0x0,0x0
	call	CR	# 58b6 e8 f2 bf ff ff 
/*	jmp	INCLUDEsubFILE+0xe5 	# 58bb 	*/.byte 0xE9,0x5,0x0,0x0,0x0

	DB 0x4,0x69,0x6E,0x20,0x3C

/*	sub	$0x04,%esi	# 58c5 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 58c8 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x58C0,%eax	# 58cb 	*/.byte 0xB8,0xC0,0x58,0x0,0x0
	call	COUNT	# 58d0 e8 b8 b7 ff ff 
	call	TYPE	# 58d5 e8 33 ba ff ff 
/*	sub	$0x04,%esi	# 58da 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 58dd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 58e0 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	COUNT	# 58e5 e8 a3 b7 ff ff 
	call	TYPE	# 58ea e8 1e ba ff ff 
/*	jmp	INCLUDEsubFILE+0x117 	# 58ef 	*/.byte 0xE9,0x3,0x0,0x0,0x0

	DB 0x2,0x3E,0x3A

/*	sub	$0x04,%esi	# 58f7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 58fa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x58F4,%eax	# 58fd 	*/.byte 0xB8,0xF4,0x58,0x0,0x0
	call	COUNT	# 5902 e8 86 b7 ff ff 
	call	TYPE	# 5907 e8 1 ba ff ff 
/*	sub	$0x04,%esi	# 590c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 590f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 5912 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	load	# 5917 e8 a8 a8 ff ff 
	call	dot	# 591c e8 e3 c2 ff ff 
;/
;/  TIB FREE DROP
	call	TIB	# 5921 e8 8a d3 ff ff 
	call	FREE	# 5926 e8 79 fc ff ff 
	call	drop	# 592b e8 4c a8 ff ff 
;/  SOURCE-ID CLOSE-FILE DROP
	call	SOURCEsubID	# 5930 e8 72 d3 ff ff 
	call	CLOSEsubFILE	# 5935 e8 5a f9 ff ff 
	call	drop	# 593a e8 3d a8 ff ff 
;/  R> CURSTR ! R> TO SOURCE-ID R> #TIB ! R> >IN ! R> TO TIB
	call	dup	# 593f e8 24 a8 ff ff 
	pop	%rax	# 5944 58 
/*	sub	$0x04,%esi	# 5945 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5948 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x3B2B,%eax	# 594b 	*/.byte 0xB8,0x2B,0x3B,0x0,0x0
	call	save	# 5950 e8 8b a8 ff ff 
	call	dup	# 5955 e8 e a8 ff ff 
	pop	%rax	# 595a 58 
/*	sub	$0x04,%esi	# 595b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 595e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CAC,%eax	# 5961 	*/.byte 0xB8,0xAC,0x2C,0x0,0x0
	call	save	# 5966 e8 75 a8 ff ff 
	call	dup	# 596b e8 f8 a7 ff ff 
	pop	%rax	# 5970 58 
/*	sub	$0x04,%esi	# 5971 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5974 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD29,%eax	# 5977 	*/.byte 0xB8,0x29,0xD,0x0,0x0
	call	save	# 597c e8 5f a8 ff ff 
	call	dup	# 5981 e8 e2 a7 ff ff 
	pop	%rax	# 5986 58 
/*	sub	$0x04,%esi	# 5987 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 598a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD11,%eax	# 598d 	*/.byte 0xB8,0x11,0xD,0x0,0x0
	call	save	# 5992 e8 49 a8 ff ff 
	call	dup	# 5997 e8 cc a7 ff ff 
	pop	%rax	# 599c 58 
/*	sub	$0x04,%esi	# 599d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 59a0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2CB5,%eax	# 59a3 	*/.byte 0xB8,0xB5,0x2C,0x0,0x0
	call	save	# 59a8 e8 33 a8 ff ff 
;/
;/   THROW  
	call	THROW	# 59ad e8 44 be ff ff 
;/;
	ret		# 59b2 c3 
;/
;/
;/T: VIEW_{
;/?YDP><DP


VIEW_lsk:
	call	queYDPgreatlessDP	# 59b3 e8 c4 ec ff ff 
;/   HERE VIEW_LINK , TO VIEW_LINK  0 ,
	call	HERE	# 59b8 e8 65 cb ff ff 
	call	VIEW_LINK	# 59bd e8 d4 ec ff ff 
	call	com	# 59c2 e8 65 a8 ff ff 
/*	sub	$0x04,%esi	# 59c7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 59ca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x469B,%eax	# 59cd 	*/.byte 0xB8,0x9B,0x46,0x0,0x0
	call	save	# 59d2 e8 9 a8 ff ff 
/*	sub	$0x04,%esi	# 59d7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 59da 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 59dd 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	com	# 59e2 e8 45 a8 ff ff 
;/?YDP><DP
	call	queYDPgreatlessDP	# 59e7 e8 90 ec ff ff 
;/;
	ret		# 59ec c3 
;/
;/T: }VIEW
;/?YDP><DP


rskVIEW:
	call	queYDPgreatlessDP	# 59ed e8 8a ec ff ff 
;/   HERE  VIEW_LINK , TO VIEW_LINK -1 ,
	call	HERE	# 59f2 e8 2b cb ff ff 
	call	VIEW_LINK	# 59f7 e8 9a ec ff ff 
	call	com	# 59fc e8 2b a8 ff ff 
/*	sub	$0x04,%esi	# 5a01 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5a04 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x469B,%eax	# 5a07 	*/.byte 0xB8,0x9B,0x46,0x0,0x0
	call	save	# 5a0c e8 cf a7 ff ff 
/*	sub	$0x04,%esi	# 5a11 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5a14 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 5a17 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
	call	com	# 5a1c e8 b a8 ff ff 
;/   CURFILENAME COUNT S",
/*	sub	$0x04,%esi	# 5a21 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5a24 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x35A5,%eax	# 5a27 	*/.byte 0xB8,0xA5,0x35,0x0,0x0
	call	COUNT	# 5a2c e8 5c b6 ff ff 
	call	Sdticcom	# 5a31 e8 8 e4 ff ff 
;/?YDP><DP
	call	queYDPgreatlessDP	# 5a36 e8 41 ec ff ff 
;/;
	ret		# 5a3b c3 
;/
;/T: INCLUDED  ( c-addr u ---- )
;/\ Open the file with name c-addr u and interpret all lines contained in it.
;/	2DUP	R/O  OPEN-FILE THROW >R


INCLUDED:
	call	_2DUP	# 5a3c e8 46 b9 ff ff 
	call	RrslO	# 5a41 e8 8 f8 ff ff 
	call	OPENsubFILE	# 5a46 e8 84 f9 ff ff 
	call	THROW	# 5a4b e8 a6 bd ff ff 
	Push	%rax	# 5a50 50 
	call	drop	# 5a51 e8 26 a7 ff ff 
;/	CFNAME-SET
	call	CFNAMEsubSET	# 5a56 e8 d3 fc ff ff 
;/        VIEW_{
	call	VIEW_lsk	# 5a5b e8 53 ff ff ff 
;/	R@ ['] INCLUDE-FILE CATCH
	call	dup	# 5a60 e8 3 a7 ff ff 
/*	mov	(%rsp),%eax	# 5a65 	*/.byte 0x8B,0x4,0x24
/*	sub	$0x04,%esi	# 5a68 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 5a6b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x57E0,%eax	# 5a6e 	*/.byte 0xB8,0xE0,0x57,0x0,0x0
	call	CATCH	# 5a73 e8 4e bd ff ff 
;/	}VIEW
	call	rskVIEW	# 5a78 e8 70 ff ff ff 
;/	CFNAME-FREE
	call	CFNAMEsubFREE	# 5a7d e8 8 fd ff ff 
;/	R> CLOSE-FILE DROP
	call	dup	# 5a82 e8 e1 a6 ff ff 
	pop	%rax	# 5a87 58 
	call	CLOSEsubFILE	# 5a88 e8 7 f8 ff ff 
	call	drop	# 5a8d e8 ea a6 ff ff 
;/	THROW
	call	THROW	# 5a92 e8 5f bd ff ff 
;/;
	ret		# 5a97 c3 
;/
;/
;/: FLOAD  PARSE-NAME INCLUDED ;


FLOAD:
	call	PARSEsubNAME	# 5a98 e8 c d4 ff ff 
	call	INCLUDED	# 5a9d e8 9a ff ff ff 
	ret		# 5aa2 c3 
