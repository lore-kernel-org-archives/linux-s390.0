Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622664;
	b=FLy9Lt7Kdr9lhlH4Wui7M/Vr/btZajti8jqasOKVIvzmGwPlppwPUZJIDN8yXGGpr3kj
	 CmNRVuh6CtuhVcGvP8G3Z6vuUIemioKMmd/kc8TY3aKnyjYV05VpcRvjCNBc8VeccKpGr
	 oCd2CqqEzCAu0vLAyfSvw1pvOefr0cp3UQlpmrBp9Hi0zoOCRqGnuL1/C+Bb7+Y84U2Cb
	 i+mx0ypYKuc2EMkshBwB69xTAcuIB9Ma/LIqRhFn4GG4JcHp/2v4bskC46IxNJRAGgZ1L
	 Y/pcNlYx6zTDJpSaacz5S9zeliH1/ylIOgZVvGa01lrhjP99h7BThVJOlmqoIuvweww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MWFlLGdK1NWqvf6wIRXcnan1b3DC9e+WnsK44jvVA5o=;
	b=DoiDetZnI9NKLn6WjRU9BWutzZCcprfflyZVeGFQqg+cO/ir/xIa7bNSg2LmuJJ9vZq3
	 gqGaLqAi3p2NTIX/WHCgJsQkjgwsoz8NZtvS65PQPNnT9o77trtKp6tqQeVg+ow5nyWYp
	 iowHWcuPGVgSR9JSdEZEtf1OAkWHGcAAJY3QE5BR8ATyFSuTqSbu2X2zqGoH7+c3VsNE1
	 Du5C1zHG+vuKcysIhmESVoCGapeTFQIPJGBypR7An473xYmcOzMTYDdu9MphwLpzNk0QK
	 7fkP4IPhMipQ5OarRgb9FFngYvCs+10Iuqb3MDuHVn37V/LzCRIeLuIkGwqorvEsfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foGdiT5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1B4606A335;
	Wed, 30 Dec 2026 09:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foGdiT5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE7E1F000D9;
	Wed, 30 Dec 2026 09:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622663;
	bh=MWFlLGdK1NWqvf6wIRXcnan1b3DC9e+WnsK44jvVA5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=foGdiT5gmWcB5isqJUoyjiljD1eJ5i7JiazfkwwKM4gB/e45wl1/zYbMj1Q1E2xl8
	 4MUA+d2PUF+Snsqd4d8RqTqRJP8UaW4IFSham8k7qOzUox1X/E6M/lEaE/XGH3u357
	 UhCnWLok1ovWndqD2quUbnKfoIEQyVW8WgqcsiMxaJksVicQC10iOTEPkL3yyAsFoI
	 F0b9CSd+uYiVlmbgmreNd1A8+yEDsKC6jHXni9wB3mJmHS6tVg3Qsw+2J9iWozXWR0
	 DwqydUI6ikHZbZLuTkvOQd7D3c3AxCKombuBA6Z3UWCp3rOMXLzmuK/Y7hLP1JLRVo
	 wrJ+RvJQarSeQ==
Message-ID: <sashiko-outbox-292586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <48f43e0f9b477af26d49a2c78b596e4bdc3c2e1c.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <48f43e0f9b477af26d49a2c78b596e4bdc3c2e1c.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:24:22 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] pci: pci_dev_in_reset_slot() omits PCI_SLOT_ALL_DEVICES on
  pciehp slots
- [High] pci: deadlock cycle between pci_bus_sem, device_lock, and slot
  locks
- [High] pci: deadlock between VFIO dev_set->lock, pci_bus_sem, and
  device_lock
- [High] pci: populated pnv_php slot resets skip ARI functions and
  same-bus VFs
- [Medium] pci: pci_reset_bridge() probe loop skips IOMMU support check
- [Medium] pci: error-triggered slot and bus resets bypass IOMMU
  blocking
- [Medium] pci: dynamic -EOPNOTSUPP in pci_probe_reset_slot() breaks
  VFIO dev_set
- [Medium] pci: unlocked dev->slot re-walk in pci_slot_reset() corrupts
  locks/refs
- [Medium] PCI: global pci_bus_sem and rescan locks held across sleeping
  resets
- [Medium] PCI: pci_dev_restore() restores ATS, PRI, config after IOMMU
  done
- [Medium] PCI: iommu_probe_device() race during slot and bus resets
  triggers WARN_ON
- [Low] pci: commit message misstates pci_restore_config_space() order
- [Low] PCI: quadratic DMA-alias scans and redundant IOMMU locks on
  reset probe
