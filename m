Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622446;
	b=ejv9m12/u/qkUAZM4eavC4vIOSuLzZ1UdGg7qrF4JUlZLHN1qqgs1YQOLyvMLvCnMbb1
	 XLAS81C0j3XrGAi1dHL0OOjRKlcbXPJea/pHsnszYUIeNeZfDJ14tXU05Dgdj/qW4kfp5
	 iUN9sU/nHBMMflrZ656437MYIRf67RDyVHq42vFLx2pHfLncIveWsbxE/VVfdYd3VF/Xl
	 X11Mm4BDAVeTpVPND5gG1LdBbFfgpyZamPzPVwSw6VU0Tf+5zIUvXJ7NfcTfFNWb03PUe
	 2Sl6oPOfKSHoobaJ7jiYooYlb4gr6MhlijS4y41HLhDIjVCNOlOPMH9cmpuo2wQjTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PkuZkCZ4GQKcUgbSXxtAeTBCXSurIbD1N/Y5hMniGgY=;
	b=X/GLuRDLwW8Gg6sjpsWQ0/73viOqHXjmQKAHtuXE8zfcRa+VSCTs92Hf/r6iJwF5qtfx
	 ezAyaUtPvJy0TSXme3PP/bzkZscH2PnSCTjUpQuvgbHJwnWm3FiLNKH9xjSCU1UXTiaOR
	 coJAlbOXqWcNIQPgVd+YeiHA5tem8INURy228DRV5A1/Rc316c4rLkjOBX9Elz5SbVBy1
	 eHgjV3jquCcgGa9yP8tU6jKBc1kT5I/FaM7CvwgK+HmvdAdew8nZ2zOJyGfyDqOHP9Z8T
	 go39Ax+aRp3HBYr6jBnK6mGMj+g5DP9WB6LwfhFVm1vVrVZG+5hY1h5A1cyEb8JmyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQxCp9mi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FC5606A31F;
	Wed, 30 Dec 2026 09:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQxCp9mi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559B61F000D9;
	Wed, 30 Dec 2026 09:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622445;
	bh=PkuZkCZ4GQKcUgbSXxtAeTBCXSurIbD1N/Y5hMniGgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iQxCp9mikET5S2TRlV1kTUvk2G3+AXwBoB2zlQ7ytejD73kAtvjIbNKSmAlFYBTVU
	 A9LaohsXIIN7PFPVwh5Iv286CAXm5ISE62rQsrX+miIK2UnJJHZ2dw5fF/kmXGMgER
	 CFnj4RyO0pn9ZAUxwegEhCwcEqZa1NjMqPmsiz8Nl+xskUhQenWMQMaaIv88Sm2bwD
	 qxqYoQTqPr6+VEzW2dwZieTODrsqTfVUKX3uYn51UpLLlp5DwldqKdRuh3o4b0yY3M
	 KxLcpQdFQIaxnEkxMVHRjS5kmlKG/vwxK3XjEUUE9AKwkF7OGab1o4xdw8BiSElHmR
	 vrU4YUfWFCrRg==
Message-ID: <sashiko-outbox-292578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/9] PCI: Serialize hotplug resets and add locked bus
 wait
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <b73ab9ba9cd7aac953ab50dd2ebb8f4b9397b369.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <b73ab9ba9cd7aac953ab50dd2ebb8f4b9397b369.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:20:44 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] PCI: AB-BA deadlock between slot->reset_lock and pciehp
  ctrl->reset_lock
- [Medium] PCI: pciehp: delayed disconnected marking in
  pciehp_unconfigure_device()
- [Medium] PCI: pciehp: duplicate link wait sleeps under global
  pci_rescan_remove_lock
- [Medium] pci: bus-locked reset holds pci_bus_sem across long waits
- [Medium] pci: exclusive slot->reset_lock breaks -EAGAIN try-resets and
  blocks probes
- [Low] PCI: commit message omits undisclosed pciehp locking and pnv_php
  errno changes
- [Low] pci: pci_slot_reset() passes bus_locked=3Dfalse while holding
  pci_bus_sem
- [Low] pci: unused pci_power_up_locked() helper added with no callers
- [Low] pci: missing Fixes trailer for hotplug slot reset vs destruction
  race
- [Low] pci: exported pci_bridge_secondary_bus_reset_locked() missing
  from pci.h
--

