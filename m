Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671009;
	b=fLBzLSnV06IPrgajyGEoPG7hErECGRW2b1dIhm+bWvQSqLL+p6O8C6zFMbgX8u0ZpQxp
	 4tTuRFJEvjAtwopPlyTgEr07K2DTIT2q3xYdaziWbNTxxzYFaZmzviiZoAVsDCyt/lTpU
	 j8xfZz7zDxAPTgdAMCm7iXgenRsa3q/9qgSnVbdIFtkzDi7elb2X1zPrt0RjQuG2GdUk/
	 z81DFoZXap4e0ZXdPMYCLmlCUOo8/tUx25y4e2NzE7ea7Llfe68zmZNx9Zwjkfg+/8f/e
	 MDLVneODmoWwmgNW+4zCkxsXU1SY4w6WjUHLzzkdIAaqe/J2cqfFS3Mq8uJBPYFuPRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0VqUs2Gkgvyizk2i0+Axk31TGKdXaXDMZ751iybevO8=;
	b=w7S2xeokWlQhUl370fgLo6JnAn/KKU1RMy4QwnTEi/VJg+vjkt7u1srW6ylAuIS5+8YI
	 eFsFWHjycvFOjj4vVe6sx4Z1bhSOhwlL+2MCnweuGCPubuw9KUrlkuOiQ38hslOjzj1uc
	 0nacG4WK1VYgPam4+ZumguD6AdU5YosePYASO9+72BFf2iI0ykk3UwAm+17Zljgwpm1ko
	 iCaXmGCDfKOsXr0cBjZU7FXHcexJPgMciS8qt0Nx1WZlXM87Uy/57VUW4n//dVJhI0C2L
	 LFxDD1/X+Gxt4tKzIQPDd6kpxOmaetIFmUmYcYewWuzLOt/QK0ewBH78E7brpSpkHcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlFtSRdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25A6606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 19:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlFtSRdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B354C1F0093B;
	Mon,  7 Dec 2026 19:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671009;
	bh=0VqUs2Gkgvyizk2i0+Axk31TGKdXaXDMZ751iybevO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KlFtSRdBG7sEFMwTGQsLTHucjSD32bi2zf6LN/V/kAKFTbXvXMs5saz6cPHzL0QVh
	 lX+/B4aqtoJqnqaeL5M9g2zLts7gn/HaMGzPW8PrGOxY2WuFGrXT/4pNQn/4pYTBla
	 nL8VmWeyTwGFPAMAADjK8HjdFpSIRPdxhPRxHZRI6wDi94PIWt3ZD9KYPT/B51exxH
	 LmNayGEXCYzoIqkBjH27U5trqNvICecScsro3km2wFygGFs3zPyjk/6beIuGaxWrWw
	 q+/ikTQYZXknNihm/r1vxOyIUUgo6vPLEr43+rJOX6VsyDTILfOQG/zdVYPFZMBob2
	 BYC9kA4JMv1uA==
Message-ID: <sashiko-outbox-254853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] s390/kdump: Reserve crashkernel CMA memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-3-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-3-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:16:47 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/kdump: crashkernel CMA reservation can straddle 2 GiB
  zone boundary
--

commit 1a07babc796dab84538a1c80aaee534c0e6df95e
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kdump: Reserve crashkernel CMA memory

This commit parses the ",cma" suffix of crashkernel=3D in
reserve_crashkernel() and passes the requested size to
crashkernel_cma_set_size() when not booting as a kdump kernel.

> diff --git a/arch/s390/kernel/setup.c b/arch/s390/kernel/setup.c
> index b60284328fe3d..b330facc01f33 100644
> --- a/arch/s390/kernel/setup.c
> +++ b/arch/s390/kernel/setup.c

[ ... ]

> @@ -658,6 +658,13 @@ static void __init reserve_crashkernel(void)
>  		crash_size >> 20, crash_base >> 20,
>  		(unsigned long)memblock.memory.total_size >> 20);
>  	os_info_crashkernel_add(crash_base, crash_size);
> +
> +	/*
> +	 * A kdump kernel is handed the CMA ranges of the crashed kernel
> +	 * instead of reserving its own.
> +	 */
> +	if (!oldmem_data.start)
> +		crashkernel_cma_set_size(cma_size);

[Severity: Medium]
Can the crashkernel CMA reservation straddle s390's 2 GiB ZONE_DMA /
ZONE_NORMAL boundary and become permanently unusable by the primary kernel?

On s390, arch_zone_limits_init() splits ZONE_DMA and ZONE_NORMAL at 2 GiB
(MAX_DMA_ADDRESS) and memblock allocates top-down.  reserve_crashkernel_cma=
()
calls cma_declare_contiguous() with base=3D0 and limit=3D0, where cma_alloc=
_mem()
only avoids the lower 4 GiB when limit >=3D SZ_4G + size.

On a 3 GiB guest with crashkernel=3D256M crashkernel=3D1G,cma, cma_alloc_me=
m()
falls back to top-down allocation over [0, limit].  With crashk_res at
[2.75 GiB, 3 GiB), the 1 GiB CMA region lands at [1.75 GiB, 2.75 GiB).

Later, cma_init_reserved_areas() -> cma_activate_area() ->
cma_validate_zones() rejects the zone-straddling area.  Because
reserve_crashkernel_cma() calls cma_reserve_pages_on_error(), the pages
remain PageReserved and are never returned to the buddy allocator.

Constraining the allocation in reserve_crashkernel_cma() or cma_alloc_mem()
to a single zone would avoid leaving the reserved pages unusable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D2
