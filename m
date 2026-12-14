Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292323;
	b=Xw/C7ArtM0Q0gQrkrUiN/tl0kansNLvtQcG6gLlXnQQe8mlkilhlMVk4lnPdU6vpZCJ2
	 GvzICRYVr1a1jWlEPok21RxsyuygQpIcJjZ7NH9lL1oyP1zqUztkt01yxIZG8ZT1tM08R
	 OMUmMVCoHW9duKb5oz+ZqEWIb9OON8qt85Pn2Hc029T64/wJb+GAhhpdn3WBX4eZV9X99
	 Mh/PFPXglXoK1rHB8ZRhAC1nCs3HUd+5NR+NiJDdZOtFvuDpBlAgcxjApHMHDsKLyX3qp
	 qrhjK6jeLDdd3hiY3vNZLQ2IK8NzD2Xn/uoyRCSmCVLN98yoWryx9CNGV0Ge74InNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k0UIs84SGv6zRaRRLs8/xl/VjpMy74zJDTrHawYRH9o=;
	b=OBLPXerAIl4TiHVzvY0CJVwN++jnIa8K8Hw6UhMapNsJYWmrz5ThM2CWuaEzlRvqZOXM
	 CbUghGa2K02RmrWdbmSOhf2VfKPAuUjFsPycWbNiLz6RpmwxFcYVhjcJ0AFBljINXsEtk
	 SpmJeIrf0TgjnsEYbEUvVSIzSLijjQsgVHYHvO8CopIcQbctIjFCzmL+VEqAkGTDI7xSI
	 J6fbv1Du3ceWRnHcHEJrpzjU1VoNMJ008mH5nyWKNOiwFw5Vpnu8YvXaCPgDl4/NfBYyk
	 fUCgB5AWZ3aMuHyZPDhadf8XLzSUTVk9OG0EIojFrselaQebY4LO8nnKG75Gc83icfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml5tJfc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142A7606A326;
	Mon, 14 Dec 2026 23:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml5tJfc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B651F00936;
	Mon, 14 Dec 2026 23:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292322;
	bh=k0UIs84SGv6zRaRRLs8/xl/VjpMy74zJDTrHawYRH9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ml5tJfc0nbrYb//1tRuxLmRfWcQ3mV0VbxviOx7t4JvV1ojAHgrJbuwllwSL2KfpI
	 73hj8MS6lDoACbWXUY5GdMqydSP+YwKEttzXX597B+mZ2869YOb64ax1BFnxNMLj2D
	 r6eUhTLx+YrIP0/OKCa3qpsEg9Oczr/T/Q/IUvspWbW1AYvQRLthsCuK57nnyzkUOl
	 T2uV6NjTMjkgwR7hDHan1IwYiMegq5lWNeErneLFqM/r2vR7czgcPXNHfmAD52pB7U
	 hSyC/9bDDtO7IVcm9oN7Xh31VWIMu+VwVYEUcpt5dOgeBBrCuLOQ7Hy3olVvbgAws4
	 nb96DEs3IR37A==
Message-ID: <sashiko-outbox-269646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 01/15] unwind: Add Minimal DWARF CFI bytecode
 interpreter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-2-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-2-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:52:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] unwind: dwarf_cfi_unwind_user_table() checks prior FDE before
  signal_pc
--

commit 278332b12c07b14dc023c64431341654a81e8419
Author: Ian Rogers <irogers@google.com>

unwind: Add Minimal DWARF CFI bytecode interpreter

This commit adds a bounded DWARF Call Frame Information (.eh_frame and
.eh_frame_hdr) bytecode interpreter under CONFIG_UNWIND_DWARF_CFI for
in-kernel and user-space stack unwinding.

> diff --git a/kernel/unwind/dwarf_cfi.c b/kernel/unwind/dwarf_cfi.c
> new file mode 100644
> index 0000000000000..83e30f92d8f16
> --- /dev/null
> +++ b/kernel/unwind/dwarf_cfi.c
> @@ -0,0 +1,2193 @@

[ ... ]

> +int dwarf_cfi_unwind_user_table(const struct dwarf_cfi_user_hdr *hdr,
> +				unsigned long pc, unsigned long signal_pc,
> +				const struct dwarf_cfi_arch *arch,
> +				struct dwarf_cfi_row *out_row)
> +{

[ ... ]

> +	if (lo) {
> +		err =3D dwarf_cfi_eval_user_fde(fde_uaddr, pc, arch, out_row);
> +		if (err !=3D -ENOENT)
> +			return err;
> +	}
> +
> +	if (have_sig_fde) {
> +		err =3D dwarf_cfi_eval_user_fde(sig_fde_uaddr, signal_pc, arch,
> +					      out_row);
> +		if (!err && !out_row->signal)
> +			return -ENOENT;
> +		return err;
> +	}

[Severity: Medium]
Can evaluating fde_uaddr before have_sig_fde shadow a signal trampoline at
signal_pc?

When a signal trampoline lacks a leading nop and is contiguous with the
preceding FDE, pc =3D signal_pc - 1 falls inside that preceding FDE.
dwarf_cfi_eval_user_fde() succeeds with the unrelated function's non-signal
row, corrupting or truncating the stack trace instead of using sig_fde_uadd=
r.

Even with padding between the two FDEs, dwarf_cfi_eval_user_fde() and
dwarf_cfi_eval_fde_streams() validate the preceding FDE's length and CIE
before checking its PC range, so an oversized or unsupported preceding FDE
returns -EINVAL or -EOVERFLOW and skips have_sig_fde.

Checking have_sig_fde first and accepting it only when !err && out_row->sig=
nal
(falling through to fde_uaddr at pc otherwise) would avoid both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D1
