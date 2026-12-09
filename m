Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787181;
	b=aIwsyauhHKJJc+8pQPA7HpFHmkRsLwdaCM7Ybj1jko0LSHsaaSiAftAbiZI5mXvr2hBx
	 tbHHF7X2pRlfPHIzR6AWVW9CnUqkZM1c8eAhoBrbt2n+ideUjjhlr72AS2h1fKsPSi7Zo
	 PuDx0VS/xOIL+TwYnL5w6lCbCWYPKVEmC9jgY54QnOHP/bmXGDnJwYz2HTdO+2tNTKst2
	 gcuhlv+zZPUBI7CMnll7Tg2hWE7vpG4ghR5+GmKtq14f3XZmSef3H1Ft+e44DRqrZa+ds
	 68UuEKcKDe4T0dHk4GUCBKU9Zz5pla3PCrPpiFkJEWGHLetm2/IvtoTbHsrH2z7z07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZhWoVlraO2bZtXHUB6uJZ/Df3UqRycv46E4F185QD7o=;
	b=T+l6z97piF91WzkfFwSAe8cBRAuDC/chxa2M7wndfzYXmysRZOYzRi0V7ICd6niW3IBa
	 NgNbDowDfDtUHfFVCJ3+KZdnGFHGMY8UvJK+Ng6QTutfPv4QKFXMbCrZuehwznmKJqYev
	 WxiBdeiVuxTBeA99ONmo6SgA3Rp2HiMtXHwapoY+o6s7kddnRsMx6fv9mE6Cm4fwGsef+
	 jpk/BGVzCGxubwekNFHOp/HhMxtL9RRT+bTyZWh3pCN9SnRCbWarWzVJnXYRUvVr8DZXw
	 jEycfwFcVSlI5fY3d9kV0EiEOzgTWTOqmnDHwqbQnCpDt7dQ7fKPgQHwSpoo1RDcgGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZnX1r1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAF8606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 03:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZnX1r1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B561F0092B;
	Wed,  9 Dec 2026 03:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787181;
	bh=ZhWoVlraO2bZtXHUB6uJZ/Df3UqRycv46E4F185QD7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZnX1r1E/RNIX4y+TgV3R36BfJqGr2qayMBX7OhsJS304UdDYZta/39LGQOwfqncu
	 83FpukhqvTak1XNjCAKKXht/tqxPEBzOBVie4QkceNbF94snVZnwpvK/yOJxj1vjEr
	 VA50g2Vdq2RG/JixL+NDxqCMK3p4klojIZfcM/v9f6B0oW4HDS44UfxkSIyw0LHjQU
	 KbaRKdPHmAqgwv3WJ3SI3g3+mc4dUISVMYLl5/+hv7BRM3hIvUqZEOl3VQvM8FncXF
	 dHbc373U+padubkUP8ttIZgS2/ggJa+QBlCsCcZeXKeTZqSgExYXXfRA2Msab0evaR
	 BRidJmZ84gmkw==
Message-ID: <sashiko-outbox-257974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/vfio-ccw: Fix NULL workqueue destroy on init
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yi Lu" <cod2643377464@163.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209032855.395-1-cod2643377464@163.com>
References: <20261209032855.395-1-cod2643377464@163.com>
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
Date: Wed, 09 Dec 2026 03:33:00 +0000

> From: Yi Lu <amatri@whu.edu.cn>
>=20
> In vfio_ccw_sch_init(), if create_singlethread_workqueue() fails,
> execution jumps to out_regions where destroy_workqueue(vfio_ccw_work_q)
> is called unconditionally while vfio_ccw_work_q is NULL. Unlike
> kmem_cache_destroy() called in vfio_ccw_destroy_regions(),
> destroy_workqueue() does not accept a NULL pointer and immediately
> dereferences it in workqueue_sysfs_unregister(), causing a kernel oops.
>=20
> Guard the destroy_workqueue() call in out_regions with a NULL check.
>=20
> Found by static analysis on Linux 7.2.6. Cross-compiled for s390x and
> runtime-tested in s390x QEMU with CONFIG_VFIO_CCW=3Dm and failslab fault
> injection to confirm the NULL pointer dereference and verify the fix.
>=20
> Fixes: 60e05d1cf087 ("vfio-ccw: add some logging")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209032855.395-=
1-cod2643377464@163.com?part=3D1
