Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281889;
	b=nunPlaTkJSqKgZDi0v5XKRCdsF22Yq7tLSbxd2aQArPpiZ+flJPrt7aJ8zzIsV+dmbLp
	 ISt3t+g0PLuCaHa6KSERFHSsfgsj+7xZzyLbvxKnJ5dPizWF9TPDCEO+cOiMSf3NJZFHy
	 6YMejc4EGCExJmae6tG2Q8UUMi8IFFTSHgEYpUJh5F+JEtVQ2I7FBJCA6FSO2ylfZw6B5
	 TeQOuvu8Cr+1kli0bRtoXiWicTKD96U53VB60rGfU22TP6POik6tFohWAr5HJJ6igyuEK
	 jzdd0TN7W76aElaQOljVAd/M3LgQ4N9j30kkq+sUYpAggSyv6/nox495aL4utwBZyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7yb51kXrPPcPjGBOCIAIqkRlUFZxmO3ZwwPcE5q0XNY=;
	b=FcdI6ZFGP+nGNm/1Ixp6H5MFHnAzKBQBlk8sdWJfKQxGUZIDRFNuC9SVlM6sFZGG+TTg
	 W4X2NrPws1V2zRq8J7SIG4Cw1KP18O8uUUCt+FqKn1ORuFZaX/UBtogIYlAm98sEO8DWG
	 4InucHfYk5GhcjWZL9+FGbvatnyM01jYWTjpnDwaw/Dfak6xi2VyiCE4vSqW80U7L3nfT
	 aTcDZbU9We6THQsjGuI3IBFdmt+Usg/wSyWuPOy55f31LFQHKT5nyz47fGDOJ8pksF8jw
	 Is/OrwVQ0vcQmO870Rog6lLfMX2T6RDg59KWTT6TUds5kMkXjiLL/b2uePdNvUd/bSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtCPb9tg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244FD606A32F
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 20:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtCPb9tg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639441F00936;
	Mon, 14 Dec 2026 20:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281888;
	bh=7yb51kXrPPcPjGBOCIAIqkRlUFZxmO3ZwwPcE5q0XNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtCPb9tg++NQD+VOyQAyXjcQ2x8fwswPKuyadCJsjaX7+Y9skauN8UwUkIzVQhbYz
	 cHmfPoHNs8DP4PMnH5QPoraIbdgcKezXTdW7ud0TDh7td1m9UHekMjo+lBXMgIb6la
	 FiC2Jb68sIr1Z+5Ot00v2hNG9gkR4qcU5tCUu8gvopiyTMPpEdKG/iTw5zjRKY7gBa
	 U1BKDrX5jX5noL32p5GV1wNrTnfM1dIl+327BEsOnwz1sjlrE78L/Ky7CaHE/aD78t
	 nINX8vDyDNKUXiG0eogIZymDOOXGmwCA3zphOeYuoaRhZ+dW7vawJL3vrVnzdW5TAb
	 FONoJ9/TjJBNw==
Message-ID: <sashiko-outbox-269463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] firmware: ibm-sfa: add ARM on s390 accelerator
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214204250.1165227-4-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
 <20261214204250.1165227-4-svens@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 20:58:08 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] firmware: ibm-sfa: mmap_lock/iommu_sva_lock inversion in
  sfa_mapped()
- [Medium] firmware: ibm-sfa: mmap() can map MMIO PFNs after
  sfa_remove() returns
- [Medium] firmware: ibm-sfa: unprivileged global PASID exhaustion via
  sfa_mapped()
- [Medium] firmware: ibm-sfa: O(N*M) redundant unmap_mapping_range() in
  sfa_remove()
- [Low] firmware: ibm-sfa: dev->lock held across SVA bind and alloc in
  sfa_mapped()
- [Low] firmware: ibm-sfa: split __free(kfree) init of priv in
  sfa_open()
--

commit decce0dd4845f1fc67dfbe3a25f9cce4c2871b6f
Author: Sven Schnelle <svens@linux.ibm.com>

firmware: ibm-sfa: add ARM on s390 accelerator driver

This commit adds the ibm-sfa platform driver to expose s390 ARM guest
acceleration memory regions to userspace via mode-0666 misc devices that
support mmap().

> diff --git a/drivers/firmware/ibm-sfa.c b/drivers/firmware/ibm-sfa.c
> new file mode 100644
> index 0000000000000..cdbc0980dd8df
> --- /dev/null
> +++ b/drivers/firmware/ibm-sfa.c

[ ... ]

