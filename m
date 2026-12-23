Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012922;
	b=MUMpGpHFJjGuJzg/hRzjO5s1df2SWAwIVsacROVyF5Tq36k1nZTdWG5KpQPElLvbenpB
	 ECYsG2vg/nkNlRE03T4za63avkxzm7v9qJ09bUCEgLXEqphBdM1KbISa86WP8/SFW2WEP
	 8HT64Flajv1nOeAw8PuNdPmbabPkMob//bG93wySeBO48apwt92YBpB4DDSwvfdpO/6m2
	 yTDkbfayNwETfJHxUjywXxx8dhWKbSw7GYcfiCliVaUZ07MAnoYEbTFWhkJiDx7axcLKa
	 Rm8gRfpUK/pxBOpiExQSPgE/IoFpsl/vmALG2bzoAsRYrikGNmTNEQlGnZK8dGyysxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3SdmB3ioD8Xy/nWTKsn3YjlGh4cFsfgaKMOyLU9nWbc=;
	b=Ci0cz+s5bq4Ajo4qjTWcfQ7NCaWKz+4GF5xYtbKOspk+tm3Wz6YoB+YUJQ4X3dt9Ua+j
	 6F5qFz69FEYI/ZaP2fJFBD/HwEKu5pVYUqIdlJcuroQs52qhdpHdjOj5GzhpLWLB/p9me
	 1Boo2frWPCrLThcWLW6rssHfGfNDLM6e5l1qAKc/mk5QEwPLFFJD0YjyPTKt8+o0Z+T5j
	 WUAu09u+ykTHoHR2dwRQAymvxSlvCQMIYi6cKp73Ywdhwn3tq5Hww0FnA9AJ1hbI0Z8OQ
	 z/ccpJFQ0gnr35/ee1WPiH7EK4mwfq9qTtZJZsgRujGrlyi0TFQwt1d6beqyGhsX7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h405kAMM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E610606A31A;
	Wed, 23 Dec 2026 08:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h405kAMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00ECD1F000D9;
	Wed, 23 Dec 2026 08:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012922;
	bh=3SdmB3ioD8Xy/nWTKsn3YjlGh4cFsfgaKMOyLU9nWbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h405kAMMgDEwx4GxwFgOJ3YV6rbVwe4HMVYVRhMFJOETY4D8ECy/yRjFHtyVveouE
	 iK+AstYdfiEKMT2rsqw3nSVFwPYXQcGbeIWHPkZ8FkW3n8B2tJ57jevTbAO/51QJi0
	 48/crGKis4U8jRBVkZhVkBw2cDdy+pe2WUkF0ftT7gW3QV3i7mfBLrpYpjWsID5l9s
	 bYRvaCcG77Cvy7IsQZaX8w4pjxXT07CVnB5AWkXRjN5EN+bkcofd0krAdIcy1WnAUN
	 XMToSFu9oqMnFuPsXlQ5FN+Uj5NZU3shqPqlWZJrhLEORwgnbOeJ+k2te2Mzv/Z7CJ
	 qks15X4ZPS3ow==
Message-ID: <sashiko-outbox-285757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] IOMMU: Add safe group handling for PCI resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-2-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-2-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:02:01 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] iommu: mid-reset removal in __iommu_group_remove_device()
  leaks recovery_cnt
- [Medium] iommu: mid-reset removal passes wrong old_domain to
  iommu_deinit_device()
- [Medium] iommu: __iommu_group_remove_device() reads dev->iommu_group
  before lock
- [Medium] iommu: unlocked dev_iommu_free() races with
  pci_reset_group_lock()
- [Medium] iommu: pci_dev_reset_iommu_alias_unsupported() skips non-ATS
  aliased siblings
- [Medium] iommu: global iommu_probe_device_lock held across slow reset
  and teardown
- [Low] iommu: undocumented lock-dropping reset predicates and redundant
  relocking
- [Low] iommu: inaccurate commit message, stale doc, and duplicated
  unlock blocks
- [Low] iommu: duplicated lock and refcount unwind in PCI reset helpers
- [Low] iommu: missing kernel-doc on reset predicates and stale
  prepare() doc
- [Low] iommu: redundant global lock acquisition in PCI reset
  prepare/done
--

commit d82a287033526bfbc66cd4b1a14c12b8993359ea
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

IOMMU: Add safe group handling for PCI resets

