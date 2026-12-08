	.file	"optimized.c"
	.intel_syntax noprefix
	.text
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "Usage: %s [number of transactions]\12\0"
	.align 8
.LC1:
	.ascii "Please enter a valid positive number.\0"
	.align 8
.LC2:
	.ascii "High-resolution timer is unavailable.\0"
.LC3:
	.ascii "Timer failed to start.\0"
.LC4:
	.ascii "Memory allocation failed.\0"
.LC6:
	.ascii "Timer failed to stop.\0"
.LC7:
	.ascii "Total Transactions: %d\12\0"
.LC8:
	.ascii "Suspicious Transactions: %d\12\0"
.LC9:
	.ascii "Execution Time: %.9f seconds\12\0"
	.align 8
.LC10:
	.ascii "Transaction Structure Size: %zu bytes\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 80
	.seh_stackalloc	80
	.seh_endprologue
	mov	ebx, ecx
	mov	rsi, rdx
	call	"__main"
	cmp	ebx, 2
	jg	.L24
	mov	ebx, 1000
	je	.L25
.L4:
	lea	rcx, 56[rsp]
	call	[QWORD PTR __imp_QueryPerformanceFrequency[rip]]
	test	eax, eax
	je	.L7
	cmp	QWORD PTR 56[rsp], 0
	jle	.L7
	mov	rax, QWORD PTR __imp_QueryPerformanceCounter[rip]
	lea	rcx, 64[rsp]
	mov	rdi, rax
	call	rax
	test	eax, eax
	je	.L26
	mov	eax, ebx
	imul	rsi, rax, 24
	mov	rcx, rsi
	call	"malloc"
	mov	r11, rax
	test	rax, rax
	je	.L27
	mov	rcx, rax
	xor	r9d, r9d
	xor	r8d, r8d
	movabs	r10, 3777893186295716171
	.p2align 4
	.p2align 3
.L11:
	mov	eax, r8d
	pxor	xmm0, xmm0
	add	r8d, 1
	add	rcx, 24
	mov	rdx, rax
	imul	rax, rax, 274877907
	mov	DWORD PTR -24[rcx], r8d
	mov	DWORD PTR -8[rcx], 0
	shr	rax, 38
	imul	eax, eax, 1000
	sub	edx, eax
	mov	rax, r9
	add	edx, 100
	mov	DWORD PTR -20[rcx], edx
	mul	r10
	mov	rax, r9
	add	r9, 37
	shr	rdx, 11
	imul	rdx, rdx, 10000
	sub	rax, rdx
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR -16[rcx], xmm0
	cmp	r8d, ebx
	jne	.L11
	movsd	xmm1, QWORD PTR .LC5[rip]
	lea	rdx, 8[r11+rsi]
	lea	rax, 8[r11]
	xor	esi, esi
	.p2align 5
	.p2align 4
	.p2align 3
.L14:
	movsd	xmm0, QWORD PTR [rax]
	comisd	xmm0, xmm1
	jbe	.L12
	mov	DWORD PTR 8[rax], 1
	add	esi, 1
.L12:
	add	rax, 24
	cmp	rdx, rax
	jne	.L14
	mov	QWORD PTR 32[rsp], r11
	lea	rcx, 72[rsp]
	call	rdi
	mov	r11, QWORD PTR 32[rsp]
	test	eax, eax
	je	.L28
	mov	rax, QWORD PTR 72[rsp]
	pxor	xmm1, xmm1
	sub	rax, QWORD PTR 64[rsp]
	mov	edx, ebx
	cvtsi2sd	xmm1, rax
	pxor	xmm0, xmm0
	mov	QWORD PTR 40[rsp], r11
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	divsd	xmm1, xmm0
	lea	rcx, .LC7[rip]
	movsd	QWORD PTR 32[rsp], xmm1
	call	"printf"
	mov	edx, esi
	lea	rcx, .LC8[rip]
	call	"printf"
	movsd	xmm1, QWORD PTR 32[rsp]
	lea	rcx, .LC9[rip]
	movq	rdx, xmm1
	call	"printf"
	mov	edx, 24
	lea	rcx, .LC10[rip]
	call	"printf"
	mov	rcx, QWORD PTR 40[rsp]
	call	"free"
	xor	eax, eax
	jmp	.L1
.L7:
	lea	rcx, .LC2[rip]
	call	"puts"
.L3:
	mov	eax, 1
.L1:
	add	rsp, 80
	pop	rbx
	pop	rsi
	pop	rdi
	ret
.L25:
	mov	r9, QWORD PTR __imp__errno[rip]
	mov	QWORD PTR 32[rsp], r9
	call	r9
	xor	edx, edx
	mov	rcx, QWORD PTR 8[rsi]
	mov	r8d, 10
	mov	DWORD PTR [rax], edx
	lea	rdx, 72[rsp]
	call	"strtol"
	mov	ebx, eax
	call	[QWORD PTR 32[rsp]]
	cmp	DWORD PTR [rax], 34
	je	.L5
	mov	rax, QWORD PTR 72[rsp]
	cmp	QWORD PTR 8[rsi], rax
	je	.L5
	cmp	BYTE PTR [rax], 0
	jne	.L5
	test	ebx, ebx
	jg	.L4
.L5:
	lea	rcx, .LC1[rip]
	call	"puts"
	jmp	.L3
.L24:
	mov	rdx, QWORD PTR [rsi]
	lea	rcx, .LC0[rip]
	call	"printf"
	jmp	.L3
.L26:
	lea	rcx, .LC3[rip]
	call	"puts"
	jmp	.L3
.L28:
	lea	rcx, .LC6[rip]
	call	"puts"
	mov	rcx, QWORD PTR 32[rsp]
	call	"free"
	jmp	.L3
.L27:
	lea	rcx, .LC4[rip]
	call	"puts"
	jmp	.L3
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.long	0
	.long	1085507584
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev6, Built by MSYS2 project) 16.2.0"
	.def	"malloc";	.scl	2;	.type	32;	.endef
	.def	"printf";	.scl	2;	.type	32;	.endef
	.def	"free";	.scl	2;	.type	32;	.endef
	.def	"puts";	.scl	2;	.type	32;	.endef
	.def	"strtol";	.scl	2;	.type	32;	.endef
