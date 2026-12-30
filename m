Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635488;
	b=fqHhuH0Gi61ez+hPV87vRJSTZNcXmknqt9bd2UFjjTdFDSGYR7hqTV3VkfuzCsIfseG8
	 bluWUSFPZROZJLgoqxeXWX5BcwPOcLgyVtfGjAUN7F8FeLrODiLsL+Vm+jck4htwKMUtk
	 ZijujkTkQXDJWk/lw8Q9GSlh4I3j5kDCO4kCbppw0FSGVSfOR4OpSA2cw5o5FpJaHJyOM
	 1m6qSofr+bvwd7hp88jqdt7QazVSh+TAj70E3XJ9K9yqxJbKylo98a557cdFK5JBZ9lcE
	 a9eF2bzBu0Oi+fzjoJ+4l+8vQSleToFJF+o7mC3rwt9RjoscL/ZTDwhSWP/7HdzbAuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rLCI7Lt8vMGt3MWoNXuldmTTT02ViC+hEnd8ZpKbChA=;
	b=zQ/VOi2WYYjf48Lv+SMDLefcPs2eTJWtwO640vlYVVIeDEzZzGnfOJzrs36zcmIpBvq9
	 4lzLAXMJCd8RfI1C6GcJ4CKOgjo1h/+GpK5UjkGdrT2me3KXklT6uAAwfeUCpUrBzZmpK
	 dJ00k6W4+ByMs4q9eX1su2ZmQ82tQSHATe3k5Aziz81ybcwLtpFJLrwQ3vH8vYZoEh425
	 kuIk9/yq9wIsLFLrXD6hZHGviTWZkpuetOqeSEHOaqICxW8q/PD5bKua0oKRAgjVDb+qJ
	 jhCqY3/v/1sKsEPiHkRjJhG+xzFRzi2bpE819wibYpBUdwJst2NS6g7c/2jEMw6KoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLlngaCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952FA606A31F
	for <linux-s390@vger.kernel.org>; Wed, 30 Dec 2026 12:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLlngaCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363C01F000D9;
	Wed, 30 Dec 2026 12:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635488;
	bh=rLCI7Lt8vMGt3MWoNXuldmTTT02ViC+hEnd8ZpKbChA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLlngaCHJweG9shhnoLT0UEfhqZNC5ASQX0YdQHyzbvFrHZqFuQIqme8MBovsXuco
	 war9zbRE+3sWu2T0yuPr/GblsrhPdCdO6+KhVpaPXjpy4lZWjtvQhzfT39GOZ3Z0Zb
	 qo19ubbuE5ASAkV5qDbRmUves5d13FXHGwFmlswYc63gMAo1dmyXoKoTHCuDjz9gkF
	 qTNal7yyEWBZ/kBrzLwLfBawbXU3lObVRdFI0KtC/cjF39ss/wI+ahf5xRkYmos0mz
	 qD85TDlASxR/sGE4S5T3MdCEoOXyzx9L/lvgYUd/fguyU3KoykN4EUxg82OT9NwgkZ
	 L/E/i6/XLgb2A==
Message-ID: <sashiko-outbox-292833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] s390/cio: Fix device reference leak in chsc_async()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ma Ke" <make_ruc2021@163.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261230124550.4105828-1-make_ruc2021@163.com>
References: <20261230124550.4105828-1-make_ruc2021@163.com>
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
Date: Wed, 30 Dec 2026 12:58:07 +0000

> chsc_get_next_subchannel() calls driver_find_device(), which takes a
> reference on the matched subchannel device. In chsc_async(), the
> private->request branch skips the final put_device() and continues.
> This leaks a device reference for every busy subchannel.
>=20
> Keep the current sch reference until the next
> chsc_get_next_subchannel() lookup returns.  Then drop the previous sch
> with put_device(). This avoids handing a freed sch to the next lookup
> if the subchannel is unregistered concurrently.
>=20
> Found by code review.
>=20
> Fixes: 9d92a7e1b0d0 ("[S390] cio: Add chsc subchannel driver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ma Ke <make_ruc2021@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230124550.4105=
828-1-make_ruc2021@163.com?part=3D1
