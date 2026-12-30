Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622865;
	b=fvUw7KWdO1xIXBDQhnQ1zgfwbCmqP8pIwaxswFzele7ZN8x/ixOvumMVxXQdwROpsrjD
	 cVJhUb20VduVP/h/4T+3NBHpvaVnAAyePeSXfsqHTmzoIMIGwZMzmbbZMU2iEJs7s+IKq
	 IxJ2+ebJ5bLTotfcMGiwcaNk5sJmb3TjZx+laYJiVIGgh3MYvj0Jgza4rlOk7YaNQbJge
	 YVejh2Sa3Qb0084NI6xi9Sb2U1ChzL/Sdd/JJXTqG8D0JazsfZMs5Qg42rstzb94E+YI3
	 p9tsEV0LHHl5CxqdnRR4eIdarL12DtoSUZBSXAyrgXQPUCPQ9gQGrI/hUVcrF/wyG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Zg7jxDdiuOGaQFnqluqA2zOQ1A9lyparU6XcYXeAxM=;
	b=ye+y1oEfPPIYEYALTVaQN6HhbHiBanGTej8QmARyZFQJv91H39uX6bYGkpDyF9dfzhgZ
	 iSy2bMf2vj74/8RqXa5cErfohK6fEfMcoE8v77JWmGm2APul7Z62xw+7xNVPzxQrXEWxG
	 +bAOTY/MUV4Q0escGHMXDYRBo5HRukKLax8b+cXMiFjFwxO8tvbvvlgDxpmMFI1/h1gO3
	 NeO1HVm3KxDsYHLmVUj7LCQeYPqNKkC6Fo6YVyEDtVKvNdVrxbUy4Ihyi//Mhbf/hRPT6
	 x+/y8AffudlxXAfhtHVdhiTEw9U9RG45aQlJlH6N4HPZexvPmApVk4VJpLi1K2+Bkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOcypj94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690D8606A31F;
	Wed, 30 Dec 2026 09:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOcypj94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBCFC1F000D9;
	Wed, 30 Dec 2026 09:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622865;
	bh=4Zg7jxDdiuOGaQFnqluqA2zOQ1A9lyparU6XcYXeAxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOcypj94ddM/dYKKgIZqcPsHevkP7AhArLG6zreZssXIhtXEOTW+O4CupTiRKA7tu
	 4nVh5/hiM4cOJkMoAyuWnm3akgzjq4p1FnRS2TeGWb89v8pZ8V3IOylEGjTRV98cuD
	 9hgryp/ceH3xZTHdDbimLruxEv3GptyEgZN/r/Hq36t/UcotJbCXnA5xooyxXYOIhB
	 BKMCfVP1/xf+5nHGu1uIpvp/4Yd6WJxDL2iuMxTcP0xaafypvrSqpf1j6rFeS/0smB
	 tRHJfYEnspiUu6gJtFr4fvvEnXNJrEW7InwR9o8fA+alujFu6f5C7DV1Om39WEVJ4T
	 QephLvoTWQ/dQ==
Message-ID: <sashiko-outbox-292598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] VFIO: PCI: Retain reset slot references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <d4f9b4c7e92141b359eb3622e90f438e1a70081c.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <d4f9b4c7e92141b359eb3622e90f438e1a70081c.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:27:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] vfio/pci: unconditional per-slot dev_set in
  vfio_pci_core_register_device()
- [Medium] vfio/pci: vfio_pci_for_each_slot_or_bus() propagates -ENOTTY
  to userspace
- [Medium] vfio/pci: long-lived vdev->slot_kobj reference blocks
  pci_destroy_slot()
- [Medium] vfio/pci: unconditional pci_slot_mutex in
  vfio_pci_for_each_slot_or_bus()
- [Low] vfio/pci: exports internal pci_slot_mutex and duplicates
  pci_destroy_slot()
- [Low] vfio/pci: duplicate pci_probe_reset_dev() in
  vfio_pci_dev_set_resettable()
- [Low] vfio/pci: unused pdev field left in struct vfio_pci_walk_info
--

commit c0edd92b97e5e0a10d4f5a1686c05ed10a765322
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

VFIO: PCI: Retain reset slot references

