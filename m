Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400147;
	b=jsLySxQVuYUf/tGiqZJx20pj6sK/O9WI+mjgzokf3Fp2WYVhAulMsTn9clwW832Mdf/W
	 VO6FXi3i99yVfMjeZErufFTd0jSrCnbBO0Lo1PQ3HfIB/cuMQF5y3uD159kqYK0NxxQ3j
	 +YHwx8TauB/txJLA3YBxm7c+htQXnuZDqaMm1JL8VtRk4oA6iNhdMqNXD7Rc3jgD0WijG
	 nQJeLLVW/DiHnZxNshEpDoeDcpkpVmXKe5EvWE7Z8Hk9lJ/J78/RKwDEb22BoD3J7xK5u
	 SaTfomJ4Olwz29kkoGkTpgSCKDc7aKBea41bB3L4XVDoaDxSy9jBUwAaKiD/X99he4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MCcPza9kvpAdU6xDontXj0SUF/K2F1SCtL/wJi8VaXA=;
	b=Hr83tkzA1ZUTyqwS1vp9ZB8ELYtl6BDr0DU7B0dbdwVjda385HbtXj1QjUNOM6N/yyNT
	 cQUMN67b1Nu+Xqk2ykuBKOLocAGrkUJfbDHgEE+BByXv5aF/oQDS0XWeLq1thGA/d+hEU
	 opoR0R0SEm/JpAXtKDHnm9V5ZbRUYgW+PyjTrhEu5DF3haPvwt/IQJQDOXxUFSw1vwrbJ
	 JKOFWz2VpXstFExl2wIBUY5FbOsfRYOeLQrEBgqCEcmhjKdt8u7U04SBxW9LwMKQCrOAH
	 JzsVf+TTCfcj0Xr0/lNxDp/UbXFbll7dyM5awXpVJ3UVYYc4ovZkw4T0M0inm6FZRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F61fGD/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08737606A32C;
	Wed, 16 Dec 2026 05:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F61fGD/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F8F1F01568;
	Wed, 16 Dec 2026 05:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400146;
	bh=MCcPza9kvpAdU6xDontXj0SUF/K2F1SCtL/wJi8VaXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F61fGD/sDTqDMhMelHSauFkZ899fUGdI7FE5ECJ2rY5gCDRZhjlyhUHW9jYh8sFXO
	 UqNdZFoLP2QXXtL1iA444UqHSpN6Jc2xKWtgrAZEgC/QJCejenFYp5fdzTfXEtrfpO
	 NqAYMetdbWTjKSao+FccMsZFUZeZ7PuU/LUOTiz4emHNyhvYZtqt6tj2bj0Gi2NI2K
	 7Q8l3sWzPVCRsdme1IpW1PiorYP+C6cRY+HtMCSNJznZF8JsbUwVpCYHo+jF7/Ioxk
	 OxiLm0ZZ6PaUASy19NtLu472UBzv8jAKxnZ+W8Xts1q3c/WVVOlmONyD/nvLDGJMT0
	 BrEuTt0WVnE4w==
Message-ID: <sashiko-outbox-272211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 01/16] unwind: Add Minimal DWARF CFI bytecode
 interpreter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-2-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-2-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:49:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] unwind: 32-bit FDE range overflow missed in
  dwarf_cfi_eval_fde_streams()
--

commit 1b98e5e558b1a74e8ad676d6795835fc642e9a46
Author: Ian Rogers <irogers@google.com>

unwind: Add Minimal DWARF CFI bytecode interpreter

This commit adds a bounded DWARF CFI (.eh_frame / .eh_frame_hdr) bytecode
interpreter under CONFIG_UNWIND_DWARF_CFI for both kernel-memory and
user-space unwinding.

> diff --git a/kernel/unwind/dwarf_cfi.c b/kernel/unwind/dwarf_cfi.c
> new file mode 100644
> index 0000000000000..6d16462f4288f
> --- /dev/null
> +++ b/kernel/unwind/dwarf_cfi.c

[ ... ]

> +static __always_inline int
> +dwarf_cfi_eval_fde_streams(struct dwarf_cfi_stream *cie_s,
> +			   struct dwarf_cfi_stream *fde_s,
> +			   unsigned long pc,
> +			   const struct dwarf_cfi_arch *arch,
> +			   struct dwarf_cfi_row *out_row,
> +			   bool is_user)
> +{
> +	struct dwarf_cfi_cie cie;
> +	struct dwarf_cfi_row cie_row, row;
> +	unsigned long init_loc, pc_range, end_loc;
> +	int err;

[ ... ]

> +		init_loc =3D faddr + (long)rel;
> +		if (arch->ws =3D=3D 4)
> +			init_loc =3D (u32)init_loc;
> +		pc_range =3D rng;
> +	} else {
> +		u8 range_enc =3D (cie.fde_enc & DW_EH_PE_FORM) & ~DW_EH_PE_SIGNED;
> +
> +		err =3D cfi_read_encoded_ptr(fde_s, cie.fde_enc, arch->ws,
> +					   /*datarel_base=3D*/0, &init_loc,
> +					   is_user);
> +		if (err)
> +			return err;
> +		err =3D cfi_read_encoded_ptr(fde_s, range_enc, arch->ws,
> +					   /*datarel_base=3D*/0, &pc_range,
> +					   is_user);
> +		if (err)
> +			return err;
> +	}
> +
> +	if (!pc_range || check_add_overflow(init_loc, pc_range, &end_loc))
> +		return -EINVAL;

[Severity: Low]
Can check_add_overflow(init_loc, pc_range, &end_loc) miss a 32-bit range
wrap when unwinding a 32-bit compat task (arch->ws =3D=3D 4) on a 64-bit ke=
rnel?

Both paths constrain init_loc and pc_range to 32 bits for arch->ws =3D=3D 4=
, so
their sum never overflows 64-bit unsigned long.  A corrupt FDE such as
init_loc =3D 0xfffff000 with pc_range =3D 0x2000 fails with -EINVAL on a 32=
-bit
kernel, but on a 64-bit kernel it matches any 32-bit pc >=3D init_loc.

Checking 32-bit overflow when arch->ws =3D=3D 4 (for example rejecting
end_loc > (unsigned long)U32_MAX + 1) would keep validation consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D1
