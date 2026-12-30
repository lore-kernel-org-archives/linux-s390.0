Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622172;
	b=GKg1/moEZE6f1ijBEDbK4tffCeiXIGjaxD1usP3qh5Cire9tghrpeKZI8b7KfH7tiW7V
	 8k/OdxALjMmHEEknS2B/EHwJhEliJ0dp9ZkmwfJlJXcvoF+Dour/R51tQpOzNdUw/JHKS
	 GQ+GOkqoIc4r/oBu+98gj2uRfsnmk8Nkk2P89SvUNTDYov+vLI6LnokQ8qMyWRedEV1y1
	 mXxKmzKQ6vFongQyBKwdIFlPxPbESUX+GeoXATiNdi7f6SwXPM+1O9T6DCbO6cH2DxU34
	 9yWcDRRaAIQvD1ZTymOX1Wz0WfZybkEFKBqxp4BPufUQ+ocBj4BzLEWgkqi00UcWk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nCZrscYFlGY2Wpelm+LMbBwuEQvYZ18xyRPNSJB751Q=;
	b=uIthhCcwaOgC7tfXCNw4+01vRvMtuOl5/oK093Tai77TEApX6JLbRsRlgcVcZzfne8U9
	 AYlgPq43h6GBkg6YYrU0yIqFdo86EAtzXuUzlJmjkX3YSVqh0aDi4D0WmwmXK2Go+mayn
	 e4aD4BU/8NZjES4Sij3hnU/3+c3FQNvJaZ3VaHj+W13aCFGWc0V54bj+PPKJGLG5XyzoU
	 Vr+jQ0wjFeaTYRtf9nhrIZBCVSTZktGdcMJiLEnwFTb7UShldP/T4rIJYHFotf42m5mY1
	 RUxMzs9iBtOHiSp007EsK3VDJtl8/uaC5ABSiSJSiOSs9kVeBgSjVJvtgM8d56Iwnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkRqnsSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7A8606A335;
	Wed, 30 Dec 2026 09:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkRqnsSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A145B1F000DA;
	Wed, 30 Dec 2026 09:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622172;
	bh=nCZrscYFlGY2Wpelm+LMbBwuEQvYZ18xyRPNSJB751Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CkRqnsSe6FYcgJ0GdbOL17fu1pL3E67iRvUF6j3Ysi14nxn2YA1wZ4TJIU/ZYwDeW
	 NuJJeS3XOakouCG0Ngyb4+pe8QItC45fLt0Coy7ULxoZfYpyOs8jI5Bq0D/ThGz7lg
	 FFGrAwf/fpJxqRgOtma2iEUQCX/zwNtc9rw75PYvYdeH2UzZ1j7OT0VNBt/ER7cVBY
	 4IXdPPQ4Uy0vLjLhtwre0J2cvMO1y8DLO/pE0AgrT5LkqIXjEYKbZy/jWVoypN+QIN
	 M/Noeacf3QkBPSpR3ZqfxMvRLUaDiypXIK9YvAtiB36+FSrcIn7FSVD6yDkRc4TfjO
	 pgG7E/m7e2eAw==
Message-ID: <sashiko-outbox-292574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] PCI: Retain slot and bus references during
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <0d42ad72b260bcad500cd9ed903fdf85b9c27b04.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <0d42ad72b260bcad500cd9ed903fdf85b9c27b04.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:16:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pci: dropping pci_slot_mutex in pci_reset_bridge() can leak
  device_lock
- [Medium] pci: pci_reset_bridge() returns unhandled -EAGAIN on dying
  slot
- [Medium] pci: get_slot() returns unhandled ERR_PTR(-EAGAIN) on dying
  slot
- [Low] pci: pci_probe_reset_dev_slot() lacks pci_slot_put() and
  kernel-doc
- [Low] pci: redundant pci_slot_mutex locking and duplicate cleanup in
  pci.c
--

commit e4908350eea86fe04db2afa727ebc6c026aeefd1
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Retain slot and bus references during resets

This commit holds slot kobject references and subordinate bus references
across PCI slot and bridge reset paths, and adds device-based slot reset
probing helpers.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..8cfa8003565c3 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> +/* The caller owns and must put every non-NULL @slotp reference. */
> +int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slo=
tp)
> +{
> +	struct pci_slot *slot;
> +
> +	*slotp =3D NULL;
> +	mutex_lock(&pci_slot_mutex);
> +	slot =3D pdev->slot;
> +	if (slot && !kobject_get_unless_zero(&slot->kobj))
> +		slot =3D NULL;
> +	mutex_unlock(&pci_slot_mutex);
> +	*slotp =3D slot;
> +	return pci_probe_reset_slot(slot);
> +}
> +EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**

[Severity: Low]
Should this provide an exported pci_slot_put() helper instead of exposing
pci_slot_mutex in include/linux/pci.h?

Because pci_slot_release() calls list_del(&slot->list) without taking
pci_slot_mutex, any caller dropping *slotp with a bare kobject_put() will
corrupt bus->slots.  Exposing pci_slot_mutex in include/linux/pci.h
(duplicating the internal declaration in drivers/pci/pci.h) forces callers
to reach into internal locking and slot->kobj directly instead of calling a
paired put helper.

Neither pci_probe_reset_dev() nor pci_probe_reset_dev_slot() has kernel-doc
comments documenting parameters, return values, or the release contract,
even though Documentation/driver-api/pci/pci.rst includes exported symbols
from drivers/pci/pci.c.

[ ... ]

