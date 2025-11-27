	.file	"s-UTM.c"
	.intel_syntax noprefix
	.data
	.align 16
STATES$:
	.ascii "1\0"
	.ascii "2\0"
	.ascii "3\0"
	.ascii "4\0"
	.ascii "5\0"
	.ascii "6\0"
	.ascii "7\0"
	.ascii "8\0"
	.ascii "9\0"
	.ascii "A\0"
	.ascii "B\0"
	.ascii "C\0"
	.ascii "D\0"
	.ascii "E\0"
	.ascii "F\0"
S$:
	.ascii "0\0"
	.ascii "1\0"
M$:
	.ascii "L\0"
	.ascii "R\0"
	.align 16
DOMOVE$:
	.ascii "L1\0"
	.ascii "L2\0"
	.ascii "L3\0"
	.ascii "R1\0"
	.ascii "R2\0"
	.ascii "R3\0"
	.align 16
DOWRITE$:
	.ascii "01\0"
	.ascii "02\0"
	.ascii "03\0"
	.ascii "11\0"
	.ascii "12\0"
	.ascii "13\0"
	.text
	.globl	READTAPE
	.def	READTAPE;	.scl	2;	.type	32;	.endef
READTAPE:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 96
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	lea	rax, -48[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
.L2:
	mov	rax, QWORD PTR 24[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_StrMid
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR -8[rbp]
	lea	rax, -48[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	nop
.L3:
	lea	rax, -48[rbp]
	mov	rcx, rax
	call	fb_StrAllocTempResult
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	leave
	ret
	.globl	WRITETAPE
	.def	WRITETAPE;	.scl	2;	.type	32;	.endef
WRITETAPE:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 32
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
.L6:
	mov	rdx, QWORD PTR 32[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	r9, rdx
	mov	r8d, 1
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_StrAssignMid
	nop
	leave
	ret
.L7:
	.section .rdata,"dr"
.LC0:
	.ascii "sestupla(\0"
.LC1:
	.ascii ")=\0"
	.text
	.globl	PRINTUTMSESTUPLES
	.def	PRINTUTMSESTUPLES;	.scl	2;	.type	32;	.endef
PRINTUTMSESTUPLES:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 112
	mov	QWORD PTR 16[rbp], rcx
.L9:
	mov	QWORD PTR -8[rbp], 1
.L10:
	mov	edx, 9
	lea	rcx, .LC0[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -8[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 2
	lea	rcx, .LC1[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR -24[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR -32[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -48[rbp], rax
	mov	rax, QWORD PTR -48[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 4
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -56[rbp], rax
	mov	rax, QWORD PTR -56[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 2
	mov	edx, 5
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -64[rbp], rax
	mov	rax, QWORD PTR -64[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 7
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
.L11:
	add	QWORD PTR -8[rbp], 1
.L12:
	cmp	QWORD PTR -8[rbp], 26
	jg	.L15
	jmp	.L10
.L13:
.L14:
.L15:
	nop
	leave
	ret
	.section .rdata,"dr"
.LC2:
	.ascii "\0"
.LC3:
	.ascii "'\0"
	.text
	.globl	LOADTMINPUTTAPE
	.def	LOADTMINPUTTAPE;	.scl	2;	.type	32;	.endef
LOADTMINPUTTAPE:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 192
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR -80[rbp], 0
.L17:
	lea	rax, -112[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rcx, rax
	call	fb_FileExists
	mov	DWORD PTR -12[rbp], eax
	cmp	DWORD PTR -12[rbp], 0
	je	.L39
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rcx, rax
	call	fb_FileLen
	mov	QWORD PTR -24[rbp], rax
	cmp	QWORD PTR -24[rbp], 0
	jle	.L40
	mov	DWORD PTR 40[rsp], 0
	mov	DWORD PTR 32[rsp], 1
	mov	r9d, 0
	mov	r8d, 0
	mov	edx, 2
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_FileOpen
.L22:
	mov	ecx, 1
	call	fb_FileEof
	mov	DWORD PTR -28[rbp], eax
	cmp	DWORD PTR -28[rbp], -1
	je	.L41
	lea	rax, -112[rbp]
	mov	r9d, 0
	mov	r8, -1
	mov	rdx, rax
	mov	ecx, 1
	call	fb_FileLineInput
	lea	rax, -112[rbp]
	mov	r9d, 1
	lea	r8, .LC2[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -32[rbp], eax
	mov	edx, 1
	lea	rcx, .LC3[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -40[rbp], rax
	lea	rax, -112[rbp]
	mov	edx, 1
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -48[rbp], rax
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -48[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	ecx, 1
	call	fb_StrInstr
	mov	QWORD PTR -56[rbp], rax
	cmp	DWORD PTR -32[rbp], 0
	setne	al
	movzx	eax, al
	neg	eax
	mov	edx, eax
	cmp	QWORD PTR -56[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	and	eax, edx
	test	eax, eax
	je	.L42
	mov	QWORD PTR -8[rbp], 1
.L27:
	lea	rax, -144[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rdx, QWORD PTR -8[rbp]
	lea	rax, -112[rbp]
	mov	r8d, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -64[rbp], rax
	mov	rdx, QWORD PTR -64[rbp]
	lea	rax, -144[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -72[rbp], rax
	lea	rcx, -144[rbp]
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	WRITETAPE
	lea	rax, -144[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L28:
	add	QWORD PTR -8[rbp], 1
.L29:
	cmp	QWORD PTR -8[rbp], 255
	jg	.L43
	jmp	.L27
.L30:
.L26:
.L42:
	nop
.L31:
	jmp	.L22
.L41:
	nop
	jmp	.L24
.L43:
	nop
.L24:
	mov	ecx, 1
	call	fb_FileClose
	nop
.L32:
	nop
.L34:
	mov	QWORD PTR -80[rbp], -1
	lea	rax, -112[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L33
.L40:
	nop
.L21:
	mov	QWORD PTR -80[rbp], 0
	lea	rax, -112[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L33
.L39:
	nop
.L19:
	mov	QWORD PTR -80[rbp], 0
	lea	rax, -112[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	nop
.L33:
	mov	rax, QWORD PTR -80[rbp]
	leave
	ret
	.section .rdata,"dr"
.LC4:
	.ascii "&H\0"
	.text
	.globl	ENCODECONFIGURATION
	.def	ENCODECONFIGURATION;	.scl	2;	.type	32;	.endef
ENCODECONFIGURATION:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 304
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
.L45:
	mov	QWORD PTR -120[rbp], 0
	mov	QWORD PTR -128[rbp], 0
	mov	rax, QWORD PTR 32[rbp]
	mov	r9d, 2
	lea	r8, S$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -20[rbp], eax
	cmp	DWORD PTR -20[rbp], 0
	jne	.L63
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR -120[rbp], rax
	lea	rax, -160[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rdx, QWORD PTR 24[rbp]
	lea	rax, -160[rbp]
	mov	QWORD PTR 32[rsp], -1
	mov	r9, rdx
	mov	r8d, 3
	lea	rdx, .LC4[rip]
	mov	rcx, rax
	call	fb_StrConcat
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR -32[rbp]
	mov	rcx, rax
	call	fb_VALINT
	mov	DWORD PTR -36[rbp], eax
	mov	eax, DWORD PTR -36[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	add	rax, 1
	mov	QWORD PTR -128[rbp], rax
	mov	rax, QWORD PTR -120[rbp]
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR -120[rbp]
	mov	rax, QWORD PTR -128[rbp]
	add	rax, rdx
	sub	rax, 1
	mov	QWORD PTR -48[rbp], rax
	jmp	.L48
.L61:
.L49:
	lea	rax, -192[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -192[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -56[rbp], rax
	lea	rdx, -192[rbp]
	mov	rax, QWORD PTR -8[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, S$[rip+2]
	lea	rdx, -192[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -64[rbp], rax
	lea	rax, -192[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L50:
	add	QWORD PTR -8[rbp], 1
.L48:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -48[rbp]
	jg	.L64
	jmp	.L61
.L51:
.L63:
	nop
.L47:
	lea	rdx, S$[rip+2]
	mov	rax, QWORD PTR 32[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -68[rbp], eax
	cmp	DWORD PTR -68[rbp], 0
	jne	.L65
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR -120[rbp], rax
	lea	rax, -224[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rdx, QWORD PTR 24[rbp]
	lea	rax, -224[rbp]
	mov	QWORD PTR 32[rsp], -1
	mov	r9, rdx
	mov	r8d, 3
	lea	rdx, .LC4[rip]
	mov	rcx, rax
	call	fb_StrConcat
	mov	QWORD PTR -80[rbp], rax
	mov	rax, QWORD PTR -80[rbp]
	mov	rcx, rax
	call	fb_VALINT
	mov	DWORD PTR -84[rbp], eax
	mov	eax, DWORD PTR -84[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	add	rax, 2
	mov	QWORD PTR -128[rbp], rax
	mov	rax, QWORD PTR -120[rbp]
	mov	QWORD PTR -16[rbp], rax
	mov	rdx, QWORD PTR -120[rbp]
	mov	rax, QWORD PTR -128[rbp]
	add	rax, rdx
	sub	rax, 1
	mov	QWORD PTR -96[rbp], rax
	jmp	.L54
.L66:
	nop
.L55:
	lea	rax, -256[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -256[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -104[rbp], rax
	lea	rdx, -256[rbp]
	mov	rax, QWORD PTR -16[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, S$[rip+2]
	lea	rdx, -256[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -112[rbp], rax
	lea	rax, -256[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L56:
	add	QWORD PTR -16[rbp], 1
.L54:
	mov	rax, QWORD PTR -16[rbp]
	cmp	rax, QWORD PTR -96[rbp]
	jle	.L66
	jmp	.L58
.L57:
.L52:
.L64:
	nop
	jmp	.L58
.L65:
	nop
.L58:
	mov	rdx, QWORD PTR -120[rbp]
	mov	rax, QWORD PTR -128[rbp]
	add	rdx, rax
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	nop
	leave
	ret
.L59:
	.globl	ENCODEACTION
	.def	ENCODEACTION;	.scl	2;	.type	32;	.endef
ENCODEACTION:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 432
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
.L68:
	mov	QWORD PTR -216[rbp], 0
	mov	QWORD PTR -224[rbp], 0
	mov	rax, QWORD PTR 24[rbp]
	mov	r9d, 2
	lea	r8, S$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -12[rbp], eax
	cmp	DWORD PTR -12[rbp], 0
	jne	.L83
	lea	rax, -256[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR -24[rbp]
	mov	rdx, rax
	mov	ecx, 1
	call	fb_StrFill2
	mov	QWORD PTR -32[rbp], rax
	mov	rdx, QWORD PTR -32[rbp]
	lea	rax, -256[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -256[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, -256[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 1[rax]
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L70
.L83:
	nop
.L70:
	lea	rdx, S$[rip+2]
	mov	rax, QWORD PTR 24[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -44[rbp], eax
	cmp	DWORD PTR -44[rbp], 0
	jne	.L84
	lea	rax, -288[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -56[rbp], rax
	mov	rax, QWORD PTR -56[rbp]
	mov	rdx, rax
	mov	ecx, 2
	call	fb_StrFill2
	mov	QWORD PTR -64[rbp], rax
	mov	rdx, QWORD PTR -64[rbp]
	lea	rax, -288[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -288[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, -288[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 2[rax]
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L72
.L84:
	nop
.L72:
	mov	rax, QWORD PTR 24[rbp]
	mov	r9d, 2
	lea	r8, M$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -76[rbp], eax
	cmp	DWORD PTR -76[rbp], 0
	jne	.L85
	lea	rax, -320[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR -88[rbp]
	mov	rdx, rax
	mov	ecx, 3
	call	fb_StrFill2
	mov	QWORD PTR -96[rbp], rax
	mov	rdx, QWORD PTR -96[rbp]
	lea	rax, -320[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -104[rbp], rax
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -320[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, -320[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 3[rax]
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L74
.L85:
	nop
.L74:
	lea	rdx, M$[rip+2]
	mov	rax, QWORD PTR 24[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -108[rbp], eax
	cmp	DWORD PTR -108[rbp], 0
	jne	.L86
	lea	rax, -352[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -120[rbp], rax
	mov	rax, QWORD PTR -120[rbp]
	mov	rdx, rax
	mov	ecx, 4
	call	fb_StrFill2
	mov	QWORD PTR -128[rbp], rax
	mov	rdx, QWORD PTR -128[rbp]
	lea	rax, -352[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -136[rbp], rax
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -352[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, -352[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 4[rax]
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L76
.L86:
	nop
.L76:
	mov	rax, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR -216[rbp], rax
	lea	rax, -208[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rdx, QWORD PTR 32[rbp]
	lea	rax, -208[rbp]
	mov	QWORD PTR 32[rsp], -1
	mov	r9, rdx
	mov	r8d, 3
	lea	rdx, .LC4[rip]
	mov	rcx, rax
	call	fb_StrConcat
	mov	QWORD PTR -144[rbp], rax
	mov	rax, QWORD PTR -144[rbp]
	mov	rcx, rax
	call	fb_VALINT
	mov	DWORD PTR -148[rbp], eax
	mov	eax, DWORD PTR -148[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	mov	QWORD PTR -224[rbp], rax
	mov	rax, QWORD PTR -216[rbp]
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR -216[rbp]
	mov	rax, QWORD PTR -224[rbp]
	add	rax, rdx
	sub	rax, 1
	mov	QWORD PTR -160[rbp], rax
	jmp	.L77
.L87:
	nop
.L78:
	lea	rax, -384[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -384[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -168[rbp], rax
	lea	rdx, -384[rbp]
	mov	rax, QWORD PTR -8[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, S$[rip+2]
	lea	rdx, -384[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -176[rbp], rax
	lea	rax, -384[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L79:
	add	QWORD PTR -8[rbp], 1
.L77:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -160[rbp]
	jle	.L87
.L80:
	mov	rdx, QWORD PTR -216[rbp]
	mov	rax, QWORD PTR -224[rbp]
	add	rdx, rax
	mov	rax, QWORD PTR 40[rbp]
	mov	QWORD PTR [rax], rdx
	nop
	leave
	ret
.L81:
	.globl	ENCODESEPARATOR
	.def	ENCODESEPARATOR;	.scl	2;	.type	32;	.endef
ENCODESEPARATOR:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 96
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
.L89:
	lea	rax, -48[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rax, -48[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	lea	r8, S$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR 24[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -48[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	WRITETAPE
	lea	rax, -48[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAssign
	mov	QWORD PTR -16[rbp], rax
	lea	rax, -48[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	mov	rax, QWORD PTR 24[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 1[rax]
	mov	rax, QWORD PTR 24[rbp]
	mov	QWORD PTR [rax], rdx
	nop
	leave
	ret
.L90:
	.globl	ENCODEQUADRUPLE
	.def	ENCODEQUADRUPLE;	.scl	2;	.type	32;	.endef
ENCODEQUADRUPLE:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 32
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
.L92:
	mov	rcx, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR 32[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	r9, rcx
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	ENCODECONFIGURATION
	mov	rcx, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR 48[rbp]
	mov	rax, QWORD PTR 40[rbp]
	mov	r9, rcx
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	ENCODEACTION
	mov	rax, QWORD PTR 56[rbp]
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	ENCODESEPARATOR
	nop
	leave
	ret
.L93:
	.section .rdata,"dr"
.LC5:
	.ascii "quadruple(\0"
.LC6:
	.ascii ") = \0"
.LC7:
	.ascii " \0"
	.text
	.globl	LOADQUADRUPLES
	.def	LOADQUADRUPLES;	.scl	2;	.type	32;	.endef
LOADQUADRUPLES:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 544
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR -280[rbp], 0
.L95:
	lea	rax, -304[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	QWORD PTR -312[rbp], 1
	mov	QWORD PTR -8[rbp], 1
	lea	rax, -320[rbp]
	mov	WORD PTR [rax], 0
	lea	rax, -336[rbp]
	mov	WORD PTR [rax], 0
	lea	rax, -352[rbp]
	mov	WORD PTR [rax], 0
	lea	rax, -368[rbp]
	mov	WORD PTR [rax], 0
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rcx, rax
	call	fb_FileExists
	mov	DWORD PTR -12[rbp], eax
	cmp	DWORD PTR -12[rbp], 0
	je	.L113
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rcx, rax
	call	fb_FileLen
	mov	QWORD PTR -24[rbp], rax
	cmp	QWORD PTR -24[rbp], 0
	jle	.L114
	mov	DWORD PTR 40[rsp], 0
	mov	DWORD PTR 32[rsp], 1
	mov	r9d, 0
	mov	r8d, 0
	mov	edx, 2
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_FileOpen
.L100:
	mov	ecx, 1
	call	fb_FileEof
	mov	DWORD PTR -28[rbp], eax
	cmp	DWORD PTR -28[rbp], -1
	je	.L115
	lea	rax, -304[rbp]
	mov	r9d, 0
	mov	r8, -1
	mov	rdx, rax
	mov	ecx, 1
	call	fb_FileLineInput
	lea	rax, -304[rbp]
	mov	r9d, 1
	lea	r8, .LC2[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -32[rbp], eax
	mov	edx, 1
	lea	rcx, .LC3[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -40[rbp], rax
	lea	rax, -304[rbp]
	mov	edx, 8
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -48[rbp], rax
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -48[rbp]
	mov	r8, rdx
	mov	rdx, rax
	mov	ecx, 1
	call	fb_StrInstr
	mov	QWORD PTR -56[rbp], rax
	cmp	DWORD PTR -32[rbp], 0
	setne	al
	movzx	eax, al
	neg	eax
	mov	edx, eax
	cmp	QWORD PTR -56[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	and	eax, edx
	test	eax, eax
	je	.L116
	lea	rax, -304[rbp]
	mov	edx, 4
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -64[rbp], rax
	mov	rax, QWORD PTR -64[rbp]
	mov	r8d, 1
	mov	edx, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -72[rbp], rax
	mov	rdx, QWORD PTR -72[rbp]
	lea	rax, -320[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -80[rbp], rax
	lea	rax, -304[rbp]
	mov	edx, 4
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR -88[rbp]
	mov	r8d, 1
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -96[rbp], rax
	mov	rdx, QWORD PTR -96[rbp]
	lea	rax, -336[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -104[rbp], rax
	lea	rax, -304[rbp]
	mov	edx, 4
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -112[rbp], rax
	mov	rax, QWORD PTR -112[rbp]
	mov	r8d, 1
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -120[rbp], rax
	mov	rdx, QWORD PTR -120[rbp]
	lea	rax, -352[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -128[rbp], rax
	lea	rax, -304[rbp]
	mov	edx, 4
	mov	rcx, rax
	call	fb_LEFT
	mov	QWORD PTR -136[rbp], rax
	mov	rax, QWORD PTR -136[rbp]
	mov	r8d, 1
	mov	edx, 4
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -144[rbp], rax
	mov	rdx, QWORD PTR -144[rbp]
	lea	rax, -368[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -152[rbp], rax
	mov	edx, 10
	lea	rcx, .LC5[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -160[rbp], rax
	mov	rax, QWORD PTR -160[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -8[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 4
	lea	rcx, .LC6[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -168[rbp], rax
	mov	rax, QWORD PTR -168[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -320[rbp]
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -176[rbp], rax
	mov	rax, QWORD PTR -176[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -336[rbp]
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -184[rbp], rax
	mov	rax, QWORD PTR -184[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -352[rbp]
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -192[rbp], rax
	mov	rax, QWORD PTR -192[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -368[rbp]
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -200[rbp], rax
	mov	rax, QWORD PTR -200[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -496[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, -368[rbp]
	lea	rax, -496[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -208[rbp], rax
	lea	rax, -464[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, -352[rbp]
	lea	rax, -464[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -216[rbp], rax
	lea	rax, -432[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, -336[rbp]
	lea	rax, -432[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -224[rbp], rax
	lea	rax, -400[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, -320[rbp]
	lea	rax, -400[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -232[rbp], rax
	lea	r9, -464[rbp]
	lea	r8, -432[rbp]
	lea	rdx, -400[rbp]
	mov	rax, QWORD PTR 24[rbp]
	lea	rcx, -312[rbp]
	mov	QWORD PTR 40[rsp], rcx
	lea	rcx, -496[rbp]
	mov	QWORD PTR 32[rsp], rcx
	mov	rcx, rax
	call	ENCODEQUADRUPLE
	lea	rdx, -496[rbp]
	lea	rax, -368[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -240[rbp], rax
	lea	rdx, -464[rbp]
	lea	rax, -352[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -248[rbp], rax
	lea	rdx, -432[rbp]
	lea	rax, -336[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -256[rbp], rax
	lea	rdx, -400[rbp]
	lea	rax, -320[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -264[rbp], rax
	lea	rax, -496[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -464[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -432[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -400[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	add	QWORD PTR -8[rbp], 1
	jmp	.L100
.L104:
.L116:
	nop
.L105:
	jmp	.L100
.L115:
	nop
.L102:
	mov	ecx, 1
	call	fb_FileClose
	nop
.L106:
	nop
.L108:
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, 1
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 1
	lea	rcx, .LC7[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -272[rbp], rax
	mov	rax, QWORD PTR -272[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, 1
	mov	QWORD PTR -280[rbp], rax
	lea	rax, -304[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L107
.L114:
	nop
.L99:
	mov	QWORD PTR -280[rbp], 0
	lea	rax, -304[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L107
.L113:
	nop
.L97:
	mov	QWORD PTR -280[rbp], 0
	lea	rax, -304[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	nop
.L107:
	mov	rax, QWORD PTR -280[rbp]
	leave
	ret
	.globl	ENCODETMCONFIGURATION
	.def	ENCODETMCONFIGURATION;	.scl	2;	.type	32;	.endef
ENCODETMCONFIGURATION:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 48
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
.L118:
	mov	QWORD PTR -8[rbp], 1
	lea	rcx, -8[rbp]
	mov	rdx, QWORD PTR 32[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	r9, rcx
	mov	r8, rdx
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	ENCODECONFIGURATION
	lea	rax, -8[rbp]
	mov	rdx, rax
	mov	rcx, QWORD PTR 16[rbp]
	call	ENCODESEPARATOR
	nop
	leave
	ret
.L119:
	.section .rdata,"dr"
.LC8:
	.ascii "UTM error! T1 is read only\0"
	.text
	.globl	DOACTION
	.def	DOACTION;	.scl	2;	.type	32;	.endef
DOACTION:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 368
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
.L121:
	mov	r8d, 2
	mov	edx, 5
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_StrMid
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR -8[rbp]
	lea	rax, -192[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -16[rbp], rax
	mov	r8d, 1
	mov	edx, 7
	mov	rcx, QWORD PTR 16[rbp]
	call	fb_StrMid
	mov	QWORD PTR -24[rbp], rax
	mov	rdx, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -32[rbp], rax
	lea	rax, -192[rbp]
	mov	r9d, 3
	lea	r8, DOMOVE$[rip]
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -36[rbp], eax
	cmp	DWORD PTR -36[rbp], 0
	jne	.L158
	mov	rax, QWORD PTR 48[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -1[rax]
	mov	rax, QWORD PTR 48[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L158:
	nop
.L123:
	lea	rdx, DOMOVE$[rip+3]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -40[rbp], eax
	cmp	DWORD PTR -40[rbp], 0
	jne	.L159
	mov	rax, QWORD PTR 56[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -1[rax]
	mov	rax, QWORD PTR 56[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L159:
	nop
.L126:
	lea	rdx, DOMOVE$[rip+6]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -44[rbp], eax
	cmp	DWORD PTR -44[rbp], 0
	jne	.L160
	mov	rax, QWORD PTR 64[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, -1[rax]
	mov	rax, QWORD PTR 64[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L160:
	nop
.L128:
	lea	rdx, DOMOVE$[rip+9]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -48[rbp], eax
	cmp	DWORD PTR -48[rbp], 0
	jne	.L161
	mov	rax, QWORD PTR 48[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 1[rax]
	mov	rax, QWORD PTR 48[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L161:
	nop
.L130:
	lea	rdx, DOMOVE$[rip+12]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -52[rbp], eax
	cmp	DWORD PTR -52[rbp], 0
	jne	.L162
	mov	rax, QWORD PTR 56[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 1[rax]
	mov	rax, QWORD PTR 56[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L162:
	nop
.L132:
	lea	rdx, DOMOVE$[rip+15]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -56[rbp], eax
	cmp	DWORD PTR -56[rbp], 0
	jne	.L163
	mov	rax, QWORD PTR 64[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, 1[rax]
	mov	rax, QWORD PTR 64[rbp]
	mov	QWORD PTR [rax], rdx
	jmp	.L124
.L163:
	nop
.L134:
	lea	rax, -192[rbp]
	mov	r9d, 3
	lea	r8, DOWRITE$[rip]
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -60[rbp], eax
	cmp	DWORD PTR -60[rbp], 0
	jne	.L164
	mov	edx, 26
	lea	rcx, .LC8[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	jmp	.L124
.L164:
	nop
.L136:
	lea	rdx, DOWRITE$[rip+3]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -76[rbp], eax
	cmp	DWORD PTR -76[rbp], 0
	jne	.L165
	lea	rax, -224[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rax, -224[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	lea	r8, S$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR [rax]
	lea	rcx, -224[rbp]
	mov	rax, QWORD PTR 32[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	WRITETAPE
	lea	rax, -224[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAssign
	mov	QWORD PTR -96[rbp], rax
	lea	rax, -224[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L170
.L165:
	nop
.L138:
	lea	rdx, DOWRITE$[rip+6]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -100[rbp], eax
	cmp	DWORD PTR -100[rbp], 0
	jne	.L166
	lea	rax, -256[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rax, -256[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	lea	r8, S$[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -112[rbp], rax
	mov	rax, QWORD PTR 64[rbp]
	mov	rdx, QWORD PTR [rax]
	lea	rcx, -256[rbp]
	mov	rax, QWORD PTR 40[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	WRITETAPE
	lea	rax, -256[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAssign
	mov	QWORD PTR -120[rbp], rax
	lea	rax, -256[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L170
.L166:
	nop
.L140:
	lea	rdx, DOWRITE$[rip+9]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -124[rbp], eax
	cmp	DWORD PTR -124[rbp], 0
	jne	.L167
	mov	edx, 26
	lea	rcx, .LC8[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -136[rbp], rax
	mov	rax, QWORD PTR -136[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	jmp	.L124
.L167:
	nop
.L142:
	lea	rdx, DOWRITE$[rip+12]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -140[rbp], eax
	cmp	DWORD PTR -140[rbp], 0
	jne	.L168
	lea	rax, -288[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -288[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -152[rbp], rax
	mov	rax, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR [rax]
	lea	rcx, -288[rbp]
	mov	rax, QWORD PTR 32[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	WRITETAPE
	lea	rax, S$[rip+2]
	lea	rdx, -288[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -160[rbp], rax
	lea	rax, -288[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L170
.L168:
	nop
.L144:
	lea	rdx, DOWRITE$[rip+15]
	lea	rax, -192[rbp]
	mov	r9d, 3
	mov	r8, rdx
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -164[rbp], eax
	cmp	DWORD PTR -164[rbp], 0
	jne	.L169
	lea	rax, -320[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -320[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -176[rbp], rax
	mov	rax, QWORD PTR 64[rbp]
	mov	rdx, QWORD PTR [rax]
	lea	rcx, -320[rbp]
	mov	rax, QWORD PTR 40[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	WRITETAPE
	lea	rax, S$[rip+2]
	lea	rdx, -320[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -184[rbp], rax
	lea	rax, -320[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	jmp	.L170
.L146:
.L169:
	nop
.L124:
.L170:
	nop
	leave
	ret
	.section .rdata,"dr"
.LC9:
	.ascii "*\0"
	.text
	.globl	RUNUTM
	.def	RUNUTM;	.scl	2;	.type	32;	.endef
RUNUTM:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 272
	mov	QWORD PTR 16[rbp], rcx
	mov	QWORD PTR 24[rbp], rdx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
	mov	BYTE PTR -165[rbp], 0
.L172:
	mov	rax, QWORD PTR 56[rbp]
	mov	rax, QWORD PTR [rax]
	cmp	rax, 1024
	jne	.L185
	mov	rax, QWORD PTR 56[rbp]
	mov	QWORD PTR [rax], 1
	jmp	.L174
.L185:
	nop
.L174:
	mov	rax, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR 32[rbp]
	mov	rcx, rax
	call	READTAPE
	mov	QWORD PTR -16[rbp], rax
	mov	rdx, QWORD PTR -16[rbp]
	lea	rax, -176[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR 64[rbp]
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR 40[rbp]
	mov	rcx, rax
	call	READTAPE
	mov	QWORD PTR -32[rbp], rax
	mov	rdx, QWORD PTR -32[rbp]
	lea	rax, -192[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR 72[rbp]
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR 48[rbp]
	mov	rcx, rax
	call	READTAPE
	mov	QWORD PTR -48[rbp], rax
	mov	rdx, QWORD PTR -48[rbp]
	lea	rax, -208[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -56[rbp], rax
	mov	QWORD PTR -8[rbp], 1
.L175:
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -64[rbp], rax
	mov	rdx, QWORD PTR 24[rbp]
	mov	rax, QWORD PTR -64[rbp]
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -68[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -80[rbp], rax
	mov	rax, QWORD PTR -80[rbp]
	mov	r9d, 2
	lea	r8, .LC9[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -84[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -96[rbp], rax
	lea	rdx, -176[rbp]
	mov	rax, QWORD PTR -96[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -100[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -112[rbp], rax
	mov	rax, QWORD PTR -112[rbp]
	mov	r9d, 2
	lea	r8, .LC9[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -116[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 3
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -128[rbp], rax
	lea	rdx, -192[rbp]
	mov	rax, QWORD PTR -128[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -132[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 4
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -144[rbp], rax
	mov	rax, QWORD PTR -144[rbp]
	mov	r9d, 2
	lea	r8, .LC9[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -148[rbp], eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r8d, 1
	mov	edx, 4
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -160[rbp], rax
	lea	rdx, -208[rbp]
	mov	rax, QWORD PTR -160[rbp]
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -164[rbp], eax
	cmp	DWORD PTR -68[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	mov	edx, eax
	cmp	DWORD PTR -84[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	mov	ecx, eax
	cmp	DWORD PTR -100[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	or	eax, ecx
	and	edx, eax
	cmp	DWORD PTR -116[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	mov	ecx, eax
	cmp	DWORD PTR -132[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	or	eax, ecx
	and	edx, eax
	cmp	DWORD PTR -148[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	mov	ecx, eax
	cmp	DWORD PTR -164[rbp], 0
	sete	al
	movzx	eax, al
	neg	eax
	or	eax, ecx
	and	eax, edx
	test	eax, eax
	je	.L186
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, rdx
	add	rax, rax
	add	rax, rdx
	sal	rax, 3
	mov	rdx, rax
	mov	rax, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR [rax]
	add	rax, rdx
	mov	r10, rax
	mov	r8, QWORD PTR 48[rbp]
	mov	rcx, QWORD PTR 40[rbp]
	mov	rax, QWORD PTR 24[rbp]
	mov	rdx, QWORD PTR 72[rbp]
	mov	QWORD PTR 48[rsp], rdx
	mov	rdx, QWORD PTR 64[rbp]
	mov	QWORD PTR 40[rsp], rdx
	mov	rdx, QWORD PTR 56[rbp]
	mov	QWORD PTR 32[rsp], rdx
	mov	r9, r8
	mov	r8, rcx
	mov	rdx, rax
	mov	rcx, r10
	call	DOACTION
	mov	BYTE PTR -165[rbp], 1
	jmp	.L178
.L177:
.L179:
.L186:
	nop
.L180:
	add	QWORD PTR -8[rbp], 1
.L181:
	cmp	QWORD PTR -8[rbp], 26
	jg	.L182
	jmp	.L175
.L182:
	mov	BYTE PTR -165[rbp], 0
	nop
.L178:
	movzx	eax, BYTE PTR -165[rbp]
	leave
	ret
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC10:
	.ascii "111*R22\0"
.LC11:
	.ascii "21**R11\0"
.LC12:
	.ascii "110*L23\0"
.LC13:
	.ascii "311*R13\0"
.LC14:
	.ascii "301*L24\0"
.LC15:
	.ascii "101*L24\0"
.LC16:
	.ascii "401*L24\0"
.LC17:
	.ascii "400*R15\0"
.LC18:
	.ascii "500*R15\0"
.LC19:
	.ascii "510*R21\0"
.LC20:
	.ascii "100*R26\0"
.LC21:
	.ascii "600*R17\0"
.LC22:
	.ascii "710*038\0"
.LC23:
	.ascii "700*R19\0"
.LC24:
	.ascii "910*138\0"
.LC25:
	.ascii "900*R1A\0"
.LC26:
	.ascii "A10*L38\0"
.LC27:
	.ascii "A00*R1B\0"
.LC28:
	.ascii "B10*R38\0"
.LC29:
	.ascii "810012D\0"
.LC30:
	.ascii "810112C\0"
.LC31:
	.ascii "C111R2F\0"
.LC32:
	.ascii "F*0*12D\0"
.LC33:
	.ascii "D11*R2E\0"
.LC34:
	.ascii "E10*R1F\0"
.LC35:
	.ascii "D01*L24\0"
	.align 8
.LC36:
	.ascii "cablated UTM sestuples loaded.\0"
	.align 8
.LC37:
	.ascii "TM quadruples (encoded) on T1 loaded. \0"
.LC38:
	.ascii "TM input tape T3 loaded. \0"
.LC39:
	.ascii "step: \0"
.LC40:
	.ascii "T1:\0"
.LC41:
	.ascii "T2:\0"
.LC42:
	.ascii "T3:\0"
.LC43:
	.ascii "Q\0"
.LC44:
	.ascii "TM terminates after \0"
.LC45:
	.ascii " steps\0"
.LC46:
	.ascii "pT1,pT2,pT3:        \0"
.LC47:
	.ascii "Q,S1,S2,S3:         \0"
	.align 8
.LC48:
	.ascii "Errore! non c'e' un nastro di ingresso per la TM! ...controlla il file \0"
	.align 8
.LC49:
	.ascii "Errore! non ci sono quadruple per la TM! ...controlla il file \0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
main:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 1728
	mov	DWORD PTR 16[rbp], ecx
	mov	QWORD PTR 24[rbp], rdx
	call	__main
	mov	DWORD PTR -652[rbp], 0
	mov	rax, QWORD PTR 24[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, DWORD PTR 16[rbp]
	call	fb_Init
.L188:
	lea	rax, -688[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	call	fb_CurDir
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR -8[rbp]
	lea	rax, -688[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -16[rbp], rax
	mov	ecx, 1
	call	fb_Command
	mov	QWORD PTR -24[rbp], rax
	mov	rdx, QWORD PTR -24[rbp]
	lea	rax, -688[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrConcatAssign
	mov	QWORD PTR -32[rbp], rax
	lea	rax, -720[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	call	fb_CurDir
	mov	QWORD PTR -40[rbp], rax
	mov	rdx, QWORD PTR -40[rbp]
	lea	rax, -720[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -48[rbp], rax
	mov	ecx, 2
	call	fb_Command
	mov	QWORD PTR -56[rbp], rax
	mov	rdx, QWORD PTR -56[rbp]
	lea	rax, -720[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrConcatAssign
	mov	QWORD PTR -64[rbp], rax
	lea	rdx, -1408[rbp]
	lea	rax, -1344[rbp]
	sub	rax, 24
	mov	QWORD PTR [rdx], rax
	lea	rax, -1408[rbp]
	add	rax, 8
	lea	rdx, -1344[rbp]
	mov	QWORD PTR [rax], rdx
	lea	rax, -1408[rbp]
	add	rax, 16
	mov	QWORD PTR [rax], 624
	lea	rax, -1408[rbp]
	add	rax, 24
	mov	QWORD PTR [rax], 24
	lea	rax, -1408[rbp]
	add	rax, 32
	mov	QWORD PTR [rax], 1
	lea	rax, -1408[rbp]
	add	rax, 40
	mov	QWORD PTR [rax], 26
	lea	rax, -1408[rbp]
	add	rax, 48
	mov	QWORD PTR [rax], 1
	lea	rax, -1408[rbp]
	add	rax, 56
	mov	QWORD PTR [rax], 26
	lea	rax, -1344[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC10[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -72[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 24
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC11[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -80[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 48
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC12[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -88[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 72
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC13[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -96[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 96
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC14[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -104[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 120
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC15[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -112[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 144
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC16[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -120[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 168
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC17[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -128[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 192
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC18[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -136[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 216
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC19[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -144[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 240
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC20[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -152[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 264
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC21[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -160[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 288
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC22[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -168[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 312
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC23[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -176[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 336
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC24[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -184[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 360
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC25[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -192[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 384
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC26[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -200[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 408
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC27[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -208[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 432
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC28[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -216[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 456
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC29[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -224[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 480
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC30[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -232[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 504
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC31[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -240[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 528
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC32[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -248[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 552
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC33[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -256[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 576
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC34[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -264[rbp], rax
	lea	rax, -1344[rbp]
	add	rax, 600
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 8
	lea	r8, .LC35[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -272[rbp], rax
	lea	rdx, S$[rip+2]
	lea	rax, -1424[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9d, 2
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -280[rbp], rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -288[rbp], rax
	mov	rax, QWORD PTR -288[rbp]
	mov	rdx, rax
	mov	ecx, 1024
	call	fb_StrFill2
	mov	QWORD PTR -296[rbp], rax
	mov	rdx, QWORD PTR -296[rbp]
	lea	rax, -1456[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -304[rbp], rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -312[rbp], rax
	mov	rax, QWORD PTR -312[rbp]
	mov	rdx, rax
	mov	ecx, 4096
	call	fb_StrFill2
	mov	QWORD PTR -320[rbp], rax
	mov	rdx, QWORD PTR -320[rbp]
	lea	rax, -1488[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -328[rbp], rax
	mov	edx, 2
	lea	rcx, S$[rip]
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -336[rbp], rax
	mov	rax, QWORD PTR -336[rbp]
	mov	rdx, rax
	mov	ecx, 255
	call	fb_StrFill2
	mov	QWORD PTR -344[rbp], rax
	mov	rdx, QWORD PTR -344[rbp]
	lea	rax, -1520[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrInit
	mov	QWORD PTR -352[rbp], rax
	mov	QWORD PTR -1528[rbp], 0
	mov	QWORD PTR -1536[rbp], 0
	mov	QWORD PTR -1544[rbp], 0
	mov	QWORD PTR -1552[rbp], 0
	call	fb_Timer
	movq	rax, xmm0
	mov	QWORD PTR -360[rbp], rax
	mov	rax, QWORD PTR -360[rbp]
	mov	edx, 0
	mov	QWORD PTR -1656[rbp], rax
	movsd	xmm0, QWORD PTR -1656[rbp]
	call	fb_Randomize
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 30
	lea	rcx, .LC36[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -368[rbp], rax
	mov	rax, QWORD PTR -368[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rdx, -1456[rbp]
	lea	rax, -688[rbp]
	mov	rcx, rax
	call	LOADQUADRUPLES
	mov	QWORD PTR -376[rbp], rax
	cmp	QWORD PTR -376[rbp], 0
	jle	.L207
	mov	edx, 38
	lea	rcx, .LC37[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -384[rbp], rax
	mov	rax, QWORD PTR -384[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rdx, -1520[rbp]
	lea	rax, -720[rbp]
	mov	rcx, rax
	call	LOADTMINPUTTAPE
	mov	QWORD PTR -392[rbp], rax
	cmp	QWORD PTR -392[rbp], 0
	je	.L208
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 25
	lea	rcx, .LC38[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -400[rbp], rax
	mov	rax, QWORD PTR -400[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	QWORD PTR -1528[rbp], 1
	mov	QWORD PTR -1536[rbp], 1
	mov	QWORD PTR -1544[rbp], 1
	mov	QWORD PTR -1552[rbp], 0
	lea	rdx, S$[rip+2]
	lea	rax, -1424[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9d, 2
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -408[rbp], rax
	lea	rax, -1616[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	mov	rdx, QWORD PTR -1544[rbp]
	lea	rax, -1520[rbp]
	mov	r8d, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -416[rbp], rax
	mov	rdx, QWORD PTR -416[rbp]
	lea	rax, -1616[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9, -1
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -424[rbp], rax
	lea	rax, -1584[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, S$[rip+2]
	lea	rax, -1584[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -432[rbp], rax
	lea	rcx, -1616[rbp]
	lea	rdx, -1584[rbp]
	lea	rax, -1488[rbp]
	mov	r8, rcx
	mov	rcx, rax
	call	ENCODETMCONFIGURATION
	lea	rax, S$[rip+2]
	lea	rdx, -1584[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -440[rbp], rax
	lea	rax, -1616[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -1584[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L193:
	mov	rax, QWORD PTR -1552[rbp]
	add	rax, 1
	mov	QWORD PTR -1552[rbp], rax
	call	fb_Inkey
	mov	QWORD PTR -448[rbp], rax
	mov	rax, QWORD PTR -448[rbp]
	mov	r9d, 2
	lea	r8, .LC7[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -452[rbp], eax
	cmp	DWORD PTR -452[rbp], 0
	jne	.L209
	mov	edx, 6
	lea	rcx, .LC39[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -464[rbp], rax
	mov	rax, QWORD PTR -464[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -1552[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 3
	lea	rcx, .LC40[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -472[rbp], rax
	mov	rax, QWORD PTR -472[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1456[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 3
	lea	rcx, .LC41[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -480[rbp], rax
	mov	rax, QWORD PTR -480[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1488[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 3
	lea	rcx, .LC42[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -488[rbp], rax
	mov	rax, QWORD PTR -488[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1520[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	jmp	.L196
.L195:
.L209:
	nop
.L196:
	call	fb_Inkey
	mov	QWORD PTR -496[rbp], rax
	mov	rax, QWORD PTR -496[rbp]
	mov	edx, 0
	mov	rcx, rax
	call	fb_StrUcase2
	mov	QWORD PTR -504[rbp], rax
	mov	rax, QWORD PTR -504[rbp]
	mov	r9d, 2
	lea	r8, .LC43[rip]
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrCompare
	mov	DWORD PTR -508[rbp], eax
	cmp	DWORD PTR -508[rbp], 0
	je	.L210
	nop
.L198:
.L200:
	lea	rax, -1648[rbp]
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 8[rax], 0
	mov	QWORD PTR 16[rax], 0
	lea	rdx, -1424[rbp]
	lea	rax, -1648[rbp]
	mov	DWORD PTR 32[rsp], 0
	mov	r9d, 2
	mov	r8, rdx
	mov	rdx, -1
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -520[rbp], rax
	lea	r9, -1488[rbp]
	lea	r8, -1456[rbp]
	lea	rdx, -1648[rbp]
	lea	rax, -1408[rbp]
	lea	rcx, -1544[rbp]
	mov	QWORD PTR 56[rsp], rcx
	lea	rcx, -1536[rbp]
	mov	QWORD PTR 48[rsp], rcx
	lea	rcx, -1528[rbp]
	mov	QWORD PTR 40[rsp], rcx
	lea	rcx, -1520[rbp]
	mov	QWORD PTR 32[rsp], rcx
	mov	rcx, rax
	call	RUNUTM
	mov	BYTE PTR -521[rbp], al
	lea	rdx, -1648[rbp]
	lea	rax, -1424[rbp]
	mov	DWORD PTR 32[rsp], -1
	mov	r9, -1
	mov	r8, rdx
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAssign
	mov	QWORD PTR -536[rbp], rax
	cmp	BYTE PTR -521[rbp], 0
	sete	al
	mov	BYTE PTR -537[rbp], al
	lea	rax, -1648[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	cmp	BYTE PTR -537[rbp], 0
	jne	.L199
	jmp	.L193
.L210:
	nop
.L199:
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 20
	lea	rcx, .LC44[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -552[rbp], rax
	mov	rax, QWORD PTR -552[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -1552[rbp]
	sub	rax, 1
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 6
	lea	rcx, .LC45[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -560[rbp], rax
	mov	rax, QWORD PTR -560[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 20
	lea	rcx, .LC46[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -568[rbp], rax
	mov	rax, QWORD PTR -568[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -1528[rbp]
	mov	r8d, 2
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	rax, QWORD PTR -1536[rbp]
	mov	r8d, 2
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	rax, QWORD PTR -1544[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintLongint
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 20
	lea	rcx, .LC47[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -576[rbp], rax
	mov	rax, QWORD PTR -576[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1424[rbp]
	mov	edx, 2
	mov	rcx, rax
	call	fb_StrAllocTempDescF
	mov	QWORD PTR -584[rbp], rax
	mov	rax, QWORD PTR -584[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rax, QWORD PTR -1528[rbp]
	cqo
	shr	rdx, 56
	add	rax, rdx
	movzx	eax, al
	sub	rax, rdx
	lea	rdx, 1[rax]
	lea	rax, -1456[rbp]
	mov	r8d, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -592[rbp], rax
	mov	rax, QWORD PTR -592[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -1536[rbp]
	lea	rax, -1488[rbp]
	mov	r8d, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -600[rbp], rax
	mov	rax, QWORD PTR -600[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	rdx, QWORD PTR -1544[rbp]
	lea	rax, -1520[rbp]
	mov	r8d, 1
	mov	rcx, rax
	call	fb_StrMid
	mov	QWORD PTR -608[rbp], rax
	mov	rax, QWORD PTR -608[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 3
	lea	rcx, .LC40[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -616[rbp], rax
	mov	rax, QWORD PTR -616[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1456[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 3
	lea	rcx, .LC41[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -624[rbp], rax
	mov	rax, QWORD PTR -624[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1488[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	mov	edx, 1
	mov	ecx, 0
	call	fb_PrintVoid
	mov	edx, 3
	lea	rcx, .LC42[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -632[rbp], rax
	mov	rax, QWORD PTR -632[rbp]
	mov	r8d, 0
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -1520[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	nop
.L201:
	jmp	.L202
.L208:
	nop
.L192:
	mov	edx, 71
	lea	rcx, .LC48[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -640[rbp], rax
	mov	rax, QWORD PTR -640[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -720[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	jmp	.L202
.L207:
	nop
.L190:
	mov	edx, 62
	lea	rcx, .LC49[rip]
	call	fb_StrAllocTempDescZEx
	mov	QWORD PTR -648[rbp], rax
	mov	rax, QWORD PTR -648[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
	lea	rax, -688[rbp]
	mov	r8d, 1
	mov	rdx, rax
	mov	ecx, 0
	call	fb_PrintString
.L202:
	mov	ecx, 0
	call	fb_End
	lea	rax, -1520[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -1488[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -1456[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -1408[rbp]
	mov	rcx, rax
	call	fb_ArrayDestructStr
	lea	rax, -720[rbp]
	mov	rcx, rax
	call	fb_StrDelete
	lea	rax, -688[rbp]
	mov	rcx, rax
	call	fb_StrDelete
.L203:
	mov	ecx, 0
	call	fb_End
	mov	eax, DWORD PTR -652[rbp]
	leave
	ret
	.ident	"GCC: (x86_64-win32-sjlj-rev0, Built by MinGW-W64 project) 5.2.0"
	.def	fb_StrMid;	.scl	2;	.type	32;	.endef
	.def	fb_StrInit;	.scl	2;	.type	32;	.endef
	.def	fb_StrAllocTempResult;	.scl	2;	.type	32;	.endef
	.def	fb_StrAssignMid;	.scl	2;	.type	32;	.endef
	.def	fb_StrAllocTempDescZEx;	.scl	2;	.type	32;	.endef
	.def	fb_PrintString;	.scl	2;	.type	32;	.endef
	.def	fb_PrintLongint;	.scl	2;	.type	32;	.endef
	.def	fb_FileExists;	.scl	2;	.type	32;	.endef
	.def	fb_FileLen;	.scl	2;	.type	32;	.endef
	.def	fb_FileOpen;	.scl	2;	.type	32;	.endef
	.def	fb_FileEof;	.scl	2;	.type	32;	.endef
	.def	fb_FileLineInput;	.scl	2;	.type	32;	.endef
	.def	fb_StrCompare;	.scl	2;	.type	32;	.endef
	.def	fb_LEFT;	.scl	2;	.type	32;	.endef
	.def	fb_StrInstr;	.scl	2;	.type	32;	.endef
	.def	fb_StrAssign;	.scl	2;	.type	32;	.endef
	.def	fb_StrDelete;	.scl	2;	.type	32;	.endef
	.def	fb_FileClose;	.scl	2;	.type	32;	.endef
	.def	fb_StrConcat;	.scl	2;	.type	32;	.endef
	.def	fb_VALINT;	.scl	2;	.type	32;	.endef
	.def	fb_StrAllocTempDescF;	.scl	2;	.type	32;	.endef
	.def	fb_StrFill2;	.scl	2;	.type	32;	.endef
	.def	fb_Init;	.scl	2;	.type	32;	.endef
	.def	fb_CurDir;	.scl	2;	.type	32;	.endef
	.def	fb_Command;	.scl	2;	.type	32;	.endef
	.def	fb_StrConcatAssign;	.scl	2;	.type	32;	.endef
	.def	fb_Timer;	.scl	2;	.type	32;	.endef
	.def	fb_Randomize;	.scl	2;	.type	32;	.endef
	.def	fb_PrintVoid;	.scl	2;	.type	32;	.endef
	.def	fb_Inkey;	.scl	2;	.type	32;	.endef
	.def	fb_StrUcase2;	.scl	2;	.type	32;	.endef
	.def	fb_End;	.scl	2;	.type	32;	.endef
	.def	fb_ArrayDestructStr;	.scl	2;	.type	32;	.endef