--

commit 5c7af5ea96dfdaacb6e445d999bfd856e7a75084
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Block IOMMU activity during slot and bus resets

This commit adds IOMMU blocking and topology validation around PCI slot and
bus resets, capturing a referenced reset scope and splitting device state
restoration around IOMMU recovery.

> Restore PCI config, ACS and PASID state before IOMMU RID/PASID
> restoration and ATS re-enable, then invoke driver reset_done only after
> the entire scope is recovered.

[Severity: Low]
Is this description accurate about when PCI config space is restored?

pci_restore_state_early() only restores PCIe capability state, ACS, and
PASID before pci_dev_reset_iommu_done().  Standard PCI config space
(pci_restore_config_space()) remains in pci_restore_state_late(), after
both pci_dev_reset_iommu_done() and pci_restore_ats_state().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 96e554c7442c0..4483d404fc686 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -5302,13 +5330,31 @@ static void pci_dev_save_and_disable(struct pci_d=
ev *dev)
> +static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
> +{
> +	if (!do_iommu) {
> +		pci_restore_state(dev);
> +		return;
> +	}
> +
> +	pci_restore_state_early(dev, true);
> +	pci_dev_reset_iommu_done(dev);
> +	pci_restore_state_late(dev, true);
> +	dev->state_saved =3D false;
> +}

[Severity: Medium]
Can calling pci_dev_reset_iommu_done() before pci_restore_state_late()
trigger VT-d invalidation timeouts and violate PCIe PRI ordering?

On Intel VT-d scalable mode, pci_dev_reset_iommu_done() re-attaches the RID
and PASID domains, which immediately assigns CACHE_TAG_DEVTLB while
info->ats_enabled is still set, before pci_restore_ats_state() re-enables
hardware PCI_ATS_CTRL_ENABLE.  A concurrent shared-domain unmap or SVA
flush can then send Device-TLB invalidations to an ATS-disabled function,
causing a Queued Invalidation Timeout Error.

On AMD IOMMU with PRI enabled, pci_dev_reset_iommu_done() calls
pdev_enable_cap_pri() -> pci_enable_pri(), setting hardware
PCI_PRI_CTRL_ENABLE.  pci_restore_state_late() -> pci_restore_pri_state()
then unconditionally writes PCI_PRI_ALLOC_REQ while PCI_PRI_CTRL_ENABLE is
already set, violating PCIe Base Spec 10.5.2.3/10.5.2.6 (the same also
happens on Intel VT-d if a reset aborts before the physical reset).

[ ... ]

> @@ -5554,21 +5603,33 @@ static void pci_bus_lock(struct pci_bus *bus);
>  static void pci_bus_unlock(struct pci_bus *bus);
>  static int pci_bus_trylock(struct pci_bus *bus);
> =20
> +static bool pci_dev_in_reset_slot(const struct pci_dev *dev,
> +				  const struct pci_slot *slot)
> +{
> +	if (!slot || slot->number =3D=3D PCI_SLOT_PLACEHOLDER)
> +		return true;
> +	return dev->slot && dev->slot =3D=3D slot;
> +}

[Severity: High]
Should pci_dev_in_reset_slot() also treat PCI_SLOT_ALL_DEVICES as bus-wide?

pciehp registers its hotplug slot with PCI_SLOT_ALL_DEVICES and performs a
full secondary bus reset.  When ACPI _SUN defines a coexisting numeric slot
for device 0 on the same bus, pci_dev_assign_slot() overwrites device 0's
dev->slot with the ACPI slot while ARI functions (devfn >=3D 0x08) keep the
pciehp slot.

Resetting the pciehp slot then omits device 0 and its virtual-bus VFs from
locking, driver reset notifications, IOMMU checks and blocking, and config
save/restore while still physically resetting the whole secondary bus.

[Severity: High]
Does pci_dev_in_reset_slot() also skip ARI functions and same-bus VFs on
populated PowerNV pnv_php slots?

When a PowerNV slot is populated at probe time, pnv_php_alloc_slot() sets a
numeric slot_no rather than PCI_SLOT_PLACEHOLDER or PCI_SLOT_ALL_DEVICES,
so pci_dev_matches_slot() leaves ARI functions (devfn >=3D 8) and same-bus
VFs with dev->slot =3D=3D NULL.  Because pnv_php_reset_slot() still perform=
s a
full secondary bus reset, a hot reset triggered via VFIO on function 0
resets those sibling functions without IOMMU blocking, locking, or config
and ACS restoration.

[ ... ]

