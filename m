Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012676;
	b=jM4q8NUBI/7+VCSgc0LjbLSBGbAWSApM0tSZnYiqvhv9RhsbGk0o4xhbZCcaHSbGZcYM
	 B2yzXehEMCY6NUlaO0Z/BMZvt8xC0W2m1QzYZjkLvbl4xwq556OFpCZXB9Gb5kjxGBw/P
	 IoznvNCawLDZcGg9kg7Ku8VkuO06MAwsU1ZLJrAxxaH+4YWHjWNcImbSWx5I6SDausxno
	 zePOMTMEd+npKOr4VL+WPdkCyZKlhq7UzokHyogii7/MumFqbWiewcAUSQoHSB3APIwP2
	 2qiOdgAjurSTOM5aBf786nJoxdH1GTAViZgNJV+OTly5s9m+l3cqDyMPyF+Zp/lXE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+tERfOpT5h6MvTZp1Ebvm+fC2buorcGSexx4BhPmn7U=;
	b=ic2TkdMDnjgHKsESGulw7YHA/O+t/fHH6xeul18VfgEtvppndL/EtHBI4PnMpup06bKb
	 psG3m11ZElbs6zrahOWCDY8OUxWTBDZINQFZN94yaABN2JvO021kl1GfU+tJFi/zcyiCz
	 Orb+RRbhWA0v7tw2WVub7m+VDf7QFiDMZ8keQNDxEHyLO5/THFzfo+VUSOlBUWkWCrfhX
	 pfFMs34/ZhhbwvNL0WR+0JQvexh2vAseegKKd9KfxTaqfrhjSdaCLC+VjQKJmobuySlnY
	 92aHLe4+t1yRLuaYV0zgCgTGJju9wtnRSuV8JKiGF9eQyaCp5w+ZKolVa5h8Qz1QQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWRkbgTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE3606A31A;
	Wed, 23 Dec 2026 07:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWRkbgTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF4F1F000E4;
	Wed, 23 Dec 2026 07:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012676;
	bh=+tERfOpT5h6MvTZp1Ebvm+fC2buorcGSexx4BhPmn7U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWRkbgTwpY2VwrihAYDJsbeQY9mVZwPOC+vPQKOSGqY2gVdACk++CMgdbtNt2vIMI
	 nOzhQ++how3aGcjZa3SMaIUePiR3a33HZvPJW3l1Yll/Q1fySsB4eW50zcUKwKtOVZ
	 zi2POn+r5idSMhNfM493LxYHLcsGOtjFZwbhYcrYyqv4lopKkgjlE3YeIGmfb0ivj2
	 upbBfyek6rbf4/FXVfpd4sRkZgkcYH74asDOPEJ8TEzwhecb3TKako7nSzd/kGIveU
	 ExYHt4hgYBd2sc9BhAnHKV5hFb4bco9otlqnRuJJGKDTSQFxD4/JeD56V43siNnsEd
	 xDI0RqKdnAA+w==
Message-ID: <sashiko-outbox-285748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] PCI: Serialize public bridge resets with
 rescan/remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-7-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-7-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 07:57:55 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] pci: AB-BA deadlock between pci_rescan_remove_lock and pciehp
  reset_lock
- [High] pci: AB-BA deadlock between sysfs reset_subordinate and
  pci_rescan_remove_lock
- [High] pci: deadlock between aer_isr() and Root Port removal in
  pci_bus_error_reset()
- [High] pci: AB-BA deadlock between pci_rescan_remove_lock and
  device_lock on reset
- [High] pci: AB-BA deadlock between pci_rescan_remove_lock and pciehp
  ctrl->reset_lock
- [High] pci: holding pci_rescan_remove_lock across 60s reset polling
  stalls all PCI
- [Low] pci: missing locking documentation on exported
  pci_bus_error_reset_locked()
--

commit 696effb237c9ae393652aa177ca92506faa40bd5
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Serialize public bridge resets with rescan/remove

