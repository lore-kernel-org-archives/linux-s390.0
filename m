Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915239;
	b=rHXdra2Auro5Fe6NrByOtWdQOBXYzegAAEYNi0CSeOU+N6HAAPlD3ay2QvrB04gsGKok
	 xdD4DAj0GQEKFrfxfQIZxz1CtyGSTObIHh68nK1Am0qXG6P8JXjBogFGExMLX3VlSvoHr
	 MBt4xiEQ6cabtu/2ebqGl0fGV4jSFg4rFoRqSIWLuQ7RJUtq3e64gf/9VKPVFMHu72h3r
	 8EyrLUXk1HX/2uIVUnbcHwWDg6Hkl4osEQGRaRSuqTFBUE/Z9KevGWLTwu0IV7QkEATkh
	 yOVnv7PfeoXZQEdIB3VfY7T4sqk2iX1K9u42s7TlvJRuiPCdZe25SWf5erj5KHMM4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4bmzL6SFvWRQJWGYxtNlGsDSaIpJZECBsjkaeFBagSo=;
	b=tGuCWveuWy4SlMTx3Wqh4NgOPUXmo2ZV7Or3J0DMKJNkbWfSuYxdcwjSfhHrlbneCM9Q
	 82eS26YC6o4nekMv9Kaw0PV+AsihUodemphDY9T80tKVH350GsVvPECeJX42zYjOzwn5x
	 G0bNeq7GEuecg95MsSZ/Iagk6DIvaL0rSAfIoOs0hAprVCy9kcX4TdGMBcvanu8jsBjUR
	 AMxuwGBQxb0yjl5DpyM2R0Bo2q/ryv9JqnWtl0nNIy3rKHL1scgESZnQ+maNshmyOj6Wo
	 23gO9TvxZnWoDOKlQszrDtaDc80k1SFDNCkVXmfig1JqV3CM2M5oQlsNwxhvNqwE+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCEr0pfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9823D606A331
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 15:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCEr0pfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1299C1F00936;
	Thu, 10 Dec 2026 15:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915239;
	bh=4bmzL6SFvWRQJWGYxtNlGsDSaIpJZECBsjkaeFBagSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCEr0pfhGfjG2z2mbhEyQEJdmdeCBoGLdu/TMmP588fzRtof3Kdm95vVDgAZPa2hr
	 SlOWixn4T0t9DAkKZ8pDpia0ztstBR5VNHpcib/zZH+xpY+lWK62mGsD8TdlxRRuXx
	 sOXRcWnOiLsGZ+B3o8WT3wSYfI40/9c29lJmK1XJ2LXzncyOil6B8NnDXKc3mmrlRr
	 xqx+1DOs5WxNarWyN7YALPxpzXjQTZ2w/In+uyVy9slQyLZXDCXGYA0sehC0cprRvk
	 rAbXzmrDrV0iER518tF3o81fdelq6LX9HKfABgoAz7VwBuKV1uhLgQUDvYNw+dMP28
	 AWVe/C1qPy0fA==
Message-ID: <sashiko-outbox-261392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210144240.351272-2-svens@linux.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 15:07:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] iommu/sva: AB-BA deadlock between mmap_lock and iommu_sva_lock
- [Medium] iommu/sva: unlocked dev->iommu dereference races with
  iommu_init_device()
- [Medium] iommu/sva: IOMMU_SVA does not select IOMMU_API and stays
  under IOMMU_SUPPORT
- [Low] iommu: iommu_alloc_global_pasid() exceeds 20-bit PASID limit
  when !dev->iommu
- [Low] iommu/sva: missing dev->iommu check in
  iommu_sva_bind_device_no_iommu()
--

commit 97a81bfb9bb37ece0779aee6f42220dc6554762a
Author: Arnd Bergmann <arnd@arndb.de>

iommu: sva: allow SVA without PASID

This commit adds iommu_sva_bind_device_no_iommu() so drivers for devices
without an IOMMU can allocate and attach an iommu_mm_data object to an mm,
and updates iommu_alloc_mm_data() and iommu_alloc_global_pasid() to handle
a NULL dev->iommu.

> diff --git a/drivers/iommu/iommu-sva.c b/drivers/iommu/iommu-sva.c
> index 9a825fac61a5f..aa9aa96c18288 100644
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
Can this unlocked read of dev->iommu race with iommu_init_device() and
cause a use-after-free or NULL pointer dereference?

Previously iommu_alloc_mm_data() and iommu_alloc_global_pasid() only ran
for devices with dev->iommu_group set, where __iommu_probe_device()
returns early.  When dev->iommu_group is NULL, a concurrent
iommu_device_register() -> bus_iommu_probe() scan calls
iommu_init_device() under iommu_probe_device_lock, transiently allocating
dev->iommu and freeing it immediately via dev_iommu_free() without RCU
when no IOMMU matches:

CPU0                            CPU1
iommu_sva_bind_device_no_iommu()
                                iommu_device_register()
                                  bus_iommu_probe() -> iommu_init_device()
                                    dev_iommu_get()  /* sets dev->iommu */
  iommu_alloc_mm_data()
    if (dev->iommu &&
                                    dev_iommu_free()
                                      dev->iommu =3D NULL;
                                      kfree(param);
        ...->max_pasids)  <-- use-after-free / NULL deref

The same unlocked dev->iommu reads happen in iommu_alloc_global_pasid().
Even if CPU0 finishes the read before kfree(), it sees max_pasids =3D=3D 0 =
and
spuriously fails with -EOVERFLOW or -ENOSPC.  Since
iommu_sva_bind_device_no_iommu() already knows the device has no IOMMU,
the no-IOMMU path could avoid inspecting dev->iommu altogether.

