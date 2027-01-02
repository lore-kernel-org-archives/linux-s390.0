Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873713;
	b=osOg4bKSTL9xSp1YhnZzfr0NGR1taLyA1HrDgNHuml7OlTGPIiDkYveKiRTlxCREJ0Os
	 c94Ol/BAIWibVd+Uy5qeseGCTz7VisXGL8VslxyBd/ywO6Keaa359Y5/TqYqH+bbVpgMs
	 +ycYPfdlTPo8ZTIyidMOaOtFbVxXOkDEooc5Byh+E+rBjo8o5zWjt4WgDvcN4QEKTPN5n
	 v9vVGUqbRPmUBvFig6/X5yTtXxsnNplN2iTT6NQYQ77RQmPDLPxM9uPAMv4M3CXRc1DXr
	 oHrfwTRGBzYcZfPbltFD8P4Jq5dokGeUDP6skcGcAxo6WxFQaO2JjDzWXRnStnpd0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pxvveQl6ZWWOH5I2fNKKyc+CKnbN0OPvg8OZqFRl6zw=;
	b=b8sEQx+q3TEckCjJeDkHoGuWvxOpPohrVmt1a5l9Jk5fzaq5yU7fw0QCy/xbeOfewA6g
	 5fhEo3rMknoUALjOu1Yi54H9MLF5OPhvQPKjNHleroC69adJN0yCLBWB9goBUaTmc0nHx
	 YDHDPgze5hrz+5/S4qzeLHcEkrCFxKf/Z8Ir2u0+1T5kDd9qz/YxgMKNnypw38FVA/4rV
	 Vs3gEFwg8C6h6IexV6ODdoSxlippVX8rmKaj4hWDhGO/GkaspizX9YSP6abTuADbttXFd
	 ogVevp7vcyHyAxPZR84eLGPGSLQRUJN4dhTHIflHvjItzPfYLivDNPhIT99fMW22NDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NaTDBeq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF03606A31F
	for <linux-s390@vger.kernel.org>; Sat,  2 Jan 2027 07:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaTDBeq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55AF11F000C4;
	Sat,  2 Jan 2027 07:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798873712;
	bh=pxvveQl6ZWWOH5I2fNKKyc+CKnbN0OPvg8OZqFRl6zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NaTDBeq/+ha4H0I73jcMizJ8Eh70Rpw+5KuHpzGwtNKfRBTBYsONziTiRHxw++VZY
	 1WoTBluxwtsaOdAGlTgqHk+TVUjZODGtTQ82iXMw/to3+RLi88+NiA3dRnmsZXwQep
	 pei0aAx5ETYpJB9Y59fcJDr79wr4eBMA4hVyxAizb+9RKgLzuSfcIn+3C0/MyInumC
	 XwmJQYyFp/TxsYNMQmAZq4Z/CzH9IBcDtRXqT5ImD0kP1RzVTzf6J/4JB7q92yErkE
	 t8d4PvtgStUjObD+AuWm+9+qvP5LB7ogpIA3pcxk532FymydVAx9NvKKwoftbHVcW6
	 1V+HfcngYmlkw==
Message-ID: <sashiko-outbox-295229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/boot: Allow KASLR without CPACF KMC-PRNG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brendan Coles" <bcoles@gmail.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20270102070044.22092-1-bcoles@gmail.com>
References: <20270102070044.22092-1-bcoles@gmail.com>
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
Date: Sat, 02 Jan 2027 07:08:31 +0000

> check_prng() disables KASLR unless the CPU offers the CPACF KMC-PRNG
> function. Only the fallback mode, PRNG_MODE_TDES, needs that function. The
> preferred modes, PRNG_MODE_TRNG and PRNG_MODE_SHA512, use PRNO functions
> instead.
>=20
> A machine with PRNO-TRNG but without KMC-PRNG therefore boots without
> KASLR, although the preferred source of randomness is available.
> get_random() fails for all of its callers, so the virtual address of the
> kernel image, its physical address and the address of .amode31 fall back
> to fixed values. Every boot prints the same addresses:
>=20
>   startup: 3 level paging       0x0000040000000000 vmax
>   KASLR disabled: CPU has no PRNG
>   startup: Randomization range: 0x0000010180402000-0x0000040000000000
>   startup: kernel image:        0x000003fffe150000-0x000003ffffffe000 (ka=
slr)
> [ ... ]
> PRNO first is safe on older machines, because cpacf_query_func() tests
> facility 57 before it executes the PRNO instruction.
>=20
> Fixes: b2d24b97b2a9 ("s390/kernel: add support for kernel address space l=
ayout randomization (KASLR)")
> Signed-off-by: Brendan Coles <bcoles@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102070044.2209=
2-1-bcoles@gmail.com?part=3D1