> +static int sfa_open(struct inode *inode, struct file *filep)
> +{
> +	struct miscdevice *misc =3D filep->private_data;
> +	struct sfa *dev =3D container_of(misc, struct sfa, misc);
> +	struct sfa_file *priv __free(kfree) =3D NULL;
> +
> +	priv =3D kzalloc_obj(struct sfa_file);
> +	if (!priv)
> +		return -ENOMEM;

[Severity: Low]
This isn't a bug, but kernel cleanup.h conventions prefer defining and
initializing __free(kfree) variables in a single statement rather than
initializing to NULL and assigning immediately afterward.  Initializing
priv directly with kzalloc_obj(struct sfa_file) keeps the same scope and
cleanup order.

[ ... ]

> +static int sfa_mapped(unsigned long start, unsigned long end, pgoff_t pg=
off,
> +		      const struct file *filep, void **vm_private_data)
> +{
> +	struct sfa_file *priv =3D filep->private_data;
> +	struct sfa *dev =3D priv->dev;
> +
> +	guard(mutex)(&dev->lock);
> +
> +	if (!dev->present || priv->devid !=3D dev->devid)
> +		return -ENODEV;
> +
> +	return iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
> +}

[Severity: High]
Can calling iommu_sva_bind_device_no_iommu() from sfa_mapped() cause an
ABBA deadlock between mm->mmap_lock and the global iommu_sva_lock?

vm_mmap_pgoff() holds mm->mmap_lock for write across do_mmap() and the
vm_ops->mapped callback, while iommu_sva_bind_device() takes
iommu_sva_lock before calling into the IOMMU driver's domain_alloc_sva(),
which registers an mmu_notifier under mm->mmap_lock:

CPU0                              CPU1
----                              ----
lock(&mm->mmap_lock)
                                  lock(&iommu_sva_lock)
lock(&dev->lock)
lock(&iommu_sva_lock)
                                  lock(&mm->mmap_lock)

 *** DEADLOCK ***

CPU0: vm_mmap_pgoff() -> ... -> sfa_mapped()
        -> iommu_sva_bind_device_no_iommu()
CPU1: iommu_sva_bind_device() -> iommu_sva_domain_alloc()
        -> arm_smmu_sva_domain_alloc() -> mmu_notifier_register()

Concurrent threads sharing an mm that map an ibm-sfa device and bind an
IOMMU-backed SVA device can deadlock permanently, leaving the global
iommu_sva_lock held and blocking all SVA operations system-wide.

[Severity: Low]
Is it necessary to hold dev->lock across iommu_sva_bind_device_no_iommu()?

iommu_sva_bind_device_no_iommu() acquires the global iommu_sva_lock and
performs GFP_KERNEL slab and IDA allocations in iommu_alloc_mm_data().
Nesting those inside dev->lock stalls concurrent open(), mmap(),
release(), and remove() calls on the device under contention or memory
pressure, and can transitively delay unrelated misc device opens while
misc_open() holds misc_mtx across sfa_open().

[ ... ]

> +static int sfa_mmap_prepare(struct vm_area_desc *desc)
> +{
> +	struct sfa_file *priv =3D desc->file->private_data;
> +	struct sfa *dev =3D priv->dev;
> +
> +	guard(mutex)(&dev->lock);
> +
> +	if (!dev->present || priv->devid !=3D dev->devid)
> +		return -ENODEV;

[ ... ]

> +	desc->page_prot =3D pgprot_device(desc->page_prot);
> +	vma_desc_set_flags(desc, VMA_DONTCOPY_BIT);
> +	desc->vm_ops =3D &sfa_vm_ops;
> +	mmap_action_simple_ioremap(desc, dev->phys_base, dev->phys_size);
> +	return 0;
> +}

[Severity: Medium]
Can an in-flight mmap() install MMIO PTEs after sfa_remove() has already
returned and released the memory region?

sfa_mmap_prepare() snapshots dev->phys_base and drops dev->lock without
blocking sfa_remove().  In __mmap_region(), mmap_action_complete() runs
remap_pfn_range_complete() to populate hardware PTEs before
mmap_action_finish() invokes sfa_mapped() and rolls back with
do_munmap():

CPU0 (mmap)                       CPU1 (unbind)
sfa_mmap_prepare()
  snapshots phys_base
  unlock(&dev->lock)
                                  sfa_remove()
                                    dev->present =3D false
                                    unmap_mapping_range(...)
                                    returns; devm releases mem region
remap_pfn_range_complete()        <-- maps removed MMIO PFNs
sfa_mapped() -> -ENODEV
do_munmap()

Between remap_pfn_range_complete() and do_munmap(), sibling threads in
the same process can access the released physical address range because
hardware translation does not take mmap_lock.  The same transient window
occurs if iommu_sva_bind_device_no_iommu() fails in sfa_mapped().

[ ... ]

> +static struct sfa sfa_dev_cpacf =3D {
> +	.misc =3D {
> +		.name =3D "ibm-sfa-cpacf",
> +		.minor =3D MISC_DYNAMIC_MINOR,
> +		.fops =3D &sfa_fops,
> +		.mode =3D 0666,
> +	},

[Severity: Medium]
Can an unprivileged user exhaust low global PASIDs through the mode-0666
devices?

Each process that mmaps /dev/ibm-sfa-cpacf or /dev/ibm-sfa-dfltcc calls
iommu_sva_bind_device_no_iommu() -> iommu_alloc_global_pasid(), which
allocates the lowest free ID from iommu_global_pasid_ida and keeps it
bound to current->mm until process exit, even after munmap() and close().
By spawning sleeping processes up to RLIMIT_NPROC that each open, mmap,
and close the device, an unprivileged user can pin low PASIDs and deny
SVA bindings (-ENOSPC or -EOVERFLOW) to other users on any IOMMU-backed
SVA device with a smaller dev->iommu->max_pasids.

[ ... ]

> +	while (true) {
> +		scoped_guard(mutex, &dev->lock) {
> +			if (list_empty(&dev->files)) {
> +				dev->allocated =3D false;
> +				return;
> +			}
> +			priv =3D list_first_entry(&dev->files, struct sfa_file, list);
> +			list_del_init(&priv->list);
> +			refcount_inc(&priv->ref);
> +		}
> +		unmap_mapping_range(priv->mapping, 0, 0, 1);
> +		sfa_file_put(priv);
> +	}

[Severity: Medium]
Does this loop perform O(N*M) redundant unmap_mapping_range() walks when
multiple file descriptors are open?

Every sfa_open() adds a struct sfa_file entry to dev->files, even though
opens of the same misc device share a single struct address_space.
Because unmap_mapping_range() zaps PTEs without unlinking VMAs from
mapping->i_mmap, each iteration re-acquires i_mmap_lock_read() and
re-walks all M mapped VMAs.  An unprivileged user can open many
descriptors and mappings on the mode-0666 device to amplify teardown
cost quadratically; deduplicating by unique mapping would avoid the
repeated scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214204250.1165=
227-1-svens@linux.ibm.com?part=3D3
