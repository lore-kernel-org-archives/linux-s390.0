Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337504;
	b=06dQjjOxczJ5vUBWUeVH7xy/j2eZWfOvoVLNJcCpu56oq6VAGvzqQHKb5Z/NGPDaghFq
	 Gsz9cFV80FR2SSDehBkYA138k4LSFaAjXtyIoyN7UzydOcwqu2xQtMX+itG8Mh/Ly0TV1
	 Vt9CXT/WJsGAxHHOwzWlAIFI0zdZzcERdzveAOlrBqs9Tpe0y6f4iQq91zLOpWSxIYp1w
	 aBxyvbbIqWQKxaeVwlM7ePUF9jyq9WxZErZ7Fpx+B6+89HCCX+V6ElrKiYBHiDBk62N5b
	 QoyQq/iOZ3A83ge08Uyz3BlHgwhYMgnO09GyzH42vHventtbgSGPWdONd7E0ZYUQMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lCUZdWDidMntysj5ZQtTJLH0tWgB6Cdjxesz3qE3WqU=;
	b=zlS2sldj71XPJ408GEYHHPWQSk7nMUJu/XKaGNbpdmsS8xk/K9WAnDmQBUJRPrbkDsJG
	 Et8TqpyhR+spNHAD8mK0odBsGFeJKKJQSLvaNngt+0j/uzhY1Os6Ls3ILBSdoXyeSZw1u
	 KsSGQcdjy9EzSOwDdbQnWyAxXzbdYSynoR6DZJPTQn38RFgUi0UJfdH5eUd1adANri7SN
	 q/CDe8/4aWU8Nn1UDbjeqWhXsuabE7iMB2s5rxuodoDEungURjfBw+EM21vVbDW1qLLs5
	 ZQp2sqYKEYFyGt5JRw8Q81y4BT4OaY5o2LeuUQJ8yDyY+paikH8ff838Y7pkJcn9iYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYaTEwht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58DB606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 12:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYaTEwht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2831F00936;
	Tue, 15 Dec 2026 12:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337504;
	bh=lCUZdWDidMntysj5ZQtTJLH0tWgB6Cdjxesz3qE3WqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYaTEwhtSIux2BRokxvWdi6p1ZpccuPsS/utcaNkjZ2D26Aw66AFfs8oxCuEzkuAj
	 6ubQRPn/cudSWTC2io2YxCMdwKHkkvdXQLNzA07n5icgKPEFywWybOBOA85whseprs
	 0xc2Z6d9HDKDS3EAur7iS5oMsZTAmSWhchdgcnF+cdJMbg5G3SPsHXr28PWMi5RzJL
	 gABjuzyaSOJCP9lfSyktSyU295eb8TUGgq4Dcngfp7sl3BddJqTM6NqlhbheHvvDi4
	 2kWSnYgwUlk1NgJ9ZTF+Rrmgo19cYTW+GCiRsZYU4UWvYccWWiFZ1Jb4NH/9sUgCc8
	 2nZpvbHHP+aOQ==
Message-ID: <sashiko-outbox-270583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Polensky" <japo@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215121234.3878663-1-japo@linux.ibm.com>
References: <20261215121234.3878663-1-japo@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 12:25:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/kbuild: unconditional rustc-option probe runs without
  CONFIG_RUST
--

commit fcfe95664fc6cac5e81c20e4ff676e7fa7dfe9cc
Author: Jan Polensky <japo@linux.ibm.com>

s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=3D+backch=
ain

This commit probes whether rustc accepts -Ctarget-feature=3D+backchain in
arch/s390/Makefile and falls back to -Cforce-frame-pointers=3Dy when it does
not.

> diff --git a/arch/s390/Makefile b/arch/s390/Makefile
> index 83ecc702f7146..7f02d51dbbfd1 100644
> --- a/arch/s390/Makefile
> +++ b/arch/s390/Makefile
> @@ -35,7 +35,8 @@ KBUILD_CFLAGS_DECOMPRESSOR +=3D $(if $(CONFIG_DEBUG_INF=
O),-g)
>  KBUILD_CFLAGS_DECOMPRESSOR +=3D $(if $(CONFIG_DEBUG_INFO_DWARF4), $(call=
 cc-option, -gdwarf-4,))
>  KBUILD_CFLAGS_DECOMPRESSOR +=3D $(if $(CONFIG_CC_NO_ARRAY_BOUNDS),-Wno-a=
rray-bounds)
> =20
> -KBUILD_RUSTFLAGS +=3D --target=3Ds390x-unknown-none-softfloat -Zpacked-s=
tack -Ctarget-feature=3D+backchain
> +KBUILD_RUSTFLAGS +=3D --target=3Ds390x-unknown-none-softfloat -Zpacked-s=
tack
> +KBUILD_RUSTFLAGS +=3D $(call rustc-option,-Ctarget-feature=3D+backchain,=
-Cforce-frame-pointers=3Dy)

[Severity: Low]
Should this rustc-option call be guarded by ifdef CONFIG_RUST?

Because KBUILD_RUSTFLAGS is initialized with :=3D in the top-level Makefile,
this +=3D evaluates rustc-option at parse time.  Every non-Rust s390 build
(including defconfig, where CONFIG_EXPOLINE disables HAVE_RUST) and *config
target now spawns a subshell and invokes rustc to populate unused flags.

Wrapping this in ifdef CONFIG_RUST, like scripts/Makefile.kasan does for
rustc-param, avoids the overhead when Rust is disabled while still running
for Rust build targets after auto.conf is loaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121234.3878=
663-1-japo@linux.ibm.com?part=3D1