This patch serializes PCI reset group lookup and __iommu_group_remove_devic=
e()
with iommu_probe_device_lock, holds a group reference and group->mutex acro=
ss
reset preparation and completion, and exports predicates for reset handling
and DMA-alias topologies.

> PCI reset preparation and restoration can race with group removal and
> handle replacement.

[Severity: Low]
Is the commit message accurate about racing with handle replacement?
iommu_replace_group_handle() and iommu_replace_device_pasid() synchronize
exclusively on group->mutex, which pci_dev_reset_iommu_prepare() and
pci_dev_reset_iommu_done() already held before this patch.

The kernel-doc comment on pci_dev_reset_iommu_prepare() also still states
that callers must prevent racy iommu_release_device() calls, contradicting
the commit message.  Replacing guard(mutex)(&group->mutex) without a paired
unlock helper also introduces duplicated unlock blocks and keeps
iommu_probe_device_lock held across the full reset operations.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index ad84d450eb926..1c3cb3691864e 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -757,6 +757,7 @@ static void __iommu_group_remove_device(struct device=
 *dev)
>  	struct iommu_group *group =3D dev->iommu_group;
>  	struct group_device *device;
> =20
> +	guard(mutex)(&iommu_probe_device_lock);
>  	mutex_lock(&group->mutex);
>  	for_each_group_device(group, device) {
>  		if (device->dev !=3D dev)

[Severity: Medium]
Can __iommu_group_remove_device() dereference a freed iommu_group here?
dev->iommu_group is loaded before acquiring iommu_probe_device_lock and is
never re-checked under the lock.

CPU0                                  CPU1
iommu_device_unregister()             device_del()
  ...                                   ...
  __iommu_group_remove_device()         __iommu_group_remove_device()
    group =3D dev->iommu_group              group =3D dev->iommu_group
    lock(iommu_probe_device_lock)
    lock(group->mutex)
    dev->iommu_group =3D NULL
    unlock(group->mutex)
    iommu_group_put(group) // freed
    unlock(iommu_probe_device_lock)
                                          lock(iommu_probe_device_lock)
                                          lock(group->mutex)
                                            <-- use-after-free

Even if sibling devices keep group alive, CPU1 exits the loop without findi=
ng
dev and still calls iommu_group_put(group), underflowing the group refcount.
Loading and NULL-checking dev->iommu_group after locking
iommu_probe_device_lock, and only calling iommu_group_put(group) when dev w=
as
removed, avoids both bugs.

[Severity: Medium]
What happens if __iommu_group_remove_device() runs while a device is mid-re=
set
between pci_dev_reset_iommu_prepare() and pci_dev_reset_iommu_done()?

__iommu_group_remove_device() unlinks and frees device (discarding
device->blocked) before calling iommu_deinit_device(dev).  Because
pci_dev_reset_iommu_prepare() already moved the device to
group->blocking_domain (and cleared attach_deferred), iommu_deinit_device()
passes group->domain as old_domain to release_domain->ops->attach_dev() a
second time.

On ARM SMMUv3, that double-detach calls arm_smmu_invs_unref() twice on
group->domain->invs, triggering WARN_ON or prematurely zeroing the
invalidation user count for a surviving sibling in the group.  Any driver
calling iommu_driver_get_domain_for_dev() during attach_dev also hits
WARN_ON(!gdev) because device was already unlinked.

[ ... ]

> @@ -4150,27 +4154,42 @@ EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, =
"IOMMUFD_INTERNAL");
>   */
>  int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
>  {
> -	struct iommu_group *group =3D pdev->dev.iommu_group;
> +	struct iommu_group *group =3D NULL;
>  	struct group_device *gdev;
>  	unsigned long pasid;
>  	void *entry;
>  	int ret;
> =20
> -	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
> -		return 0;
> =20
> -	guard(mutex)(&group->mutex);
> +	if (!pci_dev_reset_iommu_required(pdev))
> +		return 0;
> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group))
> +		return PTR_ERR(group);
> +	if (!group)
> +		return 0;

[Severity: Low]
Why call pci_dev_reset_iommu_required() right before pci_reset_group_lock()?
pci_reset_group_lock() immediately re-acquires iommu_probe_device_lock and
checks the exact same condition, repeating the lock/unlock cycle here and in
pci_dev_reset_iommu_done().

Both helpers also acquire global iommu_probe_device_lock before checking
pci_ats_supported(pdev), which only reads immutable PCI device fields.  That
forces non-ATS PCI devices onto the global mutex during boot and hotplug
reset probing (pci_init_reset_methods() -> pci_reset_bus_function()).
Dropping the pre-check and testing !pci_ats_supported(pdev) before locking
avoids both overheads.

