Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646116;
	b=jixsu+OKHzTAzuOoIa4x9fa2s6kVtaYALBytkWKQPR70m98iCV9RoWF+MHpdIUqjNMNY
	 NS75VI1S3CcwlldKKucnOnMVgD/LF/W11m5UZyLEuS9O2OgfEyVfeSYPf/aNFyzAOvV1S
	 pHNwQ2AXmG/mAQutKTMmArsj7+XMe/IDOOIaL15IKhRqw/r67NMHzWFSxznYV0ziKtNfY
	 GN582X2YZOgnSccDuu3S4VqX4xj+nbqlyK5h4McztYSX4JTehvSQiEe5E866MgMu6O5Tb
	 GKSPnxaWdo2py+/GYfOcbu+QOpK0rlUA+Fg6flh52lJIhoNp5MsNeMMz2DMJ1YvxAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7Bvvw9JAdQe9loa6cN79gHsArV3Yc394lDrYhPbA830=;
	b=x037IE27Nf/FUN7wtrcBCQMHSzfJau1U9vieCnGXlRwipTPKQxK64fJw4Z6DCzSWWtb8
	 rLEWC/kiWjlnT5OsolgwT3Nm12fB4JuI3SBqo5mICCjFcIJ7zxn0UwDBNzhwzMioAIXmK
	 9PNAngG7sla/iMw0c5JA9idvzjC10abAEhAaTrk45p8Wcnwanj24OognzwY5eAoDVQxyq
	 ZyvCRTkxrdhejD6d8CtlOAiMA/IIymb6ogdI/p74wBRPUDi7lCgoPoHAmvHQo/kqp66t4
	 S+cavNFlb6axQfXuGWFKY6HQ+8OZuZH+nCTp/9ezjU09GAPun6FuR9fBr0YIfdEcs+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYFGrTVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC37D606A333
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYFGrTVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1686F1F00A07;
	Mon,  7 Dec 2026 12:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646116;
	bh=7Bvvw9JAdQe9loa6cN79gHsArV3Yc394lDrYhPbA830=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WYFGrTVlvWCKAPck5kVRfoT5mk8Wyo8bBQT7EiLKD4Yj+TgLQmScWW3ApFVSry3mJ
	 ns4u5M9XWxWY5Fz+ZAISifZRRdhdQX4m0uqB3ggzopM7vvZgyLuUAWulXLqatWa2k/
	 9ohm6+2hOyfhK/37mpZV8Z2r44ttcScg/I2IbpFLnRSHV0KEzBVEg1ahdf3yfU4gJg
	 +a7wVhKZBiix6CPVzrHRYhKIAdnZRwnPPD2u5K7QZ2YiwY5O+zzFMY13NhvyCNZ0k+
	 eFrPTY/29P3zGWG8APUGzeUU5FT+NJHnoSd0dQIM6z0me5zX5BLHgf9uUvWVi39S9l
	 /zVeT+6bQbg3w==
Message-ID: <sashiko-outbox-254003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:21:55 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115051.1520=
83-1-borntraeger@linux.ibm.com