> @@ -5578,16 +5639,20 @@ static void __pci_bus_unlock(struct pci_bus *bus,=
 struct pci_slot *slot)
>  	struct pci_dev *dev, *bridge =3D bus->self;
> =20
>  	list_for_each_entry(dev, &bus->devices, bus_list) {
> -		if (slot && (!dev->slot || dev->slot !=3D slot))
> +		if (!pci_dev_in_reset_slot(dev, slot))
>  			continue;
>  		if (dev->subordinate)
>  			pci_bus_unlock(dev->subordinate);
> -		else
> +		else {
>  			pci_dev_unlock(dev);
> +			pci_dev_put(dev);
> +		}
>  	}

[Severity: Medium]
Can pci_slot_reset(slot, false) corrupt device locks and refcounts if
dev->slot changes between pci_slot_lock() and pci_slot_unlock()?

pci_reset_bridge(..., PCI_RESET_NO_RESTORE) calls pci_slot_reset(slot,
false) without holding pci_slot_mutex or pci_bus_sem and without a captured
scope, while pci_create_slot() and pci_destroy_slot() mutate dev->slot
without taking pci_rescan_remove_lock:

CPU0                                  CPU1
pci_slot_reset(slot, false)
  pci_slot_lock(slot)
    /* dev->slot =3D=3D slot */
    pci_dev_lock(dev)
    pci_dev_get(dev)
                                      pci_create_slot() / pci_destroy_slot()
                                        mutex_lock(&pci_slot_mutex)
                                        down_read(&pci_bus_sem)
                                        dev->slot =3D other_slot;
  pci_slot_unlock(slot)
    /* dev->slot !=3D slot, skipped */  <-- lock and refcount leaked

In the reverse direction (dev->slot changing to slot), __pci_bus_unlock()
unlocks and calls pci_dev_put() on a device that was never locked or
pinned, causing mutex corruption and a refcount underflow or use-after-free.

[ ... ]

