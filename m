Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883677;
	b=vs6x5NZawdCXOG3IhfH4it9kZW5mBtSvZUscrPdoKR3IybNGCZc8+8Z1DmBXke+ycb/S
	 WecWIYMXQd3CKY0lTKQCNMqh4cSVyXheWK//Gy0NIpIWN7pTrWMNXJk2j1VPVP84/awoP
	 D7D5TzQYhosbg/lWCDqcALLwK/QW+wKZ3TfGdChMhAb9bhyB6c+kUqn5Pbky6UIEkKY5N
	 8jL19JVnRuIz0SKOE2mj4tVJ3iwdHIzyEYfvpcOOdRUV7lqQgWpufIT3EIR2zyWE0jpfj
	 Ghk22pCg2Ri2qGyLwO0qzYXoOdypEpWsXNRUMwwelSRfc2PIx6VZmbzmfE5+gKilkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YO6m6v9XlAxUCUFt9vdosFBwiH32jO1VlJ6afbZP6+c=;
	b=FSrggLM4vAxCnWCMoeLwmE6RvVqDv+QjI4GpmJt8TAyKpxJK9ahxBWwEw+6zjEQBiqYN
	 CsD1sowMC2hMlQWIu44rnFsZ7V/mXXjBBLK+ciV236bVr4Jx7WEDMyF+11yrQFnf2bu9K
	 xUjUfNGMUad1aQ1aID4zxnquV/f/CF20svHvTgOVbWM0CBpSR8Tr68zHXHFzabnj3Zdnp
	 ab9Q0JSxVXA//yFXTcdDOokkgR8fr6zPTNhqjg9ERuOfIzmfWfflL0M5AJ+eaOYjC8DaG
	 C13oMs8J7aFmSCNModWBtPKuseqoEwym07Ns1IhNTHeMpKu9+7VTcaDKJnSSL0GHBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVGXmy5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8748C606A330
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVGXmy5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0C31F00A04;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883677;
	bh=YO6m6v9XlAxUCUFt9vdosFBwiH32jO1VlJ6afbZP6+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NVGXmy5m2u1kaYdwAB+C/gEh8+m/Aa7Ip3jiRSHvdTg3n7xb6z3HFCJDRYa9lpxrm
	 mbg1n9VDAcizUaarqcY5onQDRPRb9MKUV/bpTv6iwzWhzWeH8qvaFzFpRgtLeBLdMV
	 2ih3BioX6YdLKsaqyksfXVj/YHsikwgmyFr53HobvcOFhBnWuKH6ccFor+5QpkyXrd
	 ueQ8jpTpMlym7lqWj7/HlPbNmwT1y/ONWoiG/MvyddpxpujmFTF5vNu1VDZRa9ZPSd
	 KTyxuoTX3dBQpPdSSoEdROXcONr3xtBJXZJBOt1w/fP9ZFELQVrIR63+4pNImBepUW
	 kpqKNuJWpXS4g==
Message-ID: <sashiko-outbox-260315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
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
Date: Thu, 10 Dec 2026 06:21:16 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210055409.2198=
5-1-songmuchun@bytedance.com
