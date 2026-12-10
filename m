Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915322;
	b=luqnpbWrR5C3jgcyXsrq0qEYEt4wbSfHxQyF8b2jhj5hz6AJzBNyBmw4HsU/v04+g7Vq
	 yGabgJlO66BjTA+wILvnrFLFbC2EltweRcSLC6a+PEhAbT5chSO4CppKbqYsi0OmhMqZo
	 ZMMnqxAbx/sNag+vg5hIrseufDEbi148oE6EUj0QR3qHi/n51DuBxPJOfBK4Lbz3EHpaz
	 2LnTi5h4zVzEnKbGmX1nWk+3G2dsjk+kCgg8uZPHXnhf0X14e8MTwqeIJMeS0qoeoBUep
	 AW1OZ8nO8gVS4m2GoE3uuVTMu+mJmzH8akEpCAxUSUwV8I786L0oEbcYbTrgqWVcESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eEc8M1mk3q3Z7lXnKt/Hq1DnUczEJ8nYdCY4ZQOrXy0=;
	b=sqwe8MhL/bHethUCsaCR6XBG1vZTjfyRQr+YtsML4Xk3JxIRhEimcjGAgJU83bP7PspY
	 c8xIMwUMgB8SCe6DkKe7NHRnRZiiET7q+iHAoCXV75ojNCzrZb/C2siu5dR15L/k7n2oT
	 z7lkQ6zTGpOb+UCmv2fUkPGKnkpb8hzn6SadMsUSZ4mKZk/xKgzP8LUpyNfNZTNEuIW/K
	 QNSXUIcyb0Zp/Rl2C5kBzF1qXEChZLlhSUJze30lc/dojIfcQXsNNtNVGsNGJK0BgX7P1
	 66ova4VdEjN9XLOK8y+oO0ZvkAhogQv7G8gBZS2tihm4H+yKqTKdjN2mjeCzfNUCEEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgfXolHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712DB606A32E
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 15:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgfXolHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BC11F0092B;
	Thu, 10 Dec 2026 15:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915322;
	bh=eEc8M1mk3q3Z7lXnKt/Hq1DnUczEJ8nYdCY4ZQOrXy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PgfXolHnRQGpqx5j6fpRqcLsEsUeIjF/zRCmKI6Q3fKIXxNa5mazOOHGJCw69VYJG
	 +tSXgHqgfNu92l6i0S3QAAYgwvBYUxPBhQ/SvY+HCs+MBCpYtlbLOIBDyEolwY986j
	 IBtmVSFGLd3gtFCPKl9JVdyl/zhls99e3VD6Kv/6W96CaN03qWVQE6OBY2oV3/hSHz
	 GRAFGL7dNVlhiG9SUgxEczPQpLOUvZ/UCIbhUKIVapNgk5dZED9ZnXjqpShiE87K/c
	 FsTVI9HPgTjhxmx9FwYHR4+fqKfHBVEa95eYyb48nnP33zg/fVZwvOJw95m5WLLF+V
	 IcSDuVIeDylyQ==
Message-ID: <sashiko-outbox-261397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210144240.351272-4-svens@linux.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 15:08:41 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] firmware: platform-accel: 3-lock deadlock between open() and
  mmap_prepare()
- [High] firmware: platform-accel: missing arm64 EL0 st64bv0 enablement
  and cap check
- [Medium] firmware: platform-accel: Kconfig selects IOMMU_SVA without
  IOMMU_API
- [Medium] firmware: platform-accel: missing mm check in
  platform_accel_mmap_prepare()
- [Medium] firmware: platform-accel: mmap_prepare() races with
  platform_accel_remove()
- [Medium] firmware: platform-accel: probe() exposes dev->present before
  misc_register()
- [Medium] firmware: platform-accel: remove() gap races with probe() on
  static singleton
- [Medium] firmware: quadratic unmap_mapping_range() loop in
  platform_accel_remove()
- [Low] MAINTAINERS: platform-accel entry references nonexistent
  ibm,arm64-accel.yaml
- [Low] firmware: platform_accel_open() mixes guard(mutex) with goto
  error handling
--

