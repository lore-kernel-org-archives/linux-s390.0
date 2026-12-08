Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730830;
	b=WeQbT/ojkekC5HJiEeyPb5QR1pBXioyUmChZxVXT8l0EdZBrgMWVNj+1VwtThQd7U15d
	 P+g1OViPEBinzdOPbefhtyQtNA6GBDqNjhEqiBb0CoQAJ35EwTpFbMe13M2w5dDw9M2Mv
	 v/frR7licZCZQbFm8l/W4Etdq73r+qfh4BUj1ZLVleB99HJltxKqwfEt8F2uOTAzUq8Zj
	 440USZhBhZylnsPXLu6UJ+CLhi93Z6hR7gvdzMyRtWDgddPvanOeifTYLaVdkoTcC+Ij7
	 BN3Rn2l+n7ciuxW5bUPFdUJuK7KYheeiEn/MLQ4gr0okxOIkOBAGIOc3ScDH3HtgYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=815piIAEhxw1wd4rLJeNKUTBUDhgV09nqHORmSvQzX8=;
	b=neXPg3b07/9OaZcS52owzsFkZOk71Kp8ajNBBoC+ItLDcBBZZiPKbyRV5ptmMO41mVVY
	 tMLwA7coYh3ry0G1vBoFiAJChC5+7NHMOvJDeOMKGjU42vg0s4PswopgWo8kWfqMRPZWr
	 axdfYb5HVD/Vt6bBBj6olSwMf8V4aJXVHVIghNN+8YJWpYck7lzOrp2dam21NqJp5I/6P
	 fEuKiCUp1tel+Lc6KYcu+IKn3b3TZ9/0iaBmWt3Q6vnMArsfCk4FMbOZHDnbRxOg5iuQq
	 6uLLjfKIQeI/bu+j9ge7tBGU7lRDdaTfJoyd7B78wI/ut7+7YC//RaXhxBkMdgLivwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/zg/AeN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA583606A32D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 11:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/zg/AeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C151F0092B;
	Tue,  8 Dec 2026 11:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730830;
	bh=815piIAEhxw1wd4rLJeNKUTBUDhgV09nqHORmSvQzX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D/zg/AeNH1J8+2W9zH5fWOpAWqh3WGg12k6uw5hBo4iw1P08jgRk8pmy5hl8uoE0L
	 p2Hw0p/3CC03kR+pG2I5ve9nCHDoW+KQxys9fwwVVQ+O67DF+TeHOxP4DRT751pcUg
	 OSxXJJgcq2Uuth+l/2zYI7AeJ+hJ/iYFJU0Fn0y2aN947ofzXBbMfL/8vFjTY6nfDm
	 7vuwz39wjp+wDsv5pnGIQvTnWhkpKMjarl5gcLcPDfJ8/ib5jD6E1chi1n7aefXj39
	 UxTJCUiRa8dMwVzrxLoNt+J/H4VzKrcW7Q8ma+evqFJ7ta62IVOKu47hi3VS8+ZpcP
	 7+mfkBFhskRxg==
Message-ID: <sashiko-outbox-256363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/nmi: Do not forward service-processor damage to
 guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: linux-s390 <linux-s390@vger.kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261208114329.592843-1-borntraeger@linux.ibm.com>
References: <20261208114329.592843-1-borntraeger@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 11:53:49 +0000

> Service-processor damage (SP, bit 10) can be made pending at all CPUs in
> the configuration and refers to the machine's service processor. A guest
> cannot do anything useful with that. The host already handles them or
> implements the virtual service processor for its guests.
>=20
> While at it, update the comment so that it also lists channel-subsystem
> damage, which was added to MCCK_CODE_NO_GUEST by
> commit 546dde823a36 ("KVM: s390: Fix memory corruption by not reinjecting=
 CK machine checks").
>=20
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208114329.5928=
43-1-borntraeger@linux.ibm.com?part=3D1
