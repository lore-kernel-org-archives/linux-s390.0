Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238683;
	b=EhG6TTfgUqM/jJZQ4rxapZtPqbWpFXY6G9EY56cg6tEe2fwrXGi/QaXYkXKmExJOoMgr
	 nXtRibn4gdjAdD87A3xUICcqZdtrLtiEymk4OrH1gCseFetn4OpNWBR7SGKHKSGoN7WUZ
	 M6Yju1L1/PRn6Dgb7otE4AmqosH6RfMebJgLsen1qdbuHgM9T2vnv/pIEcrH3LqYr6CFW
	 6m4SN86Q9Q54v9Jp+DhAmYPKB19uExhmJcSIRTLqB+Gq+kz0v/rtmRuAaxHT5iSp5EEAN
	 f+avvStqPzktg+MJkST5C8AGjGEeOrkMT3vBBoBe7pGSJK4SGU2Q94e6pF1dp4Q4P4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dSY8oLf9WfHlTxhEfbgpRxgG8l1bkxAu11N+5UwzBWY=;
	b=XYPleW7qrnnMR+OUQlnYLRF/vzCIkzzmC616Vyfg+x/jM+gJSOXCm4G5uOw1TN91lEmn
	 zo9pG8OviJ8u3y0rb5Ql/GaBaXOxWl42oQBMF5O/a6xeb5gWhsp3e8QmcA0DSbvV7xRzN
	 bm00rbjPSmArxQYVxR/qhTTEVHueiTKuohd2QtByTKif0DCCziReTUblg6SsLhQsvZ8qT
	 gKjAAnOupRlMoLuSrhAzAqqXxCldtuVT2IkNj3/Ze6IModjiGBBejaHZqS3KFEU+9H+P7
	 YtMo8o/a9hWR4PD+E++00MBhOWaGlb6G3xeDOxId1cI00wcQku/FDIP5tJBUaqN7eGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLkzNAef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139CE606A322;
	Wed,  2 Dec 2026 19:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLkzNAef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793FC1F000C1;
	Wed,  2 Dec 2026 19:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238682;
	bh=dSY8oLf9WfHlTxhEfbgpRxgG8l1bkxAu11N+5UwzBWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RLkzNAefBu8YYCCpXJRUFX0s0ELjgs6gSnGl3/rhKqaW2QvvCxJt21vRZQdv2EZxu
	 qW8azz1N3dt4gWolh0+/YCITgX4BAOHV6y3Mq5qOLvBhEviRmrR0Z30P4vmud/Mu02
	 kp0Dv94qPRUMsNGlxJrSjUT5CQf1ZBcOpZEZ9seoU4U9Q/sJN1us+nkV1nq5Rtm9gJ
	 a+NMwamev/SBcZfEiFOUVFycmwCOTdtSS/c+J8TieIBMjIkUgtiDef3FkUcCNkRgHt
	 tBXIH2TQ6iQBoY7yxW1QV+82S4DNKKEKRI/HRbk4mBgvEfYd5k9y7F65PQWfVFCrIX
	 NIEq4sQRLhBkQ==
Message-ID: <sashiko-outbox-246529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/12] KVM: s390: Fix *_test_and_clear_softdirty()
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202185020.241132-9-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
 <20261202185020.241132-9-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:11:22 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: s390: lost dirty page tracking in
  __pte_test_and_clear_softdirty()
--

commit 45534fc2296382ab64a7218f46f3ed17915a0fe0
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Fix *_test_and_clear_softdirty() functions

This commit adjusts soft-dirty checking and clearing in
__pte_test_and_clear_softdirty() and _crste_test_and_clear_softdirty() to
handle non-present and invalid entries and skip marking zero-flagged pages
as dirty.

> diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
> index ca196a474f833..2ba3d8e4e23dd 100644
> --- a/arch/s390/kvm/gmap/gmap.c
> +++ b/arch/s390/kvm/gmap/gmap.c
> @@ -584,8 +584,9 @@ static union pgste __pte_test_and_clear_softdirty(uni=
on pte *ptep, union pgste p
>  						  struct gmap *gmap)
>  {
>  	union pte pte =3D READ_ONCE(*ptep);
> +	bool zero =3D pgste.zero;
> =20
> -	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
> +	if ((pte.h.p || pte.h.i) && !pte.s.sd)
>  		return pgste;
> =20
>  	/*
> @@ -593,12 +594,16 @@ static union pgste __pte_test_and_clear_softdirty(u=
nion pte *ptep, union pgste p
>  	 * running, do not reset the protection, leave it marked as dirty.
>  	 */
>  	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
> -		pte.h.p =3D 1;
> +		if (!pte.h.i)
> +			pte.h.p =3D 1;
>  		pte.s.sd =3D 0;
>  		pgste =3D gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
> +		pgste.zero =3D zero;
>  	}
> =20
> -	mark_page_dirty(gmap->kvm, gfn);
> +	/* dirty but unused, does not need to be migrated */
> +	if (!zero)
> +		mark_page_dirty(gmap->kvm, gfn);
> =20
>  	return pgste;
>  }

[Severity: High]
Can clearing pte.s.sd while skipping mark_page_dirty() when pgste.zero is
set lose dirty page notifications across live migration?

When a dirty page (pte.s.sd =3D=3D 1) is aged by gmap_clear_young_pte(),
pte.h.i is set to 1 while pte.s.pr remains 1 and the host folio keeps the
modified contents.  If the guest then issues ESSA (for example,
ESSA_SET_VOLATILE or ESSA_SET_UNUSED), dat_perform_essa() sees ptep->h.i
and sets pgste.zero =3D 1, while _essa_clear_cbrl() does not zap the page
because ptep->s.pr is still 1.

When __pte_test_and_clear_softdirty() runs next, it clears pte.s.sd =3D 0 a=
nd
skips mark_page_dirty().  A subsequent guest read fault resolves in
_gmap_handle_minor_pte_fault() by clearing newpte.h.i =3D 0 and pgste.zero =
=3D 0
without setting newpte.s.sd =3D 1, leaving the modified resident page omitt=
ed
from the dirty log.  In addition, because __dat_get_cmma_pte() only exports
pgste.usage and pgste.nodat (not pgste.zero), skipping mark_page_dirty()
for a page already transferred in an earlier migration round leaves stale
data on the destination host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202185020.2411=
32-1-imbrenda@linux.ibm.com?part=3D8
