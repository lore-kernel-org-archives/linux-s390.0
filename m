Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012815;
	b=HFvsRYOwzsmG42x60vltw8jez0JqiYaPYAKohdGbHz4mJffUDRtv7yk/69fhvmF6YJpK
	 t4kFhbvx1vzIoAd/RqxPTkWAoRi6r1mBLvxjEJKOjHhiMBHOEskUbLOOfHzvgnCw+3L9u
	 N1pSGPa81ec2Jvc7naQtOHdI4WGgOkwIWTg7KWF2KiSvPQE93AsynhP4RJuXcwyzVyI9j
	 lvyHNlFkrxJQLMQuQ95guBKKTdlLBhEjA8zYO+Q/dHMMg3k2SI6oZxRNJMiYe/Bk5BPPE
	 e6ZlFPO18eZuG5cdGBVqF8VbSvBcyT0oR5ulZWm+Z3LapcMN6jvCboHzjzI0UB09QIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mnf7S7XC/KbtqrG63NiMMxHn7zNRtXT+6Oi5qQaXzRg=;
	b=eMWvyn8yYndaLyVfXO3Lylc499fyba7K/3POwr2QwZz0RX2RGmD4DnITKUR1Mgqr1NgV
	 zyYtfhxCNZ+7wO2VpFf78dAwyyZ49EqvXxoU36/CJcXAOYZnsc/TDuiJ+ctDiA5DalyVk
	 h5KnSXGkrR9wopxcpobKHY06A14d5a0sdiJJUBim4NIiAHeHS/b4b5isEXXSAw5FIMDRt
	 oJgv4kjUstrORcyvEF79OI0K9i/9/hW9fRX4luPpIizb8vCpoODMstJuEZeINA5bH55hT
	 LJROzp7TAyzk31GP9vVzme0biIKFw8/hsUGOX8UjtdQawiM3Tgrq5z/2SWHJ362SPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrzDn90n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B0F606A31A;
	Wed, 23 Dec 2026 08:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrzDn90n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A841F000DA;
	Wed, 23 Dec 2026 08:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012815;
	bh=mnf7S7XC/KbtqrG63NiMMxHn7zNRtXT+6Oi5qQaXzRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrzDn90nsH2ci7YOmzcq4f3mbw/8Xqa6zLDiTkRjC37XirST935L1DBZ3QvtyDAQi
	 WvD1FvYdD1sxo9A/mf2RWdcKGNofIkZvpQMPGqymLT5nG043kEDLOc0DyDeGSOGckT
	 /d8uzWc/4IJls4KuXAFiMNxJJKY+SPWPrXp7kFyFXIG8RWRC5ARmJJGD2uwQ0LZrZw
	 y0qXvGmgqmkZRlNc3BkKNiAB6V9kNnXISc8mB4Ud62FaDXvM1JgWmbzmFCd4j0BULA
	 l0vUJzM79oOyUI4cfanIN8d3RnrZg3h4smqirq7mWQA4QkNIGJq1VMkUtrYW4/kBy7
	 TfgZa1w5GtO5w==
Message-ID: <sashiko-outbox-285754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] PCI: Retain slot and bus references during
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-3-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-3-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:00:14 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pci: pci_reset_bridge() skips hotplug slot resets on
  multi-slot buses
- [Medium] pci: dropping pci_slot_mutex in pci_reset_bridge() can leak
  device_lock
- [Low] pci: unconditional kobject_get() on pci_slot fails under
  DEBUG_KOBJECT_RELEASE
- [Low] pci: redundant slot refcount churn and duplicate cleanup in
  pci_reset_bridge()
- [Low] pci: missing put helper and kernel-doc for
  pci_probe_reset_dev_slot()
- [Low] pci: duplicated slot put code and redundant refcount wrappers in
  pci.c
--

commit ffb05f7c18599a37f12e7f4cb70d7c064cda4a42
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Retain slot and bus references during resets

This commit holds slot kobject references across reset probing and
execution, snapshots bridge slot lists while holding a reference to the
subordinate bus, and adds device-based slot reset probing helpers.  It
also falls back to a whole-bus reset when restoring a bridge with more
than one slot.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..4771a863a5507 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5643,11 +5643,68 @@ static int pci_slot_reset(struct pci_slot *slot, =
bool probe)

[ ... ]

