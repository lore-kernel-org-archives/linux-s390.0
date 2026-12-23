Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013407;
	b=IyWJZoSCSFd2nsgMufgACxh4xAxZm64H8XFvx+H1T/82yv+xzbYjZ/EymYlhNESngRiT
	 Nb3vYlYLm2UZNWrovpyNa0KleTig0aXRTINwxANLL7XdbN34izitLaBYrG5C2Z1uY1Si6
	 jOT143maiKt5Pgg+FjIe90DFT/dUZx4oR5AxxsHBNX6NQ2Xu68uxJIrqJ4EP4/XGkmDt5
	 d7DRqd6IBa1zmCGPaLXD6m6BthzwDLjMhhCoacpgM5pZgGw6ddfEX30Sbc8AUjpPFGdUl
	 KACXAFm2buFJkP5Ckbi/L/8jRbefo7UCbAhNH0zkuqmL0+u/oObS+8nrp7tOTRrG7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qC44O/8oXaa0feMp2XXurYaAiItchjoIqUVBkk78ZiA=;
	b=UN5bNI3Niy68yygtjnqW+oLT0YqApqsr/Go4DQegejmV8UkzUHs58N0U/8Oa18guRAv9
	 gObK73pjTPKtJm3CpeXF6JUICgjwE1J72sC2sI3EGf4ARASWyJ6v/WRCVU+S1xnSHSbus
	 tJTUWN0Xx7pQjD7KFtlVC2D0u4aMhcJ6FyflIiliD/5WAUMPHK+hbt2YkeZVvOYDsQO6L
	 V2PIu+YMC/nvPehbPR7aw8fZnxwvo9WdTlqVT05FtFm5p439qlRZwrwTFXA+TLsBM6NIf
	 CYO35avPGIN+FjqGR9sXFVsUKsIKuO5z56AtKpFwP2oY31lIVIieWiIWtmj2sKL5rPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn2S4yeY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8E5606A31A;
	Wed, 23 Dec 2026 08:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn2S4yeY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5CF11F000DA;
	Wed, 23 Dec 2026 08:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013407;
	bh=qC44O/8oXaa0feMp2XXurYaAiItchjoIqUVBkk78ZiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vn2S4yeYx4Dn2lyo9+O+zS7d2UKLAMrcgnfUL20BzyLU6tvDVN/btTFM/ZDb0zQUW
	 p4KhavZKQmw4TSes3Ydeddqk4blT5rfb0OzP8jaLD4sw41xqEVqcCEFySZkegyrHI1
	 TGfnBvz/5ince/kMR9ZDX8qYunjHrrhIzFGo8FHEXAUu/DHxoMiiYLLt0F7F4LoLCJ
	 lA3gOtUgBjWCa3UjPW3zUwdDuz0pj6x2uR7dLQWgiykoKhSu/LWOmbQ7b4KU5T6Izy
	 m46xTzNoFabxRC5oprT5vvKbIp0lwxR70SSAsXS8WwUccU+n4NuG18e4dNekFLTFfx
	 +gotK3Aq0Asvg==
Message-ID: <sashiko-outbox-285772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:10:06 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] pci: post-device_add() dev.bus assignment underflows refcount
  and crashes
- [Medium] pci: KUnit test fails build without CONFIG_LOCKDEP and fails
  when disabled
- [Medium] pci: missing KUnit cleanup for reset_test_real_group_exit()
  causes UAF
- [Medium] pci: static stub calls under pci_bus_sem leak global lock on
  abort
- [Medium] pci: stack/heap embedded kobjects cause UAF under
  DEBUG_KOBJECT_RELEASE
- [Medium] pci: unlocked dev->iommu clearing races with IOMMU group
  sysfs readers
- [Medium] pci: infinite recursion in pci_ats_supported() when
  CONFIG_PCI_IOV=3Dn
- [Low] pci: KUnit test includes private iommu-priv.h and couples
  iommu.c
