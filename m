Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836196;
	b=enpHMowGJTgOOVn7GB2MY/u35CjIuHOg3UtZcvaUYMAC4vIw6xGaMIf1uXPOtrMyaRZt
	 G9bH47BA00BkLoYNXEuJJBYJn/MbvGbxeC6Y28nGhF21F1AKpRHTTOi3oDqX5NvErH8wy
	 d0yqgDJRs7r1ZSWytnMyMCWYj2ZX6Vln6cbQhr8+K97RzUMB6qw/8jFK5oha42U7ysv9Z
	 2mbkIyCzKJEv5NuZQlglOEjgQ97aqZRgrQ9OAmJCFCqpQqAqMdeiqo3Bsj/RztErgmnGu
	 fC1WSKTklycKelDQrDlEdSD5QvitjT1lHGdoJVhHL0Hc/r43rhC+Bo8EvB+SB8Oa1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9O5kIUtfS0eI1d5GaVYKz08oGhNuvv0R0Z6oIne5Ptg=;
	b=Yt70rKcIgaMLilO7Kzjit0oTaSz2zNogH3js5El+tCzXCHM3prC2vjSUDphF4T2liWrm
	 oKWjro7GzoZp9bzU74DGwq7+4aNc0atV2OjsflqGcd1EbHLt0xC+nfA5bGUZib6MtKx+o
	 5CPDdCFyyJp6360RT8B+QqLJWTARoNHRfspQpHdqP0qZr9yKfm4fXH8xunyKoXIc5wjF6
	 8FgYe1LoLL83kX0An+DTsgBgsbKJGqTCjIRyUbIAF5La76OC/2NsU653v4Os5OADDFr4J
	 uM68K4vnAkJe2GbuFWgIpEVPEkdcllzsij7H6Zbkou6xTI+/Mzrpw0R8z5e/6vfF83A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrE0Tj8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645C0606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 17:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrE0Tj8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F531F0092B;
	Wed,  9 Dec 2026 17:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836196;
	bh=9O5kIUtfS0eI1d5GaVYKz08oGhNuvv0R0Z6oIne5Ptg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VrE0Tj8gX/UIMisfKSUjpyvnpCyIFY3FIxIsS7O7+IJzhRYfTBb7xbwrBUvcm6Krh
	 UNScYBY/hMIaauDpY4lCi91mKrvP/ZhqICRTuVQ/IgiFtUVUg+CZMOqJo8RAsgDC1t
	 8GbVHKitNRwcVxzI825elZqAKEhnvdKnx41M4eaNAN5Kh9E05H0pVKvUwJVS3+EXmw
	 D14Lcjg1KnTynYfifPgaru++1SlMZ8yXZ3SL9qRjuqB5qir2wW+mIdvdCzZADZxSoz
	 GORzEW/KsRuWIx75eFND5qm9JzxDR8udbu3ceFwZNwuudElAxFHnk7jRZjbkp2lTYB
	 EKUfrZNonUscg==
Message-ID: <sashiko-outbox-259243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] s390: Use static call trampolines unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209164114.2978771-4-hca@linux.ibm.com>
References: <20261209164114.2978771-1-hca@linux.ibm.com>
 <20261209164114.2978771-4-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:09:55 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] s390: missing __s390_indirect_jump_r1 thunk breaks
  !EXPOLINE_EXTERN builds
- [Medium] s390: unconditional HAVE_STATIC_CALL adds XDP trampoline
  overhead
- [Medium] s390: unnecessary IPIs and lock hold in
  arch_static_call_transform()
- [Medium] s390/static_call: per-trampoline _ASM_NOKPROBE bloats
  kprobe_blacklist
- [Low] s390: double-stringification of symbol name in _ASM_NOKPROBE()
--

commit bcf42626cf489fa32acfadf748acdafd2813176a
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Use static call trampolines unconditionally

