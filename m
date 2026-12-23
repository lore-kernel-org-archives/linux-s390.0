Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012979;
	b=nyN9RJ7i+dVZb0WPHdmNi9bI2MURUtOk0QKpoXC3baNn2DwEDZHMP5gm4QY8eHBMKCy9
	 eov8mo+4//PritR2J5y/Y5WzABgZMzqQ883NBHJoT72RR0dXq1fBzRi7n8nrsDMq6Tiy8
	 UK6+1L74qypCUzf6ncBBH9Y12N0o4qGgSvtz685Drfgk/rwgZS7VvREwHc84p0AqcIwxk
	 gbZ/COWcBMW8tRiUmeZs55jyroTYg6wwTV9Mi0S96GL7/hj7L1FtkayK+fCqNfgMbQe1J
	 7n8HMTdd2z5hgVCGd/2oQHb+jDcEnTav1IL5Na/aj0ji2Uhek2EusU8ng9AMk97Rv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kvx+mcXZIr0VxfXINqOrmgPH7mgSEGEqhLp45RkKt7s=;
	b=WSyWCLCY9Gdum2uLFU0/U55GAsIl4TH0yF7RNJ2YHDYIeNUolaiJokkQ6R/UaaNMWQgD
	 1lqmiU7hBWtXkZFTHc0990X6J2erryrqu4K1E6i94rdv7ZcdduxiM8H9i/IjOuv+GQLMx
	 +RGrKhaCZmYbzbg2sFRM7hlMm9c8GRitXvNINZIBcUG22BzrZBUzmBW9CKAZAUJS7xBft
	 RAbLmGXPdQUhw6wItYMcR8/icCe6kfLdIN4r/BvvjhKoqcOLSN+vEG0lJVOC2w8jnG6UB
	 PcJqww4PTSBlJtA0oXDo1SaPnf7c6lfgFUP40eVQOkmmLhDJO5fVTyw5PVJe7W/Lw9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fSMfCi/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B8D606A31A;
	Wed, 23 Dec 2026 08:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSMfCi/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C3B1F000D9;
	Wed, 23 Dec 2026 08:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012978;
	bh=Kvx+mcXZIr0VxfXINqOrmgPH7mgSEGEqhLp45RkKt7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fSMfCi/0/nCFnIXbwALrAfYIha0+SkkHeX+4vALmVBIROLw5qZN0Kgm0lW8xh2KEQ
	 k0sEwsax849h3NZWUwHScgVCYE+kzJF+x6Cijl8CU941lOFvVE9MaQiOkumssjzAHq
	 PP9byw8SEb/DOHOJDipiQCbOkj+2Ll9VNyfz6EWZqEeyAMAifrnacaJYbmoUrMosKi
	 WhzGGxIotQ5KGhtm0b+nI1JDX0G7uFoFiD4QXR14jZQPhKi6R1gmsn2WbJgHGDjiO+
	 mm1IffeFLT0QRSamKEpvc1490EI6pnyucTa8NCfS0xWJkE+BOH1krkgGPiup0Jpn8f
	 XoEXPVgTEvM0Q==
Message-ID: <sashiko-outbox-285759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] PCI: Serialize hotplug resets and add locked bus
 wait
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-4-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-4-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:02:57 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] PCI: recursive pci_bus_sem read lock in
  __pci_bridge_wait_for_secondary_bus()
- [High] PCI: lock inversion between pci_bus_sem and ctrl->reset_lock on
  locked reset
- [High] PCI: AB-BA deadlock between hotplug reset_lock and pciehp
  ctrl->reset_lock
- [High] pci: AB-BA deadlock on pci_bus_sem and reset_lock in
  pciehp_reset_slot()
- [High] pci: nesting hotplug reset_lock under pci_slot_mutex stalls PCI
  globally
- [Medium] pci: bus_locked secondary-bus reset holds pci_bus_sem across
  long waits
- [Medium] PCI: use-after-free of hotplug->reset_lock in
  pci_hotplug_reset_release()
- [Low] PCI: pci_slot_reset() passes bus_locked=3Dfalse while holding
  pci_bus_sem
- [Low] PCI: unchecked kobject_get() on dying slot in
  pci_dev_reset_slot_function()
- [Low] PCI: missing Fixes trailer for hotplug slot reset vs destroy
  race
- [Low] pci: struct hotplug_slot missing reset_lock kernel-doc and
  misplaced
- [Low] pci: exported pci_bridge_secondary_bus_reset_locked() missing
  from pci.h
