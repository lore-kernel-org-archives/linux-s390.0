Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923323;
	b=ZtJ1/UrVga2AhMH+2MewQdhMHZz/SIPHkX/pPgqS6/8o8BPH5ey/g1TaK+4nE8MgLvon
	 HL0TsrgapD0pBzwq1cvuvaiuHSLOwiUYuQ4YLQQkQMtdkAXCsmmMiprgqJ4BY5j8L9e06
	 epVMPdr7iZcFkuKzQ0D/hC1HF+CgGaPxpPw+9gBfWjP/+mRZ2FXG8pFfrrQ2vhRLPkzby
	 rvuopvKsNaPnmlryXPq91M2MjWKIQz57aFKBjWQbKL6Jb52ua4m9bWSrp/DoMqWYUdPy6
	 iph4Nk1qJEPP6GDJjVcf7Npa5R0ah9mniAybKUQgjEcY+DeH6g9N4GBWuqX9/Fmup+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fWHD7F5FGgiY297+XvrUurQ/sF/mLg9fwkdDFYc281Q=;
	b=AGCvORP9Z0dta1z8F3rawIcBOXh1+S4Y/i9737hl0vHOMx83w2/96F0SCiUdpJAbJ5Kc
	 bn8lMdo4I7KCKldIPF77or8ogSz5Cxxso2SqLk1a4EexxsnxmAPnrAY4H/Xh5YJFClcoA
	 nCwIrFBtf/NDQOICJSLmExYiJoFZ9bGmgFfCtR2pVrnn8ddxyu/9FIzuH9AbEh73BBtOU
	 qQktQ9c1Jn8b1L7X8Ug7YKY4abldK6nxwc5b+3ujgRGWZ5csau+uiQRaQRivxFVCbAXuB
	 JJX+acP1fP6bOsOU07NVr9Y6B7F36AcCup7u9uTvKUcY7q2O6lNraAK4hcuTxH2ZKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DWDyX/FZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09EB606A31A;
	Thu, 10 Dec 2026 17:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWDyX/FZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072841F0092B;
	Thu, 10 Dec 2026 17:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923323;
	bh=fWHD7F5FGgiY297+XvrUurQ/sF/mLg9fwkdDFYc281Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWDyX/FZmvWCI9Qiy8pSwkGCZLei6073FLzemHeaZJlRfDIj1Jf5H3CMT21Y7DIUG
	 kNe8zSUq9QCJ0ziaJg2BgjSJH5CzNuB+Pqdh7U2Wwyu27xjG6kTWZ4uI45a8xC44os
	 Xnbbp0JsxfhQN/O7uEWfi+jAN/+m4RhJuK/lZ5uqRhS32PrVqzBpIKmf2yaAQPk5+8
	 3HwlXOpZVwN+eOxXnvBpL3I7FOo5GbWOl+iqZCCpon2YX1KYIQHNsRDtODQwteix8m
	 vFaV7dIZac25v/gr/3UmpNf6aXH7ltOYFVsF92O0qBhUL5CvNdSBI5agOYVIYnzM+N
	 +5DkInrlBm/7w==
Message-ID: <sashiko-outbox-261739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 5/7] KVM: s390: Fix NULL ptr dereferences in case of
 gisa race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210165233.277957-6-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-6-imbrenda@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 17:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: s390: unused struct kvm parameter in get_top_gisa_isc()
--

commit 23f941af7a0588c62af2855983149489bb4a0795
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Fix NULL ptr dereferences in case of gisa race

This commit caches gi->origin with READ_ONCE() in several s390 GISA
interrupt paths so a concurrent kvm_s390_gisa_disable() clearing it to
NULL cannot cause a NULL pointer dereference.  It also marks the clear in
kvm_s390_gisa_destroy() with WRITE_ONCE() and fixes a shift width issue in
get_top_gisa_isc().

> diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrup=
t.c
> index 9b3c9a8443629..080d75880b4d4 100644
> --- a/arch/s390/kvm/s390/interrupt.c
> +++ b/arch/s390/kvm/s390/interrupt.c

[ ... ]

> @@ -1712,25 +1718,23 @@ static struct kvm_s390_interrupt_info *get_top_io=
_int(struct kvm *kvm,
>  	return inti;
>  }
> =20
> -static int get_top_gisa_isc(struct kvm *kvm, u64 isc_mask, u32 schid)
> +static int get_top_gisa_isc(struct kvm *kvm, struct kvm_s390_gisa *origi=
n, u64 isc_mask, u32 schid)
>  {
> -	struct kvm_s390_gisa_interrupt *gi =3D &kvm->arch.gisa_int;
>  	unsigned long active_mask;
>  	int isc;
> =20
>  	if (schid)
> -		goto out;
> -	if (!gi->origin)
> -		goto out;
> +		return -EINVAL;
> +	if (!origin)
> +		return -EINVAL;
> =20
> -	active_mask =3D (isc_mask & gisa_get_ipm(gi->origin) << 24) << 32;
> +	active_mask =3D (isc_mask & (unsigned long)gisa_get_ipm(origin) << 24) =
<< 32;
>  	while (active_mask) {
>  		isc =3D __fls(active_mask) ^ (BITS_PER_LONG - 1);
> -		if (gisa_tac_ipm_gisc(gi->origin, isc))
> +		if (gisa_tac_ipm_gisc(origin, isc))
>  			return isc;
>  		clear_bit_inv(isc, &active_mask);
>  	}
> -out:
>  	return -EINVAL;
>  }

[Severity: Low]
Can the kvm parameter be dropped from get_top_gisa_isc()?  Now that
origin is passed directly, kvm is unused in this static helper (which
triggers -Wunused-parameter under W=3D2 builds) and kvm_s390_get_io_int()
is its only caller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210165233.2779=
57-1-imbrenda@linux.ibm.com?part=3D5
