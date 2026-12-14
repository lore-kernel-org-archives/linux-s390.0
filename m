Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281882;
	b=4d+lnL9vyBagEd8Oaccet1N7TiPPbbBuTt7BhjsxcJJoF4OuiqX/V/ApR+aeFLrgrSUO
	 SuVKf3IfJjqOAiIL5s2EMbwWxNrxGYiZCDaZWW1O+fJZHRDx9fRMjZgA0jLqCRG4a7JyO
	 FxNayVKKkk+b4hRzrWQgPKFubJ8NbNslZ6UqcTB5YDGRKfPRpY+L/Szw9LKeRtY72d7CP
	 NCYHdwwHeEZRmFkgbvmrn7ikM/nlPog1uE5z9ijPZw6QA6KIUe7L5vYILUiZgYBvgt0i+
	 TSz6yNW5kDHVoKd0T1/4QuESTuqqo9WV/4ZIDUL6iNxCCtrFJAYoX4tISCFkq54O16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W8c5wrlJUUNHgqyWRlWo9Qi4YoihGy9KsIbebVwEMSE=;
	b=jG4MPYnCY4xE2vn0uMYq/U3qrRaiAbk9G+lbZquaJhr9xFxhZbIgMNQYkUy1BL6Cgwt7
	 F2QtFH6nfdKp1nj8U+kghPOv2p3pGzuzCMbEyWQ/eOjv5BUhEtKNekGKoaeUtUWqC4llV
	 EEn/tuYIt8TQONn0vizknE+No7JF8SW/pci6nEygqZpAn+4RP605EDXw1ytgxBbgPSSZF
	 uGOJeLUZctr6ClGZW08NuedeX68cJmxdThtaFnra0b2MrOFsGlApLm6DHQCUOeStgQIn7
	 IK4HSu+IkohgihUlXORyS+6C5+3dvo4d9bYH06ODSHmhcPDwMJehTwOMMLhJOBP/tQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqjOTJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595F6606A33A
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 20:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqjOTJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D0C1F01564;
	Mon, 14 Dec 2026 20:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281882;
	bh=W8c5wrlJUUNHgqyWRlWo9Qi4YoihGy9KsIbebVwEMSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=etqjOTJ9jsSEHjR8qXl89S2hyeyYYRvi7wODuo2veEEUfz5DBeQUUBz/DbV8SCI4h
	 MpiO1JUaqTHo3TzX9MmGglfTdJ2BK+vrDcBgmIHqCtFnIyItsj9x+cY36/aesehEdc
	 mKDx4zDXmzT0rV+m23FvokcVO16G9q73pIQWdPbJILExo6dglgz/zynnoCX2plUvI8
	 l15/RLOp1hxvPBnT1NPq5dugjJs0/PpGf1wiZ+OrW0AIrBKzrGWx1yLp1LPzC10YYl
	 3Y+x8L/9icjmOVMa9+/BE5QGRHEImppDhH3Vx0Ch28mBFbibDyP1IfeKsh0xAjI+bZ
	 k7nJsLHQFnX/w==
Message-ID: <sashiko-outbox-269462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] iommu: sva: allow SVA without PASID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214204250.1165227-2-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
 <20261214204250.1165227-2-svens@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 20:58:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] iommu/sva: AB-BA deadlock between mmap_lock and iommu_sva_lock
- [Medium] iommu/sva: UAF and NULL deref of dev->iommu racing with
  bus_iommu_probe()
- [Low] iommu/sva: predicate mismatch between dev->iommu_group and
  dev->iommu
- [Low] iommu: iommu_alloc_global_pasid() allows PASIDs exceeding 20-bit
  width
--

commit b236d4652a2e82142e86e30ee36083e2ffa5666e
Author: Arnd Bergmann <arnd@arndb.de>

iommu: sva: allow SVA without PASID

This commit adds iommu_sva_bind_device_no_iommu() so drivers for devices
without an IOMMU can associate an iommu_mm and global PASID with an mm.
It also updates iommu_alloc_mm_data() and iommu_alloc_global_pasid() to
handle devices with a NULL dev->iommu.

