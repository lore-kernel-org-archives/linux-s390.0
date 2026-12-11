Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018827;
	b=hD8AjuvAV0yzcgobfs+E/nahPOvZk/2ugQIwevovpV/D5E5CRWTcZBAV8SqdQsUx9kVU
	 VQawT5hRB8W4am99IDP5upRU+b0wv/AufIOJWCoTM2tZNSjtDPboSnhiNkP7gG0ZAe/f6
	 bYOTkS7IPbiiu77Droa58g0eD3R81oASEvDV8KHfRV+vKHDRCAGxj9KWR6xV4qWK+H1/H
	 kK9aSiB8Qn9qbidipF4M6a23fGGnsBOLYh3Ob1oUUfG8Rq+MOfFnggDto5RFJyE0ayJvT
	 8E2U+xnk7yU3O6byrGhT4fxVltDCTMO6IU/DHpKysrva/zRMndNuPR5wEiT3f9HRSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LZ474+YAb6CVqpxqhHAVQ5H+r1XaH4CYfB2EbgtxEig=;
	b=c7sSlK7tEd1mv+2XwwPLaCOuUkEk0Vj0IABkh8IKy8LQ4am38UU6mUFrV5RSzRXKyK8u
	 6J7hiZvlZKLyJTU64p4Ph3bonVh14V/5aOIkMY5BlctB4seXTOEx4P4ss6F3aR7V+ZpWY
	 481hAU/e4TmkxFbJ1Aqp+9+VZgMXTvh0W1etibyR3kF+aMzIvzon+2syXOxotxbDKBeR3
	 usM+k+1RwYHUlAX4AjGjrml5qYZp0mKi/t0kQoio6q/cclfTqeAecxUMTcQFOBK5aWVqX
	 jDDi2XB+JtHcQeRy8omhRNZfycyJ+jYgsO31pYtNj+giNVz+Olxr4ctRJAS9iRHNiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aasC64MA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA657606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 19:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aasC64MA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2063A1F01563;
	Fri, 11 Dec 2026 19:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018827;
	bh=LZ474+YAb6CVqpxqhHAVQ5H+r1XaH4CYfB2EbgtxEig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aasC64MA/tCqHJ2IIRFjNNfH27aXAoA/VjtFHFIrhFuVkJx9wt7s1EkN7hVCZwFYz
	 FtORxsB/EWdNr5N0IVowHmJkxBKObRguq/R8xakIS29ylv42G2snVF5yHT8ttZ7Lz9
	 U5/lxRJvHFf4isB/UOKvQ6lwUR4DELe2kDtzpOQZF8Hq2pD1URdKsfFoC0lOors4ms
	 EoLXMSc99War+Zo/9PwNppRCmKMYU95Uf1Y6qGDYCHhlswEu6rMMGrAYb1SLHL3ire
	 Uia1CppDQMw09VzeZJsE2x1FDKCRq/IzKUt8F2J9uLJd4kJK9ns9vQ2YNy11E55Fg+
	 ZDBGDznvxNIpA==
Message-ID: <sashiko-outbox-264467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-5-jjherne@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-5-jjherne@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 19:53:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] s390/vfio-ap: unbounded folio leak via VFIO_DEVICE_RESET and
  unmap_iova()
- [Medium] s390/vfio-ap: apq_reset_check() ignores retried ap_zapq()
  error codes