> @@ -5679,74 +5752,39 @@ static int pci_slot_trylock(struct pci_slot *slot)
> +static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
> +					  struct pci_slot *slot)
>  {
> +	struct pci_bus *child;
>  	struct pci_dev *dev;
> =20
> +	lockdep_assert_held(&pci_bus_sem);
> +	list_for_each_entry(child, &bus->children, node) {
> +		if (child->self)
>  			continue;
> +		list_for_each_entry(dev, &child->devices, bus_list) {
> +			if (!pci_dev_in_reset_slot(pci_physfn(dev), slot))
> +				continue;
> +			pci_dev_get(dev);
> +			if (pci_dev_reset_iommu_required(dev)) {
> +				pci_dev_put(dev);
> +				return false;
> +			}
> +			pci_dev_put(dev);
> +		}
>  	}
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (!pci_dev_in_reset_slot(dev, slot))
>  			continue;
> +		if (pci_dev_reset_iommu_required(dev) &&
> +		    (dev->is_virtfn || pci_num_vf(dev) ||
> +		     pci_dev_reset_iommu_alias_unsupported(dev)))
> +			return false;

[Severity: Low]
Can the repeated IOMMU lock acquisitions and DMA-alias scans here be
reduced on large topologies?

pci_bus_reset_iommu_supported() runs up to three times per pci_reset_bus(),
taking global iommu_probe_device_lock per virtual-bus VF and twice per ATS
device while pci_reset_group_alias_unsupported() performs nested
pci_for_each_dma_alias() walks across every IOMMU-backed sibling in the
group under pci_bus_sem.  In addition, pci_reset_scope_iommu_prepare()
advances *last even for non-ATS devices where prepare was a no-op, forcing
redundant pci_dev_reset_iommu_done() lock acquisitions during restore.

[ ... ]

> @@ -5795,6 +5833,12 @@ int pci_probe_reset_slot(struct pci_slot *slot)
>  		slot =3D NULL;
>  	mutex_unlock(&pci_slot_mutex);
>  	rc =3D pci_slot_reset(slot, PCI_RESET_PROBE);
> +	if (!rc) {
> +		down_read(&pci_bus_sem);
> +		if (!pci_bus_reset_iommu_supported(slot->bus, slot))
> +			rc =3D -EOPNOTSUPP;
> +		up_read(&pci_bus_sem);
> +	}

[Severity: Medium]
Does returning transient -EOPNOTSUPP from pci_probe_reset_slot() break VFIO
device set assignment?

vfio_pci_core_register_device() branches on !pci_probe_reset_slot(pdev->slo=
t)
to assign a device to either pdev->slot or pdev->bus.  If PF0 binds to
vfio-pci while sibling PF1 has SR-IOV VFs enabled, pci_probe_reset_slot()
returns -EOPNOTSUPP and PF0 is placed in the pdev->bus device set; when PF1
later disables VFs and binds, it is placed in the pdev->slot device set,
permanently splitting the slot across two sets and breaking
VFIO_DEVICE_PCI_HOT_RESET.

[ ... ]

> @@ -5839,7 +5882,263 @@ int pci_probe_reset_dev_slot(struct pci_dev *pdev=
, struct pci_slot **slotp)
> +static int pci_reset_scope_iommu_prepare(const struct pci_reset_scope *s=
cope,
> +					 struct pci_dev **last)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	for (i =3D 0; i < scope->nr_devices; i++) {
> +		rc =3D pci_dev_reset_iommu_prepare(scope->devices[i]);
> +		if (rc)
> +			return rc;
> +		*last =3D scope->devices[i];
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can a concurrent pci_device_add() -> iommu_probe_device() race with
pci_reset_scope_iommu_prepare() and trigger WARN_ON on restore?

pci_reset_bus() does not hold pci_rescan_remove_lock, and pci_device_add()
adds dev to bus->devices before calling device_add() -> iommu_probe_device()
without holding pci_bus_sem or device_lock:

CPU0                                  CPU1
pci_device_add()
  list_add_tail(&dev->bus_list, ...)
                                      pci_reset_bus() -> pci_try_reset_bus()
                                        pci_reset_scope_capture()
                                        pci_dev_reset_iommu_prepare(dev)
                                          /* no group yet, returns 0 */
                                        *last =3D dev
  device_add(&dev->dev)
    iommu_probe_device(&dev->dev)
      /* attaches dev during reset */
                                        pci_dev_reset_iommu_done(dev)
                                          WARN_ON(!gdev->reset_depth) <-- h=
it

Because both reset cookies are still 0, pci_dev_reset_iommu_done() bypasses
the stale-cookie check and hits WARN_ON(!gdev->reset_depth ||
!pdev->reset_iommu_depth), while iommu_probe_device() has already attached
the device and enabled ATS/translation on hardware undergoing reset.

[ ... ]

> +static int pci_try_reset_slot_locked(struct pci_slot *slot)
> +{

[ ... ]

> +	/* Lock/ref acquisition and scope capture need one stable membership se=
t. */
> +	down_write(&pci_bus_sem);
> +	if (!pci_slot_trylock(slot)) {
> +		up_write(&pci_bus_sem);
> +		return -EAGAIN;
> +	}

[Severity: High]
Does taking blocking down_write(&pci_bus_sem) here and in
pci_try_reset_bus() introduce a deadlock with VFIO dev_set->lock and
device_lock?

vfio_pci_dev_set_hot_reset() holds dev_set->lock across pci_reset_bus(),
pcie_do_recovery() holds down_read(&pci_bus_sem) across device_lock(), and
VFIO probe/remove holds device_lock() across dev_set->lock:

CPU0                      CPU1                      CPU2
----                      ----                      ----
lock(dev_set->lock)
                          down_read(pci_bus_sem)
                                                    lock(dev->mutex)
down_write(pci_bus_sem)
                          lock(dev->mutex)
                                                    lock(dev_set->lock)

 *** DEADLOCK ***

CPU0: vfio_pci_dev_set_hot_reset() -> pci_reset_bus()
CPU1: pcie_do_recovery() -> pci_walk_bus() -> report_error_detected()
CPU2: vfio_pci_core_register_device() -> vfio_assign_device_set()

[ ... ]

> +	pci_reset_scope_driver_prepare(&scope);
> +
> +	hotplug =3D pci_hotplug_reset_acquire(slot);

[Severity: High]
Does calling pci_hotplug_reset_acquire() while holding device_lock on the
reset scope create a lock-ordering cycle with pci_bus_sem and
slot->reset_lock?

pci_hotplug_reset_acquire() takes blocking pci_slot_mutex and
slot->reset_lock while device_lock is held.  Meanwhile,
pci_slot_reset(..., PCI_RESET_PROBE) holds slot->reset_lock across
down_read(&pci_bus_sem) (and pci_create_slot() / pci_slot_release() hold
pci_slot_mutex across down_read(&pci_bus_sem)):

CPU0                CPU1                CPU2                CPU3
----                ----                ----                ----
down_read(bus_sem)
                    down_write(bus_sem)
                                        lock(reset_lock)
                                        down_read(bus_sem)
                                                            lock(dev->mutex)
lock(dev->mutex)                                            lock(reset_lock)

 *** DEADLOCK ***

CPU0: pcie_do_recovery() -> pci_walk_bus() -> report_error_detected()
CPU1: pci_try_reset_bus()
CPU2: pci_slot_reset(..., PCI_RESET_PROBE) -> pci_hotplug_reset_acquire()
CPU3: pci_try_reset_slot_locked() -> pci_hotplug_reset_acquire()

[ ... ]

> +	if (!down_read_trylock(&pci_bus_sem))
> +		goto out_release;

[ ... ]

> +	pci_reset_scope_save_and_disable(&scope);
> +	rc =3D pci_reset_scope_iommu_prepare(&scope, &last);
> +	do_iommu =3D last;
> +	if (!rc) {
> +		might_sleep();
> +		rc =3D pci_reset_hotplug_slot_locked(hotplug, PCI_RESET_DO_RESET,
> +						   true);
> +	}
> +	pci_reset_scope_restore(&scope, last, &do_iommu, "slot reset");
> +	up_read(&pci_bus_sem);

[Severity: Medium]
Is holding global pci_bus_sem across the sleeping reset and subordinate
bridge waits going to stall unrelated PCI operations and cause spurious
-EAGAIN failures?

In both pci_try_reset_slot_locked() and pci_try_reset_bus(), Phase 2 holds
down_read(&pci_bus_sem) across D0 transitions, the physical reset, and
__pci_bridge_wait_for_secondary_bus() (100 ms up to 60 s per bridge level).
While one reset sleeps there, any unrelated reset entering Phase 1
(down_write(&pci_bus_sem)) blocks and sets RWSEM_FLAG_WAITERS, stalling all
system-wide pci_bus_sem readers and making concurrent Phase-2
down_read_trylock(&pci_bus_sem) calls fail immediately with -EAGAIN after
already invoking driver reset_prepare() and reset_done().

Similarly, pci_try_reset_bridge() and pci_bus_error_reset() hold global
pci_rescan_remove_lock across the entire sleeping bridge reset.

[ ... ]

> @@ -5898,11 +6182,18 @@ static int pci_bus_reset(struct pci_bus *bus, boo=
l probe)
>  {
>  	int ret;
> =20
> -	if (!bus->self || !pci_bus_resettable(bus))
> +	if (probe)
> +		down_read(&pci_bus_sem);
> +	if (!bus->self || !pci_bus_resettable(bus)) {
> +		if (probe)
> +			up_read(&pci_bus_sem);
>  		return -ENOTTY;
> +	}
> =20
> -	if (probe)
> +	if (probe) {
> +		up_read(&pci_bus_sem);
>  		return 0;
> +	}
> =20
>  	pci_bus_lock(bus);

[Severity: Medium]
Should error-triggered resets through pci_bus_reset(bus, false) and
pci_slot_reset(slot, false) also block IOMMU activity?

pci_bus_error_reset() and pci_bus_error_reset_locked() call
pci_reset_bridge(..., PCI_RESET_NO_RESTORE), which dispatches to
pci_slot_reset(slot, false) or pci_bus_reset(bus, false) without calling
pci_dev_reset_iommu_prepare() or pci_dev_reset_iommu_done().  During AER
recovery (aer_root_reset()) or Root Port link-down recovery
(pci_host_reset_root_port()), ATS-capable endpoints behind a Root or
Downstream Port are reset while IOMMU invalidations remain unblocked,
risking invalidation timeouts and IOMMU faults.

[ ... ]

> @@ -5971,7 +6310,7 @@ static int pci_reset_bridge(struct pci_dev *bridge,=
 bool restore)
>  	mutex_lock(&pci_slot_mutex);
>  	list_for_each_entry(slot, &bus->slots, list)
>  		nr_slots++;
> -	if (!nr_slots || (restore && nr_slots > 1)) {
> +	if (!nr_slots) {
>  		mutex_unlock(&pci_slot_mutex);
>  		goto bus_reset;
>  	}

[Severity: Medium]
Does the probe loop in pci_reset_bridge() skip the IOMMU support check on
multi-slot bridges?

With (restore && nr_slots > 1) removed, the probe loop calls
pci_slot_reset_ref(slots[i], PCI_RESET_PROBE, false) -> pci_slot_reset(),
which does not call pci_bus_reset_iommu_supported() (only
pci_probe_reset_slot() does).  If an earlier slot is supported and a later
slot has an unsupported IOMMU topology, the probe loop passes, the earlier
slot is physically reset, and the later slot then fails with -EOPNOTSUPP,
leaving the subordinate bus partially reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D7