> diff --git a/drivers/iommu/iommu-sva.c b/drivers/iommu/iommu-sva.c
> index 9a825fac61a5f..9589b3323b719 100644
> --- a/drivers/iommu/iommu-sva.c
> +++ b/drivers/iommu/iommu-sva.c
> @@ -30,7 +30,7 @@ static struct iommu_mm_data *iommu_alloc_mm_data(struct=
 mm_struct *mm, struct de
>  	iommu_mm =3D mm->iommu_mm;
>  	/* Is a PASID already associated with this mm? */
>  	if (iommu_mm) {
> -		if (iommu_mm->pasid >=3D dev->iommu->max_pasids)
> +		if (dev->iommu && iommu_mm->pasid >=3D dev->iommu->max_pasids)
>  			return ERR_PTR(-EOVERFLOW);
>  		return iommu_mm;
>  	}

[Severity: Medium]
Can this dereference of dev->iommu race with bus_iommu_probe()?

When an IOMMU registers via iommu_device_register(), bus_iommu_probe() scans
all devices on IOMMU-managed buses, including platform_bus_type.  For any
device with dev->iommu_group =3D=3D NULL, iommu_init_device() transiently
allocates dev->iommu with max_pasids =3D=3D 0 via dev_iommu_get(), then cle=
ars
and immediately kfree()s it in dev_iommu_free() when no IOMMU ops match.

Because iommu_sva_bind_device_no_iommu() does not hold
iommu_probe_device_lock, both iommu_alloc_mm_data() and
iommu_alloc_global_pasid() inspect dev->iommu without synchronization:

CPU0                                CPU1
bus_iommu_probe()
  ...
  iommu_init_device(dev)
    dev_iommu_get(dev)
                                    iommu_sva_bind_device_no_iommu(dev, mm)
                                      iommu_alloc_mm_data(mm, dev)
                                        if (dev->iommu && ...)
    dev_iommu_free(dev)
      dev->iommu =3D NULL
      kfree(param)
                                          dev->iommu->max_pasids
                                            <-- use-after-free

Depending on timing and compiler reloads, this causes a use-after-free read,
a NULL pointer dereference, or a spurious -EOVERFLOW or -ENOSPC from reading
max_pasids =3D=3D 0.  Passing NULL or an explicit no-IOMMU flag on the no-I=
OMMU
path would avoid touching dev->iommu altogether.

> @@ -157,6 +157,37 @@ struct iommu_sva *iommu_sva_bind_device(struct devic=
e *dev, struct mm_struct *mm
>  }
>  EXPORT_SYMBOL_GPL(iommu_sva_bind_device);
> =20
> +/**
> + * iommu_sva_bind_device_no_iommu() - Bind a process address space to a =
device without iommu
> + * @dev: the device
> + * @mm: the mm to bind, caller must hold a reference to mm_users
> + *
> + * Allow the use of shared virtual addressing on devices that transparen=
tly
> + * use the CPU's page table instead of an IOMMU. A global PASID is alloc=
ated
> + * in case the same process uses another device with an IOMMU later.
> + *
> + * Must be called from a driver that owns the device, typically from
> + * ->mmap_prepare() or ->ioctl(). The iommu_mm is permanently bound to t=
he
> + * mm and does not need to be freed separately.
> + *
> + * On error, returns a negative error number, or zero on success.
> + */
> +int iommu_sva_bind_device_no_iommu(struct device *dev, struct mm_struct =
*mm)
> +{
> +	struct iommu_mm_data *iommu_mm;
> +
> +	if (dev->iommu_group)
> +		return -EINVAL;

[Severity: Low]
Is checking dev->iommu_group here consistent with the dev->iommu checks in
iommu_alloc_mm_data() and iommu_alloc_global_pasid()?

A device can persistently have dev->iommu !=3D NULL (with max_pasids =3D=3D=
 0)
while dev->iommu_group =3D=3D NULL, for example after iommu_fwspec_init() w=
hen
no IOMMU driver attaches, as handled in iommu_release_device().  Such a
device passes this check and then fails downstream with -ENOSPC or
-EOVERFLOW instead of succeeding or returning -EINVAL.

> +
> +	mutex_lock(&iommu_sva_lock);
> +	/* Allocate mm->iommu_mm->pasid if necessary. */
> +	iommu_mm =3D iommu_alloc_mm_data(mm, dev);
> +	mutex_unlock(&iommu_sva_lock);
> +
> +	return PTR_ERR_OR_ZERO(iommu_mm);
> +}

[Severity: High]
Does calling iommu_sva_bind_device_no_iommu() from ->mmap_prepare() create
an ABBA deadlock between mmap_lock and iommu_sva_lock?

Both ->mmap_prepare() and vm_ops->mapped() run inside mmap_region() with
mm->mmap_lock write-locked, while iommu_sva_bind_device() acquires
iommu_sva_lock before calling iommu_sva_domain_alloc() ->
ops->domain_alloc_sva() -> mmu_notifier_register(), which takes
mmap_write_lock(mm):

CPU0                                CPU1
----                                ----
lock(&mm->mmap_lock)
                                    lock(&iommu_sva_lock)
lock(&iommu_sva_lock)
                                    lock(&mm->mmap_lock)

 *** DEADLOCK ***

CPU0: mmap_region() -> call_mmap_prepare() -> iommu_sva_bind_device_no_iomm=
u()
CPU1: iommu_sva_bind_device() -> iommu_sva_domain_alloc()
      -> mmu_notifier_register()

Two threads sharing an mm that bind a no-IOMMU SVA device and an
IOMMU-backed SVA device will hang permanently while holding the global
iommu_sva_lock, blocking all SVA bind, unbind, and KVA invalidation
operations system-wide.  Either iommu_sva_bind_device_no_iommu() must not
be called under mmap_lock, or iommu_alloc_mm_data() needs a separate lock
that never nests outside mmap_lock.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index addad93b3ae8a..3af8daf113662 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3883,17 +3883,24 @@ EXPORT_SYMBOL_GPL(iommu_detach_device_pasid);
>  ioasid_t iommu_alloc_global_pasid(struct device *dev)
>  {
>  	int ret;
> +	unsigned int max_pasid;
> =20
> -	/* max_pasids =3D=3D 0 means that the device does not support PASID */
> -	if (!dev->iommu->max_pasids)
> +	if (!dev->iommu) {
> +		/* no IOMMU but capable of enqcmd/st64bv0: pick any PASID */
> +		max_pasid =3D IOMMU_PASID_INVALID - 1;
> +	} else if (dev->iommu->max_pasids) {
> +		/*
> +		 * max_pasids is set up by vendor driver based on number of
> +		 * PASID bits supported but the IDA allocation is inclusive.
> +		 */
> +		max_pasid =3D dev->iommu->max_pasids - 1;
> +	} else {
> +		/* max_pasids =3D=3D 0 means that the device does not support PASID */
>  		return IOMMU_PASID_INVALID;
> +	}
> =20
> -	/*
> -	 * max_pasids is set up by vendor driver based on number of
> -	 * PASID bits supported but the IDA allocation is inclusive.
> -	 */
>  	ret =3D ida_alloc_range(&iommu_global_pasid_ida, IOMMU_FIRST_GLOBAL_PAS=
ID,
> -			      dev->iommu->max_pasids - 1, GFP_KERNEL);
> +			      max_pasid, GFP_KERNEL);
>  	return ret < 0 ? IOMMU_PASID_INVALID : ret;
>  }

[Severity: Low]
Should max_pasid be capped at the 20-bit architectural limit instead of
IOMMU_PASID_INVALID - 1?

ida_alloc_range() clamps IOMMU_PASID_INVALID - 1 (0xfffffffe) to INT_MAX,
allowing PASIDs >=3D 0x100000 once 1,048,575 PASIDs are in use.  On x86 with
ENQCMD, try_fixup_enqcmd_gp() writes the PASID via unchecked
wrmsrq(MSR_IA32_PASID, pasid | MSR_IA32_PASID_VALID), where reserved bits
30:20 trigger an unchecked MSR access warning in ex_handler_msr() and leave
MSR_IA32_PASID invalid while still setting current->pasid_activated =3D 1.
PASIDs >=3D 0x100000 also exceed PCIe/IOMMU hardware limits and will cause
subsequent iommu_sva_bind_device() calls to fail with -EOVERFLOW.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214204250.1165=
227-1-svens@linux.ibm.com?part=3D1