- [Low] pci: NULL test->priv dereference in reset_test_exit() on OOM
- [Low] pci: commit message claims missing hotplug worker lifetime test
--

commit 063b11341e08776d5787be1d5377fe4d7cd4919f
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: KUnit: Test IOMMU-aware slot and bus resets

This commit adds a KUnit test suite covering IOMMU-aware PCI slot and bus
reset paths, along with static stub hooks in PCI and IOMMU core code and
test helpers for exercising real IOMMU groups.

> Add direct production-path coverage for reset scope and probe behavior,
> IOMMU restore ordering, real shared groups and DMA aliases, SR-IOV and
> virtual buses, placeholder slots, hotplug worker lifetime, and multislot
> fallback.

[Severity: Low]
Is "hotplug worker lifetime" still covered by this patch?  None of the
test cases in reset_test_cases[] exercise a hotplug worker or hotplug
slot deregistration during reset; the only worker thread is
reset_test_write_lock_worker() for pci_bus_sem contention.

> diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
> index 0c7408509ba24..496687ee1364b 100644
> --- a/drivers/pci/Kconfig
> +++ b/drivers/pci/Kconfig
> @@ -271,6 +271,16 @@ config VGA_ARB_MAX_GPUS
>  	  Reserves space in the kernel to maintain resource locking for
>  	  multiple GPUS.  The overhead for each GPU is very small.
> =20
> +config PCI_KUNIT_TEST
> +	bool "PCI core KUnit tests" if !KUNIT_ALL_TESTS
> +	depends on KUNIT=3Dy && IOMMU_API && PCI_ATS
> +	default KUNIT_ALL_TESTS

[Severity: Medium]
Can this build when CONFIG_LOCKDEP is disabled?

drivers/pci/pci_kunit_test.c checks lockdep_is_held() =3D=3D LOCK_STATE_HELD
in reset_test_reentrant_lock() and several other tests without a
CONFIG_LOCKDEP guard.  When CONFIG_LOCKDEP is off, LOCK_STATE_HELD is
undefined and lockdep_is_held() is only an unimplemented forward
declaration, causing a compile and link failure (including under
CONFIG_KUNIT_ALL_TESTS=3Dy).

Even with CONFIG_LOCKDEP=3Dy, lock_is_held_type() returns
LOCK_STATE_UNKNOWN (-1) if lockdep is disabled at runtime, which makes
the strict =3D=3D LOCK_STATE_HELD checks in reset_test_reentrant_lock() fail
spuriously.  Should PCI_KUNIT_TEST depend on LOCKDEP or guard these
checks, and tolerate LOCK_STATE_UNKNOWN when checking that a lock is
held?

> diff --git a/drivers/pci/pci_kunit_group_test.c b/drivers/pci/pci_kunit_g=
roup_test.c
> new file mode 100644
> index 0000000000000..a1232ad1811a1
> --- /dev/null
> +++ b/drivers/pci/pci_kunit_group_test.c
> @@ -0,0 +1,323 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include "../iommu/iommu-priv.h"

[Severity: Low]
This isn't a bug, but including ../iommu/iommu-priv.h from drivers/pci/
reaches directly into IOMMU-private internals, calls IOMMUFD_INTERNAL
helpers, and couples drivers/iommu/iommu.c to CONFIG_PCI_KUNIT_TEST via
pci_reset_test_setup_default_domain() and pci_reset_test_group_cleanup().
Keeping the mock group lifecycle behind an IOMMU-owned helper interface
would avoid this cross-subsystem coupling.

[ ... ]

