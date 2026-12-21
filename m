Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887260;
	b=1rTh1c7eBaCsMKzE4J47267TUVfE/cWwijQvI7gLqjEokOKrmI/rjou146QERB5+/iQR
	 pUJkD2AAXdGtu8TxZybO2HXx2gFs2xNFA6uwylv1B08/ThftOkLeNJ5eG4Ih1B9GesI8e
	 q2OxvWya1c9mFU8twy85Eg1NquMmWhpza5Yur1w/r7laLOeXg21qJZe8THjmSmfjmFK4Z
	 vSTqxcXD6HeMFC8HBOdFKj9/YJMg0CND60FjgfK1B9sjXq9bUD1UDAP2k0/yODWyqyE+K
	 VyZQjccJMG5QabIkhA6x8529EcUgjuZynKStxK2MSsu1iOQwvjBCTYRgbxwwKOk9wVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uZLWRcsdaOBk9oKV8vX59hHK0v7v1o6tMdS9V/ddcNQ=;
	b=m2pdIoejjCpaFjYZbgLVRb3aU83E9uSSevvehHXcMDyT0qzpgSMRXAYmzDtKWYkUDa8W
	 nxsW17izIMQeqi5TIIvp4OG60xkL1wSz8/pZEqFqjG14gDjP9vBrU3srqx3ewbzvVy/rx
	 62dIiVDXRE9DqtfAs3RX7PI1EZ0kRds+FDKqb8A1pJu6GmPbxxoJ13WHsW5pTcXDTu/Ua
	 MdPBvogaTvEfe7zS3YEdLq+ibTosOpvF1WpuK24v/8ZPQASWFIDTkwpvuLmBof+kV7Gs+
	 L0cB7CVr3YQPFmP8eRmZ0jQ4AMbWSR77tNB7VVUHvQ55aCWh8wx7viVkyJpRkJSJfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESQL84wE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52FF606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 21:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESQL84wE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6507F1F000D9;
	Mon, 21 Dec 2026 21:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887260;
	bh=uZLWRcsdaOBk9oKV8vX59hHK0v7v1o6tMdS9V/ddcNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ESQL84wEbfqba22mlGdDHZToTc9o5aLUM+8Aq2OkjT6/b+6VnCFPyBNCcAhSz9e9u
	 DTVKwiNBzvHA+f+BqMwHYvDiUidxksFhqRRNfgS2cbyO/k4O+YtXqBj/eajUFfhwET
	 IzKmOQ6jD1ILk1izXyJu0oKMTAo+IocuFK55vJ/e7BmJC6duO5LPypo5oj/Wud1Sr/
	 bcZaDLGzUCLryQ8p4rGSZPa5g/5uS9g66cOXZ0P2t1Hdm1nOLvtM/2vgz8yU4Ud054
	 0EZrM8TgDJU6FAI7ZF+mv2lPH730cNrrbMCKb3SAI5n8qF89EB7MJKZYDM/jHjIkWX
	 si/tCocfhlKrg==
Message-ID: <sashiko-outbox-283317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221195330.160808-5-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-5-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 21:07:39 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] s390/vfio-ap: vfio_ap_leak_aqic_resources() leaves GISA
  sie_page2 unprotected
- [Medium] s390/vfio-ap: unhandled SE state-change and async RCs in IRQ
  disable
- [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
  drops FOLL_PIN
- [Low] s390/vfio-ap: vfio_ap_irq_disable() leaves stale status_bits on
  BUSY
- [Low] s390/vfio-ap: get_page() called on unrefcounted PageReserved
  page
--

commit 89a63ab9f12c2c862dd1d7055f065e16cf04e614
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed

This patch takes a permanent page reference on a queue's NIB page and
fences the queue before unpinning it from VFIO whenever a queue reset or
forced IRQ disable cannot be confirmed.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index d514e1ea0cdc5..8b1e585047c70 100644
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
Does get_page() lose FOLL_PIN protection once vfio_ap_free_aqic_resources()
calls vfio_unpin_pages()?

get_page() only takes a plain folio reference, so folio_maybe_dma_pinned()
becomes false after the VFIO unpin even though the hardware may still write
to the NIB.  MM paths that gate on folio_maybe_dma_pinned() rather than
folio_ref_count() are then bypassed: for example, shrink_folio_list() can
strip filesystem buffers from file-backed guest memory via
filemap_release_folio(), and UFFDIO_MOVE or fork() can move or share an
anonymous NIB folio without DMA COW.

Calling folio_add_pins(folio, 1) while the folio is still DMA-pinned (with
a fallback to folio_get()) before vfio_ap_free_aqic_resources() would keep
folio_maybe_dma_pinned() true.

[Severity: Low]
Can get_page() be called on an unrefcounted PageReserved page here?

With legacy VFIO type1, vfio_iommu_type1_pin_pages() returns struct page *
for pfn_valid() VM_PFNMAP mappings without taking a folio reference.  If
such a mapping points at an idle MEMORY_DEVICE_FS_DAX page (PageReserved
with _refcount =3D=3D 0), folio_get() trips VM_WARN_ON_FOLIO() under
CONFIG_DEBUG_VM and leaves _refcount stuck at 1 because put_pfn() skips
reserved PFNs.

Guarding the refcount grab with !PageReserved(q->saved_page) or
folio_maybe_dma_pinned() would avoid touching unrefcounted reserved pages.

> +		q->saved_page =3D NULL;
> +		q->fenced =3D true;
> +	}
> +	vfio_ap_free_aqic_resources(q);
> +}

