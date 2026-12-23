Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013303;
	b=HGPAMYONBDHZTw/qZ1BtSpkVZC2I0NKOhstXo1EoDuzsqVcbcT70hNf7deHWQAwNwsmf
	 Fs5IoBeZRfTC/feojtmV/vkyHMKDhOPffGdizwUmnatzayBpRmW3IK4kq2SjabeLr8XLd
	 SlmGSIj1gAU67epVXy88oBmbk+I4ZviPCDUBbnDUYYFmbinPVTVrCWHVA0wCRxgto74L1
	 qw+cX5wEDwm1v31s6+aCE0Bn/s1e7GnHzejSE9dhQuzZCYOP+VeC9Iy9NJYTkCaXXahNJ
	 VHu8O15VzMQc/k3Gr7PlVYgsAGd0rt2XOb0VfuSDARu3Y2LNp9+BFBN+ZteV5sLjGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/4CRk0tdZRhgWNdmy0OCMtIixdr1Y1ZuxFgx9brQOgY=;
	b=k2bQ5mlfAntsOR+lgeJQWgfl4LjbWUAdDrCXHHsWwL6L6XUWKvXMWTjybkfMiTDFUoNE
	 XtNoZ0+YWDL4/DcX9MDKM9dHon9GRrolYDvKHeMDaLhbat4WqiL297KvMs6RJElWHeVLW
	 UvxhavLZQWc/sXXXOHsTpd+2ZWxCogcmcgHawQCwEGVa4lI9j2UPMMVMfgcG22bsboxGG
	 d2s4kdUSjF3B0pACBdacxRoTndz7hZ4EEAePKns/VdbnY0AaO+ITyIIfwe5LwrCRZM7dr
	 3I2mRnqvzm92YHVWM8IQ7/pc74UYXjSLN3DoUm2rgapA54em1DhO1YmzwbDwAx7VF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIf1CSjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28742606A31A;
	Wed, 23 Dec 2026 08:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIf1CSjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767501F000D9;
	Wed, 23 Dec 2026 08:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013302;
	bh=/4CRk0tdZRhgWNdmy0OCMtIixdr1Y1ZuxFgx9brQOgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bIf1CSjWQ+kRL2tDtPtSlcOoUs+4my3twAXdIn7ILM8Fi/N/WtlWt6GPRCfM4G3pG
	 cawO1CON3jQ3gvPT+9FMz41jDAsmj85HRGQ/HoeTvx7pRInO0u1KwuVBDyYT4jqrf7
	 RMKEFd6UTnKWOhJ8hwSWhzchQzwC9obLLL1VDL6QtfgHJYCedqo2nfmz6dU7NZnP+F
	 v8KF4Jn0RgN6fRagFdJU6mDKpkjh/j98mVhdh7iTDzhXVh5w+ME3JbbePkGNH4B/HX
	 KARY8SuTbgkP5nyV30RzIUQ7p7Kv5BOu9V684a+7eUGtZmGJvxHPcmYm5CVL7cwa02
	 fOoDFJqjIeJdA==
Message-ID: <sashiko-outbox-285769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] VFIO: PCI: Retain reset slot references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-9-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-9-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:08:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] vfio/pci: silent 0 return in vfio_pci_for_each_slot_or_bus() on
  NULL slot
- [Medium] vfio/pci: kobject_get() on dying pdev->slot causes UAF with
  debug release
- [Medium] vfio/pci: unconditional pci_slot_mutex in
  vfio_pci_for_each_slot_or_bus()
- [Low] vfio/pci: exports internal pci_slot_mutex and duplicates
  pci_destroy_slot()
- [Low] vfio/pci: unused pdev field left in struct vfio_pci_walk_info
- [Low] vfio/pci: duplicate pci_probe_reset_dev() in
  vfio_pci_dev_set_resettable()
--

commit d4eb001d7dc1bb5cd87be72193e753ba94430628
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

VFIO: PCI: Retain reset slot references

