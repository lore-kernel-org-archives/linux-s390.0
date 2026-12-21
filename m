Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878636;
	b=Pd4IoCTFs0mzUqYDSueXPsVkrcEhAqL1XrZ+Z16rrQrXnZWUia7iOZfjhNTgK/eSnoBG
	 2P6bqwtwmVkXcDw0CCP/R0g1JypORjF5IkpTOLoc23GPwrZZ5XJNhI0ychfUsnAkk4v7X
	 ZgCV60UOH330WiVrWWdCPocrq4qxOxE5iXxi9WJKl9jeddZ3l8ONgDMBSp99R+j8xHjMf
	 n+oWqxpH74N/ujDaJwARmiiUvJRGHXywxuRD11UzqTyt+aFBoKVUp6HHcH7BwuxpYnSqL
	 pjXEWrMWcLVu9vCJfVMLmggkDOzPtjsx1/PXBnCEOLLq6Q6J0IVGNuVPfLoQ2Rg8oYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8bQeTYS4H7paD5clEaXqgVyzLwoR0D74ma4ZmcWKhTg=;
	b=y1hDpUS0/qaaJI/6gJU3YpRmt5J/w/bA1uUyQalbVPwm2MuVFSJTExgyoX83zlIpPDdJ
	 YU8xKIIOJeqcSdIYHuTdQjn5BKjqqkblw4MzuxHZj3wY3Vu8lFHuTm/k/XGi1OLlpydpc
	 XvQeq5SDRISzhRGtCXiJvwDQ2GXJkhKgG8CITweTYaWHQbO6fZyCJX9CYldSoM3bKp/TR
	 8+lqSRgOg1zZ9smPRTOgtpHimfk7C5ZyJ69vcPpt8UWpoi/v+WL7ftCsxSsi6KjVl7qAm
	 1XepkHt6J3L62qwd3CWBCSzvq0rosRDYjDixafJg5gvoYQhFmByrsNdtwbA4rTzb8tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTdMGmu8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138D7606B9A0
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 18:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTdMGmu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF801F000DA;
	Mon, 21 Dec 2026 18:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878635;
	bh=8bQeTYS4H7paD5clEaXqgVyzLwoR0D74ma4ZmcWKhTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTdMGmu8pJQbK4zq1O+EJQJcg7ZxRnbGfhD9CoDKkevXwg8z1T5yJXc3Vk0HwNh8c
	 lVE1amailoHJXIJ6rUK5O0XSgd1vQVdSHr0OsWIwWKuzclxDDjDO1jXim2WGYSSXJ2
	 JtlD4G2O0vfc2VZCTnlHz/KmlYzCkpVejpqO5R4Qu2ofsX+YAtwcj7dg984Fkcusty
	 FzEGrDgTCip8JWBhnQgshTBJYxHa64BKb2ybgzgLIAb2kXcuz9jD53eBaayeA15tAg
	 JSR/QKL1ELbTMLFYkSAcIgK6r40GqFg0tnGv1NLd8P3o5AJGtK9ecQfO0S4fYbZVDJ
	 56RH5LhWaaSmg==
Message-ID: <sashiko-outbox-282531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] s390/entry: Last breaking event vs
 invalid kernel stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221171316.1184659-540-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-540-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:43:54 +0000

> From: Heiko Carstens <hca@linux.ibm.com>
>=20
> [ Upstream commit 737f5b4eaaa54edeb537687225ef14af2bde2589 ]
>=20
> In case an invalid kernel stack is detected the last breaking event
> address is copied to the orig_gpr2 member of the generated pt_regs
> structure. Correct location would be last_break. Fix this.
>=20
> This adds help information to the printed messages:
>=20
> Before:
> Kernel stack pointer invalid
> ...
> Last Breaking-Event-Address:
>  [<0000000000000000>] 0x0
>=20
> After:
> Kernel stack pointer invalid
> ...
> Last Breaking-Event-Address:
>  [<000001b802c1ae1c>] proc_reg_write+0x5c/0xd0
>=20
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-540-sashal@kernel.org?part=3D1
