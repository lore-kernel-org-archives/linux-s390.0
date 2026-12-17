Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487529;
	b=tlaCl4Z+EYyDsafco8hXe9c93QWFDvEHH7UqbpA3KUqqYIcfJVbSNrgWvmLjcc0qfXwo
	 nKH6hHS9jC3deEKiLuNjOa22RUlJbYhNKQST9TMR4GcF4M6TEtomR0bz65BQ6RfrAGhIn
	 +/p75CS8wd8fPpFxvFI3Sw80GU5SymPdlseLkdQ4wS4kG6Ylb5hpFT9IfXSMANgADIHxb
	 iwQxiOBy9sVN54+tnttilfpS2poOEvsqDHM3K5S40BJcnkE2w/Br/OzRBfwZ8iVe4HI+N
	 rHq1lCLQ5u8k4BF2rsT78/mtKz2iB9TpsUHgMap5eqdb1Azg6TsNPm86K3HL08o4RwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dKy251yV7HMLs55l6xZywwSUYgbJvdPnHXOzDuTqg9A=;
	b=wOwekJedPe1Wg7SNCcRFrFrt5eZy9iv3obzbX47TsyH3zIzQGHUZV9g2YGZ2Zb7TxSk0
	 r0GusgXIQaGF+5w8xt04Fqqm9YE+ouz6cgE1lYH39+vPCn1LNiRoIZIoLDRHD14c1eNZz
	 j6QhOaDeb2+lZq7FIdcwmskquSr41ikBgavXs/sRQfm+0ujpVS156U7/58bpIa8+/LNvC
	 1MQDwoXBYk+Gv0Mifaid/faBelATlGwRXEFIseLpEm6SEILK3uBzA+K+2AP68IL4wgiZ6
	 G5FumUnlts9iUtLI8qFQZI4QBTyr6OaKQDmzVrG0oAt4DBg3kDoAkGyBIRHHc4lE69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8ZpItod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F1F606A31D;
	Thu, 17 Dec 2026 06:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8ZpItod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E831F00936;
	Thu, 17 Dec 2026 06:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487529;
	bh=dKy251yV7HMLs55l6xZywwSUYgbJvdPnHXOzDuTqg9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L8ZpItodmflIIbNJ68V1gX1eHyIS3x+DM0+d6i3G3pAyfkRn0tSNK99RxGpfF1rkf
	 FXmME9DFfWS4+UjhNJv26cZZmmFytfn/iXHoroVCcmJ7UcZHI/IEEOOF7+n7fvDa/T
	 v50dRxgZm4QAQ3kSQVHbUj5rN6KwqGaaufOyN3OqfBVXyZw05gO1N4ZcbiiCLDzu9q
	 n3z7LVTj9bUK7axtf53YlKFaAcdKcMFoo/yZyL8NTbZ1eHnHHQfQFgQiTlrz9Keioy
	 M+6TWmrnvevWc55jzPg6ifpP8hi6STIUYP8oXVw4QidcD1bT3X+HxvliiwlM48c8yD
	 EIRBfEESkmThw==
Message-ID: <sashiko-outbox-274594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 11/15] s390: unwind_user: Support Minimal DWARF
 CFI user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-12-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217054630.1711222-12-irogers@google.com>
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
Date: Thu, 17 Dec 2026 06:05:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390: unwind_user_sigreturn() reads user text via get_user()
  on every frame
- [Medium] s390: unwind_user_sigreturn() matches raw svc opcodes before
  CFI lookup
- [Low] s390: empty non-signal vDSO sigreturn FDEs allow fallback at max
  signals
--

commit 6dbdbd03d9f6479202d444030bef423cd112b996
Author: Jens Remus <jremus@linux.ibm.com>

s390: unwind_user: Support Minimal DWARF CFI user unwinding

This commit selects HAVE_UNWIND_USER_CFI on s390 and adds the
architecture hooks and signal frame unwinder needed for generic DWARF
CFI user-space unwinding.

> diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
> index 70094d533866b..f01dac397239d 100644
> --- a/arch/s390/kernel/signal.c
> +++ b/arch/s390/kernel/signal.c

[ ... ]

> @@ -470,3 +472,90 @@ void arch_do_signal_or_restart(struct pt_regs *regs)

