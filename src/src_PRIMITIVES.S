;/ TEXEC_SET
;/
;/' DROP TO 'DROP
;/' DUP TO 'DUP
;/
;/: -rot [
;/  ax si mem) 4 d) xchg,

subrot:
	xchg	0x04(%rsi,%rbp,1),%eax	# f3d 87 44 2e 4 
;/  ax si mem) 0 d) xchg,
	xchg	(%rsi,%rbp,1),%eax	# f41 87 4 2e 
;/ ] ;
	ret		# f44 c3 
;/
;/CODE W@		( A -- c )
;/	movzwl (%rax,%rbp),%eax


Wload:
/*	movzw	(%rax,%rbp,1),%eax	# f45 	*/.byte 0xF,0xB7,0x4,0x28
;/	NEXT
	ret		# f49 c3 
;/END-CODE
;/
;/CODE W!	( N,A -- )
;/	mov    (%rsi,%rbp),%edx


Wsave:
/*	mov	(%rsi,%rbp,1),%edx	# f4a 	*/.byte 0x8B,0x14,0x2E
;/	mov    %dx,(%rax,%rbp)
/*	mov	%dx,(%rax,%rbp,1)	# f4d 	*/.byte 0x66,0x89,0x14,0x28
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# f51 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# f55 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# f59 c3 
;/END-CODE
;/
;/CODE 1+!	( A -- )
;/	.byte 0xFF,0x4,0x28 \ inc   (%rax,%rbp)


_1addsave:
/*	inc	(%rax,%rbp,1)	# f5a 	*/.byte 0xFF,0x4,0x28
;/	xdrop,
/*	mov	(%rsi,%rbp,1),%eax	# f5d 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# f60 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# f63 c3 
;/	DROPZ,
	test	%eax,%eax	# f64 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# f66 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# f69 	*/.byte 0x67,0x8D,0x76,0x4
;/END-CODE
;/
;/
;/CODE C+!		( N,A -- )
;/	mov    (%rsi,%rbp),%edx


Caddsave:
/*	mov	(%rsi,%rbp,1),%edx	# f6d 	*/.byte 0x8B,0x14,0x2E
;/	add	%dl, (%rax,%rbp)
/*	add	%dl,(%rax,%rbp,1)	# f70 	*/.byte 0x0,0x14,0x28
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# f73 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# f77 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# f7b c3 
;/END-CODE
;/
;/CODE +!		( N,A -- )
;/	mov    (%rsi,%rbp),%edx


addsave:
/*	mov	(%rsi,%rbp,1),%edx	# f7c 	*/.byte 0x8B,0x14,0x2E
;/	add	%edx, (%rax,%rbp)
/*	add	%edx,(%rax,%rbp,1)	# f7f 	*/.byte 0x1,0x14,0x28
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# f82 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# f86 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# f8a c3 
;/END-CODE
;/
;/CODE OR!		( N,A -- )
;/	mov    (%rsi,%rbp),%edx


ORsave:
/*	mov	(%rsi,%rbp,1),%edx	# f8b 	*/.byte 0x8B,0x14,0x2E
;/	or	%edx, (%rax,%rbp)
/*	or	%edx,(%rax,%rbp,1)	# f8e 	*/.byte 0x9,0x14,0x28
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# f91 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# f95 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# f99 c3 
;/END-CODE
;/
;/CODE ANDC ASM_END
;/	ax not,



	DB 0xF7,0xD0
;/	dx ppop, ax dx and,
	DD 0x832E148B
	DB 0xC6,0x4,0x23,0xC2
;/	ret,
	DB 0xC3
;/
;/\ Logically invert the bits of top stack item.
;/CODE INVERT	( N -- N1 )
;/CODL NOT	( N -- N1 )
;/	not    %eax

NOT:
/*		not	%eax	# fa5 	*/.byte 0xF7,0xD0
;/	NEXT
	ret		# fa7 c3 
;/ASM_END
;/
;/\ Negate number on top of stack.
;/CODE NEGATE	( n - -n)
;/	neg    %eax


NEGATE:
/*		neg	%eax	# fa8 	*/.byte 0xF7,0xD8
;/	NEXT
	ret		# faa c3 
;/ASM_END
;/
;/CODE ?DUP	( N -- N,N )  ( 0 -- 0 )
;/     	test     %eax,%eax


queDUP:
	test	%eax,%eax	# fab 85 c0 
;/	jne	'DUP
/*	jNz	dup	# fad 	*/.byte 0xF,0x85,0xB5,0xF1,0xFF,0xFF
;/CODL NOOP
;/	NEXT
NOOP:
	ret		# fb3 c3 
;/ASM_END
;/
;/CODE D+ ( d1|ud1 d2|ud2 -- d3|ud3 ) \ 94 DOUBLE
;/	mov    (%rsi,%rbp),%edx


Dadd:
/*	mov	(%rsi,%rbp,1),%edx	# fb4 	*/.byte 0x8B,0x14,0x2E
;/	add    %edx,8(%rsi,%rbp)
/*	add	%edx,0x08(%rsi,%rbp,1)	# fb7 	*/.byte 0x1,0x54,0x2E,0x8
;/	adc    4(%rsi,%rbp),%eax
/*	adc	0x04(%rsi,%rbp,1),%eax	# fbb 	*/.byte 0x13,0x44,0x2E,0x4
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# fbf 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# fc3 c3 
;/ASM_END
;/
;/
;/CODE MIN	( N1,N2 -- MIN )
;/	cmp    (%rsi,%rbp),%eax


