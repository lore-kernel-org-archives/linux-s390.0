Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864107;
	b=VDpNP4NNjo33clfo/ypnVgjBdYzrUTcxP4uAGrKAzeYyHvOEasVDT6wClAxoJd3B8UlM
	 x1MFHGZMIf0BQ3zmZsMjIv6j0AqcChpnoqoAa56A9Z/rMIf0HVOBLYBuGKXsbP20wKvCd
	 /R1O2EgWYS9S6No6Qai5kKEULuwCl5QadsqiOlQdZDf8veSVU6ERKKHs93KUtezh/ckQN
	 A6L/XCJ29614CpW750aGQOaLEWL5FoPpC/XBUQtYsC2yWHpXxjGIHlXaDJ2H7w1SW/wS8
	 e27ThliYJq/3ACqYoNKxWSZNICSXuJAarnzxY49zcWyNc78BTx1aJHpRDPxYkiO39uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IMgnIOTZ53vyeKh4wWK6uuuz7FWfgQBVxGn8hD+56/o=;
	b=EWj7Caj2ZmyKtdHoDG1BJeUyiY81TggFBClqTPCbUP3p6LhJJgytSGmJ/Tmlz7K1gpkh
	 kdIaf3QDczT/P2osXqAj8ANnETqqZ5eITcmyNZPIHa/cRvOVpEkyLpsliSrqJQtOiB6eQ
	 fStYAX1ez2gC4kzR7vS90PqDuM5mOTqHKVMLXxsJecyv61+5yVO0CRWlDfswrpDZ5uYm3
	 zNxrTv4lZwJJ0XJ26dQTKBPaaWwtSx8zM5SovnWWoC2wv+x7yqOTC6e3fBnNyu0u2ZYmi
	 HkCBjOkg0V9XNibkYjuPwu0QRGbHNlq3MVr7XU5agShiSu1mUlQo6K4On4jqUAVkhxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CdxpN/M2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62302606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 14:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdxpN/M2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54381F000E8;
	Mon, 21 Dec 2026 14:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864107;
	bh=IMgnIOTZ53vyeKh4wWK6uuuz7FWfgQBVxGn8hD+56/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdxpN/M2h/T00vJtmo1rvGfixVjlf4UIrnXIgYzm6SSC8notv5rcc+SpBJvo8vEey
	 SyLR6vt2V9nyOcBJ9roO5baCCKfwZW4k0bmqTTmajNSls2DaNQcZp61TbP/iAojRNF
	 mDiyeJfmDUUJM+mQSb9iSOghtq2cDT+aDV1S+JUEz/a+u7pTGkyS4CWsHnt4c28vYj
	 hd8SMRkyFhL+91M10je1ucvz2Dc78iFFfVH+opkvk7O6Mf0K/OmiUr0OA/XTy7llmy
	 zNlsFjaXsGt+TlZc2NrVCjQCqMdPEz3dbzpKdmTb4QGdiGIOjydRLpwAr80i4acokB
	 5kabcEAKN/IIw==
Message-ID: <sashiko-outbox-281817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221141358.48320-5-jjherne@linux.ibm.com>
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-5-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:41:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390/vfio-ap: vfio_ap_leak_aqic_resources() leaves GISA
  sie_page2 unprotected
- [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
  drops FOLL_PIN
- [Low] s390/vfio-ap: get_page() called on unrefcounted PageReserved
  page
--

commit 33f9e1aeda0e1e2d93be18894f96fd18eb18102b
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed

This patch takes a permanent reference on the NIB page before unpinning it
from VFIO when a queue reset or IRQ disable cannot be confirmed, and fences
the queue so the guest cannot trigger repeated leaks.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index f4cd58be03687..e436078a3145f 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
> +{
> +	if (q->saved_page) {
> +		pr_warn("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse wh=
ile the queue may still write to it; queue fenced until unbound and rebound=
\n",
> +			AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
> +		get_page(q->saved_page);

[Severity: Medium]
Does get_page() lose the FOLL_PIN pin once vfio_ap_free_aqic_resources()
calls vfio_unpin_pages()?

get_page() only increments the folio refcount by one, so
folio_maybe_dma_pinned() becomes false after vfio_unpin_pages() drops
VFIO's FOLL_PIN pin even though the AP queue may still write to the NIB.
If the VMA stays mapped (for example after an unconfirmed reset during
hot-unplug), MM paths that check folio_maybe_dma_pinned() instead of
folio_ref_count(), such as UFFDIO_MOVE in move_present_ptes(), can move
the hardware-writable folio into another VMA where a late NIB write
corrupts it.

Calling folio_add_pins() when folio_maybe_dma_pinned() is true before
vfio_ap_free_aqic_resources() (falling back to folio_get() on error)
would preserve FOLL_PIN across the unpin.

[Severity: Low]
Can get_page() be called here on an unrefcounted PageReserved page?

Under legacy VFIO type1, vfio_iommu_type1_pin_pages() returns
pfn_to_page() without taking a folio reference for VM_PFNMAP PageReserved
mappings, such as an idle MEMORY_DEVICE_FS_DAX page from dcssblk mapped
via /dev/mem with CONFIG_STRICT_DEVMEM=3Dn.  Calling get_page() ->
folio_get() on a zero-refcount folio trips VM_WARN_ON_FOLIO() under
CONFIG_DEBUG_VM and leaves _refcount stuck at 1 because put_pfn() skips
reserved PFNs, later causing DAX warnings and a permanently busy page.

Guarding this with !PageReserved(q->saved_page) (or
folio_maybe_dma_pinned()) would avoid touching unrefcounted reserved
pages.

> +		q->saved_page =3D NULL;
> +		q->fenced =3D true;
> +	}
> +	vfio_ap_free_aqic_resources(q);
> +}

[Severity: Medium]
Does vfio_ap_leak_aqic_resources() leave kvm->arch.sie_page2 unprotected
against use-after-free?

vfio_ap_irq_enable() programs the AP queue with both h_nib and the
physical address of kvm->arch.sie_page2->gisa.  This helper keeps only
the NIB page alive and then calls vfio_ap_free_aqic_resources(), which
unregisters the GISC so kvm_arch_destroy_vm() later runs kfree() on
kvm->arch.sie_page2 without warning.

If the unreset queue delivers an interrupt after that slab page is
reused, hardware writes to the reused memory and can link it onto the
GIB alert list, causing process_gib_alert_list() to dereference a
corrupted kvm pointer in interrupt context.  Because sie_page2 is slab
memory, keeping it alive requires lifetime coordination with KVM rather
than get_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221141358.4832=
0-1-jjherne@linux.ibm.com?part=3D4
