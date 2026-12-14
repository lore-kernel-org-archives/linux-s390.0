Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292239;
	b=CBeFh/M0nkYFFYN5H7tCOaMq6DgU7DrLXSx3m8pVh2dKaCdkDTq3YYcsh5aT7ydq0wtS
	 2tkdL+936bwSkth1Vkbu04m1Z6esJjgNjmOHZrRERPGoPcQGna+Q33n4akC5cbRnTx3fZ
	 SKANrcuyt9fcH3+ooeGwasQN9Xz7x76+fhAD5qSgM2DqsuGLlCMTvNnSW/B6Ah8oCHiOF
	 W468/TwWrEloGr7Fl9OCnQtYcKLGQQnOyirjOUzuDX/LcFYZbHcW3WNvzwcLlwSAdfpz9
	 /OL19f22mBjuBSaNK9IP86w+EJTvFOtgMg2n6SZRAhJ23QAAs5ZMnscw1GD6xsqsXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ErF7UaJp4ISNX1t18eFJclsbR0S+xM4IMo8Tdb53w2k=;
	b=jRma4amD5jBasftxECvxTvwNs3IuHdzATyoHbvD0vmoXuxBdDlF5NVOpOAbHYAw53Kcp
	 U4H2epoMM5vR3bU7TQWn9EDZrd1X3CZZUorOBYx5eJmYzIc06JVbsneb31aUndbj+yMeD
	 UvurAVky9lroCmgQDYW/h34zHNKURxUXioWx099hS2luf7794PhJBr9jOqYMgGmQ7XG5C
	 GNYlC0iSF8w4kXIzjFnkCWxIGW8wze7b91jKPIN837mXw4JNbuNxmUVx/D5zZUTO6QX7a
	 CxznqSTu6f909b1oT2b6W81RJ2EoNi10TfQ2BBVFVIyZgtr1OMkKqejE4faaj5gTf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7g6NyC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DDD606A31D;
	Mon, 14 Dec 2026 23:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7g6NyC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C691E1F00936;
	Mon, 14 Dec 2026 23:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292239;
	bh=ErF7UaJp4ISNX1t18eFJclsbR0S+xM4IMo8Tdb53w2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B7g6NyC4ubqVHbYUyC6NvIt1iiYCZJt332utKXMC9c8Sokj5YggkSJs62EGoJnR3o
	 gmxmcmmM7Yh56KQAIqao2prN+CYloIZup30CVQW7uCQFOZ2k73gUI9tPZjneDiimyz
	 IqOatYcytQrdQK+AUSvEf/KiI0OZwSRhiYaBgxu8sookFuNCXSXjb8aMv5xR+DjnG7
	 MUaXK4VDBulxWIB+TpVKQFdR3ELBm/tik+1Dj2v8B8ysjjQap0y6e9wASsWLEWwwf6
	 3oXpP0ty9R/NdXEaLFP5wxEEV3EsmVj0Uwtxthfp+iv0Z02xd8Uz3mQYuwYuGa974A
	 9KAaH4GOJXRVA==
Message-ID: <sashiko-outbox-269643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 06/15] x86: unwind_user: Support Minimal DWARF
 CFI user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-7-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-7-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:50:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/unwind_user: missing 0xf2 bnd prefix handling in PLT stub
  matcher
- [Low] x86/unwind_user: x86_plt_is_pad() accepts 0x0f/0x66 without
  checking p[7]
--

commit a6d6e1c7ff85a17ba639bac49a98299cf54cfc14
Author: Ian Rogers <irogers@google.com>

x86: unwind_user: Support Minimal DWARF CFI user unwinding

This commit enables DWARF CFI user unwinding on x86-64 by providing the x86
and IA-32 register mappings in unwind_user_cfi_arch() and adding a PLT stub
matcher in unwind_user_cfi_plt_frame().

> diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c
> index 9412ac4ddf469..0e3acbf218e8c 100644
> --- a/arch/x86/kernel/stacktrace.c
> +++ b/arch/x86/kernel/stacktrace.c
> @@ -127,3 +129,126 @@ void arch_stack_walk_user(stack_trace_consume_fn co=
nsume_entry, void *cookie,

[ ... ]

> +static bool x86_plt_is_pad(u8 b)
> +{
> +	return b =3D=3D 0x66 || b =3D=3D 0x90 || b =3D=3D 0x0f || b =3D=3D 0xcc;
> +}

[ ... ]

> +	/*
> +	 * .plt0: pushq GOT+8(%rip); jmpq *GOT+16(%rip) (64-bit / non-PIC 32-bi=
t)
> +	 * or pushl 4(%ebx); jmpl *8(%ebx) (PIC 32-bit).
> +	 */
> +	if ((code[0] =3D=3D 0xff && code[1] =3D=3D 0x35 &&
> +	     code[6] =3D=3D 0xff && code[7] =3D=3D 0x25 &&
> +	     get_unaligned_le32(&code[8]) =3D=3D
> +	     get_unaligned_le32(&code[2]) + (is_64 ? 2U : 4U)) ||
> +	    (!is_64 && code[0] =3D=3D 0xff && code[1] =3D=3D 0xb3 &&
> +	     get_unaligned_le32(&code[2]) =3D=3D 4U &&
> +	     code[6] =3D=3D 0xff && code[7] =3D=3D 0xa3 &&
> +	     get_unaligned_le32(&code[8]) =3D=3D 8U)) {
> +		if (off =3D=3D 0)
> +			cfa_off =3D 2 * ws;
> +		else if (off =3D=3D 6)
> +			cfa_off =3D 3 * ws;
> +		else
> +			return -ENOENT;
> +	} else if (x86_plt_is_jmp_got(&code[0], is_64) &&
> +		   code[6] =3D=3D 0x68 && code[11] =3D=3D 0xe9 &&
> +		   (s32)get_unaligned_le32(&code[12]) < 0) {
> +		/* Standard lazy .plt: jmp *got; push $idx; jmp .plt0 */
> +		if (off =3D=3D 0 || off =3D=3D 6)
> +			cfa_off =3D ws;
> +		else if (off =3D=3D 11)
> +			cfa_off =3D 2 * ws;
> +		else
> +			return -ENOENT;
> +	} else if (x86_plt_is_endbr(&code[0], is_64) &&
> +		   code[4] =3D=3D 0x68 && code[9] =3D=3D 0xe9 &&
> +		   (s32)get_unaligned_le32(&code[10]) < 0) {
> +		/* CET/IBT lazy .plt: endbr; push $idx; jmp .plt0 */
> +		if (off =3D=3D 0 || off =3D=3D 4)
> +			cfa_off =3D ws;
> +		else if (off =3D=3D 9)
> +			cfa_off =3D 2 * ws;
> +		else
> +			return -ENOENT;
> +	} else if (x86_plt_is_endbr(&code[0], is_64) &&
> +		   x86_plt_is_jmp_got(&code[4], is_64)) {
> +		/* CET/IBT .plt.sec or .plt.got: endbr; jmp *got */
> +		if (off =3D=3D 0 || off =3D=3D 4)
> +			cfa_off =3D ws;
> +		else
> +			return -ENOENT;

[Severity: Medium]
Does unwind_user_cfi_plt_frame() miss the 0xf2 (bnd) prefix that GNU ld emi=
ts
in x86-64 CET/IBT PLT stubs?

With CET/IBT enabled, GNU ld prefixes the PLT jumps with 0xf2: .plt0 uses
f2 ff 25 at byte 6 (displacement delta 1 instead of 2), CET lazy .plt uses
f2 e9 at byte 9, and CET .plt.sec and .plt.got use f2 ff 25 at byte 4 (as
handled in tools/perf/util/symbol-elf.c:get_x86_64_plt_disp()).

When a binary is linked with GNU ld and --no-ld-generated-unwind-info,
returning -ENOENT on these stubs causes CFI unwinding to fail and truncate
callchains on -fomit-frame-pointer code.

> +	} else {
> +		/* Non-CET 8-byte aligned .plt.got: jmp *got + NOP/INT3 pad */
> +		unsigned int half =3D off & 8;
> +		const u8 *p =3D code + half;
> +
> +		if (off !=3D half || !x86_plt_is_jmp_got(p, is_64) ||
> +		    !x86_plt_is_pad(p[6]))
> +			return -ENOENT;
> +		cfa_off =3D ws;
> +	}

[Severity: Low]
Is x86_plt_is_pad(p[6]) too permissive for the 2-byte padding slot at p[6..=
7]?

On x86, 0x0f cannot start a 2-byte NOP (0f 1f requires at least 3 bytes with
its ModRM byte), and 0x66 is a general instruction prefix rather than only
the 66 90 2-byte NOP.

Because p[7] is not checked, FDE-less code with an 8-byte aligned indirect
jump followed by a 0x0f or 0x66 instruction falsely matches as a .plt.got
stub, fabricating CFA =3D SP + ws and corrupting the unwind instead of fall=
ing
back to frame pointers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D6