MIN:
/*	cmp	(%rsi,%rbp,1),%eax	# fc4 	*/.byte 0x3B,0x4,0x2E
;/	cmovg  (%rsi,%rbp),%eax
/*	cmovNle/*	cmov	(%rsi,%rbp,1),%eax	# fc7 	*/.byte 0xF,0x4F,0x4,0x2E
;/	xnip,
/*	add	$0x04,%esi	# fcb 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# fce c3 
;/END-CODE
;/
;/CODE UMIN	( N1,N2 -- MIN )
;/	cmp    (%rsi,%rbp),%eax


UMIN:
/*	cmp	(%rsi,%rbp,1),%eax	# fcf 	*/.byte 0x3B,0x4,0x2E
;/	cmova  (%rsi,%rbp),%eax
/*	cmovNbe/*	cmov	(%rsi,%rbp,1),%eax	# fd2 	*/.byte 0xF,0x47,0x4,0x2E
;/	xnip,
/*	add	$0x04,%esi	# fd6 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# fd9 c3 
;/END-CODE
;/
;/CODE MAX	( N1,N2 -- MAX )
;/	cmp    (%rsi,%rbp),%eax


MAX:
/*	cmp	(%rsi,%rbp,1),%eax	# fda 	*/.byte 0x3B,0x4,0x2E
;/	cmovl  (%rsi,%rbp),%eax
/*	cmovl/*	cmov	(%rsi,%rbp,1),%eax	# fdd 	*/.byte 0xF,0x4C,0x4,0x2E
;/	xnip,
/*	add	$0x04,%esi	# fe1 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# fe4 c3 
;/END-CODE
;/
;/\ ÌÀÊÑÈÌÓÌ
;/CODE UMAX	( N1,N2 -- MAX )
;/	cmp    (%rsi,%rbp),%eax


UMAX:
/*	cmp	(%rsi,%rbp,1),%eax	# fe5 	*/.byte 0x3B,0x4,0x2E
;/	cmovb  (%rsi,%rbp),%eax
/*	cmovb/*	cmov	(%rsi,%rbp,1),%eax	# fe8 	*/.byte 0xF,0x42,0x4,0x2E
;/	xnip,
/*	add	$0x04,%esi	# fec 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# fef c3 
;/END-CODE
;/
;/CODE DNEGATE ( d - -d)
;/	mov    (%rsi,%rbp),%edx


DNEGATE:
/*	mov	(%rsi,%rbp,1),%edx	# ff0 	*/.byte 0x8B,0x14,0x2E
;/	neg    %eax
/*		neg	%eax	# ff3 	*/.byte 0xF7,0xD8
;/	neg    %edx
/*		neg	%edx	# ff5 	*/.byte 0xF7,0xDA
;/     	sbb    $0,%eax \ $48 C, $83 C, $d8 C, $00 C, \
/*	sbb	$0x00,%eax	# ff7 	*/.byte 0x83,0xD8,0x0
;/	mov    %edx,(%rsi,%rbp)
/*	mov	%edx,(%rsi,%rbp,1)	# ffa 	*/.byte 0x89,0x14,0x2E
;/	NEXT
	ret		# ffd c3 
;/ASM_END
;/
;/CODE 2NIP	( D -- )
;/	mov   (%rsi,%rbp),%edx


_2NIP:
/*	mov	(%rsi,%rbp,1),%edx	# ffe 	*/.byte 0x8B,0x14,0x2E
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# 1001 	*/.byte 0x48,0x83,0xC6,0x8
;/	mov    %edx,(%rsi,%rbp)
/*	mov	%edx,(%rsi,%rbp,1)	# 1005 	*/.byte 0x89,0x14,0x2E
;/	NEXT
	ret		# 1008 c3 
;/END-CODE
;/
;/CODE CS-SWAP
;/	nop


CSsubSWAP:
	nop		# 1009 90 
;/\ Swap double element of data stack.
;/CODL 2SWAP	( n1 n2  n3 n4 -- n3 n4  n1 n2 )
;/	mov    (%rsi,%rbp),%ecx
_2SWAP:
/*	mov	(%rsi,%rbp,1),%ecx	# 100a 	*/.byte 0x8B,0xC,0x2E
;/	mov    4(%rsi,%rbp),%edx
/*	mov	0x04(%rsi,%rbp,1),%edx	# 100d 	*/.byte 0x8B,0x54,0x2E,0x4
;/	mov    8(%rsi,%rbp),%ebx
/*	mov	0x08(%rsi,%rbp,1),%ebx	# 1011 	*/.byte 0x8B,0x5C,0x2E,0x8
;/	mov    %ecx,8(%rsi,%rbp)
/*	mov	%ecx,0x08(%rsi,%rbp,1)	# 1015 	*/.byte 0x89,0x4C,0x2E,0x8
;/	mov    %eax,4(%rsi,%rbp)
/*	mov	%eax,0x04(%rsi,%rbp,1)	# 1019 	*/.byte 0x89,0x44,0x2E,0x4
;/	mov    %ebx,(%rsi,%rbp)
/*	mov	%ebx,(%rsi,%rbp,1)	# 101d 	*/.byte 0x89,0x1C,0x2E
;/	mov    %edx,%eax
/*	mov	%edx,%eax	# 1020 	*/.byte 0x89,0xD0
;/	NEXT
	ret		# 1022 c3 
;/END-CODE
;/
;/CODE PICK	( Nm,...,N1,K -- Nm,...,N1,Nk )
;/	lea    (%rsi,%rbp),%rcx


PICK:
/*	lea	(%rsi,%rbp,1),%rcx	# 1023 	*/.byte 0x48,0x8D,0xC,0x2E
;/	mov    (%rcx,%rax,4),%eax
/*	mov	(%rcx,%rax,4),%eax	# 1027 	*/.byte 0x8B,0x4,0x81
;/	NEXT
	ret		# 102a c3 
