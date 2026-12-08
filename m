Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727849;
	b=edmSAPnP2Le9UyqNCAp3Y7bJyJ0Sog62UkazprV9IniboEeLAFszeRyxCpOhsjPKnOVL
	 VDFJfbFRNG9HvCczb1hJc+mEplM+oldTGJTy5Ow7HzfU8euymDetVT+6Zs1fdVVsVXh6O
	 OrIR0wQNF/LFAgsJo5ChWq0WkOuY0ZZoTyfa8tsFOipHtpcQVGRSI5z0iRUnr60C/7uZE
	 4tQVZP5e03XdhZA1wgb0QjZ4lnxwyGTHnpqmNCBWhMeo2k3cL04W0DaphzBFy/at04bnR
	 rIeK/xAvfDdUfaQx7RbxqoXOGxTAhpf/PAzQOrM9vs4bCPaoN94VyxblSB13c8RVryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HFExA8kn/Rp0VbeQI2hMvZQFoCOg82336GWCc0GX+oQ=;
	b=rw2F2rKCAGppeJm4JcibAJoF+otNkniS/1kfA/b+NlX5dE+XuBwuBNJ5VgD3HB1xlA4F
	 aeoNBgMA25rUG42Yffo2uV3+ifEgMe8BrYuR9tdVWbadcXgpe7lnA6glUht2DHuOs8PE0
	 W+38gv/IaJQg/9u7yM7QfYvQlEiVBj/lRK9pcwcVO9MsXZWTTOmr6xyFGGXS4CL4ZpGgx
	 kG02WlB4Oo8eWQQ5N4QaBEJnFXvPWBynRsH4agWff5W6LjlbVRlTq1BWjcBjVLVJuvFwo
	 peAd/e49tzJZ4DePfbN8HZRLkjxWLRY0MQZBGkbn/TMhAbr6vA1gNAAwEDMHQfM464w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Onw272v4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAA9606A333
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 11:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Onw272v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCC21F0092B;
	Tue,  8 Dec 2026 11:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727848;
	bh=HFExA8kn/Rp0VbeQI2hMvZQFoCOg82336GWCc0GX+oQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Onw272v4aX4UReUfysUHWrqVRbkBXxibE0HEHbqH1zDJmkbhulnGDxmNappPrfY4P
	 NSxJ2Lk4Bn9p2mHqH4N5NSWa+RmynvcVr6USz857kx6RfTS15q2lo5G0YOUvg6AWgD
	 uDAn0BQgxZHKAI9x/dYoMWQFB4O+Zz5F6eFDTWFzfebi6FMNwUaEPVOuDflYqI/P6f
	 786oMlx5JerlOjnQFTZgFHQM+kjNz6FhV3GCmH1BwzBKyYuC7WwW6xQS9RYeYlVht6
	 PM83Xnyf39s3AByVROL/rSmAoCvMagEfCglfpWncRhMWUU28fYycsDN05gk0C9tBj8
	 1Im7P62+TohcA==
Message-ID: <sashiko-outbox-256250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-5-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-5-jjherne@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 11:04:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] s390/vfio-ap: missing must_unpin arg in vfio_ap_irq_enable()
  breaks build
- [High] s390/vfio-ap: unbounded folio leak via VFIO_DEVICE_RESET and
  unmap_iova()
- [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
  drops FOLL_PIN
- [Low] s390/vfio-ap: get_page() on unrefcounted PageReserved page
--

commit 7b9115f913a72c100790b97f8a509b633f14ba5f
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed

This commit adds vfio_ap_leak_aqic_resources() to take an extra page
reference on the NIB page before unpinning it from VFIO when a queue reset
or interrupt disable cannot be confirmed, and updates vfio_ap_irq_disable()
to take a must_unpin parameter so guest PQAP(AQIC) calls do not leak pages.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index 39bf15480437a..aac457eb52565 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -286,12 +286,38 @@ static void vfio_ap_free_aqic_resources(struct vfio=
_ap_queue *q)
>  	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>  		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>  		q->saved_iova =3D 0;
> +		q->saved_page =3D NULL;
>  	}
>  }
> =20
> +/**
> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue t=
hat may
> + *				 still be able to store to the NIB
> + * @q: The vfio_ap_queue
> + *
> + * VFIO requires the driver to unpin pages when it is told to invalidate=
 a DMA
> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference=
 of our
> + * own on the page before it is unpinned and never drop it. The page can=
 then
> + * not be freed and reused for something else while the queue may still =
write
> + * to it. This leaks the page (the whole folio if it is a large one).
> + */
> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
> +{
> +	if (q->saved_page) {
> +		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prev=
ent reuse while the queue may still write to it\n",
> +				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
> +		get_page(q->saved_page);
> +		q->saved_page =3D NULL;
> +	}
> +	vfio_ap_free_aqic_resources(q);
> +}