This commit switches vfio-pci to device-based reset probe helpers, takes
pci_slot_mutex around slot/bus walks, and retains a kobject reference on
the PCI slot returned by pci_probe_reset_dev_slot() for device-set
membership until vfio_pci_core_release_dev().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 4483d404fc686..9c3f02e71a520 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -38,6 +38,7 @@
>  #include "pci.h"
> =20
>  DEFINE_MUTEX(pci_slot_mutex);
> +EXPORT_SYMBOL_GPL(pci_slot_mutex);

[Severity: Low]
Does pci_slot_mutex really need to be exported to modules?  Exporting the
PCI core's internal slot mutex couples vfio-pci to struct pci_slot's
kobject locking rules, reaches into reset_slot->kobj via vdev->slot_kobj,
and duplicates pci_destroy_slot()'s locked kobject_put() in both
vfio_pci_core_release_dev() and vfio_pci_core_register_device().

Storing struct pci_slot * in struct vfio_pci_core_device and using
pci_destroy_slot() (or PCI core helpers) would keep pci_slot_mutex private
to the PCI core.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 677d44d0b8922..2417fa4e42037 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -961,6 +961,7 @@ struct vfio_pci_walk_info {
>  	int (*fn)(struct pci_dev *pdev, void *data);
>  	void *data;
>  	struct pci_dev *pdev;
> +	struct pci_slot *slot_obj;
>  	bool slot;
>  	int ret;
>  };

[Severity: Low]
Is walk.pdev still used anywhere?  Now that vfio_pci_walk_wrapper() uses
walk->slot_obj, pdev is only initialized in vfio_pci_for_each_slot_or_bus()
and never read, so it can be removed.

[ ... ]

> @@ -984,7 +986,17 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_=
dev *pdev,
>  		.fn =3D fn, .data =3D data, .pdev =3D pdev, .slot =3D slot, .ret =3D 0,
>  	};
> =20
> -	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
> +	mutex_lock(&pci_slot_mutex);
> +	walk.slot_obj =3D pdev->slot;
> +	if (walk.slot_obj && !kobject_get_unless_zero(&walk.slot_obj->kobj))
> +		walk.slot_obj =3D NULL;
> +	if (slot && !walk.slot_obj)
> +		walk.ret =3D -ENOTTY;

[Severity: Medium]
Can this return -ENOTTY to userspace from VFIO_DEVICE_GET_PCI_HOT_RESET_INFO
or VFIO_DEVICE_PCI_HOT_RESET?

Both vfio_pci_ioctl_get_pci_hot_reset_info() and
vfio_pci_ioctl_pci_hot_reset_groups() propagate non-zero returns from
vfio_pci_for_each_slot_or_bus() directly as the ioctl return value.  If
pdev->slot is torn down after pci_probe_reset_dev() succeeds (for example
on a root-bus hotplug slot where vdev->slot_kobj is not pinned), userspace
sees -ENOTTY, which signals an unrecognized ioctl rather than -ENODEV or
-EAGAIN.

> +	else
> +		pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
> +	if (walk.slot_obj)
> +		kobject_put(&walk.slot_obj->kobj);
> +	mutex_unlock(&pci_slot_mutex);

[Severity: Medium]
Why acquire global pci_slot_mutex and refcount pdev->slot when slot is
false?

In vfio_pci_walk_wrapper(), !walk->slot short-circuits before touching
walk->slot_obj, so bus-wide walks never use the slot.  Holding
pci_slot_mutex across pci_walk_bus() and callbacks such as
vfio_pci_fill_devs() (which scans dev_set->device_list and can walk
ictx->objects in iommufd_ctx_has_group()) unnecessarily serializes
unrelated VMs and blocks host-wide PCI hotplug and reset probes.  An early
!slot path calling pci_walk_bus() directly avoids this contention.

[ ... ]

> @@ -2331,6 +2343,12 @@ void vfio_pci_core_release_dev(struct vfio_device =
*core_vdev)
>  	struct vfio_pci_core_device *vdev =3D
>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> =20
> +	if (vdev->slot_kobj) {
> +		mutex_lock(&pci_slot_mutex);
> +		kobject_put(vdev->slot_kobj);
> +		vdev->slot_kobj =3D NULL;
> +		mutex_unlock(&pci_slot_mutex);
> +	}