;/END-CODE
;/
;/
;/HEADER -ROT
;/ ax si mem) 4 d) xchg,

	DB 0x87,0x44,0x2E,0x4
;/ ax si mem) 0 d) xchg,
	DB 0x87
	DB 0x4,0x2E
;/ ret,
	DB 0xC3
;/
;/CODE ARSHIFT	( a b -- a>>b ) \ arithmetic shift
;/	mov    %al,%cl

ARSHIFT:
/*	mov	%al,%cl	# 1033 	*/.byte 0x88,0xC1
;/	xdrop,
/*	mov	(%rsi,%rbp,1),%eax	# 1035 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# 1038 	*/.byte 0x83,0xC6,0x4
;/	sar    %cl,%eax
	sar	%cl,%eax	# 103b d3 f8 
;/	NEXT
	ret		# 103d c3 
;/END-CODE
;/
;/CODE CELL+	( N -- N+8 )
;/CODL 4+		( N -- N+4 )
;/	inc    %eax


_4add:
/*	inc	%eax	# 103e 	*/.byte 0xFF,0xC0
;/CODL 3+		( N -- N+2 )
;/	inc    %eax
_3add:
/*	inc	%eax	# 1040 	*/.byte 0xFF,0xC0
;/CODL 2+		( N -- N+2 )
;/	inc    %eax
_2add:
/*	inc	%eax	# 1042 	*/.byte 0xFF,0xC0
;/CODL 1+		( N -- N+1 )
;/CODL CHAR+
;/	inc    %eax
CHARadd:
/*	inc	%eax	# 1044 	*/.byte 0xFF,0xC0
;/	NEXT
	ret		# 1046 c3 
;/END-CODE
;/\ 4 TR> DECIMAL 1+ .
;/
;/CODE CELL-	( N -- N-cell )
;/CODL 4-		( N -- N-4 )
;/	dec    %eax


_4sub:
/*	dec	%eax	# 1047 	*/.byte 0xFF,0xC8
;/CODL 3-		( N -- N-3 )
;/	dec    %eax
_3sub:
/*	dec	%eax	# 1049 	*/.byte 0xFF,0xC8
;/CODL 2-		( N -- N-2 )
;/	dec    %eax
_2sub:
/*	dec	%eax	# 104b 	*/.byte 0xFF,0xC8
;/CODL 1-		( N -- N-1 )
;/	dec    %eax
_1sub:
/*	dec	%eax	# 104d 	*/.byte 0xFF,0xC8
;/	NEXT
	ret		# 104f c3 
;/END-CODE
;/
;/CODE 2/		( N -- N/2 )
;/	sar    %eax


_2rsl:
	sar	$1,%eax	# 1050 d1 f8 
;/	NEXT
	ret		# 1052 c3 
;/END-CODE
;/
;/CODE DOVECT
;/	pop    %rbx


DOVECT:
	pop	%rbx	# 1053 5b 
;/	mov    (%rbx),%ebx
/*	mov	(%rbx),%ebx	# 1054 	*/.byte 0x8B,0x1B
;/	add	%rbp,%rbx
/*	add	%rbp,%rbx	# 1056 	*/.byte 0x48,0x1,0xEB
;/	jmp	%rbx
/*	jmp	*%rbx	# 1059 	*/.byte 0xFF,0xE3
;/END-CODE 
;/
;/' DOVECT TO 'DOVECT
;/
;/CODE DOVALUE
;/	nop


DOVALUE:
	nop		# 105b 90 
;/CODL DOCONSTANT
;/	xdup,
DOCONSTANT:
/*	sub	$0x04,%esi	# 105c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 105f 	*/.byte 0x89,0x4,0x2E
;/	pop    %rcx
	pop	%rcx	# 1062 59 
;/	mov    (%rcx),%eax
/*	mov	(%rcx),%eax	# 1063 	*/.byte 0x8B,0x1
;/	NEXT
	ret		# 1065 c3 
;/END-CODE
;/
;/' DOVALUE TO 'DOVALUE
;/
;/CODE DOCREATE
;/	xdup,


DOCREATE:
/*	sub	$0x04,%esi	# 1066 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1069 	*/.byte 0x89,0x4,0x2E
;/	pop    %rax
	pop	%rax	# 106c 58 
;/	sub    %rbp,%eax
/*	sub	%rbp,%rax	# 106d 	*/.byte 0x48,0x29,0xE8
;/	NEXT
	ret		# 1070 c3 
;/END-CODE
;/
;/
;/\ [A] = 0
;/CODE 0!		( A -- )
;/CODL OFF		( A -- )
;/	mov   $0,(%rax,%rbp)


OFF:
/*	mov	$0x0,(%rax,%rbp,1)	# 1071 	*/.byte 0xC7,0x4,0x28,0x0,0x0,0x0,0x0
;/	xdrop,
/*	mov	(%rsi,%rbp,1),%eax	# 1078 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# 107b 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 107e c3 
;/END-CODE
;/
;/CODE ON		( A -- )
;/	mov   $-1,(%rax,%rbp)


ON:
/*	mov	$-0x1,(%rax,%rbp,1)	# 107f 	*/.byte 0xC7,0x4,0x28,0xFF,0xFF,0xFF,0xFF
;/	xdrop,
/*	mov	(%rsi,%rbp,1),%eax	# 1086 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# 1089 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 108c c3 
;/END-CODE
;/
;/CODE COUNT	( a -- a+1 c ) 
;/	lea    -0x4(%rsi),%rsi


COUNT:
/*	lea	-0x04(%rsi),%rsi	# 108d 	*/.byte 0x48,0x8D,0x76,0xFC
;/	lea    0x1(%eax),%edx
/*	lea	0x01(%rax),%edx	# 1091 	*/.byte 0x8D,0x50,0x1
;/	movzb	(%rax,%rbp),%eax
/*	movzb	(%rax,%rbp,1),%eax	# 1094 	*/.byte 0xF,0xB6,0x4,0x28
;/	mov    %edx,(%rsi,%rbp)
/*	mov	%edx,(%rsi,%rbp,1)	# 1098 	*/.byte 0x89,0x14,0x2E
;/	NEXT
	ret		# 109b c3 