> +int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slo=
tp)
> +{
> +	struct pci_slot *slot;
> +	int rc;
> +
> +	*slotp =3D NULL;
> +	mutex_lock(&pci_slot_mutex);
> +	slot =3D pdev->slot;
> +	if (slot)
> +		kobject_get(&slot->kobj);
> +	mutex_unlock(&pci_slot_mutex);

[Severity: Low]
Can kobject_get(&slot->kobj) here, and at the other new kobject_get()
sites in this patch, operate on a zero-refcount slot under
CONFIG_DEBUG_KOBJECT_RELEASE?

When CONFIG_DEBUG_KOBJECT_RELEASE is enabled, pci_destroy_slot() drops
the last reference under pci_slot_mutex and schedules
kobject_delayed_cleanup() via delayed work, then unlocks before
pci_slot_release() runs.

CPU0                              CPU1
pci_destroy_slot(slot)
  mutex_lock(&pci_slot_mutex)
  kobject_put(&slot->kobj)
    schedule_delayed_work(...)
  mutex_unlock(&pci_slot_mutex)
                                  pci_probe_reset_dev_slot(pdev, ...)
                                    mutex_lock(&pci_slot_mutex)
                                    slot =3D pdev->slot
                                    kobject_get(&slot->kobj)
                                      <-- refcount add-on-zero
  <delayed work>
  pci_slot_release()
    kfree(slot)                   ...  <-- use-after-free

Using kobject_get_unless_zero(&slot->kobj) avoids reviving a dying slot.

[ ... ]

> @@ -5682,6 +5739,26 @@ static int pci_try_reset_slot(struct pci_slot *slo=
t)
>  	return rc;
>  }
> =20
> +static int pci_slot_reset_ref(struct pci_slot *slot, bool probe, bool tr=
y_reset)
> +{
> +	int rc;
> +
> +	mutex_lock(&pci_slot_mutex);
> +	if (slot)
> +		kobject_get(&slot->kobj);
> +	mutex_unlock(&pci_slot_mutex);
> +	if (try_reset)
> +		rc =3D pci_try_reset_slot(slot);
> +	else
> +		rc =3D pci_slot_reset(slot, probe);
> +	if (slot) {
> +		mutex_lock(&pci_slot_mutex);
> +		kobject_put(&slot->kobj);
> +		mutex_unlock(&pci_slot_mutex);
> +	}
> +	return rc;
> +}

[Severity: Low]
Is pci_slot_reset_ref() needed when both of its callers,
pci_reset_bridge() and pci_reset_bus(), already hold a kobject reference
on slot?

Its probe parameter is also ignored whenever try_reset is true.  The
same nested refcount pattern appears in pci_probe_reset_dev() and
pci_probe_reset_dev_slot(), which take a reference and then call
pci_probe_reset_slot(), and the locked kobject_put(&slot->kobj) sequence
is open-coded seven times across this file instead of using a helper.

[ ... ]

> @@ -5743,39 +5820,73 @@ static int pci_try_reset_bus(struct pci_bus *bus)
>   */
>  static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
>  {

[ ... ]

>  	mutex_lock(&pci_slot_mutex);
> -	if (list_empty(&bus->slots))
> -		goto bus_reset;
> -
>  	list_for_each_entry(slot, &bus->slots, list)
> -		if (pci_probe_reset_slot(slot))
> -			goto bus_reset;
> -
> +		nr_slots++;
> +	if (!nr_slots || (restore && nr_slots > 1)) {
> +		mutex_unlock(&pci_slot_mutex);
> +		goto bus_reset;
> +	}

[Severity: Medium]
Does skipping slot resets when restore is true and nr_slots > 1 regress
hotplug-safe resets on multi-slot bridges?

When a user triggers sysfs reset_subordinate on a bridge whose
subordinate bus has multiple reset_slot-capable slots, this jumps
directly to pci_try_reset_bus() and issues a raw secondary bus reset
without invoking hotplug->ops->reset_slot().  Callbacks such as
pnv_php_reset_slot() mask hotplug interrupts and clear link-change
status around the reset, so bypassing them can trigger spurious link-down
and device-removal events.

This also contradicts the pci_reset_bridge() kernel-doc and diverges from
the restore =3D=3D false path in pci_bus_error_reset(), which still resets
each slot individually.

[ ... ]

> +	mutex_unlock(&pci_slot_mutex);
> +
> +	for (i =3D 0; i < nr_slots; i++) {
> +		ret =3D pci_slot_reset_ref(slots[i], PCI_RESET_PROBE, false);
> +		if (ret)
> +			goto out_fallback;
> +	}
> +	for (i =3D 0; i < nr_slots; i++) {
>  		if (restore)
> -			ret =3D pci_try_reset_slot(slot);
> +			ret =3D pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
> +						 true);
>  		else
> -			ret =3D pci_slot_reset(slot, PCI_RESET_DO_RESET);
> +			ret =3D pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
> +						 false);
>  		if (ret)
>  			break;
>  	}