commit d2bae5fd8f643ae628b71d572b9f4dc96664233e
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> PCI: Serialize hotplug resets and add locked bus wait
>
> Hotplug slot destruction can clear the callback and free driver state
> while a reset is probing or executing. Keep reset_lock in the
> kobject-managed PCI slot, retain the module and callback under
> pci_slot_mutex, and hold them until the callback completes.
>
> Split secondary-bus waiting, power-up and link retraining into locked and
> public variants so paths that already hold pci_bus_sem do not recursively
> acquire it. Cover target-speed changes and retrain rollback, and return
> -EAGAIN on hotplug lock contention where waiting could invert the lock
> order.
>
> Pass the lock context through hotplug reset callbacks and update all
> in-tree implementations atomically.
>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

[Severity: Low]
Does the commit message omit several material locking and behavioral changes
bundled in this diff?

Without mention in the commit message, the patch introduces
pciehp_lock_rescan_remove() to drop and reacquire ctrl->reset_lock around
pci_lock_rescan_remove(), adds a second link-status wait and power-fault
check in pciehp_configure_device() under pci_rescan_remove_lock, moves
pci_dev_set_disconnected marking after pciehp_lock_rescan_remove() in
pciehp_unconfigure_device(), and changes pnv_php_reset_slot() to return
-ENOTTY instead of 1 when probing a bridgeless slot.  These changes should
either be split into separate commits or described here.

[Severity: Low]
This fixes a pre-existing race between hotplug slot destruction and in-flig=
ht
slot resets.  Should this include:

  Fixes: 608c388122c7 ("PCI: Add slot reset option to pci_dev_reset()")

[ ... ]

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..5d72bc8eb0f1d 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c

[ ... ]