> +static void reset_test_real_group_exit(struct kunit *test)
> +{
> +	struct reset_test_fixture *fx =3D test->priv;
> +	struct reset_test_real_group *rg =3D fx->real_group;
> +	struct iommu_domain *domain;
> +	int i;
> +
> +	if (rg->group && rg->dev[0].dev.iommu_group) {
> +		domain =3D iommu_get_domain_for_dev(&rg->dev[0].dev);
> +		if (domain)
> +			iommu_detach_group_handle(domain, rg->group);
> +	}
> +	for (i =3D 0; i < ARRAY_SIZE(rg->dev); i++) {
> +		/* The fixture owns dev_iommu and must not enter core deinit. */
> +		rg->dev_iommu[i].iommu_dev =3D NULL;
> +		rg->dev[i].dev.iommu =3D NULL;
> +		if (rg->dev[i].dev.iommu_group)
> +			iommu_group_remove_device(&rg->dev[i].dev);

[Severity: Medium]
Can clearing iommu_dev and dev.iommu before iommu_group_remove_device()
race with a sysfs reader of
/sys/kernel/iommu_groups/<id>/reserved_regions?

CPU0                                 CPU1
iommu_group_show_resv_regions()
  iommu_get_group_resv_regions()
    mutex_lock(&group->mutex)
    dev_has_iommu(dev) -> true
                                     reset_test_real_group_exit()
                                       rg->dev_iommu[i].iommu_dev =3D NULL
                                       rg->dev[i].dev.iommu =3D NULL
    iommu_get_resv_regions()
      dev_iommu_ops(dev)  <-- NULL pointer dereference

iommu_get_group_resv_regions() only holds group->mutex across the
dev_has_iommu() check and dev_iommu_ops() dereference.  Clearing
dev.iommu after iommu_group_remove_device(), or under
iommu_probe_device_lock and group->mutex, would close this window.

[ ... ]

> +		ret =3D device_add(&pdev->dev);
> +		if (ret)
> +			goto err;
> +		rg->registered[i] =3D true;
> +		pdev->dev.bus =3D &pci_bus_type;
> +		pdev->bus =3D &rg->bus;

[Severity: High]
Does assigning pdev->dev.bus =3D &pci_bus_type after device_add()
underflow pci_bus_type's subsys_private refcount and crash on teardown?

Because dev.bus is NULL during device_add(), bus_add_device() returns
early without taking a subsys_private reference or running bus
notifiers.  When reset_test_real_group_exit() later calls device_del()
with dev.bus set to &pci_bus_type, bus_remove_device() drops two
references on subsys_private (a net -1 underflow per device, freeing it
on minimal or UML KUnit runs).

device_del() also fires BUS_NOTIFY_REMOVED_DEVICE on pci_bus_type.  On
x86 with CONFIG_INTEL_IOMMU=3Dy, dmar_pci_bus_notifier() calls
dmar_alloc_pci_notify_info() -> pci_domain_nr(dev->bus), which
dereferences NULL rg->bus.sysdata and causes an immediate NULL pointer
dereference.

[ ... ]

> +	device_lock(&rg->dev[0].dev);
> +	device_lock(&rg->dev[1].dev);
> +	down_read(&pci_bus_sem);
> +	kunit_activate_static_stub(test, pci_restore_state,
> +				   reset_test_real_group_restore);
> +	last =3D &rg->dev[1];
> +	pci_bus_restore_locked(&rg->bus, last, &do_iommu);
> +	pci_bus_restore_done_locked(&rg->bus);
> +	kunit_deactivate_static_stub(test, pci_restore_state);
> +	up_read(&pci_bus_sem);
> +	device_unlock(&rg->dev[1].dev);
> +	device_unlock(&rg->dev[0].dev);

[Severity: Medium]
Can kunit_activate_static_stub() or kunit_deactivate_static_stub() abort
while holding pci_bus_sem and the two device locks?

__kunit_activate_static_stub() aborts via KUNIT_ASSERT if allocating its
context fails (and if kunit_alloc_resource() fails, the later
kunit_deactivate_static_stub() aborts).  That unwinds the test without
releasing pci_bus_sem or the device locks, deadlocking any later
down_write(&pci_bus_sem).  Moving the static stub calls outside the
locked section avoids this.

[ ... ]

> +	rg->dev[0].dma_alias_mask =3D kunit_kzalloc(
> +		test, BITS_TO_LONGS(MAX_NR_DEVFNS) * sizeof(unsigned long),
> +		GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, rg->dev[0].dma_alias_mask);

[Severity: Medium]
Does an assertion failure here bypass reset_test_real_group_exit() and
cause a use-after-free?

reset_test_real_group_exit() is only called manually at the end of each
real-group test rather than via kunit_add_action() or reset_test_exit().
If this KUNIT_ASSERT_NOT_NULL() (or any kunit_activate_static_stub()
call after reset_test_real_group_init()) aborts, KUnit frees rg while
rg->dev[0..1] are still registered in sysfs and linked in the leaked
rg->group.

[ ... ]

> +static void reset_test_multislot_required_fallback(struct kunit *test)
> +{
> +	struct reset_test_fixture *fx =3D test->priv;
> +	struct reset_test_real_group *rg;
> +	struct pci_slot slots[2] =3D {};
> +	int i, rc;

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(slots); i++) {
> +		kobject_init(&slots[i].kobj, &reset_test_slot_ktype);
> +		slots[i].bus =3D &rg->bus;
> +		list_add_tail(&slots[i].list, &rg->bus.slots);
> +	}

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(slots); i++)
> +		kobject_put(&slots[i].kobj);
> +	reset_test_real_group_exit(test);
> +}