This commit selects HAVE_STATIC_CALL unconditionally on s390 and patches the
trampoline's leading nop to a direct jg on machines with facility 85,
falling back to an indirect literal call otherwise.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 2cfd7e60e2001..3a9e29439d6c5 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -264,7 +264,7 @@ config S390
>  	select HAVE_SETUP_PER_CPU_AREA
>  	select HAVE_SOFTIRQ_ON_OWN_STACK
>  	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
> -	select HAVE_STATIC_CALL if CFI
> +	select HAVE_STATIC_CALL
>  	select HAVE_SYSCALL_TRACEPOINTS
>  	select HAVE_VIRT_CPU_ACCOUNTING
>  	select HAVE_VIRT_CPU_ACCOUNTING_IDLE

[Severity: High]
Does enabling HAVE_STATIC_CALL unconditionally break module builds when
CONFIG_EXPOLINE=3Dy and CONFIG_EXPOLINE_EXTERN=3Dn (such as on GCC 8.1 thro=
ugh
11.1 or Clang)?

Under CC_USING_EXPOLINE, __STATIC_CALL_BR_EX_R1 emits a jump to
__s390_indirect_jump_r1.  Without CONFIG_EXPOLINE_EXTERN, expoline.o is not
built or exported by vmlinux, and thunks are expected to be emitted per
translation unit as hidden COMDAT sections via GEN_BR_THUNK %r1.  Modules
that define static calls without their own %r1 indirect call, such as
drivers/net/ethernet/intel/libeth/tx.c, then fail modpost with an undefined
reference to __s390_indirect_jump_r1.

[Severity: Medium]
Can selecting HAVE_STATIC_CALL unconditionally cause a per-packet
performance regression on the XDP receive path?

When CONFIG_HAVE_STATIC_CALL is set, __BPF_DISPATCHER_CALL(xdp) in
include/linux/bpf.h replaces the direct bpf_func(ctx, insnsi) call with
static_call(bpf_dispatcher_xdp_call) targeting bpf_dispatcher_nop_func().
Because s390 does not implement arch_prepare_bpf_dispatcher(), the
dispatcher is never patched to a JIT image, so every packet in
bpf_prog_run_xdp() permanently traverses the trampoline and
bpf_dispatcher_nop_func() (including a second indirect branch or expoline
without facility 85) before the same indirect call.  Detaching the last XDP
program also triggers an unnecessary arch_static_call_transform() and
text_poke_sync() IPI to reinstall bpf_dispatcher_nop_func().

[ ... ]

> diff --git a/arch/s390/include/asm/static_call.h b/arch/s390/include/asm/=
static_call.h
> index 6e196cd182402..6484a58903ffa 100644
> --- a/arch/s390/include/asm/static_call.h
> +++ b/arch/s390/include/asm/static_call.h

[ ... ]