;/END-CODE
;/
;/' COUNT TO 'COUNT
;/
;/CODE S>D
;/	xdup,


SgreatD:
/*	sub	$0x04,%esi	# 109c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 109f 	*/.byte 0x89,0x4,0x2E
;/	sar    $0x1f,%eax
/*	sar	$0x1F,%eax	# 10a2 	*/.byte 0xC1,0xF8,0x1F
;/	NEXT
	ret		# 10a5 c3 
;/END-CODE
;/
;/\  If n1 is equal to n2, return TRUE. Otherwise FALSE.
;/CODE =		( a b -- f )
;/\  If n is equal to 0, return TRUE. Otherwise FALSE.
;/	ALSO TC
;/	dx ppop, ax dx xor,


equ:
/*	mov	(%rsi,%rbp,1),%edx	# 10a6 	*/.byte 0x8B,0x14,0x2E
/*	add	$0x04,%esi	# 10a9 	*/.byte 0x83,0xC6,0x4
/*	xor	%edx,%eax	# 10ac 	*/.byte 0x33,0xC2
;/	[P]
;/CODL 0=		( a -- f )
;/     	sub    $1 , %eax
_0equ:
/*	sub	$0x01,%eax	# 10ae 	*/.byte 0x83,0xE8,0x1
;/     	sbb	%eax,%eax
/*	sbb	%eax,%eax	# 10b1 	*/.byte 0x19,0xC0
;/
;/	NEXT
	ret		# 10b3 c3 
;/END-CODE
;/
;/CODE D0=		( a b -- f )
;/	or     (%rsi,%rbp),%eax


D0equ:
/*	or	(%rsi,%rbp,1),%eax	# 10b4 	*/.byte 0xB,0x4,0x2E
;/	sub    $0x1,%eax
/*	sub	$0x01,%eax	# 10b7 	*/.byte 0x83,0xE8,0x1
;/	sbb    %eax,%eax
/*	sbb	%eax,%eax	# 10ba 	*/.byte 0x19,0xC0
;/	xnip,
/*	add	$0x04,%esi	# 10bc 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 10bf c3 
;/END-CODE
;/
;/CODE <
;/	cmp	(%rsi,%rbp),%eax


less:
/*	cmp	(%rsi,%rbp,1),%eax	# 10c0 	*/.byte 0x3B,0x4,0x2E
;/	setle	%al
	setle	%al	# 10c3 f 9e c0 
;/	and	$0x01,%eax
/*	and	$0x01,%eax	# 10c6 	*/.byte 0x83,0xE0,0x1
;/	dec	%eax
/*	dec	%eax	# 10c9 	*/.byte 0xFF,0xC8
;/CODL NIP
;/	xnip,
NIP:
/*	add	$0x04,%esi	# 10cb 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 10ce c3 
;/END-CODE
;/
;/CODE >
;/	cmp	(%rsi,%rbp),%eax


great:
/*	cmp	(%rsi,%rbp,1),%eax	# 10cf 	*/.byte 0x3B,0x4,0x2E
;/	setge	%al
	setNl	%al	# 10d2 f 9d c0 
;/	and	$0x01,%eax
/*	and	$0x01,%eax	# 10d5 	*/.byte 0x83,0xE0,0x1
;/	dec	%eax
/*	dec	%eax	# 10d8 	*/.byte 0xFF,0xC8
;/	xnip,
/*	add	$0x04,%esi	# 10da 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 10dd c3 
;/END-CODE
;/
;/\ If n1 is not equal to n2, return TRUE.  Otherwise FALSE.
;/CODE <>		( a b -- f )
;/	xor    (%rsi,%rbp),%eax


lessgreat:
/*	xor	(%rsi,%rbp,1),%eax	# 10de 	*/.byte 0x33,0x4,0x2E
;/	xnip,
/*	add	$0x04,%esi	# 10e1 	*/.byte 0x83,0xC6,0x4
;/\ If n is not equal to 0, return TRUE.  Otherwise FALSE.
;/CODL 0<>		( a b -- f )
;/	neg    %eax
_0lessgreat:
/*		neg	%eax	# 10e4 	*/.byte 0xF7,0xD8
;/	sbb    %eax,%eax
/*	sbb	%eax,%eax	# 10e6 	*/.byte 0x19,0xC0
;/	NEXT
	ret		# 10e8 c3 
;/END-CODE
;/
;/CODE 0>		( n -- f )
;/	neg    %eax


_0great:
/*		neg	%eax	# 10e9 	*/.byte 0xF7,0xD8
;/\ Returns true if top is negative, ie sign bit is on.
;/CODL 0<		( n -- f )
;/	sar    $0x1f,%eax
_0less:
/*	sar	$0x1F,%eax	# 10eb 	*/.byte 0xC1,0xF8,0x1F
;/	NEXT
	ret		# 10ee c3 
;/END-CODE
;/
;/CODE U<
;/	cmp	%eax,(%rsi,%rbp)


