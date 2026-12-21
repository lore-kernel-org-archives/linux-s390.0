Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882414;
	b=M7+NcgYncKPLrm0oJf1dEOe5fTqzcYmIPX0VXh05xYCvCxa2eU+cR9Gy6yIdS2YNLapW
	 IGeRUnSCidJ5H459kpZX395QoOAUULyCTo8mOgSBbTCUzypxsFu4M/EvEysqdTzfLmqPb
	 +MPRjVtJFN1UpKSHhDr7dmqDEbQv6FDiCJAiv1VM+zVlKs27BQkxleC0uvvl1MlQvkHGG
	 eLivz821HgM5a6j8mIAUi//8Y5Aj9cBhdhYH8Ou3poz8fS9YYFHbTgko8JbZ8B2M7sc6W
	 2ycugVudwVeAFFP6GS2O7057k496PrHuX27q+JKt5dx0TKrwacvSneOfsHYHpwU0MEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aQzy64PE0Ivmn5wxXh2P5blQoZv1Z7J88oLd3y6CugA=;
	b=hB6tFTSG36Nn1Abu7w45iHw1ih54tc31b8KAFkVlvs/AAeVlzbQZkokJFx/w/eUioQVh
	 57WnjcRNdhDLaRfC3f8NonehMGKj8eGJVg8dvllJJyOXLGsStzT1xqifXjt7ew/VfitcC
	 qp1SLRO+ZK8cxBiMuti5uyunc18Tfct48zVweayMzcHBTOhESMdllTS4/7ME/4mcHh25w
	 08VTxFRLkP4zj/LzNsaqI996qZ7/G91T0FOphZadWi3VMMTX93QvWy8xxjo3okWiHPthu
	 LK56zsQ++Lbu9taoOt1SiSZ3o1dzIoG9bHkF8cqpmOR0rusnRtW/b7O+frzV3MLY8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E98r1pKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930FF606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 19:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E98r1pKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5CC1F000D9;
	Mon, 21 Dec 2026 19:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882413;
	bh=aQzy64PE0Ivmn5wxXh2P5blQoZv1Z7J88oLd3y6CugA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E98r1pKYfjDPzk/zMvdorkUsuweRNwb0NxsqicbgdHarkGCGCIILFlGkKoYjrW1SU
	 NiSywm330qiuvO5zERNlygrtp0I0zvLAfiJOzRXfjgQUrgNaAX7r0SMlyTxvHa2S+Z
	 RA12cyNhd1zfYxwlwfZdb3gJJqrcHY16cJWV+zyYmx35NTRBGmRbyLH4+r5j3EI/B6
	 7sMxa9WV2/swdzii1pUjgbvA7f7GKGZ1d17zBRnVicyaNmeLGH0VLaOtBIbBX77543
	 45OpPa6qaU6UYl84SuoYzxlMiB2GdpvUb0xCVwy+wkoZ5Tnxw0sRYGK9NTf91PoH8b
	 VbTBklbVKEzCA==
Message-ID: <sashiko-outbox-283008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] s390/fs3270: Return -ENOTTY for unknown
 ioctls in fs3270_ioctl()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221171316.1184659-1053-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1053-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:46:53 +0000

> From: Shirong Zhao <shxzhaosr@163.com>
>=20
> [ Upstream commit 74a31be974dde1d12ed9db131b413c519f8fc429 ]
>=20
> fs3270_ioctl() initializes rc to 0 and its cmd switch has no default
> branch, so an unrecognized ioctl command returns success without doing
> anything. Follow the ioctl convention and reject unknown commands with
> -ENOTTY.
>=20
> [hca@linux.ibm.com: shortened commit description]
>=20
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1053-sashal@kernel.org?part=3D1