--

commit 264c24ff968133902f8ffb6cafdae54e300483e7
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> PCI: Serialize hotplug resets and add locked bus wait
>
> Hotplug slot destruction can clear the callback and free driver state
> while a reset is probing or executing. Add a per-slot reset_lock, retain
> the module and callback under pci_slot_mutex, and hold them until the
> callback completes.
>
> Split secondary-bus waiting into locked and public variants so reset
> paths that already hold pci_bus_sem do not recursively acquire it. Pass
> the lock context through hotplug reset callbacks and update all in-tree
> implementations atomically.
>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

[Severity: Low]
This fixes a pre-existing race between hotplug slot destruction and reset
probing or execution.  Should this include:

  Fixes: 608c388122c7 ("PCI: Add slot reset option to pci_dev_reset()")

[ ... ]

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 4c62140a3cb44..eff219373884e 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c
> @@ -936,7 +936,8 @@ int pciehp_slot_reset(struct pcie_device *dev)
>   * momentarily, if we see that they could interfere. Also, clear any spu=
rious
>   * events after.
>   */
> -int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
> +int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe,
> +		      bool bus_locked)
>  {
>  	struct controller *ctrl =3D to_ctrl(hotplug_slot);
>  	struct pci_dev *pdev =3D ctrl_dev(ctrl);
> @@ -949,7 +950,10 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_s=
lot, bool probe)
> =20
>  	pci_hp_ignore_link_change(pdev);
> =20
> -	rc =3D pci_bridge_secondary_bus_reset(ctrl->pcie->port);
> +	if (bus_locked)
> +		rc =3D pci_bridge_secondary_bus_reset_locked(ctrl->pcie->port);
> +	else
> +		rc =3D pci_bridge_secondary_bus_reset(ctrl->pcie->port);
> =20
>  	pci_hp_unignore_link_change(pdev);

[Severity: High]
Can calling pciehp_reset_slot() with bus_locked set to true cause an ABBA
deadlock between pci_bus_sem and ctrl->reset_lock?

CPU0                              CPU1
----                              ----
down_read(&pci_bus_sem)
                                  down_read(&ctrl->reset_lock)
down_write(&ctrl->reset_lock)
                                  down_write(&pci_bus_sem)

 *** DEADLOCK ***

CPU0: pci_reset_hotplug_slot_locked(..., true) -> pciehp_reset_slot()
CPU1: pciehp_ist() -> pciehp_configure_device() -> pci_scan_slot() ->
      pci_device_add()

This permanently hangs PCI hotplug enumeration and slot resets.
Separately, pci_reset_hotplug_slot() accepts bus_locked while calling
pci_hotplug_reset_acquire(), which would also invert pci_bus_sem against
pci_slot_mutex and hotplug->reset_lock if called with bus_locked true.

[ ... ]

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 4771a863a5507..ce385c9b0478c 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -4823,20 +4827,23 @@ int pci_bridge_wait_for_secondary_bus(struct pci_=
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
Does keeping pci_bus_sem held when bus_locked is true stall PCI topology
updates and readers system-wide for up to 60 seconds?

The unlocked path drops pci_bus_sem right after taking a reference on
child, before sleeping in msleep(), pcie_wait_for_link_delay(), and
pci_dev_wait() (which polls up to PCIE_RESET_READY_POLL_MS).  Holding the
global read lock across those waits blocks down_write(&pci_bus_sem) in
pci_device_add() and pci_destroy_dev(), and because rw_semaphore is fair,
blocks all subsequent readers behind a queued writer.

Separately, pci_reset_hotplug_slot() takes a bus_locked parameter that no
caller sets to true and that would invert pci_bus_sem against
pci_slot_mutex and hotplug->reset_lock if used; that parameter can be
dropped.

[ ... ]

> @@ -4957,6 +4976,19 @@ int pci_bridge_secondary_bus_reset(struct pci_dev =
*dev)
>  }
>  EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset);
> =20
> +int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev)
> +{
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +	if (!dev->block_cfg_access)
> +		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
> +			      __builtin_return_address(0));
> +	pcibios_reset_secondary_bus(dev);
> +
> +	return pci_bridge_wait_for_secondary_bus_locked(dev, "bus reset");
> +}
> +EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset_locked);

[Severity: High]
Can pci_bridge_secondary_bus_reset_locked() recursively acquire
pci_bus_sem for reading and self-deadlock?

