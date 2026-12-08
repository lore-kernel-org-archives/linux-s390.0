Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739728;
	b=K4V+rmCvOCZucv3HpcFSe1WSi9+wn4pzfisgNl3e731XpYD84S7fgBlDDj2ZsBj7sxSG
	 tQK2OiM8yyNxtQynu8Dx0MkS4OQt9qidze5T8zqAiNLWFm7INPZDoDzjJDYtTkn4j7iEN
	 mwVjLzCuEG2F24+aNw4sErarM3QOcpfDF6U9xCQHlvPDhq41b2LHClFs3C4EgbR8FpPbb
	 t27E/GN0hMaSSX3thIlgy2/SdJ7lVoUXFK3DHtvFe+zGs/CrNHRYT/GrusrMWxy1U4psA
	 Hv5BSxNuLS92sfJIGgTlXUVsgOCuAcauejULCU/9gqhlGoIs9s7Du0BBZYIQkSn7ujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=exGRlym3SML+NXuFdoc/L+EMJESMAc+4YKAYGe3rRO4=;
	b=i5Ll4l5ugEHiokAPRBVJs+EG0WXEdjenNGftDGUrfjHZtDCvgGFKWxyuFUG6ZgQ3PQ1r
	 13fwvgb2mXU0jONsAxmDMhPKFK7R6FzQ8YNgucWvw6iCLgF2desR3XSdnw29VM6ViPYy5
	 QQ1IOrDKEC2QwrWq39pQebSc9BOz/zuoZS29jxhyw98C+yHcnti4rkY9cid3A1+xC9nf8
	 vd3sZ/rnDj6Ss6wkHY1B1HNm1PKPd4cP0s+P50lid34itU3BqgrHh9FnaheIaMIyU/Mbu
	 /irM2AAzPl78IphMaYXKDkD20MsjnD38+/6CxPfBNTM1hy+howy3OBwR1JpmqIstR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avjNb72Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0203606A31D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 14:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avjNb72Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA371F00936;
	Tue,  8 Dec 2026 14:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739728;
	bh=exGRlym3SML+NXuFdoc/L+EMJESMAc+4YKAYGe3rRO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avjNb72Z3xDuGE/Y2bQzeVTHpBic/WKVdJwq0J8G22RqUvvUbHEMFzEP6jDasS8Xd
	 iD10uaUkppTY7L4iEmZ+yGF9RTVcOHHrWrCGgSYym8MkVJSSWMQh5z5sL8+vlZAYLb
	 4ayylrNbilzH1HlzFINa/DmkIe7UFGq+Y9Fen/EV4JnUFrCEIZWzh0OMfOij+u7FHI
	 bFOfyJIhRANh5KJYmX6bHBKrC9+RgUAKM4TTliPM79T498Mh6PzlDUEA37sHwgvaa5
	 SLe01uLPPk3D8fmNJhLlvh1qGA1wq2EzWi9mYMKbuEeq13wt14kb7lDJ/l1nlPiGnC
	 SLlnYchl8aSyg==
Message-ID: <sashiko-outbox-256736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] s390/nmi: Do not forward service-processor damage to
 guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: linux-s390 <linux-s390@vger.kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261208141559.31092-1-borntraeger@linux.ibm.com>
References: <20261208141559.31092-1-borntraeger@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 14:22:07 +0000

> Service-processor damage (SP, bit 10) can be made pending at all CPUs in
> the configuration and refers to the machine's service processor. A guest
> cannot do anything useful with that.
>=20
> While at it, update the comment so that it also lists channel-subsystem
> damage and move the comment closer to the definition.
>=20
> Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208141559.3109=
2-1-borntraeger@linux.ibm.com?part=3D1