[ ... ]

> +bool unwind_user_sigreturn(struct unwind_user_state *state)
> +{
> +	const _sigregs __user *sr;
> +	struct unwind_user_regs regs;
> +	unsigned long ip;
> +	unsigned short insn;
> +	size_t frame_end;
> +
> +	if (!state->sp_valid)
> +		return false;
> +	/* The ABI requires the IP to be 2-byte and the SP 8-byte aligned */
> +	if ((state->ip & 1) || (state->sp & 7))
> +		return false;
> +	if (get_user(insn, (unsigned short __user *)state->ip))
> +		return false;

[Severity: Medium]
Can this avoid reading user text with get_user() on every normal frame?

unwind_user_next() calls unwind_user_sigreturn() before CFI on every
frame, and normal s390 frames always pass the alignment checks above.
Each frame then runs a secondary-address-space mvcos read of caller
.text, polluting L1d/dTLB and risking faults on evicted cold code pages.

Comparing state->ip against VDSO_SYMBOL(current, sigreturn) and
VDSO_SYMBOL(current, rt_sigreturn) first, and deferring opcode probing
for non-vDSO SA_RESTORER stubs to an FDE-miss fallback, would avoid
per-frame user text reads.

> +
> +	switch (insn) {
> +	case S390_INSN_SVC_SIGRETURN:
> +		frame_end =3D offsetofend(struct sigframe, sregs);
> +		if (state->sp > ULONG_MAX - frame_end ||
> +		    !access_ok((const void __user *)state->sp, frame_end))
> +			goto bad_sigframe;
> +		sr =3D &((const struct sigframe __user *)state->sp)->sregs;
> +		break;
> +	case S390_INSN_SVC_RT_SIGRETURN:
> +		frame_end =3D offsetofend(struct rt_sigframe, uc.uc_mcontext);
> +		if (state->sp > ULONG_MAX - frame_end ||
> +		    !access_ok((const void __user *)state->sp, frame_end))
> +			goto bad_sigframe;
> +		sr =3D &((const struct rt_sigframe __user *)state->sp)->uc.uc_mcontext;
> +		break;
> +	default:
> +		return false;
> +	}

[Severity: Medium]
Could matching raw svc opcodes at state->ip before CFI lookup misidentify
a normal return address as a signal trampoline?

For a non-topmost frame ending in a noreturn call such as abort(),
state->ip points past the call into whatever follows in .text, such as an
adjacent SA_RESTORER stub or a literal pool containing 0x0a77 or 0x0aad.

unwind_user_sigreturn() then reads the normal caller stack as a signal
frame, either overwriting state->ip and state->regs with stack data or
jumping to bad_sigframe and setting state->done =3D true before CFI can
unwind state->ip - 1.

[ ... ]

> +	state->ip =3D ip;
> +	state->regs =3D regs;
> +	state->ra_valid =3D true;
> +	state->sp_valid =3D true;
> +	state->regs_valid =3D true;
> +	state->signal =3D true;
> +	state->topmost =3D false;
> +	return true;
> +
> +bad_sigframe:
> +	/*
> +	 * Avoid falling through to the empty vDSO sigreturn FDE when a
> +	 * sigframe cannot be recovered.
> +	 */
> +	state->done =3D true;
> +	return false;
> +}

[Severity: Low]
Does the empty vDSO sigreturn FDE still get used once state->nr_signals
reaches UNWIND_USER_MAX_SIGNALS?

If the 4th recovered signal context has ip at __kernel_sigreturn or
__kernel_rt_sigreturn (e.g., a signal interrupting a prior return
trampoline before svc), unwind_user_next() skips unwind_user_sigreturn()
and falls through to unwind_user_next_cfi() with state->ra_valid true.

In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall omits
.cfi_signal_frame, so the vDSO FDE has row.signal =3D=3D false.
unwind_user_next_common() then bypasses the max-signal check, accepts
sp =3D=3D state->sp, and emits a bogus frame from state->ra instead of endi=
ng.

Annotating the vDSO sigreturn trampolines with .cfi_signal_frame would
let unwind_user_next_common() terminate at UNWIND_USER_MAX_SIGNALS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com?part=3D11