This commit exports pci_slot_mutex, switches VFIO PCI reset probes to
device-based helpers, and pins the reset slot kobject reference across
the VFIO device lifetime and slot walks.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index a32623b2f78a8..5738e76d7035f 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -38,6 +38,7 @@
>  #include "pci.h"
> =20
>  DEFINE_MUTEX(pci_slot_mutex);
> +EXPORT_SYMBOL_GPL(pci_slot_mutex);
> =20
>  const char *pci_power_names[] =3D {
>  	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",

[Severity: Low]
Does pci_slot_mutex need to be exported to external modules?

Exporting PCI core's internal slot lock leaks its lock hierarchy across
subsystem boundaries and leads vfio_pci_core_device to store a raw
slot_kobj pointer instead of struct pci_slot *, while duplicating
pci_destroy_slot() in both vfio_pci_core_release_dev() and
vfio_pci_core_register_device().  Keeping pci_slot_mutex private and
encapsulating slot reference acquisition and release in PCI core helpers
would avoid this.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 677d44d0b8922..dc2d0c6f1614b 100644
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
Is the pdev field in struct vfio_pci_walk_info still needed?  Now that
vfio_pci_walk_wrapper() uses walk->slot_obj, walk.pdev is initialized in
vfio_pci_for_each_slot_or_bus() but never read.

> @@ -969,7 +970,8 @@ static int vfio_pci_walk_wrapper(struct pci_dev *pdev=
, void *data)
>  {
>  	struct vfio_pci_walk_info *walk =3D data;
> =20
> -	if (!walk->slot || vfio_pci_dev_below_slot(pdev, walk->pdev->slot))
> +	if (!walk->slot ||
> +	    (walk->slot_obj && vfio_pci_dev_below_slot(pdev, walk->slot_obj)))
>  		walk->ret =3D walk->fn(pdev, walk->data);
> =20
>  	return walk->ret;
> @@ -984,7 +986,14 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_=
dev *pdev,
>  		.fn =3D fn, .data =3D data, .pdev =3D pdev, .slot =3D slot, .ret =3D 0,
>  	};
> =20
> +	mutex_lock(&pci_slot_mutex);
> +	walk.slot_obj =3D pdev->slot;
> +	if (walk.slot_obj)
> +		kobject_get(&walk.slot_obj->kobj);
>  	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
> +	if (walk.slot_obj)
> +		kobject_put(&walk.slot_obj->kobj);
> +	mutex_unlock(&pci_slot_mutex);
> =20
>  	return walk.ret;
>  }

[Severity: High]
Can vfio_pci_for_each_slot_or_bus() silently return 0 when slot is true
and pdev->slot becomes NULL?

Callers probe with pci_probe_reset_dev(pdev), which drops pci_slot_mutex
and the slot reference before calling vfio_pci_for_each_slot_or_bus().
For a device that does not pin vdev->slot_kobj at registration (such as a
root-bus device, an SR-IOV VF, or a device whose hotplug slot was created
later), a concurrent pci_destroy_slot() -> pci_slot_release() can clear
pdev->slot to NULL in between.  vfio_pci_walk_wrapper() then skips
walk->fn for every device and returns 0.

In vfio_pci_dev_set_resettable(), that 0 return is treated as confirmation
that all affected devices are in dev_set, so pci_reset_bus() falls back to
pci_try_reset_bus(pdev->bus) and resets unowned sibling PCI devices on the
bus.  In vfio_pci_ioctl_get_pci_hot_reset_info(), the same empty walk hits
WARN_ON(!count) or returns 0 devices with
VFIO_PCI_HOT_RESET_FLAG_DEV_ID_OWNED still set.

Should vfio_pci_for_each_slot_or_bus() return an error when slot is true
and walk.slot_obj is NULL, or take the pinned pci_slot reference from
pci_probe_reset_dev_slot()?

[Severity: Medium]
Can kobject_get() on pdev->slot cause a use-after-free under
CONFIG_DEBUG_KOBJECT_RELEASE?

With CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() schedules
kobject_delayed_cleanup() 1 to 5 seconds later instead of running
pci_slot_release() synchronously under pci_slot_mutex.  Because
dev->slot =3D NULL only runs inside pci_slot_release(), pdev->slot remains
non-NULL with kref =3D=3D 0 after pci_destroy_slot() unlocks pci_slot_mutex:

CPU0                              CPU1
pci_destroy_slot()
  mutex_lock(&pci_slot_mutex)
  kobject_put(&slot->kobj)
    schedule_delayed_work(...)
  mutex_unlock(&pci_slot_mutex)
                                  vfio_pci_for_each_slot_or_bus()
                                    mutex_lock(&pci_slot_mutex)
                                    walk.slot_obj =3D pdev->slot
                                    kobject_get(&slot->kobj)  <-- ref 0
kobject_delayed_cleanup()
  pci_slot_release()
    kfree(slot)
                                    pci_walk_bus(...)  <-- use-after-free
                                    kobject_put(...)   <-- use-after-free

Skipping pdev->slot when slot is false and using kobject_get_unless_zero()
would prevent taking a reference on a dying slot.

[Severity: Medium]
Does vfio_pci_for_each_slot_or_bus() need to hold global pci_slot_mutex
when slot is false?

When walk->slot is false, vfio_pci_walk_wrapper() short-circuits on
!walk->slot and never touches walk->slot_obj.  Acquiring pci_slot_mutex
unconditionally holds a host-wide exclusive lock across the entire
pci_walk_bus() traversal and callbacks such as vfio_pci_fill_devs()
(which can linearly scan ictx->objects in iommufd_ctx_has_group()),
serializing unrelated VFIO users, PCI hotplug, and PCI reset probes.

[ ... ]

> @@ -2586,12 +2611,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_se=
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
Could the first pci_probe_reset_dev(pdev) result be cached in a local
bool slot variable?  Unlike the previous pci_probe_reset_slot() call,
pci_probe_reset_dev() acquires global pci_slot_mutex multiple times and
walks subordinate buses in pci_bus_reset_iommu_supported(), so calling it
twice needlessly doubles that work on every hot reset and device close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D8