[Severity: Medium]
Can putting stack-allocated kobjects here cause a use-after-free under
CONFIG_DEBUG_KOBJECT_RELEASE?

With CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() schedules a
delayed_work embedded inside struct kobject instead of running the
release callback synchronously.  Returning from
reset_test_multislot_required_fallback() immediately after kobject_put()
leaves live timers on the popped stack frame.

The same applies to the embedded struct device and kobject members in
kunit_kzalloc-managed fx (put in reset_test_exit()) and rg (put in
reset_test_real_group_exit()), which KUnit frees immediately after
put_device() and kobject_put().  Allocating kobjects dynamically and
freeing them from their .release callback avoids this.

> diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
> new file mode 100644
> index 0000000000000..ac7d78354fac2
> --- /dev/null
> +++ b/drivers/pci/pci_kunit_test.c

[ ... ]

> +static void reset_test_exit(struct kunit *test)
> +{
> +	struct reset_test_fixture *fx =3D test->priv;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(fx->dev); i++)
> +		put_device(&fx->dev[i].dev);

[Severity: Low]
Can reset_test_exit() dereference a NULL fx if reset_test_init() fails?

KUnit still invokes suite->exit(test) when suite->init(test) returns
-ENOMEM, leaving test->priv as NULL.  Passing &fx->dev[i].dev to
put_device() then causes a NULL-offset pointer dereference.

[ ... ]

> +	fx->dev[0].is_virtfn =3D 1;
> +	fx->dev[0].physfn =3D &fx->dev[1];
> +	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
> +	reset_test_require_iommu(fx, &fx->dev[0]);
> +	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
> +	reset_test_clear_iommu(fx, &fx->dev[0]);
> +	fx->dev[0].is_virtfn =3D 0;
> +	fx->dev[0].physfn =3D NULL;
> +#if IS_ENABLED(CONFIG_PCI_IOV) && IS_ENABLED(CONFIG_PCI_ATS)

[Severity: Medium]
Can setting is_virtfn =3D 1 outside CONFIG_PCI_IOV cause infinite
recursion in pci_ats_supported() when CONFIG_PCI_IOV is disabled?

CONFIG_PCI_KUNIT_TEST does not depend on CONFIG_PCI_IOV.  When
CONFIG_PCI_IOV=3Dn, pci_physfn(dev) returns dev unchanged, so
reset_test_supported() -> pci_dev_reset_iommu_required() ->
pci_ats_supported(dev) recurses indefinitely on the same device and
overflows the kernel stack or hangs during boot.  The later is_virtfn =3D
1 block on fx->dev[4] in reset_test_supported_scope() has the same
issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com?part=3D9