[Severity: Medium]
Does vfio_ap_leak_aqic_resources() leave kvm->arch.sie_page2 unprotected
after VM teardown?

vfio_ap_irq_enable() programs two host physical addresses into the queue
via ap_aqic(): h_nib and the GISA address inside kvm->arch.sie_page2.  This
helper retains only q->saved_page and unregisters the GISC, so when the VM
is destroyed, kvm_arch_destroy_vm() frees kvm->arch.sie_page2 while the
unreset queue still references its physical address.

If that 4KB slab page is reallocated and the queue later delivers an
interrupt, hardware can corrupt the reused slab memory or chain it onto
gib->alert_list_origin, causing process_gib_alert_list() to dereference a
wild kvm pointer in interrupt context.

[ ... ]

> @@ -318,7 +363,11 @@ static struct ap_queue_status vfio_ap_irq_disable(st=
ruct vfio_ap_queue *q)
>  		switch (status.response_code) {
>  		case AP_RESPONSE_OTHERWISE_CHANGED:
>  		case AP_RESPONSE_NORMAL:
> -			vfio_ap_wait_for_irqclear(q->apqn);
> +			if (!vfio_ap_wait_for_irqclear(q->apqn)) {
> +				/* IRQ disable could not be confirmed */
> +				status.response_code =3D AP_RESPONSE_BUSY;
> +				goto end_unconfirmed;
> +			}
>  			goto end_free;

[Severity: Low]
Does setting only status.response_code leave stale status_bits from the
AP_RESPONSE_NORMAL response?

When handle_pqap() returns this status to the guest, it copies the full
32-bit qstatus word into gr1 with CC=3D3.  Zeroing status.value before
setting status.response_code would match the other synthesized error
responses in this file.

[ ... ]

> @@ -327,17 +376,22 @@ static struct ap_queue_status vfio_ap_irq_disable(s=
truct vfio_ap_queue *q)
>  		case AP_RESPONSE_Q_NOT_AVAIL:
>  		case AP_RESPONSE_DECONFIGURED:
>  		case AP_RESPONSE_CHECKSTOPPED:
> -		case AP_RESPONSE_INVALID_ADDRESS:
> +			/* Queue is not operational, it cannot store to the NIB */
> +			goto end_free;
>  		default:
> -			/* All cases in default means AP not operational */
> +			/* Unknown whether the interrupt was disabled */
>  			WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>  				  status.response_code);
> -			goto end_free;
> +			goto end_unconfirmed;
>  		}
>  	} while (retries--);

[Severity: Medium]
Can AP_RESPONSE_STATE_CHANGE_IN_PROGRESS or Secure Execution async
association errors (AP_RESPONSE_ASSOC_SECRET_NOT_UNIQUE,
AP_RESPONSE_ASSOC_FAILED) hit default here and prematurely leak and fence a
healthy queue?

vfio_ap_zapq_status_check() treats AP_RESPONSE_STATE_CHANGE_IN_PROGRESS as
a transient retryable state, and apq_status_check() notes that after a
failed guest PQAP(AAPQ), subsequent AP instructions return those async
response codes until the queue is reset.  Because neither
vfio_ap_irq_disable() nor vfio_ap_wait_for_irqclear() handles them, an SE
guest triggering them during unmap_iova() hits WARN_ONCE() and immediately
jumps to end_unconfirmed, leaking the NIB folio and fencing the queue
without retrying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221195330.1608=
08-1-jjherne@linux.ibm.com?part=3D4