> @@ -14,13 +51,18 @@
> =20
>  #define __ARCH_DEFINE_STATIC_CALL_TRAMP(name, target)			\
>  	asm("	.pushsection .static_call.text, \"ax\"\n"		\
> -	    "	.balign	4\n"						\
> +	    "	.balign	8\n"						\
>  	    "	.globl	" name "\n"					\
>  	    name ":\n"							\
> +	    ALTERNATIVE("	brcl	0,.",				\
> +			"	jg	" target,			\
> +			ALT_STATIC_CALL(85))				\
>  	    "	lgrl	%r1,1f\n"					\
>  	    __STATIC_CALL_BR_EX_R1					\
>  	    "	.type	" name ", @function\n"				\
>  	    "	.size	" name ", . - " name "\n"			\
> +	    /* jg is patched at runtime - no kprobe */			\
> +	    _ASM_NOKPROBE(name)						\

[Severity: Low]
Does _ASM_NOKPROBE(name) double-stringify the trampoline symbol name here?

ARCH_DEFINE_STATIC_CALL_TRAMP() passes STATIC_CALL_TRAMP_STR(name), which is
already a C string literal, while _ASM_NOKPROBE() wraps its argument in
stringify_in_c(.quad entry;).  That emits .quad "__SCT__<name>"; with
literal quotes instead of an unquoted symbol name, relying on assembler
extensions for quoted symbols.  Passing the unstringified name and using
_ASM_NOKPROBE(STATIC_CALL_TRAMP(name)) would match the macro's contract.

[Severity: Medium]
Will emitting _ASM_NOKPROBE(name) per trampoline bloat kprobe_blacklist?

With HAVE_STATIC_CALL enabled unconditionally, LSM hooks and tracepoints
generate thousands of trampolines (~2,600+ in vmlinux on s390 defconfig).
Each _ASM_NOKPROBE() entry causes populate_kprobe_blacklist() to allocate a
kmalloc-64 node on the unsorted kprobe_blacklist list, slowing every
register_kprobe() linear scan in __within_kprobe_blacklist().  For modules
with M trampolines, add_module_kprobe_blacklist() linearly scans the module
symtab per entry and remove_module_kprobe_blacklist() scans the full
kprobe_blacklist list M times under kprobe_mutex.

Because all vmlinux trampolines are already contiguous between
__static_call_text_start and __static_call_text_end (and module trampolines
share .static_call.text), checking those ranges in
arch_within_kprobe_blacklist() would avoid the slab allocations and
quadratic module load/unload scans.

[ ... ]

> diff --git a/arch/s390/kernel/static_call.c b/arch/s390/kernel/static_cal=
l.c
> index eee3592def7b6..f6298afdbe465 100644
> --- a/arch/s390/kernel/static_call.c
> +++ b/arch/s390/kernel/static_call.c

[ ... ]

>  void arch_static_call_transform(void *site, void *tramp, void *func, boo=
l tail)
>  {
> -	struct insn_ril *insn =3D tramp;
> +	struct insn_ril insn, *lgrl;
>  	void *literal;
> =20
>  	guard(mutex)(&text_mutex);
> -	literal =3D tramp + insn->ri2 * 2;
>  	if (!func)
>  		func =3D __static_call_return0;
> -	s390_kernel_write(literal, &func, sizeof(func));
> +	if (!cpu_has_seq_insn()) {
> +		/* lgrl follows brcl nop, its operand locates the literal. */
> +		lgrl =3D tramp + sizeof(struct insn_ril);
> +		literal =3D (void *)lgrl + (s64)lgrl->ri2 * 2;
> +		s390_kernel_write(literal, &func, sizeof(func));
> +	} else {
> +		/* jg is within an aligned doubleword: atomic update. */
> +		insn =3D *(struct insn_ril *)tramp;
> +		insn.ri2 =3D ((char *)func - (char *)tramp) >> 1;
> +		s390_kernel_write(tramp, &insn, sizeof(insn));
> +	}
> +	text_poke_sync();
>  }

[Severity: Medium]
Is it necessary to call text_poke_sync() on the !cpu_has_seq_insn() path and
while holding text_mutex?

Without facility 85, only the .rodata pointer literal is updated and
__s390_kernel_write() already executes sync_core() locally, so the
synchronous all-CPU IPI in text_poke_sync() is not needed for instruction
prefetch serialization.  Holding text_mutex across text_poke_sync() also
stalls other text_mutex users such as jump labels, ftrace, and kprobes for
the entire cross-CPU IPI wait, unlike arch_jump_label_transform().  Finally,
because __static_call_update() does not filter unchanged targets without
HAVE_STATIC_CALL_INLINE, redundant updates still take text_mutex and
broadcast IPIs.

Returning early when the literal or jg target already matches, narrowing
text_mutex to the write via scoped_guard(), and calling text_poke_sync()
outside the lock only when cpu_has_seq_insn() is true would avoid both the
extra IPIs and the lock hold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164114.2978=
771-1-hca@linux.ibm.com?part=3D3