Uless:
/*	cmp	%eax,(%rsi,%rbp,1)	# 10ef 	*/.byte 0x39,0x4,0x2E
;/	sbb	%eax,%eax
/*	sbb	%eax,%eax	# 10f2 	*/.byte 0x19,0xC0
;/	xnip,
/*	add	$0x04,%esi	# 10f4 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 10f7 c3 
;/END-CODE
;/
;/CODE U>
;/	cmp	(%rsi,%rbp),%eax


Ugreat:
/*	cmp	(%rsi,%rbp,1),%eax	# 10f8 	*/.byte 0x3B,0x4,0x2E
;/	sbb	%eax,%eax
/*	sbb	%eax,%eax	# 10fb 	*/.byte 0x19,0xC0
;/	xnip,
/*	add	$0x04,%esi	# 10fd 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 1100 c3 
;/END-CODE
;/
;/CODE WITHIN
;/	mov    4(%rsi,%rbp),%edx


WITHIN:
/*	mov	0x04(%rsi,%rbp,1),%edx	# 1101 	*/.byte 0x8B,0x54,0x2E,0x4
;/	sub    (%rsi,%rbp),%eax
/*	sub	(%rsi,%rbp,1),%eax	# 1105 	*/.byte 0x2B,0x4,0x2E
;/	sub    (%rsi,%rbp),%edx
/*	sub	(%rsi,%rbp,1),%edx	# 1108 	*/.byte 0x2B,0x14,0x2E
;/	sub    %eax,%edx
/*	sub	%eax,%edx	# 110b 	*/.byte 0x29,0xC2
;/	sbb    %eax,%eax
/*	sbb	%eax,%eax	# 110d 	*/.byte 0x19,0xC0
;/	add    $8,%rsi
/*	add	$0x08,%rsi	# 110f 	*/.byte 0x48,0x83,0xC6,0x8
;/	NEXT
	ret		# 1113 c3 
;/END-CODE
;/
;/CODE *		( a b -- a*b )
;/	mul	(%rsi,%rbp)


mul:
/*		mul	(%rsi,%rbp,1)	# 1114 	*/.byte 0xF7,0x24,0x2E
;/	xnip,
/*	add	$0x04,%esi	# 1117 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 111a c3 
;/END-CODE
;/
;/CODE U/
;/	mov    %eax,%ecx


Ursl:
/*	mov	%eax,%ecx	# 111b 	*/.byte 0x89,0xC1
;/	xdrop,
/*	mov	(%rsi,%rbp,1),%eax	# 111d 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# 1120 	*/.byte 0x83,0xC6,0x4
;/	xor    %edx,%edx
/*	xor	%edx,%edx	# 1123 	*/.byte 0x31,0xD2
;/	div    %ecx
/*		div	%ecx	# 1125 	*/.byte 0xF7,0xF1
;/	NEXT
	ret		# 1127 c3 
;/ASM_END
;/
;/CODE UM*
;/	mul   (%rsi,%rbp)


UMmul:
/*		mul	(%rsi,%rbp,1)	# 1128 	*/.byte 0xF7,0x24,0x2E
;/	mov   %eax,(%rsi,%rbp)
/*	mov	%eax,(%rsi,%rbp,1)	# 112b 	*/.byte 0x89,0x4,0x2E
;/	mov    %edx,%eax
/*	mov	%edx,%eax	# 112e 	*/.byte 0x89,0xD0
;/	NEXT
	ret		# 1130 c3 
;/ASM_END
;/
;/CODE UM/MOD
;/	mov    %edx,%ebx


UMrslMOD:
/*	mov	%edx,%ebx	# 1131 	*/.byte 0x89,0xD3
;/	mov    %eax,%ecx
/*	mov	%eax,%ecx	# 1133 	*/.byte 0x89,0xC1
;/	mov    (%rsi,%rbp),%edx
/*	mov	(%rsi,%rbp,1),%edx	# 1135 	*/.byte 0x8B,0x14,0x2E
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 1138 	*/.byte 0x8B,0x44,0x2E,0x4
;/	div    %ecx
/*		div	%ecx	# 113c 	*/.byte 0xF7,0xF1
;/	xnip,
/*	add	$0x04,%esi	# 113e 	*/.byte 0x83,0xC6,0x4
;/	mov    %edx,(%rsi,%rbp)
/*	mov	%edx,(%rsi,%rbp,1)	# 1141 	*/.byte 0x89,0x14,0x2E
;/	mov    %ebx,%edx
/*	mov	%ebx,%edx	# 1144 	*/.byte 0x89,0xDA
;/	NEXT
	ret		# 1146 c3 
;/ASM_END
;/
;/CODE /MOD
;/	xchg	(%rsi,%rbp),%eax


rslMOD:
	xchg	(%rsi,%rbp,1),%eax	# 1147 87 4 2e 
;/	xor	%edx,%edx
/*	xor	%edx,%edx	# 114a 	*/.byte 0x31,0xD2
;/	div	(%rsi,%rbp)
/*		div	(%rsi,%rbp,1)	# 114c 	*/.byte 0xF7,0x34,0x2E
;/	mov	%edx,(%rsi,%rbp)
/*	mov	%edx,(%rsi,%rbp,1)	# 114f 	*/.byte 0x89,0x14,0x2E
;/	NEXT
	ret		# 1152 c3 
;/ASM_END
;/
;/\ Pop two items from return stack onto parameter stack
;/CODE 2R>	( -- D.lo D.hi )
;/	mov    (%rsp),%rbx


