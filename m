Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336182;
	b=AvG3nX7z20/JyF9RIgnvvzYXFzvdXdS2q4ICj8SoSRvEOHHwjXtpl794zoxVMlIADVOO
	 TaLFS4gB0Ntjy001RqJjqLFCzY8LIAYQg5ARg8FmFufxgF+rIfFL2HAt5G/vPMwdWoBHd
	 DAQxbI7coZAcLy/UUc13iw1Rg9sjwi7QP3YjxmJxq2FTZrqT2Ktv+djUU5Ar10ERbEolw
	 fBcB9ibHHPxHf2G0QM1eCdJvePUf9rrDlWdvAoOvqFv6BvYwOB9Cqy3bHZr7os9GiDU8X
	 rOnU2sXYWy4Pg2H83EL3McrJKmo4CX810kix5D4U2LI+CaQ/zHx2lamUvF8Sx7nE8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mbjHFuknPD+T8TiUrw/0uLOWWUzVCgk1JBCVkTTYjkU=;
	b=jJVPL6OihOvhAZd6SN+bA5KYcZ/rPnjQQIKdr6rT6CIHVGAoM/6BbMpRhWV+DaALiZcK
	 kCkDyHcNGZQydCQifoq0Ft4IZZJNGCWhQgq74FriGliFIzq9iqM2X8cRC8OWGkaHz445F
	 fwgrrqk+8X1cfq1s2gPCTc4oXDH0h/cg+lzuAgvy48ANN6iNlPf32GnoXCu11ejafYGA1
	 Qyapc6Sor0pRxb7GwjTVEkodmpTC9BsINpd4krk0nRon/HPnVMTFYAVfbLVsPRG27udGV
	 lMNVLfj7Iwl2CwSc49JdqxL1yaxrcbEI+frlOmBgZgGrQ85neSiKuVonnUmS0ud7l0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqXqE9gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133E5606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 12:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqXqE9gy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613C41F00936;
	Tue, 15 Dec 2026 12:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336181;
	bh=mbjHFuknPD+T8TiUrw/0uLOWWUzVCgk1JBCVkTTYjkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eqXqE9gyIuz6Osih4YE9tbrFR2ufAYS69jMHNtJA86TaXiiZCucogzYJmuS4ig/tl
	 bALLrKFvcETWFIL7iMLy6Zm0zyDRlKB1F95NfvVrh3r9ixkkagLYK1L+ZVddwnyWd2
	 LBHWn1RTvVTCKWiRlbvlk+MpNTuvsZBqLQJQZvqpDZYzJjXJwcXk5k14ZfXSn2phDa
	 GEBT/N+2NXli8lcq2Lkez47Y9diZrB3U5gFHdZjB5wwTvygXB96bCa9kaVCGc/KEcL
	 JFjSwD+HDv9LQrpeP80WsXtCW27jWSONE5jomdBfjKkhXsAttetuNFsEVLiq1CYp6Z
	 3NjIl6ZGQpJXQ==
Message-ID: <sashiko-outbox-270535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Polensky" <japo@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215115307.3709145-1-japo@linux.ibm.com>
References: <20261202163721.2587240-1-japo@linux.ibm.com>
 <20261215115307.3709145-1-japo@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 12:03:00 +0000

> Newer rustc releases stabilized backchain support on s390x and reject
> -Ctarget-feature=3D+backchain with
>=20
>   error: target feature `backchain` cannot be enabled with
>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>=20
> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
> attribute instead of the generic "frame-pointer" attribute. Older rustc
> releases do not do that and still need -Ctarget-feature=3D+backchain.
>=20
> Probe for -Ctarget-feature=3D+backchain and fall back to
> -Cforce-frame-pointers=3Dy if rustc rejects it. The target stays
> s390x-unknown-none-softfloat, which is required to combine backchain with
> -Zpacked-stack.
>=20
> Signed-off-by: Jan Polensky <japo@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215115307.3709=
145-1-japo@linux.ibm.com?part=3D1