[Severity: Medium]
Does pinning reset_slot->kobj until vfio_pci_core_release_dev() block
pci_destroy_slot() from tearing down the slot?

pci_destroy_slot() only calls kobject_put(&slot->kobj) without
kobject_del(), so sysfs removal, clearing dev->slot, unlinking bus->slots,
and pci_bus_put(slot->bus) are all deferred to pci_slot_release() when the
last kref drops.  If a hotplug driver such as pciehp is unbound while a
downstream device is bound to vfio-pci, a zombie /sys/bus/pci/slots/<name>
entry stays registered in pci_slots_kset and pins slot->bus, and re-creating
a slot with the same name collides in make_slot_name() and gets renamed
with a -1 suffix.

[ ... ]

> @@ -2380,18 +2399,26 @@ int vfio_pci_core_register_device(struct vfio_pci=
_core_device *vdev)
> =20
>  	if (pci_is_root_bus(pdev->bus) || pdev->is_virtfn) {
>  		ret =3D vfio_assign_device_set(&vdev->vdev, vdev);
> -	} else if (!pci_probe_reset_slot(pdev->slot)) {
> -		ret =3D vfio_assign_device_set(&vdev->vdev, pdev->slot);
>  	} else {
> -		/*
> -		 * If there is no slot reset support for this device, the whole
> -		 * bus needs to be grouped together to support bus-wide resets.
> -		 */
> -		ret =3D vfio_assign_device_set(&vdev->vdev, pdev->bus);
> +		/* Device-set membership must not change with transient reset support.=
 */
> +		pci_probe_reset_dev_slot(pdev, &reset_slot);
> +		if (reset_slot) {
> +			ret =3D vfio_assign_device_set(&vdev->vdev, reset_slot);
> +			vdev->slot_kobj =3D &reset_slot->kobj;
> +		} else {
> +			ret =3D vfio_assign_device_set(&vdev->vdev, pdev->bus);
> +		}
>  	}

[Severity: High]
Does ignoring the return value of pci_probe_reset_dev_slot() break
bus-reset dev_set grouping on slots without slot-reset support?

pci_probe_reset_dev_slot() populates reset_slot for any live pdev->slot
even when pci_probe_reset_slot() returns -ENOTTY.  A non-NULL pci_slot
does not imply slot-reset support: ACPI _SUN slots created by
drivers/acpi/pci_slot.c:register_slot() have hotplug =3D=3D NULL, and most
hotplug drivers do not implement reset_slot.

As a result, devices sharing a Secondary Bus Reset domain (including ARI
functions >=3D 8 vs 0..7 on a single device behind an ACPI _SUN slot without
pciehp) get split across separate slot and bus dev_sets.  When reset falls
back to bus reset, vfio_pci_dev_set_resettable() walks the whole bus and
returns NULL because siblings are in other dev_sets, causing
VFIO_DEVICE_PCI_HOT_RESET to fail with -EINVAL, cdev hot-reset info to mark
owned siblings as VFIO_PCI_DEVID_NOT_OWNED, and vfio_pci_dev_set_try_reset()
to silently skip last-close bus reset on non-FLR devices.

[ ... ]

> @@ -2586,12 +2613,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_se=
t *dev_set)
>  				vdev.dev_set_list)->pdev;
> =20
>  	/* pci_reset_bus() is supported */
> -	if (pci_probe_reset_slot(pdev->slot) && pci_probe_reset_bus(pdev->bus))
> +	if (pci_probe_reset_dev(pdev) && pci_probe_reset_bus(pdev->bus))
>  		return NULL;
> =20
>  	if (vfio_pci_for_each_slot_or_bus(pdev, vfio_pci_is_device_in_set,
>  					  dev_set,
> -					  !pci_probe_reset_slot(pdev->slot)))
> +					  !pci_probe_reset_dev(pdev)))
>  		return NULL;
>  	return pdev;
>  }

[Severity: Low]
Should the first pci_probe_reset_dev(pdev) result be cached in a local
bool slot variable?

Calling pci_probe_reset_dev(pdev) twice doubles the pci_slot_mutex,
slot->reset_lock, and pci_bus_sem IOMMU-walk overhead, and opens a TOCTOU
window where the first call succeeds (skipping pci_probe_reset_bus()) while
the second fails and walks the bus anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D8
