Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399972;
	b=qckVHxLOh9soW3RqjbUE8o5/KuF235dtryewAMKrzxgNqIpbyhf7G1asTcu8GeiEw4jR
	 LEX2rnP4y9Jt+OM8XhXoocJ5oQSBe217WCLtYejjRGn+yK7gvdU3rl6pDCmpR97yf98fS
	 SXu8FdetwaCw5CAakUg2BeHjpTJmgi+b+8cakL4v7GA2CjBF3RJVaeVATI4tyT/exf+Qr
	 x/uUrjN4olWVV9zZdXhFdJpsnl2bCFxu5md0XlNmvwxaO/DoYTchFNGdEPLNc5eqQojUr
	 Egb8zdDIOKdvVB4E81C3K4prOe/47YWryyNOJzCAUBH8KPhxfrhWdHqh2o/m6nARA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ni6kAttE4bqpvvgU+odAFeAu0eUFi6VvAhLNFQU7JZc=;
	b=nClhIvZysb/PYGaMg+9vGbF3q1SEEZpGqdtXzWPFuY4yLrg7LHg9x+peWjM4ThRlK4FW
	 +LOldDgD1myXlJzz8NglsJsNvDPCSrcC8zYRxRV8YqmgYGQjkhaoRRILqN066mujFFVBt
	 JecnM5RLS9S+24pU3g0jq7Gl8AappYLKkp3H+mUYmdyF+R8SMQm2m8+CXhxBfVyoa2JH5
	 N2o3roMZvIZD5BLVMJLbijgtWzVBVyYuM3Aq9KJ0jAEFbBGCjmJw7lzCD5n5ElBDYe59e
	 oRFWBZ3ziMXPCHjWGbSuRgNEZf1cwJETlB58tnMvsWg4F/S2uNJgtmzsaLHS4YHjaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdWFBPE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEE4606A31D;
	Wed, 16 Dec 2026 05:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdWFBPE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4CDC1F01565;
	Wed, 16 Dec 2026 05:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399972;
	bh=ni6kAttE4bqpvvgU+odAFeAu0eUFi6VvAhLNFQU7JZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RdWFBPE39QiRtrJliV79gcHKep2XhhIdpsFGlUPlaVR0j1L3VW60wZ9AOCQkRmbOU
	 NhxI2NPD0E7+ve6M1gvBuDS96x7AjxnOLc8GfV80loxbDel8uYDvzF/cbvAovpGZEq
	 GWMpbki3Hc4Jbvksds5RGf2f9esAsz3hRdLgKNcPH83XiD1keVlp4KK4ZWkbJOXUU0
	 B34H+w4BUPTrVtU2Q3PN3yHBtnjTNYYJ0tJ+hxa3DPmZxCbsog36GOSJmsUSqn8vK3
	 waZmmetHjUC3TZQZOS6t4QZ/K7sHkboLY8gwVEbr/evk2dCGgNIOTsK1eJOLTUV3B5
	 N65MivbOcghfA==
Message-ID: <sashiko-outbox-272203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 12/16] s390: unwind_user: Add lazy FPU save,
 Spectre v1 guard, and PLT fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-13-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-13-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:46:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390: unnecessary 264-byte stack zeroing per frame in
  unwind_user_sigreturn()
--

commit 7a933259097ff2d3b9be4e25afee3a6beae77ba9
Author: Ian Rogers <irogers@google.com>

s390: unwind_user: Add lazy FPU save, Spectre v1 guard, and PLT fallback

This commit defers user FPU saving in the s390 DWARF CFI unwinder until an
FPR rule is evaluated, adds a Spectre v1 clamp for GPR indexing, and adds
PLT stub matching for frames lacking .eh_frame FDEs.

> diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
> index f01dac397239d..59efcfb35b46c 100644
> --- a/arch/s390/kernel/signal.c
> +++ b/arch/s390/kernel/signal.c
> @@ -497,7 +497,7 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
>  bool unwind_user_sigreturn(struct unwind_user_state *state)
>  {
>  	const _sigregs __user *sr;
> -	struct unwind_user_regs regs;
> +	struct unwind_user_regs regs =3D {};
>  	unsigned long ip;
>  	unsigned short insn;
>  	size_t frame_end;

[Severity: Low]
Does zero-initializing regs here zero 264 bytes on the stack for every
non-signal frame?

unwind_user_next() calls unwind_user_sigreturn() on every unwound user
frame, and normal frames return early from switch (insn) without touching
regs.  Because regs is later passed to copy_from_user() and copied as a
whole struct, the compiler zeroes it at function entry.

That adds 264 bytes of dead stack stores per frame, partially offsetting
the lazy FPU save optimization.  Moving the initialization of regs past
the switch (insn) check would avoid this work on normal frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D12
