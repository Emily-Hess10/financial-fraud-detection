	.file	"baseline.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"freeTransactions"
	.def	"freeTransactions";	.scl	2;	.type	32;	.endef
	.seh_proc	"freeTransactions"
"freeTransactions":
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 32
	.seh_stackalloc	32
	.seh_endprologue
	mov	rbx, rcx
	test	rcx, rcx
	je	.L1
	.p2align 4
	.p2align 3
.L3:
	mov	rcx, rbx
	mov	rbx, QWORD PTR 24[rbx]
	call	"free"
	test	rbx, rbx
	jne	.L3
.L1:
	add	rsp, 32
	pop	rbx
	ret
	.seh_endproc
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
	push	r14
	.seh_pushreg	r14
	push	r13
	.seh_pushreg	r13
	push	r12
	.seh_pushreg	r12
	push	rbp
	.seh_pushreg	rbp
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
	jg	.L39
	mov	r12d, 1000
	je	.L40
.L12:
	lea	rcx, 56[rsp]
	call	[QWORD PTR __imp_QueryPerformanceFrequency[rip]]
	test	eax, eax
	je	.L15
	cmp	QWORD PTR 56[rsp], 0
	jle	.L15
	mov	rax, QWORD PTR __imp_QueryPerformanceCounter[rip]
	lea	rcx, 64[rsp]
	mov	r14, rax
	call	rax
	test	eax, eax
	je	.L41
	mov	ebp, r12d
	xor	ebx, ebx
	xor	ecx, ecx
	xor	r13d, r13d
	movabs	rdi, 3777893186295716171
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L44:
	add	rbx, 1
	mov	QWORD PTR 24[rsi], rcx
	cmp	rbx, rbp
	je	.L42
.L22:
	mov	rsi, rcx
	mov	ecx, 32
	call	"malloc"
	mov	rcx, rax
	test	rax, rax
	je	.L43
	lea	eax, 1[rbx]
	mov	edx, ebx
	pxor	xmm0, xmm0
	mov	DWORD PTR 16[rcx], 0
	mov	DWORD PTR [rcx], eax
	mov	eax, ebx
	imul	rax, rax, 274877907
	mov	QWORD PTR 24[rcx], 0
	shr	rax, 38
	imul	eax, eax, 1000
	sub	edx, eax
	lea	eax, 100[rdx]
	mov	DWORD PTR 4[rcx], eax
	lea	rax, [rbx+rbx*8]
	lea	r8, [rbx+rax*4]
	mov	rax, r8
	mul	rdi
	shr	rdx, 11
	imul	rdx, rdx, 10000
	sub	r8, rdx
	cvtsi2sd	xmm0, r8
	movsd	QWORD PTR 8[rcx], xmm0
	test	r13, r13
	jne	.L44
	add	rbx, 1
	mov	r13, rcx
	cmp	rbx, rbp
	jne	.L22
.L42:
	movsd	xmm1, QWORD PTR .LC5[rip]
	mov	rax, r13
	xor	ebx, ebx
	.p2align 5
	.p2align 4
	.p2align 3
.L25:
	movsd	xmm0, QWORD PTR 8[rax]
	comisd	xmm0, xmm1
	jbe	.L23
	mov	DWORD PTR 16[rax], 1
	add	ebx, 1
.L23:
	mov	rax, QWORD PTR 24[rax]
	test	rax, rax
	jne	.L25
	lea	rcx, 72[rsp]
	call	r14
	test	eax, eax
	je	.L45
	mov	rax, QWORD PTR 72[rsp]
	pxor	xmm1, xmm1
	pxor	xmm0, xmm0
	mov	edx, r12d
	sub	rax, QWORD PTR 64[rsp]
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	lea	rcx, .LC7[rip]
	cvtsi2sd	xmm1, rax
	divsd	xmm1, xmm0
	movsd	QWORD PTR 40[rsp], xmm1
	call	"printf"
	mov	edx, ebx
	lea	rcx, .LC8[rip]
	call	"printf"
	movsd	xmm1, QWORD PTR 40[rsp]
	lea	rcx, .LC9[rip]
	movq	rdx, xmm1
	call	"printf"
	mov	edx, 32
	lea	rcx, .LC10[rip]
	call	"printf"
	.p2align 4
	.p2align 3
.L28:
	mov	rcx, r13
	mov	r13, QWORD PTR 24[r13]
	call	"free"
	test	r13, r13
	jne	.L28
	xor	eax, eax
	jmp	.L9
.L15:
	lea	rcx, .LC2[rip]
	call	"puts"
.L11:
	mov	eax, 1
.L9:
	add	rsp, 80
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
.L40:
	mov	rbx, QWORD PTR __imp__errno[rip]
	call	rbx
	xor	edx, edx
	mov	rcx, QWORD PTR 8[rsi]
	mov	r8d, 10
	mov	DWORD PTR [rax], edx
	lea	rdx, 72[rsp]
	call	"strtol"
	mov	r12d, eax
	call	rbx
	cmp	DWORD PTR [rax], 34
	je	.L13
	mov	rax, QWORD PTR 72[rsp]
	cmp	QWORD PTR 8[rsi], rax
	je	.L13
	cmp	BYTE PTR [rax], 0
	jne	.L13
	test	r12d, r12d
	jg	.L12
.L13:
	lea	rcx, .LC1[rip]
	call	"puts"
	jmp	.L11
.L39:
	mov	rdx, QWORD PTR [rsi]
	lea	rcx, .LC0[rip]
	call	"printf"
	jmp	.L11
.L45:
	lea	rcx, .LC6[rip]
	call	"puts"
.L27:
	mov	rcx, r13
	mov	r13, QWORD PTR 24[r13]
	call	"free"
	test	r13, r13
	jne	.L27
	jmp	.L11
.L41:
	lea	rcx, .LC3[rip]
	call	"puts"
	jmp	.L11
.L43:
	lea	rcx, .LC4[rip]
	call	"puts"
	jmp	.L19
.L20:
	mov	rbx, QWORD PTR 24[r13]
	mov	rcx, r13
	call	"free"
	mov	r13, rbx
.L19:
	test	r13, r13
	jne	.L20
	jmp	.L11
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.long	0
	.long	1085507584
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev6, Built by MSYS2 project) 16.2.0"
	.def	"free";	.scl	2;	.type	32;	.endef
	.def	"malloc";	.scl	2;	.type	32;	.endef
	.def	"printf";	.scl	2;	.type	32;	.endef
	.def	"puts";	.scl	2;	.type	32;	.endef
	.def	"strtol";	.scl	2;	.type	32;	.endef