_2Rgreat:
/*	mov	(%rsp),%rbx	# 1153 	*/.byte 0x48,0x8B,0x1C,0x24
;/	sub	$8,%rsi
/*	sub	$0x08,%rsi	# 1157 	*/.byte 0x48,0x83,0xEE,0x8
;/	mov    %eax,4(%rsi,%rbp)
/*	mov	%eax,0x04(%rsi,%rbp,1)	# 115b 	*/.byte 0x89,0x44,0x2E,0x4
;/	mov    0x10(%rsp),%ecx
/*	mov	0x10(%rsp),%ecx	# 115f 	*/.byte 0x8B,0x4C,0x24,0x10
;/	mov    0x8(%rsp),%eax
/*	mov	0x08(%rsp),%eax	# 1163 	*/.byte 0x8B,0x44,0x24,0x8
;/	mov    %ecx,(%rsi,%rbp)
/*	mov	%ecx,(%rsi,%rbp,1)	# 1167 	*/.byte 0x89,0xC,0x2E
;/	lea    0x18(%rsp),%rsp
/*	lea	0x18(%rsp),%rsp	# 116a 	*/.byte 0x48,0x8D,0x64,0x24,0x18
;/	jmp	%rbx
/*	jmp	*%rbx	# 116f 	*/.byte 0xFF,0xE3
;/END-CODE
;/
;/\ Push a copy of the top two items of the return stack onto the parameter stack.
;/CODE 2R@	( -- D.lo D.hi )
;/	sub	$8,%rsi


_2Rload:
/*	sub	$0x08,%rsi	# 1171 	*/.byte 0x48,0x83,0xEE,0x8
;/	mov    %eax,4(%rsi,%rbp)
/*	mov	%eax,0x04(%rsi,%rbp,1)	# 1175 	*/.byte 0x89,0x44,0x2E,0x4
;/	mov    0x8(%rsp),%eax
/*	mov	0x08(%rsp),%eax	# 1179 	*/.byte 0x8B,0x44,0x24,0x8
;/	mov    0x10(%rsp),%ebx
/*	mov	0x10(%rsp),%ebx	# 117d 	*/.byte 0x8B,0x5C,0x24,0x10
;/	mov    %ebx,(%rsi,%rbp)
/*	mov	%ebx,(%rsi,%rbp,1)	# 1181 	*/.byte 0x89,0x1C,0x2E
;/	NEXT
	ret		# 1184 c3 
;/END-CODE
;/
;/\ Pop two items from parameter stack, push onto return stack.
;/CODE 2>R	( D -- )
;/	pop    %rbx


_2greatR:
	pop	%rbx	# 1185 5b 
;/	mov	(%rsi,%rbp),%edx
/*	mov	(%rsi,%rbp,1),%edx	# 1186 	*/.byte 0x8B,0x14,0x2E
;/	push   %rdx
	Push	%rdx	# 1189 52 
;/	push   %rax
	Push	%rax	# 118a 50 
;/	mov    4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 118b 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add	$8,%rsi
/*	add	$0x08,%rsi	# 118f 	*/.byte 0x48,0x83,0xC6,0x8
;/	jmp	%rbx
/*	jmp	*%rbx	# 1193 	*/.byte 0xFF,0xE3
;/END-CODE
;/
;/CODE FILL	( -- N )
;/	mov	(%rsi,%rbp,1),%edx


FILL:
/*	mov	(%rsi,%rbp,1),%edx	# 1195 	*/.byte 0x8B,0x14,0x2E
;/	mov	0x04(%rsi,%rbp,1),%ebx
/*	mov	0x04(%rsi,%rbp,1),%ebx	# 1198 	*/.byte 0x8B,0x5C,0x2E,0x4
;/	add	$0x08,%esi
/*	add	$0x08,%esi	# 119c 	*/.byte 0x83,0xC6,0x8
;/	mov	%edx,%ecx
/*	mov	%edx,%ecx	# 119f 	*/.byte 0x89,0xD1
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 11a1 87 df 
;/	add	%rbp,%rdi
/*	add	%rbp,%rdi	# 11a3 	*/.byte 0x48,0x1,0xEF
;/	repz,		\ f3 
	repz		# 11a6 f3 
;/	stosb \ stos	%al,%es:(%rdi) 
	stos	%al,%es:(%rdi)		# 11a7 aa 
;/	sub	%rbp,%rdi
/*	sub	%rbp,%rdi	# 11a8 	*/.byte 0x48,0x29,0xEF
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 11ab 87 df 
;/	mov	(%rsi,%rbp,1),%eax
/*	mov	(%rsi,%rbp,1),%eax	# 11ad 	*/.byte 0x8B,0x4,0x2E
;/	add	$0x04,%esi
/*	add	$0x04,%esi	# 11b0 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 11b3 c3 
;/
;/END-CODE
;/
;/CODE LFILL	( -- N )
;/	mov	(%rsi,%rbp,1),%edx


LFILL:
/*	mov	(%rsi,%rbp,1),%edx	# 11b4 	*/.byte 0x8B,0x14,0x2E
;/	mov	4(%rsi,%rbp,1),%ebx
/*	mov	0x04(%rsi,%rbp,1),%ebx	# 11b7 	*/.byte 0x8B,0x5C,0x2E,0x4
;/	add	$8,%esi
/*	add	$0x08,%esi	# 11bb 	*/.byte 0x83,0xC6,0x8
;/	mov	%edx,%ecx
/*	mov	%edx,%ecx	# 11be 	*/.byte 0x89,0xD1
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 11c0 87 df 
;/	add	%rbp,%rdi
/*	add	%rbp,%rdi	# 11c2 	*/.byte 0x48,0x1,0xEF
;/	repz,
	repz		# 11c5 f3 
;/	stos	\ %eax,%es:(%rdi)	\	# 1166 ab 
	stos	%eax,%es:(%rdi)		# 11c6 ab 