This patch requires callers of pci_reset_bridge() to hold
pci_rescan_remove_lock and acquires it in pci_bus_error_reset() and
pci_try_reset_bridge().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index ce385c9b0478c..a1119444239d7 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5905,6 +5905,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
>   * This function will first try to reset the slots on this bus if the me=
thod is
>   * available. If slot reset is not available, this will fall back to a
>   * secondary bus reset.
> + *
> + * Context: The caller must hold pci_rescan_remove_lock.
>   */
>  static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
>  {
> @@ -5914,6 +5916,7 @@ static int pci_reset_bridge(struct pci_dev *bridge,=
 bool restore)
>  	unsigned int nr_slots =3D 0, i;
>  	int ret =3D 0;
> =20
> +	lockdep_assert_held(&pci_rescan_remove_lock);
>  	bus =3D pci_bus_get(bridge->subordinate);
>  	if (!bus)
>  		return -ENOTTY;

[Severity: High]
Can requiring pci_rescan_remove_lock across pci_reset_bridge() cause an ABBA
deadlock with pciehp's ctrl->reset_lock?

CPU0                              CPU1
----                              ----
down_read(&ctrl->reset_lock)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  down_write(&ctrl->reset_lock)

 *** DEADLOCK ***

CPU0: pciehp_ist() -> pciehp_handle_presence_or_link_change() ->
      pciehp_enable_slot() -> board_added() -> pciehp_configure_device()
CPU1: aer_root_reset() -> pci_bus_error_reset() -> pci_reset_bridge() ->
      pci_slot_reset_ref() -> ... -> pciehp_reset_slot()

When a fatal AER error or bridge reset coincides with a pciehp hotplug even=
t,
this permanently wedges both the hotplug interrupt thread and the global
pci_rescan_remove_lock, blocking all subsequent PCI hotplug, rescan, remova=
l,
and error recovery system-wide.

> @@ -5983,7 +5986,12 @@ static int pci_reset_bridge(struct pci_dev *bridge=
, bool restore)
>   */
>  int pci_bus_error_reset(struct pci_dev *bridge)
>  {
> -	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
> +	int rc;
> +
> +	pci_lock_rescan_remove();
> +	rc =3D pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
> +	pci_unlock_rescan_remove();
> +	return rc;
>  }
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset);

[Severity: High]
Can acquiring pci_rescan_remove_lock in pci_bus_error_reset() deadlock
aer_isr() against Root Port removal?

CPU0                              CPU1
----                              ----
pci_stop_and_remove_bus_device_locked()
  pci_lock_rescan_remove()
                                  aer_isr()
                                    ... -> aer_root_reset()
                                      pci_bus_error_reset()
                                        pci_lock_rescan_remove()
                                          <-- waits for CPU0
  pcie_portdrv_remove()
    pcie_port_device_remove()
      device_unregister() (AER)
        devm_irq_release()
          free_irq()
            kthread_stop_put()    <-- waits for aer_isr() on CPU1

aer_probe() registers aer_isr() with devm_request_threaded_irq(), so
unbinding the AER port service device during Root Port or ancestor bridge
removal waits synchronously for aer_isr() to exit while holding
pci_rescan_remove_lock.  An uncorrectable AER error racing with removal
wedges both threads and holds pci_rescan_remove_lock forever.

[Severity: High]
Can pci_bus_error_reset() also ABBA deadlock with sriov_numvfs_store() on
device_lock?

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: sriov_numvfs_store() -> device_lock(&pdev->dev) ->
      pci_lock_rescan_remove()
CPU1: aer_root_reset() -> pci_bus_error_reset() -> pci_reset_bridge() ->
      ... -> __pci_bus_lock() -> pci_dev_lock()

With PCI_RESET_NO_RESTORE, pci_reset_bridge() uses blocking pci_slot_lock()
or pci_bus_lock(), which takes device_lock(&dev->dev) on subordinate devices
while holding pci_rescan_remove_lock.  Concurrent SR-IOV VF configuration on
a subordinate PF wedges both tasks and pci_rescan_remove_lock, and lockdep
will not report it because dev->mutex uses lockdep_set_novalidate_class().

