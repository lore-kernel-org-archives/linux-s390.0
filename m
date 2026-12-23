Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013443;
	b=zU0ZmYSFxPlIMsg/ud54Kv1vg1s3H8816uijcPzwgwqflWv04HsSzUmyeKec9EuPOkqg
	 KtvvWKjEe5uACMKDUCFH0VMFxs2ZDGzioQOTCEnRGevK7NR9V4xsj3DVGwtIC/fNM8Y3u
	 MqbllilkmH2zHXk4dpFqUixRuFkqd8nQpqMBI6uDwt6mfD6FLFtnigCii6blBVZgPvMfW
	 uok7dc3JkiR8uD2RzNiJ34TIh0IjOQ767jRoMM27Pph6pws8a0qUjhMRAJn4b4lP+lank
	 N4m1GiJLCuI4Hb7L+yltxbAhz2zI1gOswaJ6kB79E9qCg7LJqWKkLkdbBBL6hZ8tJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yaweCbOSEYQ70dtW3pJBRFpqi3qkB/qzPzWjMfsTKxM=;
	b=yv2jhtkaUl/C8rP/pIOhMxi3MF6iLAf3oCsEhmcoc+fvNXWYdRDp1GMfcKZilmGsi2f4
	 PG6EQy53QPwZDyAqa34HUo0oPK6J3m69g65YaLH4bcsKqVI5ut0xug7i9gyJznEZvi81x
	 jm7UgAcW5OEu8+MYrdgMg4AVTzLEofP8YF/OIZT3zFzdeLmqFWJRYPs0SUKhgLH1YFOHF
	 nEI1Z2BYVUeORiY7wJw+8TwSjs9cVIFYN2bnFrIVhenWlBX26SyiyCMBf5q7pZju5hd4c
	 C0+k4TCbn0w/JqJHJA+iNAkL5VYaI527MGkWrpMUCMDv3ele0i0TFtXRkAVn3IvX3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGg6Gh25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4179606A31A;
	Wed, 23 Dec 2026 08:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGg6Gh25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F101F000D9;
	Wed, 23 Dec 2026 08:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013443;
	bh=yaweCbOSEYQ70dtW3pJBRFpqi3qkB/qzPzWjMfsTKxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RGg6Gh25PzR0WcflLmRg6MuNGzFtvEONajMXBDXKdW+zbONBA5FQWaRIOcOvgZVgY
	 nPQ5lxqzbmoejV0BPBi3R/sIMGRXEBJEDrxzeMuLQA3vSV9jJjORUUTZaHQLccfZtT
	 PbQIuABZ8S61LxfYFZUbC5HCcXdgOQuFb7vJdKMeMrsGvu1m3rIp2YbJzfIAqfRoIs
	 +7dXVS03wM0x+pQNnSXuk6mmEcHoGfO3P5OLl7XCBnaqLR0fPQEg3TNaRcvi8X+DIK
	 whJsmZWnWw29mCtnXxB5fARN1dgbqhLWYL/eUL36N12OKbMxjYO0HpaaOeDzzESs7X
	 DWNQFBxyRwedQ==
Message-ID: <sashiko-outbox-285773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-8-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-8-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:10:42 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] PCI: recursive down_read(pci_bus_sem) in
  pci_dev_save_and_disable_config()
- [High] PCI: AB-BA deadlock between pci_bus_sem and pciehp
  ctrl->reset_lock
- [High] PCI: AB-BA deadlock between pci_rescan_remove_lock and
  ctrl->reset_lock
- [High] PCI: AB-BA deadlock between sysfs kn->active and
  pci_rescan_remove_lock
- [High] PCI: IOMMU probe/release race in
  pci_try_reset_slot_locked()/bus reset
- [High] PCI: pci_dev_restore() restores IOMMU before PCI
  config/PASID/ACS state
- [Medium] pci: pci_reset_bus() falls back to bus reset on -EOPNOTSUPP
  from slot probe
- [Medium] pci: dynamic -EOPNOTSUPP in pci_probe_reset_slot() splits
  VFIO device sets
- [Medium] PCI: unsynchronized dev->slot reads in
  pci_try_reset_slot_locked()
- [Medium] PCI: use-after-free of dev->iommu in
  pci_bus_reset_iommu_supported()
- [Medium] PCI: global topology locks held across sleeping slot, bus,
  bridge resets