[ ... ]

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
> + * Must be called in from a driver that owns the device, typically from
> + * ->mmap_prepare() or ->ioctl(). The iommu_mm permanently bound to the =
mm
> + * and does not need to be freed separately.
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
Should this guard also reject a non-NULL dev->iommu?

A bound device can still have dev->iommu set while dev->iommu_group is
NULL, for example after acpi_iommu_configure_id() allocates dev->iommu via
iommu_fwspec_init() without attaching a group.  Because
iommu_alloc_mm_data() and iommu_alloc_global_pasid() branch on dev->iommu
and see max_pasids =3D=3D 0, such a device bypasses this check and fails wi=
th
a misleading -ENOSPC or -EOVERFLOW instead of -EINVAL.

> +
> +	mutex_lock(&iommu_sva_lock);
> +	/* Allocate mm->iommu_mm->pasid if necessary. */
> +	iommu_mm =3D iommu_alloc_mm_data(mm, dev);
> +	mutex_unlock(&iommu_sva_lock);

[Severity: High]
Can calling iommu_sva_bind_device_no_iommu() from ->mmap_prepare() cause
an ABBA deadlock between mm->mmap_lock and iommu_sva_lock?

The kernel-doc recommends calling this from ->mmap_prepare(), which runs
with mm->mmap_lock write-locked.  Meanwhile, iommu_sva_bind_device() holds
iommu_sva_lock across iommu_sva_domain_alloc() -> ops->domain_alloc_sva(),
and all three in-tree implementations call mmu_notifier_register(), which
takes mmap_write_lock(mm):

CPU0                              CPU1
----                              ----
lock(&mm->mmap_lock)
                                  lock(&iommu_sva_lock)
lock(&iommu_sva_lock)
                                  lock(&mm->mmap_lock)

 *** DEADLOCK ***

CPU0: mmap_region() -> call_mmap_prepare() -> ...
        -> iommu_sva_bind_device_no_iommu()
CPU1: iommu_sva_bind_device() -> iommu_sva_domain_alloc()
        -> ops->domain_alloc_sva() -> mmu_notifier_register()

A driver that holds a lock shared with ->mmap_prepare() across
iommu_sva_bind_device_no_iommu() forms the same cycle.  Once deadlocked,
the global iommu_sva_lock remains held and stalls all SVA bind/unbind
operations system-wide.

Either allocating mm->iommu_mm needs a dedicated inner lock that never
nests outside mmap_lock, or callers must be forbidden from invoking this
under mmap_lock (or any lock taken in ->mmap_prepare()) and
->mmap_prepare() removed from the documentation.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 2dbf691dfb581..9a30b9893066c 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3843,17 +3843,24 @@ EXPORT_SYMBOL_GPL(iommu_detach_device_pasid);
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

[Severity: Low]
Does setting max_pasid to IOMMU_PASID_INVALID - 1 allow allocating PASIDs
above the 20-bit architectural limit?

IOMMU_PASID_INVALID - 1 is 0xfffffffeU, which ida_alloc_range() sees as
negative and clamps to INT_MAX (0x7fffffff), allowing PASIDs >=3D 0x100000.

On x86 CPUs with X86_FEATURE_ENQCMD, try_fixup_enqcmd_gp() writes that
value directly to MSR_IA32_PASID, where setting reserved bits [30:20]
triggers an unchecked MSR access error on wrmsrq() and leaves the MSR
unprogrammed.  Later iommu_sva_bind_device() calls on a 20-bit IOMMU for
the same mm also fail with -EOVERFLOW.

Capping max_pasid to (1U << 20) - 1 avoids both the signed clamping in
ida_alloc_range() and out-of-range PASIDs.

> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a365..131595da295f7 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1663,6 +1663,8 @@ static inline u32 mm_get_enqcmd_pasid(struct mm_str=
uct *mm)
>  void mm_pasid_drop(struct mm_struct *mm);
>  struct iommu_sva *iommu_sva_bind_device(struct device *dev,
>  					struct mm_struct *mm);
> +int iommu_sva_bind_device_no_iommu(struct device *dev,
> +				   struct mm_struct *mm);

[Severity: Medium]
Can selecting IOMMU_SVA from a non-IOMMU driver break the build when
CONFIG_IOMMU_API is disabled?

In drivers/iommu/Kconfig, config IOMMU_SVA sits inside if IOMMU_SUPPORT
and selects IOMMU_MM_DATA without selecting IOMMU_API.  If a non-IOMMU
driver selects IOMMU_SVA on a config without IOMMU_DMA, Kconfig allows
CONFIG_IOMMU_SVA=3Dy with CONFIG_IOMMU_API=3Dn.

In that configuration, drivers/iommu/Makefile compiles iommu-sva.o without
iommu.o, failing to build because struct iommu_mm_data, struct dev_iommu,
and iommu_alloc_global_pasid() are gated on CONFIG_IOMMU_API.  Systems
with CONFIG_IOMMU_SUPPORT=3Dn also cannot enable IOMMU_SVA at all, leaving
iommu_sva_bind_device_no_iommu() as the -ENODEV stub.

Moving config IOMMU_SVA outside if IOMMU_SUPPORT and selecting IOMMU_API
(or decoupling iommu_mm_data and global PASID allocation from
CONFIG_IOMMU_API) would fix both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210144240.3512=
72-1-svens@linux.ibm.com?part=3D1