[Severity: High]
Does the pci_rescan_remove_lock / ctrl->reset_lock inversion in
pci_bus_error_reset() expose a guest-to-host denial of service on
VFIO-assigned devices?

A guest with a VFIO-assigned PCIe device under a hotplug-capable port can
trigger AER recovery into pci_bus_error_reset() -> pci_reset_bridge() ->
pciehp_reset_slot(), taking down_write_nested(&ctrl->reset_lock, ctrl->dept=
h)
while holding pci_rescan_remove_lock.  Racing with pciehp_ist() in
pciehp_configure_device() or pciehp_unconfigure_device() permanently wedges
PCIe hotplug and host-wide PCI topology operations.

[Severity: High]
Does holding pci_rescan_remove_lock across the entire reset in
pci_bus_error_reset() and pci_try_reset_bridge() stall all PCI topology
operations during hardware reset waits?

Inside pci_reset_bridge(), bridge->subordinate is already captured with
pci_bus_get() and bus->slots is snapshotted with kobject_get() under
pci_slot_mutex, yet pci_rescan_remove_lock stays held across
__pci_bridge_wait_for_secondary_bus() and pci_dev_wait(), which can poll for
up to PCIE_RESET_READY_POLL_MS (60 seconds) per unresponsive device.

On PowerNV, an unprivileged VFIO user can invoke ioctl(VFIO_EEH_PE_OP) with
VFIO_EEH_PE_RESET_HOT -> eeh_pe_reset() -> pnv_eeh_reset() ->
pci_bus_error_reset(), letting a guest repeatedly stall unrelated hotplug,
SR-IOV, rescan/remove, and error recovery host-wide.  Concurrent sysfs
reset_subordinate writes across multiple bridges also serialize behind this
global lock.

> @@ -5995,7 +6003,12 @@ int pci_bus_error_reset_locked(struct pci_dev *bri=
dge)
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);

[Severity: Low]
Now that pci_reset_bridge() asserts pci_rescan_remove_lock is held, should
the exported pci_bus_error_reset_locked() have a kernel-doc comment stating
that callers must hold pci_rescan_remove_lock?

Sibling _locked() helpers in drivers/pci/ use different locking contracts
(for example, pci_reset_function_locked() expects device_lock while
pci_stop_and_remove_bus_device_locked() acquires pci_rescan_remove_lock
internally), so documenting the precondition on pci_bus_error_reset_locked()
helps prevent caller misuse.

>  int pci_try_reset_bridge(struct pci_dev *bridge)
>  {
> -	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
> +	int rc;
> +
> +	pci_lock_rescan_remove();
> +	rc =3D pci_reset_bridge(bridge, PCI_RESET_RESTORE);
> +	pci_unlock_rescan_remove();
> +	return rc;
>  }

[Severity: High]
Can acquiring pci_rescan_remove_lock in pci_try_reset_bridge() ABBA deadlock
sysfs reset_subordinate writes with device removal?

CPU0                              CPU1
----                              ----
kn->active (reset_subordinate)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  kernfs_drain(reset_subordinate)

 *** DEADLOCK ***

CPU0: reset_subordinate_store() -> pci_try_reset_bridge() ->
      pci_lock_rescan_remove()
CPU1: pci_stop_and_remove_bus_device_locked() -> pci_destroy_dev() ->
      device_del() -> device_remove_groups() -> kernfs_remove()

reset_subordinate_store() invokes pci_try_reset_bridge() while kernfs holds
kn->active for dev_attr_reset_subordinate (without
sysfs_break_active_protection()), whereas removing the bridge or an ancestor
holds pci_rescan_remove_lock across device_del() and blocks in
kernfs_drain().  Blocking unconditionally on pci_rescan_remove_lock also
undermines the non-blocking try-reset semantics of pci_try_reset_bridge().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D6