When bus_locked is true, __pci_bridge_wait_for_secondary_bus() keeps
pci_bus_sem held across pcie_wait_for_link_delay() and pci_dev_wait().
If link training times out or device readiness exceeds PCI_RESET_WAIT,
both call pcie_failed_link_retrain() -> pcie_set_target_speed() ->
pcie_bwctrl_select_speed(), which unconditionally takes
down_read(&pci_bus_sem) because dev->subordinate is non-NULL.

Because rw_semaphore is not recursive, this triggers a lockdep splat and
deadlocks whenever a writer is queued on pci_bus_sem.

[ ... ]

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
> -
> -	if (hotplug->ops->reset_slot)
> -		rc =3D hotplug->ops->reset_slot(hotplug, probe);
> +	mutex_lock(&pci_slot_mutex);
> +	hotplug =3D slot ? slot->hotplug : NULL;
> +	if (hotplug) {
> +		mutex_lock(&hotplug->reset_lock);
> +		if (!try_module_get(hotplug->owner)) {
> +			mutex_unlock(&hotplug->reset_lock);
> +			hotplug =3D NULL;
> +		}
> +	}
> +	mutex_unlock(&pci_slot_mutex);
> +	return hotplug;
> +}

[Severity: High]
Does acquiring hotplug->reset_lock under pci_slot_mutex introduce an ABBA
deadlock with pciehp's ctrl->reset_lock?

CPU0                              CPU1
----                              ----
lock(&pci_slot_mutex)
lock(&hotplug->reset_lock)
unlock(&pci_slot_mutex)
                                  down_read(&ctrl->reset_lock)
down_write(&ctrl->reset_lock)
                                  lock(&pci_slot_mutex)
                                  lock(&hotplug->reset_lock)

 *** DEADLOCK ***

CPU0: pci_reset_hotplug_slot() -> pci_hotplug_reset_acquire() ->
      pciehp_reset_slot()
CPU1: pciehp_ist() -> pciehp_configure_device() -> pci_scan_slot() ->
      pci_device_add() -> pci_init_reset_methods() ->
      pci_dev_reset_slot_function() -> pci_hotplug_reset_acquire()

pciehp_configure_device() also acquires pci_slot_mutex earlier in
pci_setup_device() -> pci_dev_assign_slot() while holding
ctrl->reset_lock, forming a three-lock cycle with pci_slot_mutex as well.
Either path permanently hangs PCI hotplug enumeration and slot resets.

[Severity: High]
Can nesting hotplug->reset_lock under pci_slot_mutex stall global PCI slot
operations for up to 60 seconds?

A resetting thread holds hotplug->reset_lock across the entire
reset_slot() callback, including multi-second waits in
__pci_bridge_wait_for_secondary_bus().  If another thread calls
pci_hotplug_reset_acquire() (for example via
VFIO_DEVICE_GET_PCI_HOT_RESET_INFO -> pci_probe_reset_slot()) or
pci_hp_destroy() on the same slot, it sleeps on hotplug->reset_lock while
holding global pci_slot_mutex.

That blocks unrelated slot creation, destruction, enumeration, and
pci_dev_reset_slot_function() calls, and can be triggered by an
unprivileged user with a delegated VFIO device.  Moving reset_lock onto
the kobject-refcounted struct pci_slot so it can be acquired after
dropping pci_slot_mutex would avoid holding the global mutex across the
wait.

> +static void pci_hotplug_reset_release(struct hotplug_slot *hotplug)
> +{
>  	module_put(hotplug->owner);
> +	mutex_unlock(&hotplug->reset_lock);
> +}

[Severity: Medium]
Can pci_hotplug_reset_release() trigger a use-after-free on
hotplug->reset_lock when racing with pci_hp_destroy()?

CPU0                              CPU1
pci_hotplug_reset_release()       pci_hp_destroy()
  module_put(hotplug->owner)        mutex_lock(&pci_slot_mutex)
  mutex_unlock(&hotplug->reset_lock)
    __mutex_unlock_slowpath()
      /* clears lock->owner */
                                    mutex_lock(&slot->reset_lock)
                                    slot->pci_slot =3D NULL
                                    pci_slot->hotplug =3D NULL
                                    mutex_unlock(&slot->reset_lock)
                                    mutex_unlock(&pci_slot_mutex)
                                  pciehp_remove()
                                    kfree(ctrl)
      raw_spin_lock(&lock->wait_lock)  <-- use-after-free