> +static int pci_slot_reset_ref(struct pci_slot *slot, bool probe, bool tr=
y_reset)
> +{
> +	int rc;
> +
> +	mutex_lock(&pci_slot_mutex);
> +	if (slot && !kobject_get_unless_zero(&slot->kobj))
> +		slot =3D NULL;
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
Is pci_slot_reset_ref() redundant, along with the extra pci_slot_mutex
round-trips in the other reset helpers?

Both callers of pci_slot_reset_ref() (pci_reset_bridge() and
pci_reset_bus()) already hold a reference on slot->kobj, and probe is
ignored whenever try_reset is true.

pci_probe_reset_dev() and pci_probe_reset_dev_slot() similarly call
pci_probe_reset_slot() while already holding a reference, and
pci_probe_reset_slot() locks pci_slot_mutex even when slot is NULL.
pci_dev_reset_slot_function() also acquires pci_slot_mutex before checking
dev->subordinate and PCI_DEV_FLAGS_NO_BUS_RESET.

Finally, the locked kobject_put(&slot->kobj) sequence is open-coded across
six functions in drivers/pci/pci.c, and pci_reset_bridge() duplicates the
slot-array release and kfree(slots) block verbatim at out_fallback.

[ ... ]

> +	i =3D 0;
>  	list_for_each_entry(slot, &bus->slots, list) {
> +		if (!kobject_get_unless_zero(&slot->kobj))
> +			break;
> +		slots[i++] =3D slot;
> +	}
> +	if (i !=3D nr_slots) {
> +		while (i)
> +			kobject_put(&slots[--i]->kobj);
> +		mutex_unlock(&pci_slot_mutex);
> +		kfree(slots);
> +		ret =3D -EAGAIN;
> +		goto out_bus;
> +	}

[Severity: Medium]
Can returning -EAGAIN here cause AER or root-port error recovery to
permanently disconnect the PCIe hierarchy?

If a dying kref =3D=3D 0 slot is still linked on bus->slots (for example du=
ring
the delayed-cleanup window under CONFIG_DEBUG_KOBJECT_RELEASE),
kobject_get_unless_zero(&slot->kobj) fails and pci_reset_bridge() aborts
with -EAGAIN.  Callers such as aer_root_reset() do not retry -EAGAIN and
turn any non-zero return into PCI_ERS_RESULT_DISCONNECT.

Skipping dying slots during the snapshot or falling back to bus_reset would
avoid failing error recovery.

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
> -
> +			ret =3D pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
> +						 false);
>  		if (ret)
>  			break;
>  	}

[Severity: Medium]
Can dropping pci_slot_mutex before pci_slot_reset_ref() leak device_lock
and pci_cfg_access_lock on the restore =3D=3D false path?

Previously pci_reset_bridge() held pci_slot_mutex across pci_slot_reset(),
preventing pci_create_slot() and pci_slot_release() from changing dev->slot
between pci_slot_lock() and pci_slot_unlock().  Those slot paths only take
pci_slot_mutex and down_read(&pci_bus_sem), not pci_rescan_remove_lock, and
overlapping slots on the same bus (such as a per-device ACPI slot and a
bus-wide pciehp slot) both match pci_dev_matches_slot().

CPU0                              CPU1
pci_bus_error_reset()
  pci_reset_bridge(..., false)
    mutex_unlock(&pci_slot_mutex)
    pci_slot_reset(slot1, false)
      pci_slot_lock(slot1)
        __pci_bus_lock()
          pci_dev_lock(dev)
                                  pci_slot_release(slot2)
                                    down_read(&pci_bus_sem)
                                    dev->slot =3D NULL
                                    up_read(&pci_bus_sem)
      pci_slot_unlock(slot1)
        __pci_bus_unlock()
          /* dev->slot !=3D slot1 */
          /* skips unlock */  <-- leaks device_lock

Because __pci_bus_unlock() re-evaluates dev->slot =3D=3D slot1, clearing or
overwriting dev->slot mid-reset permanently leaks device_lock(&dev->dev)
and pci_cfg_access_lock(dev), deadlocking any later driver, PM, or reset
operation on that device.  Conversely, if dev->slot is newly assigned to
slot1 mid-reset, __pci_bus_unlock() unlocks an unlocked device.

> diff --git a/drivers/pci/slot.c b/drivers/pci/slot.c
> index 897223f01f6ac..a07680a37eece 100644
> --- a/drivers/pci/slot.c
> +++ b/drivers/pci/slot.c
> @@ -215,7 +215,8 @@ static struct pci_slot *get_slot(struct pci_bus *pare=
nt, int slot_nr)
>  	/* We already hold pci_slot_mutex */
>  	list_for_each_entry(slot, &parent->slots, list)
>  		if (slot->number =3D=3D slot_nr) {
> -			kobject_get(&slot->kobj);
> +			if (!kobject_get_unless_zero(&slot->kobj))
> +				return ERR_PTR(-EAGAIN);
>  			return slot;
>  		}
> =20
> @@ -291,6 +292,10 @@ struct pci_slot *pci_create_slot(struct pci_bus *par=
ent, int slot_nr,
>  	 * but only if not already claimed.
>  	 */
>  	slot =3D get_slot(parent, slot_nr);
> +	if (IS_ERR(slot)) {
> +		err =3D PTR_ERR(slot);
> +		goto err;
> +	}
>  	if (slot) {

[Severity: Medium]
Can returning ERR_PTR(-EAGAIN) here permanently break hotplug slot
registration?

If a slot is recreated while a dying kref =3D=3D 0 slot with the same numbe=
r is
still linked on parent->slots (for example during the delayed-cleanup
window under CONFIG_DEBUG_KOBJECT_RELEASE), pci_create_slot() propagates
-EAGAIN directly to its caller.  None of the pci_create_slot() callers
retry -EAGAIN, so __pci_hp_initialize() fails pciehp_probe() permanently
instead of registering the slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D2
