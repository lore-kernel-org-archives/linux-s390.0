Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292045;
	b=3IjeOSWP3HVZHFyYRnLFkVtHWBBrjlpkiVun4hwJknbeQhpEka0l4MPxFy9FuqW1n8Yv
	 OAFmwNqABYFflPUs9JR86b1/TTx3ji3Ib6NEsIaz11n7iowMvOvB+w/aPbte/xqfQYytp
	 uP3X8Nvva1M5pIi8hK7hVGwCbRLLbeeHVemMaAopHNGu3SSDGtEZCcQc8NKNlJu+D3jQP
	 F1Yhw2QPupwj1z+LMWFyf4pu6elNdvcgyIVeV8LmeVBE5yKw/ikHuwHuzZmdNbRfQ7P1C
	 cFdEaNMV4dkp9c2H+ZGeF0/1gyMYUSklp8ZXXzaQ9s5YXH1WsqISylEGXxwGOBocFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xEfV3y1o7RQPsjsjA8wSkyT6JvZrt8C4hlMhQQjSfyY=;
	b=NyxKg+naX0bX37qvccAWmfJp3BMf0Mx3e6PkBVH9m8dGYDoykPD7SYRyRwe2wRe87ilJ
	 7yiQhyRwATuVnNABH42x7yY/AvpsfmzLrE5gOXGAXiCyaUjOJwMMKV6nAbeF5ys+CEJcM
	 wDniBWxmmFlD4vp4p3v80FBabQaRU1UkypTRPHyVtGVWnF47Zbr2UVPfirIHoNz73Ch+t
	 mVtrgPdmu1Bk34xeh1cZjRWC+0mT+KpB2ipJZIyMinYdsyX1I14Vg+9RYGzrFblfxapJs
	 dB4uiDHWQspcq6qhaURpW9w+MQy/N4JlSsFa/p1QEOYM3MYLoyA5jGmqNyRHS0VybFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfHU6CS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F6A606A31D;
	Mon, 14 Dec 2026 23:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfHU6CS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480801F00936;
	Mon, 14 Dec 2026 23:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292044;
	bh=xEfV3y1o7RQPsjsjA8wSkyT6JvZrt8C4hlMhQQjSfyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PfHU6CS9AdqgWdM0b3jqhtdERqMwfeJkjjdpsbPf/h7SoIzwgv70qTWg/0+L1c1fs
	 Ng5SsA2BnLCpYEolXV152iDWiisDOhvhsOBKl3XW8VsKFLLDsfpWRy9n1lLHUSZR9c
	 QLxUEmxOzBvyFQd0hMjXDiYTUZFRiX4HN8rSbeUARJI8hH9V/zD6ayRer1WUlaECRn
	 intHzCWoqlpqEP42eWOANuYaytax3HwAh4ArXWqFCrT11xeZyF0bHKeCVowu/9GsF/
	 faA+qEVg1cs1GsjRzdTIpm8xD5UsFyBBOvT5T5oY+aAWQ3SxSdTAqpllzorcSrRtxN
	 cAnT88lUyb0mg==
Message-ID: <sashiko-outbox-269639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 09/15] s390/vdso: Keep function symbols in vDSO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-10-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-10-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:47:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/sbom: _parse_objcopy_command() drops s390 vdso.so deps
  with -g
--

commit e5a104a96f69c453dede8d18fc12d02b56af9249
Author: Jens Remus <jremus@linux.ibm.com>

s390/vdso: Keep function symbols in vDSO

This commit changes the s390 vDSO strip rule to pass -g instead of -S to
objcopy so function symbols remain in .symtab.

> diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makef=
ile
> index 54bcf2984ca11..c8a1760d662a6 100644
> --- a/arch/s390/kernel/vdso/Makefile
> +++ b/arch/s390/kernel/vdso/Makefile
> @@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-c=
vdso) FORCE
>  	$(call if_changed,vdso_and_check)
> =20
>  # strip rule for the .so file
> -$(obj)/%.so: OBJCOPYFLAGS :=3D -S
> +$(obj)/%.so: OBJCOPYFLAGS :=3D -g
>  $(obj)/%.so: $(obj)/%.so.dbg FORCE
>  	$(call if_changed,objcopy)

[Severity: Low]
Does switching from -S to -g break dependency tracking for vdso.so in
make sbom?

_parse_objcopy_command() in
scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py pass=
es
flag_options=3D["-S", "-w"] to tokenize_single_command().  Without -g in th=
at
list, vdso.so.dbg is consumed as the argument to -g and vdso.so is returned.

CmdFile.get_dependencies() then skips vdso.so as a self-cycle, silently
omitting vdso.so.dbg and the s390 vDSO sources from the generated SBOM.
Adding "-g" (and "--strip-debug") to flag_options in _parse_objcopy_command=
()
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D9
