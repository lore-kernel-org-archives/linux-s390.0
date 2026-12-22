Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932382;
	b=g90ci64fAXvTrocxsYbU/ERkla2UXYK5wlEtoHrdUtc5UbCvGOX9VV1xVn9fYTw0Nvpc
	 +Bm2hOV7Tzi5FM4fG+eoS/M7LjvqTERqbBSm7G2VBbLqxQvrFpOCS0GpG/XA4j6Ob3Uzv
	 +KYN92StklaHBcszDvEt26Qs7XVIbpqdeOhXxD6mB3IoOJ0eKKyyHmeVxhmHDpnW7FSHm
	 c/0LGq/wIN1drCSTntpUS0SqE0t0U2hXzMDEHptHwrDWzt5HfqF8MYxH8LhHAJw7WIh+O
	 MaOXi/brhPHNQTMgBEQmBF6KwUCpO/4LN8q5A0BTTQgUl+xxcoC2EOMIt4w9ZCZxeHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=km4CgmzDIsPgTgO81N+5Bpp4mPULDHVDjpVHhqGyAh0=;
	b=MU/vNWN4PGDMg0mJ3ZV9uSzQPYtNTUKHxk1gb2s3LuMzn/CSjy/2oofKBvDTSjqyJ87+
	 92tEle0QETaUY/yuTYVGTDabgfO4IEBVPyYUyB+rrwIFq0RxjMO6aibKkG1XZyr9gik80
	 J9SounAFYwvY7lfXtuTWKN5xtlFmSx7ilflyPWjOXxqAC4IYepchXbuESA2+RwQhzfv1L
	 XfmXttmoe/MbFSswz2ZXeBLpCrfStDih5utGx5xK2K7qNiy91TbIQj9ALw2ET+O/3TIJw
	 nJZww1LQDfxkvlAmao64H/CeNm6ZNhIDutjbTShy7BqBNQSUH7o6uEc4bDNRLmMai3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f8+l8l/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980EC606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8+l8l/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250E11F000D9;
	Tue, 22 Dec 2026 09:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932382;
	bh=km4CgmzDIsPgTgO81N+5Bpp4mPULDHVDjpVHhqGyAh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8+l8l/G8JXgrAkykQTU22Yo76iCj93F2W/NQJKpSXMeBTJwPOSqR4Sg1BH0t1DRg
	 TwmEvHzWxlzTo6x90VzDOESQcGLaMSyf24CjZxtmeLEGDLpRGQriB1DVIGe3+fP3x6
	 J5kKUNCowihg1l49moifN3PYTA5ZROFU9ogyEg8SoJ4zWFffCRpdXwGsCFn4+HsD3G
	 e0nqtGfmLX5RtqmV6E2nn3nVxoV9EXcD31WfZW6rz1qLDjJeNuuO9kb2al07jNjes1
	 OvxNoZLJ+dJflNUlwCsLJU5GvaL/3S8Wk/6G4UwbZDDTbBHx/K5qiSZsD3Ce1f4vNl
	 bVx8ldTAd5x8w==
Message-ID: <sashiko-outbox-284078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/vdso: Remove DWARF CFI for signal return
 trampolines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261222093426.2317915-2-jremus@linux.ibm.com>
References: <20261222093426.2317915-2-jremus@linux.ibm.com>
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
Date: Tue, 22 Dec 2026 09:39:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/vdso: missing Fixes trailer for commit 686341f2548b
--

commit e1697ab782b39ee731c66bf4e8bd116df82ac809
Author: Jens Remus <jremus@linux.ibm.com>

> s390/vdso: Remove DWARF CFI for signal return trampolines
>
> The vDSO __kernel_sigreturn and __kernel_rt_sigreturn trampolines are
> wrapped in CFI_STARTPROC and CFI_ENDPROC without any CFI instructions.
> The resulting FDEs are empty, neither flagged as signal frames nor
> describing the registers saved in the signal frame.  Unwinders that use
> the FDE therefore treat the trampolines like a regular function, with
> the ABI CFA (SP + 160) and all registers unchanged, which is wrong.
>
> Existing unwinders (libgcc, GDB, elfutils) already recognize the s390
> signal trampolines by their code instructions and restore the registers
> from the signal frame.  libgcc and elfutils only use this fallback if no
> FDE is found.  libgcc's unwinder only worked because it looks up the FDE
> at PC - 1 (the return address from the signal handler pointing to the
> start of the trampoline), thus missing the empty FDE and falling back
> to code inspection.
>
> Describing the trampolines properly with DWARF CFI is problematic:
> In the s390x DWARF ABI, register column 14 represents both GPR 14 and
> the return address.  A signal frame must describe both the interrupted
> PSW address (as the return address) and the interrupted GPR 14 value.
> With only column 14 available, one overwrites the other.  Unwinding then
> breaks for interrupted frames that did not save r14 (such as leaf
> functions and function prologues/epilogues).
>
> Repurposing a call-clobbered register (such as r0 or r1) as the return
> address column (.cfi_return_column) is also problematic.  Unlike regular
> function calls where volatile registers are dead across calls, signals
> interrupt at arbitrary instructions where they hold live data.  In
> particular, r0 is used as the return address register by -mfentry
> profiling calls, so failing to restore r0 breaks unwinding from such
> frames.
>
> A dedicated synthetic return address column (>=3D 32) in the signal frame
> CIE would avoid register collisions, but is not supported by all
> userspace unwinders (e.g. elfutils sets the number of frame registers
> for s390 to 32).
>
> In addition, the interrupted PSW address points after the faulting
> instruction for SIGILL, SIGFPE, and SIGTRAP, but at the next instruction
> to execute for other signals.  Unwinders therefore need to look up the
> FDE at PC - 1 or PC depending on the signal, which a static FDE with or
> without .cfi_signal_frame cannot express conditionally.
>
> Remove the CFI from the trampolines so that no FDE is emitted for them.
> Keep the symbols and the code unchanged.
>
> Note that the FDEs of the other vDSO functions are not affected.
>
> Signed-off-by: Jens Remus <jremus@linux.ibm.com>

[Severity: Low]
This looks like a bug fix for userspace unwinding through the vDSO signal
return trampolines.  Should this include:

  Fixes: 686341f2548b ("s390/vdso64: add sigreturn,rt_sigreturn and restart=
_syscall")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222093426.2317=
915-2-jremus@linux.ibm.com?part=3D1