[Severity: Medium]
Can releasing pci_slot_mutex before running the slot resets leak
device_lock(&dev->dev) permanently?

Previously, pci_reset_bridge() held pci_slot_mutex across
pci_slot_reset() and pci_try_reset_slot(), preventing concurrent
pci_create_slot() or pci_slot_release() calls from changing dev->slot
while the slot was locked.  On a bus with overlapping slots (for example
a PCI_SLOT_ALL_DEVICES slot and a per-device slot), pci_create_slot()
overwrites dev->slot and pci_slot_release() clears dev->slot to NULL
holding only pci_slot_mutex and a shared down_read(&pci_bus_sem).

CPU0                              CPU1
pci_reset_bridge()
  mutex_unlock(&pci_slot_mutex)
  pci_slot_reset(slot1, false)
    pci_slot_lock(slot1)
      __pci_bus_lock(..., slot1)
        pci_dev_lock(dev)
                                  pci_create_slot(bus, ...)
                                    mutex_lock(&pci_slot_mutex)
                                    dev->slot =3D slot2
                                    mutex_unlock(&pci_slot_mutex)
    pci_slot_unlock(slot1)
      __pci_bus_unlock(..., slot1)
        dev->slot !=3D slot1
        /* skips pci_dev_unlock(dev) */  <-- device_lock leaked

Because __pci_bus_unlock() filters devices by dev->slot =3D=3D slot, dev is
skipped on unlock and its device_lock remains permanently held,
deadlocking any later driver, power management, sysfs, or reset
operation on that device.

[ ... ]

> +	mutex_lock(&pci_slot_mutex);
> +	for (i =3D 0; i < nr_slots; i++)
> +		kobject_put(&slots[i]->kobj);
>  	mutex_unlock(&pci_slot_mutex);
> -	return ret;
> -bus_reset:
> -	mutex_unlock(&pci_slot_mutex);
> +	kfree(slots);
> +	goto out_bus;
> =20
> +out_fallback:
> +	mutex_lock(&pci_slot_mutex);
> +	for (i =3D 0; i < nr_slots; i++)
> +		kobject_put(&slots[i]->kobj);
> +	mutex_unlock(&pci_slot_mutex);
> +	kfree(slots);

[Severity: Low]
Can the slot-array teardown here be consolidated instead of duplicating
the exact same kobject_put() loop and kfree(slots) block at out_fallback?

In addition, pci_reset_bridge() already holds a kobject reference on each
entry in slots[], so calling pci_slot_reset_ref() in both loops re-takes
and drops a redundant reference under pci_slot_mutex up to twice per
slot.

[ ... ]

> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index 4c1b1e557a607..59b399d67a059 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -1491,7 +1491,10 @@ int __pci_reset_function_locked(struct pci_dev *de=
v);
>  int pci_reset_function(struct pci_dev *dev);
>  int pci_reset_function_locked(struct pci_dev *dev);
>  int pci_try_reset_function(struct pci_dev *dev);
> +extern struct mutex pci_slot_mutex;
>  int pci_probe_reset_slot(struct pci_slot *slot);
> +int pci_probe_reset_dev(struct pci_dev *pdev);
> +int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slo=
tp);

[Severity: Low]
Should pci_probe_reset_dev_slot() have a paired release helper such as
pci_slot_put() instead of exposing pci_slot_mutex in include/linux/pci.h?

pci_probe_reset_dev_slot() returns a kobject-referenced slot via *slotp,
and dropping it requires holding pci_slot_mutex because
pci_slot_release() unlinks slot->list without taking the mutex itself.
Exposing pci_slot_mutex in the public header (duplicating
drivers/pci/pci.h) forces callers to reach into slot->kobj and lock the
internal mutex directly; a caller that uses a bare kobject_put() will
race list_del(&slot->list) against concurrent bus->slots walks.

Neither pci_probe_reset_dev() nor pci_probe_reset_dev_slot() has a
kernel-doc comment documenting its locking or reference-release
contract, even though drivers/pci/pci.c exports are pulled into
Documentation/driver-api/pci/pci.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D2
