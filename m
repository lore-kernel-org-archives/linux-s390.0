Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399979;
	b=pwVXvrfWpAcxUx10D63BYMmOVXm5rxhuC+vq9mzNoAOqndEish+chFo8kPfi6BnaYLuM
	 ESimcKucZF5hdpyYCSrXtay96DJwoFBhJXelI3Sw6TkV6H1D2vfMtU2gQn24DHuarmN+y
	 tSZiOm1ga6/kOPpMaFOa1JxRLqBS9hR2vryT9Xd1q30H1cw9UxhCaTylDUmawtc/vWApi
	 3Y9K0Xve1pQWQ4XHPUZlbmzA19byHnthB+q/1pZjFC2wpXB6bAjELA7A2wqeQasL0qLPK
	 l7dOo8BOJUiXq222kWiS4zijqUpaJkLq/mUn1ivM1iJswr/OhICJNr5C3Ah1Uti9LTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pBppFe2oOAzn0hQb7zuc18Cnrpx6VuEquFGOx5yb1Jc=;
	b=vy2qM3yIGsuD/XW4ZlU9aoZrmJjowTK1SwxKBU8TDJwx8K/Yg8Lj+jWZkzjWWFFXpcoz
	 QTZn8eNhCjtMNUhH5HnRgp9Kb2hzEHL/WHLYOtNtwixP73lK+yMEZwOdkMqyxVbT3748/
	 8atZe1TDF/rHHrhDuUHqEjV/MFkA+qgvNTxK8Pw9I++nSp8fmvOZ0BeYPGDFrr3hZrV3c
	 ulIsEMcfyp1UGTOtnsSWtAyWOpLSQTFg8PNIv+f7sJZKQS6f0v0VmLnKMRpUrHnKBgdJK
	 5C5RGEj/bvEh2ir2kLW1J9uoKk4bXeeYp1Eh0l28glVCsNZyn8dEw8nY0P80LY87ihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h0qjuVe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B4C606A31D;
	Wed, 16 Dec 2026 05:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0qjuVe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390391F01562;
	Wed, 16 Dec 2026 05:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399978;
	bh=pBppFe2oOAzn0hQb7zuc18Cnrpx6VuEquFGOx5yb1Jc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0qjuVe/thY5J+2UcGOyuFg2zrIay7fVjhvssuc1JrBoKgQdnqfWpI/spSUviMBib
	 gFAInZhwuw7ApYJI/2m4GjPBu+1LdmGAky8mnDcYITWTF5hzU6QPHbOr4OlALKz97h
	 p73E6sOuVrE2hTo08xLB2rpITKuYEFo5GD4eEyoaiyDHkofNQpMHt+yJuY9Sn2wkry
	 75FDxcFOTKQTnmvyC1MF3GLa+ZX7VVQ3015yrYhwjQz2exnWYAjOAyqjqXlTfgcwEK
	 7cdRptG6gV5oNzbX+MaJGeNYeiXk9y6HMNynpCU1oKDQUGNIYOOxbz5w9ScA7mnL6c
	 GLTp5fx814kgA==
Message-ID: <sashiko-outbox-272205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 07/16] arm64: unwind_user: Support Minimal DWARF
 CFI and FP user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-8-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-8-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:46:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: arm64_plt_frame_32() fails to match canonical ARM32
  .plt0 stubs
--

commit bc88e53dd152361cbfadc7c587a101bc380c265b
Author: Ian Rogers <irogers@google.com>

arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding

This commit wires up CONFIG_HAVE_UNWIND_USER_CFI and
CONFIG_HAVE_UNWIND_USER_FP on arm64, adding DWARF CFI register mappings,
sigreturn frame unwinding, and PLT stub recognition for AArch64 and
AArch32 compat tasks.

> diff --git a/arch/arm64/kernel/stacktrace.c b/arch/arm64/kernel/stacktrac=
e.c
> index 3ebcf8c53fb04..a85a12ba71044 100644
> --- a/arch/arm64/kernel/stacktrace.c
> +++ b/arch/arm64/kernel/stacktrace.c
> @@ -619,3 +621,194 @@ void arch_stack_walk_user(stack_trace_consume_fn co=
nsume_entry, void *cookie,

[ ... ]

> +#ifdef CONFIG_COMPAT
> +static int arm64_plt_frame_32(struct unwind_user_state *state,
> +			      unsigned long vma_start, unsigned long vma_end,
> +			      struct unwind_user_frame *out_frame)
> +{

[ ... ]

> +	/* .plt0: str lr, [sp, #-4]!; add lr, pc, #; add lr, lr, #; ldr pc, [lr=
, #]! */
> +	for (k =3D 0; k + 3 < n; k++) {
> +		if (ip_idx < k || ip_idx > k + 3)
> +			continue;
> +		if (insns[k] !=3D 0xe52de004U ||
> +		    (insns[k + 1] & 0xfffff000U) !=3D 0xe28fe000U ||
> +		    (insns[k + 2] & 0xfffff000U) !=3D 0xe28ee000U ||
> +		    (insns[k + 3] & 0xfffff000U) !=3D 0xe5bef000U)
> +			continue;

[Severity: Medium]
Does this pattern match canonical ARM32 .plt0 stubs?

GNU ld and ld.lld emit ARM32 .plt0 as:

  str lr, [sp, #-4]!   (0xe52de004)
  ldr lr, [pc, #4]     (0xe59fe004)
  add lr, pc, lr       (0xe08fe00e)
  ldr pc, [lr, #8]!    (0xe5bef008)

Because arm64_plt_frame_32() checks for add lr, pc, #imm (0xe28fe000) and
add lr, lr, #imm (0xe28ee000) instead, it returns -ENOENT when a compat
AArch32 task is sampled inside an FDE-less .plt0 stub, cutting off CFI
unwinding during lazy symbol resolution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D7