[Severity: Medium]
Does get_page() lose FOLL_PIN protection once vfio_ap_free_aqic_resources()
unpins the page?

vfio_pin_pages() acquires a FOLL_PIN pin, whereas get_page() only takes a
regular folio reference.  After vfio_unpin_pages() runs,
folio_maybe_dma_pinned() becomes false even though the AP queue may still
write to the NIB.

On file-backed guest memory, shrink_folio_list() then bypasses the
folio_maybe_dma_pinned() check and calls filemap_release_folio() before
__remove_mapping(), stripping filesystem metadata while hardware may still
write to the folio.

On anonymous guest memory, fork() shares the page read-only via
folio_needs_cow_for_dma() instead of copying it, and UFFDIO_MOVE allows
moving it.

Using folio_add_pins(folio, 1) when folio_maybe_dma_pinned(folio) is true
would preserve FOLL_PIN across vfio_unpin_pages().

[Severity: Low]
Can get_page() be called here on a PageReserved page with a zero refcount?

For a VM_PFNMAP mapping of a PageReserved page (such as an idle s390 dcssblk
MEMORY_DEVICE_FS_DAX page mapped via /dev/mem with CONFIG_STRICT_DEVMEM=3Dn=
),
vfio_iommu_type1_pin_pages() returns pfn_to_page() without taking a folio
reference.

Calling get_page() -> folio_get() then triggers
VM_WARN_ON_FOLIO(folio_ref_count(folio) <=3D 0, folio) under CONFIG_DEBUG_VM
and bumps _refcount from 0 to 1, which later trips DAX refcount warnings.
Guarding with !PageReserved(q->saved_page) avoids touching reserved pages.

[ ... ]

> -static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *=
q)
> +static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *=
q,
> +						  bool must_unpin)

[Severity: High]
Was the call site in vfio_ap_irq_enable() missed when adding must_unpin?

drivers/s390/crypto/vfio_ap_ops.c:vfio_ap_irq_enable() {
    ...
	default:
		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
			status.response_code);
		vfio_ap_irq_disable(q);
		break;
    ...
}

This fails to compile with CONFIG_VFIO_AP enabled.  The later commit
"s390/vfio-ap: Fix resource handling for rejected AQIC enable requests"
removes this call, so this commit breaks bisectability and stable backports.
Passing false here (or ordering that commit first) keeps it buildable.

[ ... ]

> @@ -338,6 +369,9 @@ static struct ap_queue_status vfio_ap_irq_disable(str=
uct vfio_ap_queue *q)
> =20
>  	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>  		  status.response_code);
> +	if (must_unpin)
> +		vfio_ap_leak_aqic_resources(q);
> +	return status;
>  end_free:
>  	vfio_ap_free_aqic_resources(q);
>  	return status;

[Severity: High]
Can an unprivileged VMM process still leak unbounded host memory by
combining unintercepted guest PQAP(RAPQ)/PQAP(ZAPQ) with
VFIO_IOMMU_UNMAP_DMA or VFIO_DEVICE_RESET?

Neither ioctl requires CAP_SYS_ADMIN or CAP_IPC_LOCK, and neither revokes
the queue from shadow_apcb.  While a vCPU keeps the queue busy or resetting
without KVM interception, userspace can trigger unmap_iova() or
VFIO_DEVICE_RESET -> apq_reset_check() to call vfio_ap_leak_aqic_resources(=
).

Because vfio_ap_leak_aqic_resources() calls vfio_unpin_pages(), it
immediately refunds RLIMIT_MEMLOCK while permanently pinning the backing
folio (including 1MB or 2GB hugetlb folios) past process exit.  Since the
queue stays usable in shadow_apcb, the process can repeat this until OOM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com?part=3D4