- [Medium] pci: unsynchronized dev->slot reads in
  pci_reset_scope_capture()
- [Low] PCI: quadratic DMA-alias scans and repeated IOMMU locks on reset
  probe
--

commit f7ea8e2e44bd8a0e7b2213bdbb503c10d351ab2d
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Block IOMMU activity during slot and bus resets

This commit integrates IOMMU reset preparation and recovery into PCI slot
and bus resets, capturing a referenced reset scope and rejecting unsupported
IOMMU topologies during both probe and execution.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index a1119444239d7..a32623b2f78a8 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -5223,6 +5226,12 @@ static void pci_dev_save_and_disable(struct pci_de=
v *dev)
>  		err_handler->reset_prepare(dev);
>  	else if (dev->driver)
>  		pci_warn(dev, "resetting");
> +}
> +
> +static void pci_dev_save_and_disable_config(struct pci_dev *dev)
> +{
> +
> +	device_lock_assert(&dev->dev);
> =20
>  	/*
>  	 * Wake-up device prior to save.  PM registers default to D0 after

[Severity: High]
Can pci_dev_save_and_disable_config() recursively acquire pci_bus_sem when
called from pci_slot_save_and_disable_locked() or
pci_bus_save_and_disable_locked()?

Both callers hold pci_bus_sem for reading, but
pci_dev_save_and_disable_config() calls pci_set_power_state(dev, PCI_D0)
rather than pci_set_power_state_locked().  When any device in the reset sco=
pe
is not in PCI_D0 (such as a runtime-suspended PCIe device) with ASPM enable=
d,
pci_set_power_state() -> pci_set_full_power_state() ->
pcie_aspm_pm_state_change() calls down_read(&pci_bus_sem) again.

This triggers a lockdep recursive-read warning and self-deadlocks permanent=
ly
if any writer (such as pci_device_add() or pci_destroy_dev()) queues on
pci_bus_sem between the two acquisitions.  Passing whether pci_bus_sem is
already held so the locked paths call pci_set_power_state_locked() avoids
this.

> @@ -5245,12 +5254,24 @@ static void pci_dev_save_and_disable(struct pci_d=
ev *dev)
>  	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
>  }
> =20
> -static void pci_dev_restore(struct pci_dev *dev)
> +static void pci_dev_save_and_disable(struct pci_dev *dev)
>  {
> -	const struct pci_error_handlers *err_handler =3D
> -			dev->driver ? dev->driver->err_handler : NULL;
> =20
> +	pci_dev_reset_prepare(dev);
> +	pci_dev_save_and_disable_config(dev);
> +}
> +
> +static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
> +{
> +	if (do_iommu)
> +		pci_dev_reset_iommu_done(dev);
>  	pci_restore_state(dev);
> +}

[Severity: High]
Does calling pci_dev_reset_iommu_done() before pci_restore_state() break
PASID/SVA recovery and violate PCIe ordering requirements after a slot or b=
us
reset?

After a physical reset, PCI_PASID_CTRL, PCI_ATS_CTRL, PCI_PRI_CTRL, and
PCI_ACS_CTRL are cleared to 0.  On an AMD IOMMU multifunction endpoint with
an SVA-capable domain, pci_dev_reset_iommu_done() -> attach_device() ->
pdev_enable_cap_pasid() calls pci_enable_pasid() before pci_restore_state()
runs pci_enable_acs().  pci_acs_path_enabled() reads the zeroed PCI_ACS_CTRL
and fails with -EINVAL, leaving PASID disabled so SVA re-attachment triggers
WARN_ON() in pci_dev_reset_iommu_done() and leaves PASID domains detached.

This ordering also causes three related hardware issues:
- On AMD IOMMU with PRI, attach_device() enables PCI_PRI_CTRL_ENABLE before
  pci_restore_pri_state() writes PCI_PRI_ALLOC_REQ (PCIe r5.0 sec 10.5.2.6).
- On ARM SMMUv3, arm_smmu_attach_commit() enables PCI_ATS_CTRL_ENABLE before
  pci_restore_pasid_state() enables PASID (PCIe r5.0 sec 10.5.1.3).
- On Intel VT-d scalable mode, DEVTLB cache tags are re-assigned before ATS,
  PASID, PRI, and PCIe state are restored.

Calling pci_restore_state(dev) before pci_dev_reset_iommu_done(dev) resolves
all of these while DMA remains fenced by the blocking domain.

[ ... ]

> +static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
> +					  struct pci_slot *slot)
> +{
> +	struct pci_bus *child;
> +	struct pci_dev *dev;
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +	list_for_each_entry(child, &bus->children, node) {
> +		if (child->self)
> +			continue;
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
> +	}
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (!pci_dev_in_reset_slot(dev, slot))
> +			continue;
> +		if (pci_dev_reset_iommu_required(dev) &&
> +		    (dev->is_virtfn || pci_num_vf(dev) ||
> +		     pci_dev_reset_iommu_alias_unsupported(dev)))
> +			return false;
> +		if (dev->subordinate &&
> +		    !pci_bus_reset_iommu_supported(dev->subordinate, NULL))
> +			return false;
> +	}
> +	return true;
> +}

[Severity: Medium]
Can pci_bus_reset_iommu_supported() trigger a use-after-free on dev->iommu
when racing with device removal?

pci_probe_reset_slot(), pci_probe_reset_bus(), and the virtual child-bus VF
loop above call pci_dev_reset_iommu_required() holding only
down_read(&pci_bus_sem) and pci_dev_get(dev).  During hot-unplug or VF
removal, pci_destroy_dev() runs device_del() before acquiring
down_write(&pci_bus_sem) to unlink dev from bus->devices.  When dev->iommu
is allocated without an attached IOMMU driver, iommu_release_device() calls
dev_iommu_free() without holding iommu_probe_device_lock:

CPU0                              CPU1
pci_bus_reset_iommu_supported()
  pci_dev_reset_iommu_required()
    mutex_lock(iommu_probe_device_lock)
                                  pci_destroy_dev()
                                    device_del(&dev->dev)
                                      iommu_release_device()
                                        dev_iommu_free(dev)
                                          dev->iommu =3D NULL;
                                          kfree(param);
    dev_has_iommu(&dev->dev)
      dev->iommu->iommu_dev       <-- use-after-free / NULL deref
                                    down_write(&pci_bus_sem)
                                    list_del(&dev->bus_list)

> +static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
> +				       struct pci_slot *slot,
> +				       struct pci_dev **last)
> +{
> +	struct pci_dev *dev;
> +	int rc;
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (!pci_dev_in_reset_slot(dev, slot))
> +			continue;
> +		rc =3D pci_dev_reset_iommu_prepare(dev);
> +		if (rc)
> +			return rc;
> +		*last =3D dev;

[Severity: Low]
Does pci_bus_reset_iommu_supported() introduce quadratic DMA-alias walks and
repeated global iommu_probe_device_lock acquisitions on large topologies?

For each ATS device in the reset scope, pci_bus_reset_iommu_supported()
acquires iommu_probe_device_lock in pci_dev_reset_iommu_required() and again
in pci_dev_reset_iommu_alias_unsupported(), which loops over all siblings in
the IOMMU group running pci_for_each_dma_alias() under pci_bus_sem.  On a
non-ACS switch with D ATS devices in a group of size G, binding N devices v=
ia
vfio_pci_core_register_device() compounds this to O(N * D * G) walks, and
dense non-ATS SR-IOV PFs re-acquire iommu_probe_device_lock for every VF
three times per pci_reset_bus().

In addition, pci_bus_reset_iommu_prepare() updates *last unconditionally ev=
en
when prepare was a no-op for non-ATS devices, causing restore to invoke
pci_dev_reset_iommu_done() and re-acquire iommu_probe_device_lock for every
device.

[ ... ]

> @@ -5738,6 +5854,12 @@ int pci_probe_reset_slot(struct pci_slot *slot)
>  		kobject_get(&slot->kobj);
>  	mutex_unlock(&pci_slot_mutex);
>  	rc =3D pci_slot_reset(slot, PCI_RESET_PROBE);
> +	if (!rc) {
> +		down_read(&pci_bus_sem);
> +		if (!pci_bus_reset_iommu_supported(slot->bus, slot))
> +			rc =3D -EOPNOTSUPP;
> +		up_read(&pci_bus_sem);
> +	}

[Severity: Medium]
Does returning -EOPNOTSUPP here cause pci_reset_bus() to fall back to
pci_try_reset_bus() erroneously?

pci_reset_bus() falls back to pci_try_reset_bus(pdev->bus) on any non-zero
return from pci_probe_reset_dev_slot():

drivers/pci/pci.c:pci_reset_bus() {
	...
	rc =3D pci_probe_reset_dev_slot(pdev, &slot);
	if (!rc)
		rc =3D pci_slot_reset_ref(slot, PCI_RESET_DO_RESET, true);
	else
		rc =3D pci_try_reset_bus(pdev->bus);
	...
}

On root-bus hotplug slots or multi-slot buses with a non-resettable sibling,
pci_try_reset_bus() returns -ENOTTY and masks the -EOPNOTSUPP error.  On
bridge-backed pciehp or pnv_php slots, if a transient IOMMU blocker (such as
a sibling VF) disappears before pci_try_reset_bus() runs, pci_try_reset_bus=
()
issues a raw secondary bus reset without calling hotplug->ops->reset_slot()
to mask link/presence interrupts, risking a spurious surprise hot-unplug.
Should pci_reset_bus() only fall back on -ENOTTY?

[Severity: Medium]
Can dynamic -EOPNOTSUPP returns from pci_probe_reset_slot() permanently spl=
it
devices in the same slot across different VFIO device sets?

vfio_pci_core_register_device() calls pci_probe_reset_slot(pdev->slot) once
at bind time to choose between the slot-keyed and bus-keyed vfio_device_set.
On a multi-function ATS-capable device in a pciehp slot, if PF1 is bound to
vfio-pci while PF0 temporarily has SR-IOV VFs enabled, pci_probe_reset_slot=
()
returns -EOPNOTSUPP and permanently assigns PF1 to the pdev->bus device set.
When PF0 later disables its VFs and binds to vfio-pci, PF0 is assigned to t=
he
pdev->slot device set, permanently breaking vfio_pci_dev_set_resettable() a=
nd
VFIO hot reset until PF1 is unbound and rebound.

[ ... ]

> +static void pci_reset_scope_fill(struct pci_reset_scope *scope,
> +				 struct pci_bus *bus, struct pci_slot *slot)
> +{
> +	struct pci_dev *dev;
> +
> +	scope->buses[scope->nr_buses++] =3D pci_bus_get(bus);
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (pci_dev_in_reset_slot(dev, slot))
> +			scope->devices[scope->nr_devices++] =3D dev;
> +		if (pci_dev_in_reset_slot(dev, slot) && dev->subordinate)
> +			pci_reset_scope_fill(scope, dev->subordinate, NULL);
> +	}
> +}
> +
> +static int pci_reset_scope_capture(struct pci_reset_scope *scope,
> +				   struct pci_bus *bus, struct pci_slot *slot)
> +{
> +	unsigned int count =3D pci_reset_scope_count(bus, slot);
> +
> +	scope->root =3D bus;
> +	scope->devices =3D kcalloc(count, sizeof(*scope->devices), GFP_KERNEL);
> +	scope->buses =3D kcalloc(count, sizeof(*scope->buses), GFP_KERNEL);
> +	if (!scope->devices || !scope->buses)
> +		return -ENOMEM;
> +	pci_reset_scope_fill(scope, bus, slot);
> +	return 0;
> +}

[Severity: Medium]
Can unsynchronized dev->slot changes between pci_slot_trylock() and
pci_reset_scope_fill() leak device locks and pci_dev references?

pci_try_reset_slot_locked() calls pci_slot_trylock() and
pci_reset_scope_capture() holding only down_read(&pci_bus_sem), without
pci_slot_mutex.  Meanwhile, pci_create_slot() and pci_slot_release() mutate
dev->slot under pci_slot_mutex and shared down_read(&pci_bus_sem), for
example when a coexisting slot_nr=3D0 driver such as asus-wmi registers or
deregisters on a bus that also has a PCI_SLOT_ALL_DEVICES pciehp slot.

If dev->slot changes away from slot while pci_reset_scope_capture() sleeps =
in
kcalloc() (or between the two pci_dev_in_reset_slot() checks in
pci_reset_scope_fill()), an already-locked and refcounted device or its
subordinate subtree is omitted from scope->devices[].  pci_reset_scope_unlo=
ck()
then never unlocks device_lock, pci_cfg_access_lock, or drops the pci_dev
reference for those devices.

[ ... ]

> +	rc =3D -EAGAIN;
> +	if (!down_read_trylock(&pci_bus_sem))
> +		goto out_release;
> +	if (!pci_bus_reset_iommu_supported(slot->bus, slot)) {
> +		up_read(&pci_bus_sem);
> +		rc =3D -EOPNOTSUPP;
> +		goto out_release;
> +	}
> +	if (!pci_reset_scope_matches_top(&scope, slot->bus, slot)) {
> +		up_read(&pci_bus_sem);
> +		rc =3D -EAGAIN;
> +		goto out_release;
> +	}
> +
> +	pci_slot_save_and_disable_locked(slot);
> +	rc =3D pci_bus_reset_iommu_prepare(slot->bus, slot, &last);
> +	do_iommu =3D last;
> +	if (!rc) {
> +		might_sleep();
> +		rc =3D pci_reset_hotplug_slot_locked(hotplug, PCI_RESET_DO_RESET,
> +						   true);
> +	}
> +	pci_slot_restore_locked(slot, last, &do_iommu);
> +	up_read(&pci_bus_sem);

[Severity: Medium]
What happens if dev->slot changes between pci_bus_reset_iommu_prepare() and
pci_slot_restore_locked() while the physical reset sleeps?

Because pci_try_reset_slot_locked() never holds pci_slot_mutex and re-walks
slot->bus->devices filtering by live dev->slot in every pass instead of
iterating over the captured scope, a concurrent pci_create_slot() or
pci_slot_release() under shared down_read(&pci_bus_sem) can change dev->slot
away from slot during the sleeping reset.

pci_slot_restore_locked() then skips the prepared device, leaving its PCI
config space disabled and its IOMMU permanently parked in the blocking doma=
in
with leaked gdev->reset_depth and group->recovery_cnt.  If prepare failed
partway through and the skipped device was last, *do_iommu is never cleared,
causing subsequent unprepared devices to call pci_dev_reset_iommu_done() and
hit WARN_ON(gdev->reset_depth =3D=3D 0).

[Severity: High]
Does holding pci_bus_sem across pci_reset_hotplug_slot_locked() create an
ABBA deadlock with pciehp's ctrl->reset_lock?

CPU0                              CPU1
----                              ----
down_read(&pci_bus_sem)
                                  down_read(&ctrl->reset_lock)
down_write(&ctrl->reset_lock)
                                  down_write(&pci_bus_sem)

 *** DEADLOCK ***

CPU0: pci_try_reset_slot_locked() -> pci_reset_hotplug_slot_locked() ->
      pciehp_reset_slot()
CPU1: pciehp_ist() -> pciehp_handle_presence_or_link_change() ->
      pciehp_configure_device() -> pci_scan_slot() -> pci_device_add()

Using down_read_trylock(&pci_bus_sem) does not avoid this cycle because CPU0
can succeed before CPU1 reaches pci_device_add().

[ ... ]

> +	rc =3D -EAGAIN;
> +	if (!down_read_trylock(&pci_bus_sem))
> +		goto out_recheck;
> +	if (!pci_bus_reset_iommu_supported(bus, NULL)) {
> +		up_read(&pci_bus_sem);
> +		rc =3D -EOPNOTSUPP;
> +		goto out_recheck;
> +	}
> +	if (!pci_reset_scope_matches_top(&scope, bus, NULL)) {
> +		up_read(&pci_bus_sem);
>  		rc =3D -EAGAIN;
> +		goto out_recheck;
> +	}
> +
> +	pci_bus_save_and_disable_locked(bus);
> +	rc =3D pci_bus_reset_iommu_prepare(bus, NULL, &last);
> +	do_iommu =3D last;
> +	if (!rc) {
> +		might_sleep();
> +		rc =3D pci_bridge_secondary_bus_reset_locked(bus->self);
> +	}
> +	pci_bus_restore_locked(bus, last, &do_iommu);
> +	up_read(&pci_bus_sem);

[Severity: High]
Can iommu_release_device() or iommu_probe_device() race with the IOMMU
prepare/reset/restore sequence in pci_try_reset_bus() and
pci_try_reset_slot_locked()?

When invoked via pci_reset_bus() (such as VFIO_DEVICE_PCI_HOT_RESET),
pci_rescan_remove_lock is not held.  Neither down_read(&pci_bus_sem) nor
device_lock() serializes against BUS_NOTIFY_REMOVED_DEVICE or
BUS_NOTIFY_ADD_DEVICE, because pci_destroy_dev() calls device_del() before
taking down_write(&pci_bus_sem) and pci_device_add() calls device_add() aft=
er
releasing it:

CPU0                              CPU1
pci_try_reset_bus()
  pci_bus_reset_iommu_prepare()
    gdev->blocked =3D true
    group->recovery_cnt++
  pci_bridge_secondary_bus_reset_locked()
    (sleeps 100ms+)
                                  pci_destroy_dev()
                                    device_del(&dev->dev)
                                      iommu_release_device()
                                        __iommu_group_remove_device()
                                          frees gdev without dec recovery_c=
nt
                                          iommu_deinit_device()
                                            <-- wrong old_domain
  pci_bus_restore_locked()
    pci_dev_reset_iommu_done()
      returns early (dev->iommu =3D=3D NULL)  <-- recovery_cnt leaked

Once group->recovery_cnt is leaked, all remaining devices in the IOMMU group
permanently fail domain and PASID attaches with -EBUSY.  In the symmetric
hot-add race, iommu_probe_device() can attach and enable ATS during the
sleeping reset and then hit WARN_ON(gdev->reset_depth =3D=3D 0) in
pci_dev_reset_iommu_done() on restore.

[Severity: Medium]
Does holding global pci_bus_sem across the sleeping bus and slot resets sta=
ll
unrelated PCI topology operations and cause spurious -EAGAIN failures?

In both pci_try_reset_bus() and pci_try_reset_slot_locked(), pci_bus_sem is
held across the physical reset and every subordinate bridge wait in
__pci_bridge_wait_for_secondary_bus(..., bus_locked=3Dtrue), which sleeps f=
or
100 ms to 60,000 ms per bridge level.  As soon as any unrelated hotplug or
SR-IOV operation queues on down_write(&pci_bus_sem), RWSEM_FLAG_WAITERS
blocks all system-wide readers and causes down_read_trylock(&pci_bus_sem) in
concurrent resets on unrelated PCI domains to fail immediately with -EAGAIN
after already running driver reset_prepare() and reset_done().

Similarly, pci_try_reset_bridge() and pci_bus_error_reset() hold the global
exclusive pci_rescan_remove_lock across the entire sleeping reset sequence,
serializing disjoint bridge resets and stalling system-wide hotplug and
rescan/remove operations.

[ ... ]

> @@ -5995,12 +6359,12 @@ int pci_bus_error_reset(struct pci_dev *bridge)
>  }
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset);
> =20
> -
>  int pci_bus_error_reset_locked(struct pci_dev *bridge)
>  {
>  	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
>  }
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
> +
>  int pci_try_reset_bridge(struct pci_dev *bridge)
>  {
>  	int rc;

[Severity: High]
Does acquiring pci_rescan_remove_lock in pci_try_reset_bridge() and
pci_bus_error_reset() (from commit "PCI: Serialize public bridge resets with
rescan/remove") deadlock with pciehp's ctrl->reset_lock?

CPU0                              CPU1
----                              ----
mutex_lock(&pci_rescan_remove_lock)
                                  down_read(&ctrl->reset_lock)
down_write(&ctrl->reset_lock)
                                  mutex_lock(&pci_rescan_remove_lock)

 *** DEADLOCK ***

CPU0: pci_try_reset_bridge() -> pci_reset_bridge() ->
      pci_try_reset_slot_locked() -> pciehp_reset_slot()
CPU1: pciehp_ist() -> pciehp_configure_device() -> pci_lock_rescan_remove()

The same deadlock occurs via pci_bus_error_reset() -> pci_slot_reset() ->
pciehp_reset_slot() and via pciehp_unconfigure_device().

[Severity: High]
Can pci_try_reset_bridge() also ABBA deadlock between sysfs kn->active and
pci_rescan_remove_lock when invoked from reset_subordinate_store()?

CPU0                              CPU1
----                              ----
kernfs_active_ref(kn)
                                  mutex_lock(&pci_rescan_remove_lock)
mutex_lock(&pci_rescan_remove_lock)
                                  kernfs_drain(kn)

 *** DEADLOCK ***

CPU0: reset_subordinate_store() -> pci_try_reset_bridge() ->
      pci_lock_rescan_remove()
CPU1: pci_stop_and_remove_bus_device() -> pci_destroy_dev() -> device_del()
      -> sysfs_remove_groups() -> kernfs_drain()

Writing to /sys/bus/pci/devices/<bridge>/reset_subordinate while the bridge
or an ancestor is being removed permanently hangs both threads and all
callers of pci_rescan_remove_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D7
