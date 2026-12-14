Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292192;
	b=jcs6z4F6SxRdWdjpndolAKTSyJeNEX4qBdRfmTov9OcSqq92beuZIOPATie6xcebuHOv
	 JfP8wBSUhkT8xf4TiVF+B2Dt8Xm/n04GvHRwpBFUooJ/xyTcobps80ea4lrTl54WektaH
	 z1vm9hMxkuK7n+b9w/cZxVbB/6LV707q/wCOmY0ufHRju00fgoAcnlPgKSDXP4wsRpuVB
	 ZDB8n/8laeBj/b3F29VrYGgQeorVqormFLnj5xMPffDn/VY3uS8yGVTc9ypWBC+ojY8G+
	 54o1ml2f6DR8fCbvxC00VUdFXfbKAl73zteMmDr4IUaXYNZxM701/lohFwSJSVT9aCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Khc31s3DA7tzyFFMFbEcj0/LYhffTde79Z08WFVe6t0=;
	b=iF/2OMpXEcbM8oNaCgTtJuvsSdXNaHZELHSNkWWRXZ6XyzenFVVag8ZD7uSP/QECrFeS
	 LFqEa1VEncMwQO2nQ3YzzvNVNpoDEIURfLZJP0vc0DKDx9S8PsVOOqY8riXZDa1Y6iMOb
	 Gfeww/+20W2BG75P0ar8wJVqi2VT+dhjnY8DFsCbhdClAyl/x2Q2Q2l1KVDavwio9+c0H
	 QPIdmoLHMnQN3MMxQ1G2xi4cOrIqcl4k0XKuPaQh843CVWfpuQjP+ZP3tZiat3BAl4EH4
	 BvIBCgyQykYRcbJaa+umcjAdSFhF3tjMsrWBpgUvYmIquT/v3v+An0CG+4mlHBfbhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K43J8Wpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE1F606A31D;
	Mon, 14 Dec 2026 23:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K43J8Wpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEFF1F00936;
	Mon, 14 Dec 2026 23:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292192;
	bh=Khc31s3DA7tzyFFMFbEcj0/LYhffTde79Z08WFVe6t0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K43J8WpoFdzY1SD85CCe+u6/iOfHbIiZjbkolAloksng2KKwvt1/AZpSdpCLhJj+7
	 Pvq+JCVKUXVYvofNZdiC3jBHtkAlKHLIvhKTr61GjIvme6sqBr/rmF18THxaiCQ+8l
	 cb17XbYimXh/CiPJ1d8SuUZpKDfJEFazqg8snv0TadJ2JGA1cHT78IxCxqWygusjaw
	 NG6QG98YeMParjKMqej6GhTIwMmrx9KmeN7xeWG/eT45EvlGl1XtViBqMjiG+Acuf+
	 DnhTl5/IztXyanhuPCuCpq5BZSpjAsnLhSaE7iQbjpk5DBvvfqRzYv7gO1TkCe1WKE
	 59Xi3sxhykvVQ==
Message-ID: <sashiko-outbox-269641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 10/15] s390: unwind_user: Support Minimal DWARF
 CFI user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-11-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-11-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:49:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390: unwind_user_sigreturn() reads user .text via get_user()
  on every frame
--

commit 8379cb86cd79ff01ee39e83212fef322fe8b2345
Author: Jens Remus <jremus@linux.ibm.com>

s390: unwind_user: Support Minimal DWARF CFI user unwinding

This commit selects HAVE_UNWIND_USER_CFI on s390 and implements the
architecture hooks and unwind_user_sigreturn() needed for DWARF CFI user
stack unwinding.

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
Does unwind_user_sigreturn() probe user .text via get_user() on every
normal stack frame?

unwind_user_next() calls unwind_user_sigreturn() on every frame before
unwind_user_next_cfi() while state->nr_signals < UNWIND_USER_MAX_SIGNALS.
Since state->sp_valid and IP/SP alignment hold on normal frames, each
frame executes an mvcos read from the caller's executable page.

Normal CFI unwinding only reads .eh_frame metadata and stack pages, so
probing state->ip on every frame pulls instruction pages into L1D and the
D-TLB and can fault in reclaimed cold caller code.

Matching state->ip against VDSO_SYMBOL(current, sigreturn) and
VDSO_SYMBOL(current, rt_sigreturn) first, as arm64 and riscv do, would
avoid user reads on normal frames and leave instruction probing only as a
fallback when no FDE matches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D10
