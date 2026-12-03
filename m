Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314869;
	b=cgoER+m084VnBqcHFNKykp86oqq5Gn6bICReTL+UXqAbOg+MwICCQhZHhr/fiB8aKM6Y
	 wm++6hD9K9XOWqmDxjvyNkF4slXYFWaRUazooNXwVsYo5/lRosDhIpgEEaN5d9Ucm3UQr
	 gVrUkjKBYHxKtwbh1y3Jwdzw0ZWqdo52IVVs/ge8/y7bmrWTxrMEQdZV8JgyMpZCsPpwN
	 krJT9CZXaDrE64OhZi+zsPTi6wwC8F3R/aR+GAdJv9HS0uCStYOT7byyx2M/wuzrkqP9P
	 rIHovq5TFqyLTto979rOWryW4Ia43nQtQHhikbz3dS0kxtZItlxc8+Niy912NZAkXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mLXln/HzRLEDMLKgerxaU8OxsKb1cZSGD2w9xqrxRX0=;
	b=GZ0+yyRsIPihF0oqD4//8QccSnaCstpBpCGfTMLRz0x3uT2eINJSGdJ9F15JXWRe1OcL
	 jX2PYebY6+GJ2S/gq5IoopjyZnZ/m5ivQBMXynxOmKzV6zrjzV9SlLUdW/x8IRBNP8FzT
	 8Wg07GOOV9jNMn2HFkGcdnxkNpxHJBXJuUThyhtDZrOcKULN1tshZLaAdw9A+kf/4eLEG
	 vac8+AlYUIST46PKFRaHakmVm6/GgcyXjYOwCw1QmNj9pFg0B/S3fa0i8Lq/okIcsGX+Y
	 AJWwj7u9NgLK0uo1VPmPRc9qlQx/NHnfMDWRXPMu0CmUYGcECJtqfBIyxjXFQwRkvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuIFlAKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45515606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 16:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuIFlAKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C251F000C1;
	Thu,  3 Dec 2026 16:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314868;
	bh=mLXln/HzRLEDMLKgerxaU8OxsKb1cZSGD2w9xqrxRX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PuIFlAKkNv8jT6zVFzGmq0l0m1azrKhYzhsuBC8oxoJpTnMRO21UhUg/4G3Iu7LkC
	 GxzFrO6OLHFsTwZOg0RFHskRFB+s8oFXYY0Z84+owkOr+j6tEZ5mNQ+KzT/CicPBGJ
	 /0Ni0jKpuOLULiDxRHwBUszwwUT//PXn2mOzJ9o2VNa/rv2A3oKZxtWL/UA0D13iDD
	 192BempYUm454w99EeEKlrSPfoIocMexpu6qXkjfFNAdjD3GDBREJ1O7colr8Em4aU
	 wc5qbe+1Vs234Bf/Gep2wAVI1H9/BEQYNhOLiDDQKrhRtrA4+P276XCcrFdoMVmGkR
	 GCco2x00HR1mA==
Message-ID: <sashiko-outbox-248190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/vfio-ap: Unregister the debug area on init failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203161237.1025099-1-haoxiang_li2024@163.com>
References: <20261203161237.1025099-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 16:21:08 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

> vfio_ap_dbf_info_init() registers a debug area via debug_register().
> However, vfio_ap_init() does not unregister it if any subsequent
> initialization step fails, leaving the debug area registered.
>=20
> Fix this by calling debug_unregister() after unwinding the resources
> acquired during initialization.
>=20
> Fixes: a084c44eaa6a ("s390-vfio-ap: introduces s390 kernel debug feature =
for vfio_ap device driver")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203161237.1025=
099-1-haoxiang_li2024@163.com?part=3D1
