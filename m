Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996456;
	b=1u6B8SWyifrfiuHmOFd4RHQJnw3Jd40PjTSOgvRi+6v0WWW21kv6E3zIW+L2s4QAiWpq
	 89+6h3noravJ6RCj4L58UMwJ/BK3bg+1SUXE4NgRj7/2/LJLdsvi9A56klmjM6DJQJt7J
	 ele6VBnP+gDxAPxtMz6g3TTyBAmYLF2OwVskRsPq8bBU93d3w9+xkZ6p8/PaTLvjFsyfw
	 0Vks51j0QwiNVqaCYTE6mePvFMQRpOzGa+o5OUSaWO4QrsuUmKTX6gWfDxHj/2txzfYqT
	 xIaLLwdXbXvlxQydvXlSadhgPFyeEc3UynshEJ4exasu6CZz3d6cEmY1tP1FTdfnqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ar77SOJ1opx9A4LqbATtG/92lbpofCUTVgbKgSpsVwg=;
	b=g3JD5MRFtvuff2YkgkIiRcqRSwra2nWrKWenYTIX2A7bHQ3x1nPeefRTTzcqsIL0hS+h
	 b/OZ97nLrDATGujAKPvi/A4EdHa8MrFjHkTgUcwfllD93K4LCHDiDnh1M9YEmEXS7y7KA
	 yANzOR2eL70PYoXWxBF6+SEDl+TOEjSVNjHQ2qdowPU/djCWya8T0Nk919g1s7lgCwk91
	 sKuXor+9Dm/O7Ixy3UsiejFIZKzeEIaTrTjFXcwCO5t2Zk6qz+mnQMG2N4LM1BLGUkt4g
	 XcNuTGKLiM3nTEfxggmBGisEieUVWbGouGizVdBDQeMu/7T8izLpQHu9DNzPwaykh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UODzSC2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14F1606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UODzSC2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577761F00A07;
	Fri, 11 Dec 2026 13:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996455;
	bh=Ar77SOJ1opx9A4LqbATtG/92lbpofCUTVgbKgSpsVwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UODzSC2yhj+yWmZA/jGUEMzUoXp9CEuQuqjxtLmIqBQnKpio9JWw3WGTH2W73efJB
	 YrDx7TjGGVtYbsFQRvLYvjGrVPgDdkk0QFsE3So0P/yGBuNGryrkNr+wL7ru1jFHpk
	 iyBECI8rY/Isv2FGyjJyrnv6pDHcJyVvo1NizCHRZ0qAUnE8bGoi3/BVlzxze+Fl46
	 mtwOG6JtTqPDMlFohuMBdrkHIaXwxKpQ8UWb5MfcL8Ci2kmZ7K9yJoKJEybOAWqj+j
	 I5Vkepr6RV6ZaFbf/tkTyUPeBD05FW3sEANWz0JVxs/wv6aOKgv2ym0sKygectnfAm
	 Il2piyoi93U8w==
Message-ID: <sashiko-outbox-263538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] s390: Use static call trampolines
 unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211131643.108858-3-hca@linux.ibm.com>
References: <20261211131643.108858-1-hca@linux.ibm.com>
 <20261211131643.108858-3-hca@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 13:40:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] s390: unconditional HAVE_STATIC_CALL adds XDP trampoline
  overhead
- [Medium] s390/static_call: unnecessary text_poke_sync() IPI when
  updating literal
--

commit a3c46cfa83922e76e4024910a9073743248d15a7
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Use static call trampolines unconditionally

This commit selects HAVE_STATIC_CALL unconditionally on s390 and patches
static call trampolines to a direct jg instruction when facility 85 is
available, keeping the indirect literal path otherwise.  It also adds an
alternative fixup for pc-relative branches and blacklists .static_call.text
from kprobes.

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

[Severity: Medium]
Does selecting HAVE_STATIC_CALL unconditionally add permanent overhead to
XDP packet processing on s390?

With CONFIG_HAVE_STATIC_CALL, __BPF_DISPATCHER_CALL() routes XDP through
a static call initialized to bpf_dispatcher_nop_func().  Because s390
does not override arch_prepare_bpf_dispatcher(), bpf_dispatcher_update()
always fails with -ENOTSUPP and never replaces that nop wrapper.

Every packet in bpf_prog_run_xdp() then goes through the static call
trampoline and bpf_dispatcher_nop_func() before making the same indirect
bpf_func() call.  On machines without facility 85 this adds an extra
indirect branch or expoline thunk per packet on non-CFI BPF JIT builds.

[ ... ]

> diff --git a/arch/s390/kernel/static_call.c b/arch/s390/kernel/static_cal=
l.c
> index eee3592def7b6..7604ef7905f92 100644
> --- a/arch/s390/kernel/static_call.c
> +++ b/arch/s390/kernel/static_call.c

[ ... ]

>  void arch_static_call_transform(void *site, void *tramp, void *func, boo=
l tail)
>  {
> -	struct insn_ril *insn =3D tramp;
> +	struct insn_ril insn, *lgrl;
>  	void *literal;
> +	s32 ri2;
> =20
> -	guard(mutex)(&text_mutex);
> -	literal =3D tramp + insn->ri2 * 2;
>  	if (!func)
>  		func =3D __static_call_return0;
> -	s390_kernel_write(literal, &func, sizeof(func));
> +	guard(mutex)(&text_mutex);
> +	if (!cpu_has_seq_insn()) {
> +		/* lgrl follows brcl nop, its operand locates the literal. */
> +		lgrl =3D tramp + sizeof(struct insn_ril);
> +		literal =3D (void *)lgrl + (s64)lgrl->ri2 * 2;
> +		if (*(void **)literal =3D=3D func)
> +			return;
> +		s390_kernel_write(literal, &func, sizeof(func));
> +	} else {
> +		/* jg is within an aligned doubleword: atomic update. */
> +		insn =3D *(struct insn_ril *)tramp;
> +		ri2 =3D (func - tramp) >> 1;
> +		if (insn.ri2 =3D=3D ri2)
> +			return;
> +		insn.ri2 =3D ri2;
> +		s390_kernel_write(tramp, &insn, sizeof(insn));
> +	}
> +	text_poke_sync();

[Severity: Medium]
Is text_poke_sync() needed in the !cpu_has_seq_insn() branch, where only
the .rodata literal is updated?

Without facility 85 no executable instruction is modified, and
__s390_kernel_write() already runs sync_core() locally after storing the
8-byte literal.  Remote CPUs only read the literal as a data operand via
lgrl, so they do not need cross-CPU instruction-fetch serialization.

Falling through to text_poke_sync() broadcasts a synchronous all-CPU IPI
while holding text_mutex on every static call update, such as enabling
tracepoints in tracepoint_update_call().  Moving text_poke_sync() into
the else branch would limit the IPI to jg patching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211131643.1088=
58-1-hca@linux.ibm.com?part=3D2
