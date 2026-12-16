Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439409;
	b=m6MpboL8bgRTAQF+L0GP73sDqBTHBAttTT79R0I6ihVXWzJi9SEOFexc5GezDVifdlDI
	 PUG7qiFVtdAosc5+yE/izC3LU+PnRsNrfdVNgRoZ2gQMOwDPhK2v8J1ePZSKxdcDAMn4i
	 /QPe3j1ILC9PJ6SuCbhS7xi1pBaNVvFnbq8Yxy+wfhN7pECZUqZVi33YXMTy/c43vuLIX
	 rHNsQIvFvw/r0veMo8eLNRey31hiReNvn3+f/yfjUIY1VadLGA7nDVtlHaO/w5ymaAP87
	 +q0dJSv5hD+5dsvDY42dYtN9Csygj/zrg9zsnLlko3ovVCxmjGMc0fp5U0GrVOPqhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtqhX0JiecE4H6TBPeq6Veody027IVOgAqV6ih1gGwU=;
	b=w3mINoZwfl4MMxgnNhrC+jFEltPhFp9Y76fjOKoxYY5jyaZdgD1/mGDaXXcnZhWc48aF
	 muEtUCkkzS+EVcCJyxu6zqGaOivDvPOiPBkkOOjUlWwqvCZC9DOyUsDF82sELssNIwiF6
	 kZjIwmA4f8DFfu8rmsgrassDBVSHXkJ1zxPyaD6nVXXz3rY6yaverLJwfA0lMlCKo5oqU
	 xYaSXSapUl/YIKo/Epk0DFYLkKwY3oV4nnchXet4Lp8Ty2Twn38KDXlhgBP84HA3htu5x
	 Ya1kSAddVTTQ3bWKPbbFFWdmgTePX5geoBD2G1ZE3s2oVTezLZfgzwVMmzsWstIaXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2pnuF0y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30FC606A339
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2pnuF0y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8755E1F01568;
	Wed, 16 Dec 2026 16:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439408;
	bh=UtqhX0JiecE4H6TBPeq6Veody027IVOgAqV6ih1gGwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2pnuF0yRe0sjudkOR0SARWvT5IQNjfcVX796q9tqLhE9wniLlsUAvxROTnlr2mhb
	 r3Ll9GPIThPjk0kJHrGvPKwMKdgPfg+OQY159vs+Rv2LArJHGHml51CNDhESNcOE3L
	 WXUmkxuiuEai7VbUbaGxXG/zqQ8dFyfc3zqEPA42wkhr+0jvJ59u4O3xgfaV1Z08Nu
	 c+xyr/hFxdx0ezOu/n1iuz2BsYhcSVAULIwHhDBXVD2GN/9VMU/nv6qNLFT+MoXn1E
	 rwNfJbFlw177jAeob8ygzolxk064Hc52vRnyboxF6yWg8Odh8v7YyBaw66JQ7matoT
	 E079zyVd4hFTw==
Message-ID: <sashiko-outbox-273508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] s390/dasd: Make FBA discard support conditional per
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Haberland" <sth@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-5-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
 <20261216163444.1812752-5-sth@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 16:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/dasd: commit message contradicts no-op has_discard field
  removal
--

commit ec2efeee659bab47cb16bdca465d1d4bd79be5f4
Author: Volkan Unal <vunal@linux.ibm.com>

> s390/dasd: Make FBA discard support conditional per device
>
> Replace the static discipline->has_discard flag with dynamic per-device
> feature checks to allow conditional discard support. This is needed for
> FBA devices where only virtual devices (6310/9336) support discard
> operations, while physical FBA devices (3880/3370) do not.
>
> No functional change for virtual FBA devices. Physical FBA devices will
> now correctly report no discard support.
>
> Reviewed-by: Mete Durlu <meted@linux.ibm.com>
> Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
> Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
> Signed-off-by: Stefan Haberland <sth@linux.ibm.com>

[Severity: Low]
Should the commit message be updated to reflect that this patch only removes
the unused discipline->has_discard field?

Commit 04ea1579bc77 ("s390/dasd: Re-enable discard support for ESE volumes")
already replaced the discipline->has_discard check in
dasd_state_basic_to_ready() with DASD_FEATURE_DISCARD.

Commit "s390/dasd: Restrict discard support to virtual DASD devices" earlier
in this series already made that feature conditional per device in
dasd_fba_check_characteristics().

This patch only deletes the unused has_discard field and its initializer, so
it has no functional effect on virtual or physical FBA devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163444.1812=
752-1-sth@linux.ibm.com?part=3D4
