Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400024;
	b=IZOAffldrUc/LR5WhYo+iIgTNX4H+2tiijv7bOt4eJBJMQzQg9EHXKBQv9NNkpF2Ygbd
	 zGlvbKGbv6zYDXuhuYVCbyTegvtl6MkxvPQ0etegswx+msGDe7kDYhsEyzXCVwKSefmM0
	 Lzy9ppEfQyKYEBoNzDj0bCKBFIGpyLPWJd7+5dwvJ9x2Zd9gbDHzNvl+C+ckaB1Z7zdEj
	 3berf7Rsndz1j3HnVvNCU54bIPxpaMn86haukc6FAFsMv4UXbXIqbYET5VxKTuYbCgkUi
	 q8J0y3URMoUTwpRWrZHT24qRSTmd1BzhfbbKABBQFc0Ia4gyEK1xzY/rC6XtthOowcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4nimck8LcpN27L/kPiN7ru8AfMdgtXmKeZc09Z3nJss=;
	b=VpbxQIFf5MyorI8ouwtVGcege61nAQ6kXiBEDriNL4y6K5N80Zd/6k3p2rFdoxjN1jlr
	 /2IcdCGp51xcfrepH19EH3i+o38cqt5ZrdhGvUBwp/9dTS32z26PgbqD52kD9e90reqzl
	 3zrjaC/fm/9iWDYzn6/LfIaAu0KKDqklYwxHKTN/+elkky8lSS72betbTvwA2VJYVBT8S
	 ssA7ZrpyfCzahpX6qxWi6GKBvmvZnFOOonbHiuKGzVt5+R/2KT7TRV1JRhbipvt5QZj9n
	 gcYWsBQBguVjD79a9yFTfrZP8/dSUf+BNrkgW32CGDvQLwtFHcKFpVPElR4NdGvVIXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnZ+9+6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6620606A31D;
	Wed, 16 Dec 2026 05:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnZ+9+6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DC21F01566;
	Wed, 16 Dec 2026 05:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400024;
	bh=4nimck8LcpN27L/kPiN7ru8AfMdgtXmKeZc09Z3nJss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EnZ+9+6yUgsNApd4ZIj8u3a9ykSNa+AMmyuJKXcz2YGaiJPXXAnvEiw9o2et0tNnz
	 nt+Y7VPdP0uI5IDSrXmcfGbvgdPwm/hOwSCkv3KgpqOYi7DFBHHecoICvPIvz5sc/e
	 j3s99j7T6nZiRwdXNokGLv5qMQDuhWqfyjStElc+Ijbzmc2ZeDeXi3gDRjXr26e4Hm
	 KrLatHibWyFrdeMLZ6N0oDlK4gcgz+GhSkK095syTjTXkJOiNkqR9SHTTcnTPr/u/c
	 rokrW6Eaosa5IJcPl54FJxvd/g6Dw8TM+T4UQT3wTN1uIZ+ouEp59HmKPHCrbGzPvo
	 +U2qVzYsG6vmQ==
Message-ID: <sashiko-outbox-272207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 11/16] s390: unwind_user: Support Minimal DWARF
 CFI user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-12-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-12-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:47:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390: unwind_user_sigreturn() matches opcodes before CFI
  lookup
- [Medium] s390: unwind_user_sigreturn() reads user text via get_user()
  on every frame
- [Low] s390: unwind_user_sigreturn() fallback to empty vDSO FDE at max
  signals
--

commit b8910e6afe7e2f52204ecae5d2cf41625720f9ff
Author: Jens Remus <jremus@linux.ibm.com>

s390: unwind_user: Support Minimal DWARF CFI user unwinding

This commit selects HAVE_UNWIND_USER_CFI on s390 and adds the architecture
hooks for Minimal DWARF CFI user stack unwinding, including signal frame
unwinding in unwind_user_sigreturn().

> diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
> index 70094d533866b..f01dac397239d 100644
> --- a/arch/s390/kernel/signal.c
> +++ b/arch/s390/kernel/signal.c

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
Does calling get_user() on state->ip here add a user-text read on every
normal stack frame?

unwind_user_next() calls unwind_user_sigreturn() on every frame before
trying CFI, so each aligned non-signal frame runs an mvcos read from
caller executable text.  That pollutes L1d and dTLB with code pages and
can fault on reclaimed cold caller code.

Comparing state->ip against VDSO_SYMBOL(current, sigreturn) and
VDSO_SYMBOL(current, rt_sigreturn) first, as arm64 and riscv do, would
avoid user-memory reads on normal frames and defer opcode probing for
SA_RESTORER stubs to an FDE-miss fallback.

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
Can matching raw svc sigreturn opcodes ahead of CFI misidentify a normal
return address as a signal frame?

For a non-topmost frame ending in a noreturn call such as abort(),
state->ip points at the first bytes of whatever follows the function,
such as an adjacent SA_RESTORER stub or literal pool.

If those bytes happen to be 0x0a77 or 0x0aad, unwind_user_sigreturn()
interprets state->sp as a sigframe.  It then either corrupts the rest of
the trace with stack data or hits bad_sigframe and sets state->done =3D tru=
e,
stopping the walk before CFI can unwind state->ip - 1.

[ ... ]

> +bad_sigframe:
> +	/*
> +	 * Avoid falling through to the empty vDSO sigreturn FDE when a
> +	 * sigframe cannot be recovered.
> +	 */
> +	state->done =3D true;
> +	return false;

[Severity: Low]
What happens when unwinding reaches UNWIND_USER_MAX_SIGNALS and the next
frame is still at __kernel_sigreturn or __kernel_rt_sigreturn?

Once state->nr_signals reaches UNWIND_USER_MAX_SIGNALS,
unwind_user_next() skips unwind_user_sigreturn() and falls through to
CFI.  In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall emits
empty FDEs without .cfi_signal_frame for those trampolines.

Because the FDE lacks .cfi_signal_frame, unwind_user_next_common() skips
its signal-limit check and steps through the empty FDE using state->ra,
emitting a bogus extra frame instead of stopping.  Annotating the vDSO
sigreturn trampolines with .cfi_signal_frame would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D11