- [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
  drops FOLL_PIN
- [Medium] s390/vfio-ap: vfio_ap_leak_aqic_resources() leaves GISA
  sie_page2 unprotected
- [Low] s390/vfio-ap: get_page() called on unrefcounted PageReserved
  page
--

commit a120298ab698642cc6706f04577a05f0544877b1
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed

This commit takes a private reference on the NIB page before unpinning it
from VFIO whenever a queue reset or DMA-unmap IRQ disable cannot be
confirmed, so VFIO can complete unmaps while the page stays out of reuse.
It also keeps the VFIO pin when a guest-initiated PQAP(AQIC) disable cannot
be confirmed so the guest can retry without leaking host memory.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index 14c2d630d5930..bd0c6fe686c6e 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -286,28 +290,61 @@ static void vfio_ap_free_aqic_resources(struct vfio=
_ap_queue *q)

[ ... ]

> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
> +{
> +	if (q->saved_page) {
> +		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prev=
ent reuse while the queue may still write to it\n",
> +				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
> +		get_page(q->saved_page);
> +		q->saved_page =3D NULL;
> +	}

[Severity: Medium]
Does taking a plain folio reference with get_page() lose FOLL_PIN protection
once vfio_unpin_pages() runs?

get_page() only increments the folio refcount and leaves the DMA pin count
unchanged, so folio_maybe_dma_pinned() becomes false after VFIO drops its
pin even though the AP queue may still write to the NIB page.  Under reclaim
on file-backed guest memory, shrink_folio_list() then bypasses its
folio_maybe_dma_pinned() check and calls filemap_release_folio() before
__remove_mapping() checks the refcount, stripping filesystem metadata from a
hardware-writable folio.  Anonymous memory similarly loses DMA COW
protection on fork() and UFFDIO_MOVE protection.

Calling folio_add_pins() (guarded by folio_maybe_dma_pinned()) before
vfio_ap_free_aqic_resources() would keep FOLL_PIN active across the unpin.

[Severity: Low]
Can get_page(q->saved_page) run on a zero-refcount PageReserved page under
legacy VFIO type1?

For a VM_PFNMAP PageReserved mapping (such as s390 dcssblk FS-DAX pages
mapped via /dev/mem when CONFIG_STRICT_DEVMEM=3Dn), vfio_iommu_type1_pin_pa=
ges()
returns pfn_to_page(phys_pfn) without taking a folio reference while the
idle FS-DAX page has _refcount =3D=3D 0.  get_page() -> folio_get() then hi=
ts
VM_WARN_ON_FOLIO(folio_ref_count(folio) <=3D 0, folio) and leaves _refcount
stuck at 1, tripping later DAX warnings and leaving dax_busy_page()
permanently true.

Guarding the pin/refcount with !PageReserved(q->saved_page) or
folio_maybe_dma_pinned() avoids touching unrefcounted reserved pages.

> +	vfio_ap_free_aqic_resources(q);
> +}

[Severity: Medium]
Does vfio_ap_leak_aqic_resources() leave the GISA page unprotected after VM
teardown?

vfio_ap_irq_enable() programs the queue with both h_nib and
virt_to_phys(gisa) >> 4, where gisa lives inside kvm->arch.sie_page2.
vfio_ap_leak_aqic_resources() only holds a reference on the NIB page and
then unregisters the GISC and unpins from VFIO, allowing VM destruction to
proceed and kvm_arch_destroy_vm() to kfree(kvm->arch.sie_page2).

If the unreset queue later delivers an interrupt after sie_page2 is
reallocated from slab, hardware or millicode can overwrite the reused page
and, if linked onto gib->alert_list_origin, cause process_gib_alert_list()
to dereference a wild struct kvm pointer.  Because sie_page2 is slab memory,
get_page() cannot be used on it directly.

[ ... ]

> @@ -1874,7 +1921,7 @@ static void unmap_iova(struct ap_matrix_mdev *matri=
x_mdev, u64 iova, u64 length)
> =20
>  	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
>  		if (q->saved_iova >=3D iova && q->saved_iova < iova + length)
> -			vfio_ap_irq_disable(q);
> +			vfio_ap_irq_disable(q, true);
>  	}
>  }

[Severity: High]
Can unprivileged VFIO userspace still leak unbounded host memory and bypass
RLIMIT_MEMLOCK via VFIO_IOMMU_UNMAP_DMA and VFIO_DEVICE_RESET?

vfio_ap_leak_aqic_resources() takes a permanent reference on the whole
backing folio (including 1MB or 2GB huge pages) and immediately calls
vfio_unpin_pages(), which refunds RLIMIT_MEMLOCK in
vfio_unpin_page_external().  Because KVM only intercepts PQAP(AQIC) and not
PQAP(RAPQ) or PQAP(ZAPQ), a guest vCPU can keep the queue busy or resetting
across the ~100ms retry window in unmap_iova() -> vfio_ap_irq_disable(q,
true), or across the 2-second timeout in apq_reset_check() during
VFIO_DEVICE_RESET.

Neither path clears the queue from shadow_apcb or the guest APCB, so a
non-root VMM can map a new folio, re-enable AQIC, and repeat until host RAM
is exhausted.  While earlier discussion noted this as deferred to follow-up
work, both paths remain reachable without elevated capabilities, and
VFIO_DEVICE_RESET is not subject to the VFIO DMA-unmap unpin requirement.

[ ... ]

> @@ -2009,22 +2057,23 @@ static void apq_reset_check(struct work_struct *r=
eset_work)
>  		    q->reset_status.response_code !=3D AP_RESPONSE_STATE_CHANGE_IN_PRO=
GRESS) {
>  			/* Tapq rc is 0, and the last zapq was accepted. */
>  			memcpy(&q->reset_status, &status, sizeof(status));
> -			if (q->saved_isc !=3D VFIO_AP_ISC_INVALID)
> -				vfio_ap_free_aqic_resources(q);
> +			vfio_ap_free_aqic_resources(q);
>  			return;
>  		}

[Severity: Medium]
Can apq_reset_check() treat a failing or unrecognized response from a
retried ap_zapq() as a completed reset?

Unlike vfio_ap_mdev_reset_queue(), the retried ap_zapq() at the end of
apq_reset_check() stores status into q->reset_status without checking
status.response_code.  If that retried ap_zapq() returns an unrecognized or
non-retryable error code and the next ap_tapq() returns AP_RESPONSE_NORMAL,
the negative exclusions above pass.

apq_reset_check() then overwrites q->reset_status with AP_RESPONSE_NORMAL,
making an unreset queue passable to a later guest, and calls
vfio_ap_free_aqic_resources(q) instead of vfio_ap_leak_aqic_resources(q),
unpinning the NIB page while the queue may still write to it.  Validating
the retried ap_zapq() response code as in vfio_ap_mdev_reset_queue() and
requiring q->reset_status.response_code =3D=3D AP_RESPONSE_NORMAL here would
close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183954.5269=
82-1-jjherne@linux.ibm.com?part=3D4