>  	gdev =3D __dev_to_gdev(&pdev->dev);
> -	if (WARN_ON(!gdev))
> +	if (WARN_ON(!gdev)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
>  		return -ENODEV;
> +	}
> =20
> -	if (gdev->reset_depth++)
> +	if (gdev->reset_depth++) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
>  		return 0;
> +	}

[Severity: Low]
Could this three-step unlock and put sequence be factored into a paired
pci_reset_group_unlock() helper or a single exit label?  It is open-coded 13
times across pci_dev_reset_iommu_prepare(),
pci_dev_reset_iommu_alias_unsupported(), and pci_dev_reset_iommu_done(),
which makes future edits prone to missed unlocks or inverted lock order.

[ ... ]

> @@ -4251,6 +4276,70 @@ static bool group_device_dma_alias_is_blocked(stru=
ct iommu_group *group,
>  	return false;
>  }
> =20
> +static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev)
> +{
> +	struct iommu_group *group;
> +
> +	mutex_lock(&iommu_probe_device_lock);
> +	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev)) {
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return NULL;
> +	}
> +	group =3D pdev->dev.iommu_group;
> +	if (!group) {
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return ERR_PTR(-ENODEV);
> +	}
> +	iommu_group_ref_get(group);
> +	mutex_lock(&group->mutex);
> +	return group;
> +}

[Severity: Medium]
Can dev_has_iommu(&pdev->dev) race with dev_iommu_free() here and in
pci_dev_reset_iommu_required()?

iommu_release_device() reads dev->iommu_group and calls dev_iommu_free(dev)
outside iommu_probe_device_lock.  If a PCI device has dev->iommu allocated
without an attached group (for example, an fwspec allocated before an IOMMU
driver attaches), a concurrent device_del() can free dev->iommu while
pci_reset_group_lock() holds iommu_probe_device_lock:

CPU0                                  CPU1
pci_reset_group_lock()                device_del()
  lock(iommu_probe_device_lock)         iommu_bus_notifier()
                                          iommu_release_device()
  if (dev->iommu &&                         dev_iommu_free(dev)
                                              kfree(param)
      dev->iommu->iommu_dev)
        <-- use-after-free

Holding iommu_probe_device_lock across iommu_release_device() (including
dev_iommu_free()) closes this race.

[Severity: Medium]
Does pci_reset_group_lock() need to keep global iommu_probe_device_lock held
while acquiring group->mutex and running the entire reset prepare and done
paths?

While iommu_probe_device_lock is held, pci_dev_reset_iommu_prepare() and
pci_dev_reset_iommu_done() allocate blocking domains, invoke driver
attach_dev callbacks (such as Intel VT-d blocking_domain_attach_dev()
flushing IOPF work and ATS invalidations), walk PASID arrays, and call
iommu_group_put(); __iommu_group_remove_device() likewise holds it across
iommu_deinit_device().  On multi-VF hosts, a single slow ATS invalidation or
contended group->mutex will serialize all unrelated PCI resets, hotplug
removals, and IOMMU probes system-wide.

Releasing iommu_probe_device_lock right after iommu_group_ref_get(group) and
re-verifying dev_has_iommu() and __dev_to_gdev() under group->mutex avoids
holding the global lock across per-group hardware operations.

> +bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
> +{
> +	guard(mutex)(&iommu_probe_device_lock);
> +	return pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev);
> +}
> +EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_required);
> +
> +bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
> +{
> +	struct iommu_group *group =3D NULL;
> +	struct group_device *gdev, *sibling;
> +
> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group))
> +		return true;
> +	if (!group)
> +		return false;
> +	gdev =3D __dev_to_gdev(&pdev->dev);
> +	if (WARN_ON(!gdev)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return true;
> +	}
> +
> +	for_each_group_device(group, sibling) {
> +		if (sibling =3D=3D gdev || !dev_is_pci(sibling->dev) ||
> +		    !pci_ats_supported(to_pci_dev(sibling->dev)) ||
> +		    !dev_has_iommu(sibling->dev))
> +			continue;
> +		if (pci_for_each_dma_alias(pdev, group_device_cmp_dma_alias,
> +					   to_pci_dev(sibling->dev))) {
> +			mutex_unlock(&group->mutex);
> +			iommu_group_put(group);
> +			mutex_unlock(&iommu_probe_device_lock);
> +			return true;
> +		}
> +	}