> @@ -33,11 +41,22 @@ int pciehp_configure_device(struct controller *ctrl)
>  {
>  	struct pci_dev *dev;
>  	struct pci_dev *bridge =3D ctrl->pcie->port;
> -	struct pci_bus *parent =3D bridge->subordinate;
> +	struct pci_bus *parent;
>  	int num, ret =3D 0;
> =20
> -	pci_lock_rescan_remove();
> +	pciehp_lock_rescan_remove(ctrl);
> =20
> +	/* Preserve hotplug events that arrived during the lock handoff. */
> +	ret =3D pciehp_check_link_status(ctrl, false);
> +	if (ret)
> +		goto out;
> +	if (ctrl->power_fault_detected || pciehp_query_power_fault(ctrl)) {
> +		ctrl_err(ctrl, "Slot(%s): Power fault\n", slot_name(ctrl));
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: Medium]
Does calling pciehp_check_link_status() a second time here introduce
mandatory sleeps under the global pci_rescan_remove_lock?

board_added() already runs pciehp_check_link_status(ctrl, true) before
calling pciehp_configure_device().  Calling it again unconditionally enters
pcie_wait_for_link(), which sleeps at least 120 ms when
link_active_reporting is set (or 1100 ms without it), and up to several
seconds on a link flap or unplug.  Holding pci_rescan_remove_lock across
those sleeps serializes concurrent hot-adds across slots and stalls
unrelated PCI rescan, removal, and SR-IOV operations.

> @@ -95,17 +114,18 @@ int pciehp_configure_device(struct controller *ctrl)
>  void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
>  {
>  	struct pci_dev *dev, *temp;
> -	struct pci_bus *parent =3D ctrl->pcie->port->subordinate;
> +	struct pci_bus *parent;
>  	u16 command;
> =20
> +	pciehp_lock_rescan_remove(ctrl);
> +	parent =3D ctrl->pcie->port->subordinate;
> +
>  	ctrl_dbg(ctrl, "%s: domain:bus:dev =3D %04x:%02x:00\n",
>  		 __func__, pci_domain_nr(parent), parent->number);
> =20
>  	if (!presence)
>  		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
> =20
> -	pci_lock_rescan_remove();
> -

[Severity: Medium]
Does moving pci_walk_bus(parent, pci_dev_set_disconnected, NULL) after
pciehp_lock_rescan_remove() delay disconnected marking during surprise
removal?

If another thread holds pci_rescan_remove_lock while polling the absent
device in pci_dev_wait(), pciehp_unconfigure_device() blocks on
pci_rescan_remove_lock and cannot mark devices disconnected to abort the
up-to-60-second poll or prevent config cycles to absent hardware.  Dropping
ctrl->reset_lock beforehand also lets a concurrent pciehp_reset_slot() issue
a secondary bus reset on the already-empty slot.  Since pci_walk_bus() only
takes pci_bus_sem, marking devices disconnected before
pciehp_lock_rescan_remove() avoids this regression.

[ ... ]

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 8cfa8003565c3..e4843c43cb0f7 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -1405,6 +1423,16 @@ int pci_power_up(struct pci_dev *dev)
>  	return 0;
>  }
> =20
> +int pci_power_up(struct pci_dev *dev)
> +{
> +	return __pci_power_up(dev, false);
> +}
> +
> +int pci_power_up_locked(struct pci_dev *dev)
> +{
> +	return __pci_power_up(dev, true);
> +}

[Severity: Low]
Is pci_power_up_locked() needed here?  It is unexported, has no callers
anywhere in the tree (pci_set_full_power_state() calls __pci_power_up()
directly), and omits lockdep_assert_held(&pci_bus_sem) unlike sibling locked
helpers.

[ ... ]

> @@ -4823,20 +4866,23 @@ int pci_bridge_wait_for_secondary_bus(struct pci_=
dev *dev, char *reset_type)
>  	 * to configure the devices before OS is notified.
>  	 */
>  	if (!dev->subordinate || list_empty(&dev->subordinate->devices)) {
> -		up_read(&pci_bus_sem);
> +		if (!bus_locked)
> +			up_read(&pci_bus_sem);
>  		return 0;
>  	}
> =20
>  	/* Take d3cold_delay requirements into account */
>  	delay =3D pci_bus_max_d3cold_delay(dev->subordinate);
>  	if (!delay) {
> -		up_read(&pci_bus_sem);
> +		if (!bus_locked)
> +			up_read(&pci_bus_sem);
>  		return 0;
>  	}
> =20
>  	child =3D pci_dev_get(list_first_entry(&dev->subordinate->devices,
>  					     struct pci_dev, bus_list));
> -	up_read(&pci_bus_sem);
> +	if (!bus_locked)
> +		up_read(&pci_bus_sem);

[Severity: Medium]
Can keeping pci_bus_sem held across the reset waits in
__pci_bridge_wait_for_secondary_bus() stall PCI topology operations
system-wide?

When bus_locked is true (via pci_bridge_secondary_bus_reset_locked()),
pci_bus_sem remains held across msleep(), pcie_wait_for_link_delay(), and
pci_dev_wait() (up to 60 seconds per bridge).  Because rw_semaphore is fair,
any concurrent down_write(&pci_bus_sem) such as hot-add or device removal
blocks all subsequent down_read(&pci_bus_sem) callers across the system for
the entire wait.

Separately, pci_reset_hotplug_slot() accepts a bus_locked parameter even
though it calls pci_hotplug_reset_acquire(), which acquires pci_slot_mutex
and slot->reset_lock; passing bus_locked as true would invert pci_bus_sem
against both locks, and all callers pass false.

[ ... ]

> @@ -4975,18 +5051,61 @@ static int pci_parent_bus_reset(struct pci_dev *d=
ev, bool probe)
>  	return pci_bridge_secondary_bus_reset(dev->bus->self);
>  }
> =20
> -static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool pro=
be)
> +static struct hotplug_slot *pci_hotplug_reset_acquire(struct pci_slot *s=
lot)
>  {
> -	int rc =3D -ENOTTY;
> +	struct hotplug_slot *hotplug;
> =20
> -	if (!hotplug || !try_module_get(hotplug->owner))
> -		return rc;
> +	mutex_lock(&pci_slot_mutex);
> +	if (slot && !kobject_get_unless_zero(&slot->kobj))
> +		slot =3D NULL;
> +	mutex_unlock(&pci_slot_mutex);
> +	if (!slot)
> +		return NULL;
> +
> +	mutex_lock(&slot->reset_lock);
> +	mutex_lock(&pci_slot_mutex);
> +	hotplug =3D slot->hotplug;
> +	if (hotplug && try_module_get(hotplug->owner)) {
> +		mutex_unlock(&pci_slot_mutex);
> +		return hotplug;
> +	}

[Severity: High]
Can acquiring slot->reset_lock here cause an ABBA deadlock with pciehp's
ctrl->reset_lock?

CPU0                              CPU1
----                              ----
down_read(&ctrl->reset_lock)
                                  mutex_lock(&slot->reset_lock)
mutex_lock(&slot->reset_lock)
                                  down_write(&ctrl->reset_lock)

 *** DEADLOCK ***

CPU0: pciehp_ist() -> ... -> pciehp_configure_device() ->
      pci_scan_slot() -> pci_device_add() -> pci_init_capabilities() ->
      pci_init_reset_methods() -> pci_reset_bus_function() ->
      pci_dev_reset_slot_function() -> pci_reset_hotplug_slot() ->
      pci_hotplug_reset_acquire()
CPU1: pci_reset_function() -> ... -> pci_dev_reset_slot_function() ->
      pci_reset_hotplug_slot() -> pci_hotplug_reset_acquire() ->
      pciehp_reset_slot()

pciehp_configure_device() holds ctrl->reset_lock for reading across
pci_scan_slot(), which probes reset methods and acquires slot->reset_lock.
Meanwhile an unlocked slot reset holds slot->reset_lock while
pciehp_reset_slot() takes ctrl->reset_lock for writing.  This triggers
lockdep on routine PCIe hot-add followed by a reset, and deadlocks while
pinning pci_rescan_remove_lock if they race.

[ ... ]

> @@ -5632,21 +5751,32 @@ static void pci_slot_restore_locked(struct pci_sl=
ot *slot)
> =20
>  static int pci_slot_reset(struct pci_slot *slot, bool probe)
>  {
> +	struct hotplug_slot *hotplug;
>  	int rc;
> =20
> -	if (!slot || !pci_slot_resettable(slot))
> -		return -ENOTTY;
> -
> -	if (!probe)
> +	if (!probe) {
> +		if (!slot || !pci_slot_resettable(slot))
> +			return -ENOTTY;
>  		pci_slot_lock(slot);
> -
> -	might_sleep();
> -
> -	rc =3D pci_reset_hotplug_slot(slot->hotplug, probe);
> -
> -	if (!probe)
> +		might_sleep();
> +		rc =3D pci_reset_hotplug_slot(slot, false, false);
>  		pci_slot_unlock(slot);
> +		return rc;
> +	}
> =20
> +	hotplug =3D pci_hotplug_reset_acquire(slot);
> +	if (!hotplug)
> +		return -ENOTTY;
> +	down_read(&pci_bus_sem);
> +	if (!pci_slot_resettable(slot)) {
> +		rc =3D -ENOTTY;
> +		goto out;
> +	}
> +	might_sleep();
> +	rc =3D pci_reset_hotplug_slot_locked(hotplug, true, false);
> +out:
> +	up_read(&pci_bus_sem);
> +	pci_hotplug_reset_release(hotplug);
>  	return rc;
>  }

[Severity: Low]
Should this call pass bus_locked as true, or run after up_read(&pci_bus_sem=
)?
pci_bus_sem is held for reading here, so passing false violates the
hotplug_slot_ops.reset_slot() contract and would recursively acquire
pci_bus_sem if a probe callback inspects bus state.

[ ... ]

> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 97060012eb7f8..382c7c8bbecce 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -243,6 +243,7 @@ int pci_mmap_fits(struct pci_dev *pdev, int resno, st=
ruct vm_area_struct *vmai,
>  bool pci_reset_supported(struct pci_dev *dev);
>  void pci_init_reset_methods(struct pci_dev *dev);
>  int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
> +int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev);

[Severity: Low]
Should pci_bridge_secondary_bus_reset_locked() be declared in
include/linux/pci.h alongside pci_bridge_secondary_bus_reset()?  It is
exported via EXPORT_SYMBOL_GPL for hotplug drivers implementing
hotplug_slot_ops.reset_slot(), but declaring it only in private
drivers/pci/pci.h forces drivers/pci/hotplug/pnv_php.c to include ../pci.h
and leaves out-of-directory hotplug drivers without a public declaration.

[ ... ]

> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index 307c7cb148daf..afd4e1d965a89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -89,6 +89,7 @@ struct pci_slot {
>  	struct pci_bus		*bus;		/* Bus this slot is on */
>  	struct list_head	list;		/* Node in list of slots */
>  	struct hotplug_slot	*hotplug;	/* Hotplug info (move here) */
> +	struct mutex		reset_lock;	/* Reset vs hotplug destruction */

[Severity: Medium]
Does making slot->reset_lock an exclusive mutex break non-blocking -EAGAIN
try-resets and stall concurrent reset probes?

pci_hotplug_reset_acquire() acquires slot->reset_lock unconditionally for
both PCI_RESET_PROBE and PCI_RESET_DO_RESET, holding it across the entire
reset_slot() execution (up to 60 seconds).  Concurrent callers of
pci_try_reset_slot() or pci_reset_bus() call pci_slot_reset(slot,
PCI_RESET_PROBE) before reaching pci_slot_trylock(slot), so they now block
for the full reset duration instead of returning -EAGAIN, and read-only
probes stall behind active resets.  Using a rw_semaphore (read lock in
pci_hotplug_reset_acquire(), write lock in pci_hp_destroy()) would still
serialize against hotplug destruction without blocking probes or try-resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D3