__mutex_unlock_slowpath() clears lock->owner before taking
lock->wait_lock, so a waiter in pci_hp_destroy() can acquire and release
slot->reset_lock and return to pciehp_remove(), which frees the enclosing
struct controller while mutex_unlock() is still accessing the mutex.
Calling module_put() before mutex_unlock() also allows a concurrent module
unload to enter pci_hp_destroy() and free the slot before the unlock
finishes.  A mutex cannot serve as its own destruction barrier without an
external reference keeping struct hotplug_slot alive until mutex_unlock()
returns.

[ ... ]

>  static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
>  {
> -	if (dev->subordinate || !dev->slot ||
> -	    dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
> -	    (dev->multifunction && !dev->slot->per_func_slot))
> -		return -ENOTTY;
> +	struct pci_slot *slot;
> +	int rc;
> =20
> -	return pci_reset_hotplug_slot(dev->slot->hotplug, probe);
> +	mutex_lock(&pci_slot_mutex);
> +	slot =3D dev->slot;
> +	if (slot)
> +		kobject_get(&slot->kobj);
> +	mutex_unlock(&pci_slot_mutex);

[Severity: Low]
Should this use kobject_get_unless_zero(&slot->kobj) instead of
kobject_get()?

Under CONFIG_DEBUG_KOBJECT_RELEASE, pci_destroy_slot() drops the last
reference and releases pci_slot_mutex while kobject_release() defers
pci_slot_release() (which clears dev->slot and frees slot) to delayed
work.  An unconditional kobject_get() then warns on a zero refcount and
leaves slot exposed to a delayed use-after-free.

[ ... ]

> @@ -5617,21 +5694,32 @@ static void pci_slot_restore_locked(struct pci_sl=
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
Should pci_reset_hotplug_slot_locked() be called with bus_locked set to
true here (or moved outside pci_bus_sem)?

pci_bus_sem is held for reading across this call, which contradicts the
documented hotplug_slot_ops::reset_slot contract and would cause a
recursive down_read(&pci_bus_sem) for any callback that inspects bus
state during probe.

[ ... ]

> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 97060012eb7f8..cfb110832baf9 100644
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
include/linux/pci.h alongside pci_bridge_secondary_bus_reset()?

It is exported with EXPORT_SYMBOL_GPL() for hotplug drivers implementing
hotplug_slot_ops::reset_slot(), and keeping its prototype in private
drivers/pci/pci.h forced drivers/pci/hotplug/pnv_php.c to add
#include "../pci.h" and prevents drivers outside drivers/pci/ from using
it.

> diff --git a/include/linux/pci_hotplug.h b/include/linux/pci_hotplug.h
> index ddf79641917f0..ab2301815e427 100644
> --- a/include/linux/pci_hotplug.h
> +++ b/include/linux/pci_hotplug.h
> @@ -29,6 +29,7 @@
>   * @reset_slot: Optional interface to allow override of a bus reset for =
the
>   *	slot for cases where a secondary bus reset can result in spurious
>   *	hotplug events or where a slot can be reset independent of the bus.
> + *	If @bus_locked is true, the caller holds pci_bus_sem for reading.

[Severity: High]
Is the bus_locked =3D true contract for hotplug_slot_ops::reset_slot()
incompatible with pciehp's locking?

Calling reset_slot() with pci_bus_sem held for reading makes
pciehp_reset_slot() take down_write_nested(&ctrl->reset_lock, ...) under
pci_bus_sem, whereas pciehp_ist() holds down_read_nested(&ctrl->reset_lock,
...) across board_added() -> pciehp_configure_device() -> pci_scan_slot()
-> pci_device_add() -> down_write(&pci_bus_sem).

Because board_added() sleeps across power-on and link training with
ctrl->reset_lock held and pci_bus_sem free, a concurrent pci_reset_bus()
(reachable via VFIO_DEVICE_PCI_HOT_RESET) can take pci_bus_sem for reading
and block on ctrl->reset_lock, permanently deadlocking both threads and
stalling PCI enumeration system-wide.

> @@ -56,6 +58,7 @@ struct hotplug_slot_ops {
>   */
>  struct hotplug_slot {
>  	const struct hotplug_slot_ops	*ops;
> +	struct mutex reset_lock;
> =20
>  	/* Variables below this are for use only by the hotplug pci core. */
>  	struct pci_slot			*pci_slot;

[Severity: Low]
struct hotplug_slot has a kernel-doc comment that does not describe
@reset_lock, which will trigger a W=3D1 kernel-doc warning.  Since
reset_lock is only used by the PCI hotplug core, should it also be moved
below the core-only comment divider?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D3