;/	sub	%rbp,%rdi
/*	sub	%rbp,%rdi	# 11c7 	*/.byte 0x48,0x29,0xEF
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 11ca 87 df 
;/	mov	(%rsi,%rbp,1),%eax
/*	mov	(%rsi,%rbp,1),%eax	# 11cc 	*/.byte 0x8B,0x4,0x2E
;/	add	$0x04,%esi
/*	add	$0x04,%esi	# 11cf 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 11d2 c3 
;/END-CODE
;/
;/
;/CODE SP@	( -- addr )
;/	xdup,


SPload:
/*	sub	$0x04,%esi	# 11d3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 11d6 	*/.byte 0x89,0x4,0x2E
;/	mov    %esi,%eax
/*	mov	%esi,%eax	# 11d9 	*/.byte 0x89,0xF0
;/	add    $4,%eax
/*	add	$0x04,%eax	# 11db 	*/.byte 0x83,0xC0,0x4
;/	NEXT
	ret		# 11de c3 
;/END-CODE
;/
;/\ Set the parameter stack pointer to specified value.
;/CODE SP!	( n -- )
;/	sub    $4,%eax


SPsave:
/*	sub	$0x04,%eax	# 11df 	*/.byte 0x83,0xE8,0x4
;/	mov    %rax,%rsi
/*	mov	%rax,%rsi	# 11e2 	*/.byte 0x48,0x89,0xC6
;/	xdrop, \ mov    -4(%rsi,%rbp),%eax
/*	mov	(%rsi,%rbp,1),%eax	# 11e5 	*/.byte 0x8B,0x4,0x2E
/*	add	$0x04,%esi	# 11e8 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 11eb c3 
;/END-CODE
;/
;/CODE CMOVE
;/	mov	%eax,%edx


CMOVE:
/*	mov	%eax,%edx	# 11ec 	*/.byte 0x89,0xC2
;/	mov	(%rsi,%rbp,1),%ebx
/*	mov	(%rsi,%rbp,1),%ebx	# 11ee 	*/.byte 0x8B,0x1C,0x2E
;/	mov	0x04(%rsi,%rbp,1),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 11f1 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add	$8,%esi
/*	add	$0x08,%esi	# 11f5 	*/.byte 0x83,0xC6,0x8
;/	mov	%edx,%ecx
/*	mov	%edx,%ecx	# 11f8 	*/.byte 0x89,0xD1
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 11fa 87 df 
;/	xchg	%esi,%eax
/*	xchg	%esi,%eax	# 11fc 	*/.byte 0x96
;/	add	%rbp,%rdi
/*	add	%rbp,%rdi	# 11fd 	*/.byte 0x48,0x1,0xEF
;/	add	%rbp,%rsi
/*	add	%rbp,%rsi	# 1200 	*/.byte 0x48,0x1,0xEE
;/	repz,
	repz		# 1203 f3 
;/	$a4 C, \ movsb	%ds:(%rsi),%es:(%rdi)
	movsb	%ds:(%rsi),%es:(%rdi)		# 1204 a4 
;/	sub	%rbp,%rsi
/*	sub	%rbp,%rsi	# 1205 	*/.byte 0x48,0x29,0xEE
;/	xchg	%esi,%eax
/*	xchg	%esi,%eax	# 1208 	*/.byte 0x96
;/	xchg	%ebx,%edi
	xchg	%edi,%ebx	# 1209 87 df 
;/	mov	(%rsi,%rbp),%eax
/*	mov	(%rsi,%rbp,1),%eax	# 120b 	*/.byte 0x8B,0x4,0x2E
;/	add	$4,%esi
/*	add	$0x04,%esi	# 120e 	*/.byte 0x83,0xC6,0x4
;/	NEXT
	ret		# 1211 c3 
;/END-CODE
;/
;/
;/CODE (?DO)
;/	pop %rdx	\ return address and discard it


cbigqueDOcend:
	pop	%rdx	# 1212 5a 
;/	mov (%rsi,%rbp),%ebx
/*	mov	(%rsi,%rbp,1),%ebx	# 1213 	*/.byte 0x8B,0x1C,0x2E
;/
;/	cmp %ebx,%eax	\ index = limit
/*	cmp	%ebx,%eax	# 1216 	*/.byte 0x39,0xD8
;/	je     0f
	jz	cbigqueDOcend+0x20 	# 1218 74 18 
;/
;/	 xor $0x80000000,%ebx
/*	xor	$-0x80000000,%ebx	# 121a 	*/.byte 0x81,0xF3,0x0,0x0,0x0,0x80
;/	 sub %ebx,%eax
/*	sub	%ebx,%eax	# 1220 	*/.byte 0x29,0xD8
;/	 push %rbx
	Push	%rbx	# 1222 53 
;/	 push %rax
	Push	%rax	# 1223 50 
;/
;/	mov 4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 1224 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add $8, %rsi
/*	add	$0x08,%rsi	# 1228 	*/.byte 0x48,0x83,0xC6,0x8
;/
;/	 add $2, %rdx
/*	add	$0x02,%rdx	# 122c 	*/.byte 0x48,0x83,0xC2,0x2
;/	 jmp %rdx
/*	jmp	*%rdx	# 1230 	*/.byte 0xFF,0xE2
;/
;/0:	mov 4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 1232 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add $8, %rsi
/*	add	$0x08,%rsi	# 1236 	*/.byte 0x48,0x83,0xC6,0x8
;/
;/	movzwl (%rdx),%ebx
/*	movzw	(%rdx),%ebx	# 123a 	*/.byte 0xF,0xB7,0x1A
;/	add %rbx, %rdx
/*	add	%rbx,%rdx	# 123d 	*/.byte 0x48,0x1,0xDA
;/	jmp %rdx
/*	jmp	*%rdx	# 1240 	*/.byte 0xFF,0xE2
;/
;/END-CODE
;/
;/
;/CODE (LEAVE)
;/	pop %rdx	\ return address and discard it