[Severity: Low]
Should these two newly exported functions have kernel-doc comments?  Both
acquire sleeping mutexes internally, and pci_dev_reset_iommu_alias_unsuppor=
ted()
also returns true on internal -ENODEV or missing gdev errors, which callers
cannot tell without reading the implementation.  The kernel-doc on
pci_dev_reset_iommu_prepare() also needs updating so it no longer contradic=
ts
the new serialization against iommu_release_device().

[Severity: Low]
Is there a TOCTOU window after pci_dev_reset_iommu_alias_unsupported() drops
group->mutex and iommu_probe_device_lock?  Because
pci_dev_reset_iommu_prepare() does not re-check aliases under group->mutex,=
 a
concurrent iommu_probe_device() can add a DMA-aliased sibling between the
check and prepare().

Both exported predicates also lack documentation explaining their snapshot
semantics and error return behavior, and pci_dev_reset_iommu_prepare()/done=
()
redundantly call pci_dev_reset_iommu_required() right before
pci_reset_group_lock().

[Severity: Medium]
Should this loop skip non-ATS siblings via
!pci_ats_supported(to_pci_dev(sibling->dev))?

When pci_dev_reset_iommu_prepare() attaches group->blocking_domain to an ATS
device, IOMMU drivers (such as AMD-Vi amd_iommu_update_dte() ->
clone_aliases(), Intel VT-d domain_context_clear(), and ARM SMMUv3
arm_smmu_attach_dev_blocked()) block all DMA aliases of the shared requester
ID or StreamID.  On a mixed ATS and non-ATS DMA-aliased topology, returning
false lets the reset proceed and aborts live DMA from the non-ATS sibling.

Removing the !pci_ats_supported(to_pci_dev(sibling->dev)) filter rejects
mixed topologies safely.

[ ... ]

> @@ -4267,28 +4356,48 @@ static bool group_device_dma_alias_is_blocked(str=
uct iommu_group *group,
>   */
>  void pci_dev_reset_iommu_done(struct pci_dev *pdev)
>  {
> -	struct iommu_group *group =3D pdev->dev.iommu_group;
> +	struct iommu_group *group =3D NULL;
>  	struct group_device *gdev;
>  	unsigned long pasid;
>  	void *entry;
> =20
> -	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
> -		return;
> =20
> -	guard(mutex)(&group->mutex);
> +	if (!pci_dev_reset_iommu_required(pdev))
> +		return;
> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group))
> +		return;
> +	if (!group)
> +		return;
> =20
>  	gdev =3D __dev_to_gdev(&pdev->dev);
> -	if (WARN_ON(!gdev))
> +	if (WARN_ON(!gdev)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
>  		return;
> +	}
> =20
>  	/* Unbalanced done() calls would underflow the counter */
> -	if (WARN_ON(gdev->reset_depth =3D=3D 0))
> +	if (WARN_ON(gdev->reset_depth =3D=3D 0)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
>  		return;
> -	if (--gdev->reset_depth)
> +	}

[Severity: Medium]
Can mid-reset device removal leak group->recovery_cnt and permanently wedge
surviving devices in the same IOMMU group?

pci_dev_reset_iommu_prepare() increments group->recovery_cnt and releases a=
ll
locks while the hardware PCI reset runs.  If the device is removed during
that window, __iommu_group_remove_device() frees device without checking
device->blocked or decrementing group->recovery_cnt, and
pci_dev_reset_iommu_done() then returns early:

CPU0                                  CPU1
pci_dev_reset_iommu_prepare()
  gdev->blocked =3D true
  group->recovery_cnt++
  unlock group->mutex & probe_lock
  ... (PCI reset in progress) ...     __iommu_group_remove_device()
                                        list_del(&device->list)
                                        __iommu_group_free_device(...)
                                        iommu_deinit_device(dev)
pci_dev_reset_iommu_done()
  !pci_dev_reset_iommu_required()
    return;  <-- recovery_cnt leaked

With group->recovery_cnt stuck non-zero, future domain and PASID
attach/replace operations on remaining siblings fail permanently with -EBUS=
Y.
In the inverse race, if iommu_probe_device() attaches an IOMMU between
prepare() and done(), pci_dev_reset_iommu_done() enters with
gdev->reset_depth =3D=3D 0 and hits WARN_ON(gdev->reset_depth =3D=3D 0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D1