commit 389be9c5bd486355d6e7a60cfbb0b55cd454dea7
Author: Sven Schnelle <svens@linux.ibm.com>

drivers: firmware: add ARM on s390 accelerator driver

This commit adds a platform driver that exposes misc devices for s390
ARM guest hardware acceleration, allowing userspace to mmap the
accelerator memory region and issue st64bv0 instructions on it.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6aff15c96b08d..b9d68271debc6 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24915,6 +24915,7 @@ M:	Sven Schnelle <svens@linux.ibm.com>
>  L:	linux-s390@vger.kernel.org
>  S:	Supported
>  F:	Documentation/devicetree/bindings/firmware/ibm,arm64-accel.yaml
> +F:	drivers/firmware/platform-accel.c

[Severity: Low]
Should the existing binding entry right above this line be updated to
Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml?

The earlier commit "dt-bindings: firmware: ibm,arm64-accel: add yaml
documentation" created ibm,platform-accel.yaml rather than
ibm,arm64-accel.yaml, so scripts/get_maintainer.pl will not match the
binding file.

> diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
> index 43e2e2a645945..e5cfa4325720e 100644
> --- a/drivers/firmware/Kconfig
> +++ b/drivers/firmware/Kconfig
> @@ -299,6 +299,17 @@ config TURRIS_MOX_RWTM_KEYCTL
> =20
>  endif # TURRIS_MOX_RWTM
> =20
> +config PLATFORM_ACCEL
> +	tristate "Acceleration driver for arm64"
> +	depends on ARM64 || COMPILE_TEST
> +	depends on IOMMU_SUPPORT
> +	select IOMMU_SVA

[Severity: Medium]
Can selecting IOMMU_SVA without IOMMU_API break COMPILE_TEST builds?

IOMMU_SVA only selects IOMMU_MM_DATA, and IOMMU_DMA auto-selects
IOMMU_API only on ARM64, X86, and S390.  On other architectures with
COMPILE_TEST=3Dy and IOMMU_SUPPORT=3Dy, enabling PLATFORM_ACCEL builds
drivers/iommu/iommu-sva.c without CONFIG_IOMMU_API, which fails to
compile on missing struct dev_iommu fields and fails to link on
iommu_attach_handle_get().

Should PLATFORM_ACCEL (or IOMMU_SVA itself) select or depend on
IOMMU_API?

> diff --git a/drivers/firmware/platform-accel.c b/drivers/firmware/platfor=
m-accel.c
> new file mode 100644
> index 0000000000000..a7a8983cd4d34
> --- /dev/null
> +++ b/drivers/firmware/platform-accel.c
> @@ -0,0 +1,204 @@

[ ... ]