cbigLEAVEcend:
	pop	%rdx	# 1242 5a 
;/	lea	0x10(%rsp),%rsp
/*	lea	0x10(%rsp),%rsp	# 1243 	*/.byte 0x48,0x8D,0x64,0x24,0x10
;/	movzwl (%rdx),%ebx
/*	movzw	(%rdx),%ebx	# 1248 	*/.byte 0xF,0xB7,0x1A
;/	add %rbx, %rdx
/*	add	%rbx,%rdx	# 124b 	*/.byte 0x48,0x1,0xDA
;/	jmp %rdx
/*	jmp	*%rdx	# 124e 	*/.byte 0xFF,0xE2
;/
;/END-CODE
;/
;/CODE (DO)
;/	pop %rdx	\ return address and discard it


cbigDOcend:
	pop	%rdx	# 1250 5a 
;/	mov (%rsi,%rbp),%ebx
/*	mov	(%rsi,%rbp,1),%ebx	# 1251 	*/.byte 0x8B,0x1C,0x2E
;/	xor $0x80000000,%ebx
/*	xor	$-0x80000000,%ebx	# 1254 	*/.byte 0x81,0xF3,0x0,0x0,0x0,0x80
;/	sub %ebx,%eax
/*	sub	%ebx,%eax	# 125a 	*/.byte 0x29,0xD8
;/	push %rbx
	Push	%rbx	# 125c 53 
;/	push %rax
	Push	%rax	# 125d 50 
;/
;/	mov 4(%rsi,%rbp),%eax
/*	mov	0x04(%rsi,%rbp,1),%eax	# 125e 	*/.byte 0x8B,0x44,0x2E,0x4
;/	add $8, %rsi
/*	add	$0x08,%rsi	# 1262 	*/.byte 0x48,0x83,0xC6,0x8
;/	jmp %rdx
/*	jmp	*%rdx	# 1266 	*/.byte 0xFF,0xE2
;/
;/END-CODE
;/
;/CODE UNLOOP
;/        pop     %rdx	\ return address and discard it


UNLOOP:
	pop	%rdx	# 1268 5a 
;/	lea	0x10(%rsp),%rsp
/*	lea	0x10(%rsp),%rsp	# 1269 	*/.byte 0x48,0x8D,0x64,0x24,0x10
;/	jmp	%rdx
/*	jmp	*%rdx	# 126e 	*/.byte 0xFF,0xE2
;/END-CODE
;/
;/CODE HANDLER_PUSH
;/	pop %rdx


HANDLER_PUSH:
	pop	%rdx	# 1270 5a 
;/	push HANDLER(%rbp)
/*	push	0xB03(%rbp)	# 1271 	*/.byte 0xFF,0xB5,0x3,0xB,0x0,0x0
;/	jmp %rdx
/*	jmp	*%rdx	# 1277 	*/.byte 0xFF,0xE2
;/END-CODE
;/
;/CODE HANDLER_POP
;/	pop %rdx


HANDLER_POP:
	pop	%rdx	# 1279 5a 
;/	pop HANDLER(%rbp)
	.byte	0x8F	# 127a 8f 
	test	(%rbx),%eax	# 127b 85 3 
/*	or	(%rax),%eax	# 127d 	*/.byte 0xB,0x0
/*	add	%bh,%bh	# 127f 	*/.byte 0x0,0xFF
;/	jmp %rdx
	loop	NAMEgreatF+0x39 	# 1281 e2 5a 
;/END-CODE
;/
;/CODE RP>HANDLER
;/	pop %rdx


;/	mov %rsp,HANDLER(%rbp)
/*	mov	%rsp,0xB03(%rbp)	# 1283 	*/.byte 0x48,0x89,0xA5,0x3,0xB,0x0,0x0
;/	jmp %rdx
/*	jmp	*%rdx	# 128a 	*/.byte 0xFF,0xE2
;/END-CODE
;/
;/CODE HANDLER>RP
;/	pop %rdx


HANDLERgreatRP:
	pop	%rdx	# 128c 5a 
;/	mov HANDLER(%rbp),%rsp
/*	mov	0xB03(%rbp),%rsp	# 128d 	*/.byte 0x48,0x8B,0xA5,0x3,0xB,0x0,0x0
;/	jmp %rdx
/*	jmp	*%rdx	# 1294 	*/.byte 0xFF,0xE2
;/END-CODE
;/
;/CODE CDR
;/     	mov    -4(%rax,%rbp),%eax


CDR:
/*	mov	-0x04(%rax,%rbp,1),%eax	# 1296 	*/.byte 0x8B,0x44,0x28,0xFC
;/	NEXT
	ret		# 129a c3 
;/END-CODE
;/
;/CODE NAME>C
;/	sub    $0xc,%eax


NAMEgreatC:
/*	sub	$0x0C,%eax	# 129b 	*/.byte 0x83,0xE8,0xC
;/	NEXT
	ret		# 129e c3 
;/END-CODE
;/
;/CODE NAME>
;/	mov    -0xc(%rax,%rbp),%eax


NAMEgreat:
/*	mov	-0x0C(%rax,%rbp,1),%eax	# 129f 	*/.byte 0x8B,0x44,0x28,0xF4
;/	NEXT
	ret		# 12a3 c3 
;/END-CODE
;/
;/CODE NAME>F
;/	sub    $8,%eax


NAMEgreatF:
/*	sub	$0x08,%eax	# 12a4 	*/.byte 0x83,0xE8,0x8
;/	NEXT
	ret		# 12a7 c3 
;/
;/END-CODE
;/
;/