> +static int platform_accel_open(struct inode *inode, struct file *filep)
> +{
> +	struct miscdevice *misc =3D filep->private_data;
> +	struct platform_accel *dev =3D container_of(misc, struct platform_accel=
, misc);
> +	struct platform_accel_file *priv;
> +	int ret;
> +
> +	priv =3D kzalloc_obj(struct platform_accel_file);
> +	if (!priv)
> +		return -ENOMEM;
> +	guard(mutex)(&dev->lock);
> +	if (!dev->present) {
> +		ret =3D -ENODEV;
> +		goto err_free;
> +	}
> +	ret =3D iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
> +	if (ret)
> +		goto err_free;

[Severity: High]
Does calling iommu_sva_bind_device_no_iommu() under dev->lock create a
three-lock deadlock with platform_accel_mmap_prepare() and
iommu_sva_bind_device()?

CPU0                      CPU1                      CPU2
----                      ----                      ----
lock(&mm->mmap_lock)
                          lock(&dev->lock)
                                                    lock(&iommu_sva_lock)
lock(&dev->lock)
                          lock(&iommu_sva_lock)
                                                    lock(&mm->mmap_lock)

 *** DEADLOCK ***

CPU0: __mmap_region() -> platform_accel_mmap_prepare()
CPU1: misc_open() -> platform_accel_open() ->
      iommu_sva_bind_device_no_iommu()
CPU2: iommu_sva_bind_device() -> arm_smmu_sva_domain_alloc() ->
      mmu_notifier_register()

Because misc_open() holds misc_mtx across platform_accel_open(), wedging
on this cycle also stalls all misc device opens and registrations
system-wide.  Calling iommu_sva_bind_device_no_iommu() outside dev->lock
would break the cycle.

> +	priv->dev =3D dev;
> +	priv->mapping =3D filep->f_mapping;
> +	list_add(&priv->list, &dev->files);
> +	filep->private_data =3D priv;
> +	return nonseekable_open(inode, filep);
> +err_free:
> +	kfree(priv);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but platform_accel_open() mixes scope-based
guard(mutex) with goto err_free cleanup.  Using __free(kfree) with
no_free_ptr(priv) on success (or plain mutex_lock()/mutex_unlock() with
goto) would keep the error handling style consistent.

[ ... ]

> +static int platform_accel_mmap_prepare(struct vm_area_desc *desc)
> +{
> +	struct platform_accel_file *priv =3D desc->file->private_data;
> +	struct platform_accel *dev =3D priv->dev;
> +
> +	guard(mutex)(&dev->lock);
> +	if (!dev->present)
> +		return -ENODEV;

[Severity: Medium]
Can a process map the accelerator region into an mm that was never bound
by iommu_sva_bind_device_no_iommu()?

platform_accel_open() binds only the opening task's current->mm and does
not record it in priv.  If the task then forks (where dup_mm() clears
mm->iommu_mm via mm_pasid_init()), the child inherits the open fd and
can mmap() the device MMIO region into its unbound desc->mm.

Also, platform_accel_open() does not check current->mm for NULL before
passing it to iommu_sva_bind_device_no_iommu(), which dereferences
mm->iommu_mm unconditionally in iommu_alloc_mm_data().

Recording the bound mm in priv during open() and verifying desc->mm =3D=3D
priv->mm (or mm_valid_pasid(desc->mm)) here would enforce the binding.

> +	if (!vma_desc_test(desc, VMA_SHARED_BIT))
> +		return -EINVAL;
> +	desc->page_prot =3D pgprot_device(desc->page_prot);
> +	vma_desc_set_flags(desc, VMA_DONTCOPY_BIT, VMA_DONTDUMP_BIT);
> +	mmap_action_simple_ioremap(desc, dev->phys_base, dev->phys_size);
> +	return 0;
> +}

[Severity: Medium]
Can an in-flight mmap() install live MMIO PTEs after
platform_accel_remove() has already run unmap_mapping_range()?

platform_accel_mmap_prepare() drops dev->lock as soon as it queues the
deferred ioremap action, before __mmap_region() links the VMA into
f_mapping and calls mmap_action_complete() to populate the PTEs:

CPU0                              CPU1
__mmap_region()
  platform_accel_mmap_prepare()
    mutex_lock(&dev->lock)
    check dev->present (true)
    mmap_action_simple_ioremap()
    mutex_unlock(&dev->lock)
                                  platform_accel_remove()
                                    dev->present =3D false
                                    misc_deregister(&dev->misc)
                                    unmap_mapping_range(...)
                                    devres releases mem region
  __mmap_new_vma()
  mmap_action_complete()
    do_remap_pfn_range()          <-- maps released MMIO range

Userspace is then left with writable MMIO mappings to a released physical
region.  Re-checking dev->present under dev->lock in a vm_ops->mapped
callback would let mmap_action_finish() unmap the VMA if the device was
removed in the meantime.

[ ... ]

> +static int platform_accel_probe(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev;
> +	int err;
> +
> +	dev =3D (struct platform_accel *)device_get_match_data(&pdev->dev);
> +	if (!dev)
> +		return -EINVAL;

[Severity: High]
Will userspace st64bv0 instructions trap with SIGILL on arm64 because
EL0 execution of st64bv0 is never enabled?

EL0 st64bv0 traps to EL1 with ESR_ELx_EC_OTHER unless SCTLR_EL1.EnAS0 is
set (and to EL2 unless HCRX_EL2.EnAS0 is set when Linux initializes
EL2).  Neither INIT_SCTLR_EL1_MMU_ON nor the ARM64_HAS_LS64_ACCDATA
entry in arch/arm64/kernel/cpufeature.c sets SCTLR_EL1_EnAS0,
__init_el2_hcrx leaves HCRX_EL2_EnAS0 clear, and el0t_64_sync_handler()
has no handler for ESR_ELx_EC_OTHER so it falls through to bad_el0_sync()
and sends SIGILL.

In addition, platform_accel_probe() does not check for
ARM64_HAS_LS64_ACCDATA (despite including linux/cpufeature.h), so it
registers the misc device even when the CPU lacks FEAT_LS64_ACCDATA.

> +	scoped_guard(mutex, &dev->lock) {
> +		if (dev->present)
> +			return -EBUSY;
> +		platform_set_drvdata(pdev, dev);
> +		err =3D platform_accel_do_platform_probe(pdev);
> +		if (err) {
> +			platform_set_drvdata(pdev, NULL);
> +			return err;
> +		}
> +		dev->present =3D true;
> +	}
> +	err =3D misc_register(&dev->misc);
> +	if (!err)
> +		return 0;
> +	scoped_guard(mutex, &dev->lock) {
> +		dev->present =3D false;
> +		dev->pdev =3D NULL;
> +	}
> +	platform_set_drvdata(pdev, NULL);
> +	return err;
> +}

[Severity: Medium]
Can a stale fd from a previous probe map the new MMIO region before
misc_register() completes, and retain that mapping if misc_register()
fails?

Because platform_accel_dev_cpacf and platform_accel_dev_dfltcc are
static singletons and platform_accel_remove() leaves open entries on
dev->files, setting dev->present =3D true before misc_register() lets a
lingering fd call mmap() on the newly probed region.  If misc_register()
then fails, the error path clears dev->present without calling
unmap_mapping_range(), leaving active MMIO PTEs pointing at the released
region.

Even when misc_register() succeeds, lingering fds from a removed device
are silently resurrected against the new instance.  Permanently revoking
open handles on remove (or allocating per-probe refcounted device state)
and only publishing dev->present after misc_register() would avoid both.

> +static void platform_accel_remove(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev =3D platform_get_drvdata(pdev);
> +	struct platform_accel_file *priv, *tmp;
> +
> +	scoped_guard(mutex, &dev->lock)
> +		dev->present =3D false;
> +	misc_deregister(&dev->misc);

[Severity: Medium]
Can a concurrent platform_accel_probe() claim the static singleton
between clearing dev->present and finishing platform_accel_remove()?

If two matching platform devices exist, device_lock() does not serialize
remove() on one against probe() on the other:

CPU0                              CPU1
platform_accel_remove(pdev1)
  lock(&dev->lock)
  dev->present =3D false
  unlock(&dev->lock)
                                  platform_accel_probe(pdev2)
                                    lock(&dev->lock)
                                    dev->pdev =3D pdev2
                                    dev->present =3D true
                                    unlock(&dev->lock)
  misc_deregister(&dev->misc)
                                    misc_register(&dev->misc)
  lock(&dev->lock)
  dev->pdev =3D NULL
  unlock(&dev->lock)
                                  platform_accel_open()
                                    &dev->pdev->dev  <-- NULL deref

If misc_register() instead runs before misc_deregister() completes, its
INIT_LIST_HEAD(&misc->list) outside misc_mtx can corrupt the global
misc_list while dev->misc is still linked.

> +	scoped_guard(mutex, &dev->lock) {
> +		list_for_each_entry_safe(priv, tmp, &dev->files, list)
> +			unmap_mapping_range(priv->mapping, 0, 0, 1);
> +		platform_set_drvdata(pdev, NULL);
> +		dev->pdev =3D NULL;
> +	}
> +}

[Severity: Medium]
Does calling unmap_mapping_range() for every entry in dev->files repeat
the same VMA walk N times?

All open descriptors on the misc device node share the same
inode->i_mapping, and zapping PTEs leaves the VMAs linked in
mapping->i_mmap.  With N open descriptors and M mappings, this loop runs
O(N * M) zap passes while holding dev->lock instead of unmapping each
distinct address_space once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210144240.3512=
72-1-svens@linux.ibm.com?part=3D3
