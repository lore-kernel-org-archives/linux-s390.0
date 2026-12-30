Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622843;
	b=FXhkTcKQma2ezObqKIyNADF5UWgO4CLq6K42Wf0cN9CtoDsECc9WKeNnV7VwVzGHfFvI
	 8O62MjEUJ40Mz07gO5kPoVnWLBHKXRcTd02oWlXGsA2/z6ok38SAWvBvhm0fKvuvVwQgL
	 53XTBVXCqUqtNL+Mar+lRT7kIh3DnLQBDGV17ZjHs9dIY6FOspMOpzDKBTTK6CW5iSpHX
	 M6MqC2FZxhu5AyKUgM4ffw6sXYVK7baAAt3jpihTYj+N3pM+J/cgO03rH0JeWLWYgRfMf
	 2lRjk8vMd3zDsS9zNaDk7jHvDJJHsUvILxzbPoiuqq+7hYUG/SHYnuGAS0s8xqOsQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U0TNsAR0tecBZw1a1+KRJEGRAkr8oCzACS9Nz1efZ+Q=;
	b=B3FGXX0cD2vfBzUJ8LRxuABG0y3qgSZnLzlt+BzgQMj1kjAvPoJXKml8xtc4vgXX7f6E
	 g/UHaUCyDtsgSep7A58lQxT9SJNa06MM/EAMqGREVU6mmDxFvdY0/ZzILzmGCr1jmoEc9
	 kBkWLwwJWdUrx22CjQHnB+29fr1BxeXCYRqsMH12Ps7iCERxA684pWPgJhlyQ9ENR+atM
	 d9RqKvkHFQcpNo+MuB8S7rEbnQl4TUmpX8eEETi2RH+N1lO3zJN5Isd5gp7oV3O/I/o0A
	 lHMe+dh8qUxfWiXaJ/nkBHy11z8LU0BvOU9qQW7Z/p70cS5ubftJmS9GiIKH5XRjo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHcz8Q44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD37606A31F;
	Wed, 30 Dec 2026 09:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHcz8Q44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D461F000D9;
	Wed, 30 Dec 2026 09:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622843;
	bh=U0TNsAR0tecBZw1a1+KRJEGRAkr8oCzACS9Nz1efZ+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iHcz8Q44C9mZvlt72vyDw5/6u+/SmFNaLvsXdvD0Ybv6Hg8jw5hyoitJgE7tmQotQ
	 93oq+85yesJ8G598EO8LUqWQ2g0Ej4aTuR8jKkt5iRiSK1WAoBKzqvYeCsKeY+/dS/
	 wMDFQYRvri3Q2wYMv+/tBTMwYaWCBtIVJd1qrHic7CqcR86p16pzZy7EJhP2nPbxPB
	 fWvTsZpB+4vfw1/9VOYWMoR4uqT2bp5QRsWZ1FI7WRUm66uF0u+6FlcrNLWx5HgR2i
	 dv6JwPqxYOynjN75fLBMGoIspBB1WzV8pMq+j7HBzDT8KlewgOpCT+z2pbqgdD4Xl9
	 Bq3AoBhmMlCXQ==
Message-ID: <sashiko-outbox-292593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:27:22 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Medium] pci: KUnit test breaks build when CONFIG_PCI_PASID is
  disabled
- [Medium] pci: KUnit test breaks link when CONFIG_HOTPLUG_PCI is
  disabled
- [Medium] pci: KUnit test dev->iommu clearing races with IOMMU group
  sysfs
- [Medium] pci: undefined reference to mutex_get_owner() under
  CONFIG_PREEMPT_RT
- [Medium] pci: UAF on worker task_struct in
  reset_test_pcie_retrain_locked()
- [Medium] pci: unsynchronized dev->bus mutation races with lockless
  dev_uevent()
- [Medium] pci: kunit_deactivate_static_stub() under locks can deadlock
  on abort
- [Medium] pci: KUnit tests exercise dead test-only shadow helpers
  instead of pci_reset_scope
- [Medium] PCI: KUnit: NULL deref in pci_domain_nr() during pciehp lock
  handoff tests
- [Low] pci: reset_test_real_group_bus_refcount() asserts exact global
  pci_bus_type kref
- [Low] pci: KUnit test reaches into iommu-priv.h and couples core
  drivers/iommu/
- [Low] PCI: KUnit: leak device locks and refs on scope capture error
- [Low] PCI: KUnit: unconditional pci_dev_unlock() after failed
  pci_dev_trylock()
- [Low] PCI: KUnit: racy mutex_is_locked() check on global
  pci_rescan_remove_lock
- [Low] PCI: KUnit: reset_test_pcie_retrain_locked() stalls >1s without
  KUNIT_CASE_SLOW
--

commit 2623496bdeffebdb7f611ef9113cf6db779fe08e
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: KUnit: Test IOMMU-aware slot and bus resets

This commit adds a PCI KUnit test suite under CONFIG_PCI_KUNIT_TEST covering
IOMMU-aware slot and bus resets, shared IOMMU groups, DMA aliases, SR-IOV,
locked link retraining, and hotplug slot lifecycle handling. It also adds
KUnit static stub hooks and test-only helpers to drivers/pci/ and
drivers/iommu/.

> diff --git a/drivers/iommu/iommu-priv.h b/drivers/iommu/iommu-priv.h
> index 81c5b5ce67ec4..3ac03de05a2ba 100644
> --- a/drivers/iommu/iommu-priv.h
> +++ b/drivers/iommu/iommu-priv.h
> @@ -56,6 +56,17 @@ int iommu_replace_group_handle(struct iommu_group *gro=
up,
>  			       struct iommu_domain *new_domain,
>  			       struct iommu_attach_handle *handle);
> =20
> +#ifdef CONFIG_PCI_KUNIT_TEST
> +int pci_reset_test_setup_default_domain(struct iommu_group *group);
> +unsigned int pci_reset_test_recovery_count(struct iommu_group *group);
> +void pci_reset_test_group_cleanup(struct iommu_group *group);
> +void pci_reset_test_release_device(struct device *dev);
> +void pci_reset_test_clear_dev_iommu(struct device *dev);
> +int pci_reset_test_attach_group_device(struct device *dev);
> +void pci_reset_test_probe_error_deinit(struct device *dev, bool attach_r=
elease);
> +extern struct mutex iommu_probe_device_lock;
> +#endif

[Severity: Low]
Should the PCI KUnit suite avoid reaching into ../iommu/iommu-priv.h and
embedding seven CONFIG_PCI_KUNIT_TEST helpers directly in drivers/iommu/iom=
mu.c?

pci_kunit_group_test.c is the only file outside drivers/iommu/ that includes
iommu-priv.h, directly calling IOMMUFD_INTERNAL APIs, taking the private
iommu_probe_device_lock, and hand-constructing dev_iommu and iommu_device
internals instead of going through an IOMMU-owned test interface.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index ed4ed0760005d..9c8722a64e8c5 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> +void pci_reset_test_clear_dev_iommu(struct device *dev)
> +{
> +	struct iommu_group *group =3D dev->iommu_group;
> +
> +	if (group)
> +		mutex_lock(&group->mutex);
> +	if (dev->iommu)
> +		dev->iommu->iommu_dev =3D NULL;
> +	dev->iommu =3D NULL;
> +	if (group)
> +		mutex_unlock(&group->mutex);
> +}

[Severity: Medium]
Can clearing dev->iommu before removing the device from the group cause a
NULL pointer dereference through IOMMU group sysfs?

reset_test_real_group_init() exposes a real group under
/sys/kernel/iommu_groups/<id>/ with a non-NULL group->default_domain.
reset_test_real_group_exit() (and the alias/release tests) calls
pci_reset_test_clear_dev_iommu() and drops group->mutex before calling
iommu_group_remove_device():

CPU0                                  CPU1
pci_reset_test_clear_dev_iommu()
  mutex_lock(&group->mutex)
  dev->iommu =3D NULL
  mutex_unlock(&group->mutex)
                                      iommu_group_store_type()
                                        mutex_lock(&group->mutex)
                                        iommu_setup_default_domain()
                                          ... -> dev_iommu_ops(dev)
                                            dev->iommu->iommu_dev  <-- NULL
iommu_group_remove_device()

Separately, reset_test_real_release_old_domain() overwrites
rg->dev[0..1].dev.iommu (and frees dev_iommu on error) without holding
group->mutex while the devices are still linked in the sysfs-exposed group,
racing with sysfs readers like iommu_get_group_resv_regions().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 9c3f02e71a520..f8d38cb1fb446 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> +#ifdef CONFIG_PCI_KUNIT_TEST
> +static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *=
last,
> +				   bool *do_iommu)
> +{
> +	struct pci_dev *dev;
> +
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		pci_dev_restore(dev, *do_iommu);
> +		if (dev =3D=3D last)
> +			*do_iommu =3D false;
> +		if (dev->subordinate) {
> +			pci_bridge_wait_for_secondary_bus_locked(dev, "bus reset");
> +			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
> +		}
> +	}
> +}

[ ... ]

> +#ifdef CONFIG_PCI_KUNIT_TEST
> +static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
> +				       struct pci_slot *slot,
> +				       struct pci_dev **last)

[Severity: Medium]
Why are pci_bus_restore_locked(), pci_bus_restore_done_locked(),
pci_slot_restore_locked(), pci_slot_restore_done_locked(), and
pci_bus_reset_iommu_prepare() duplicated under CONFIG_PCI_KUNIT_TEST when
they have no production callers?

Production pci_try_reset_slot_locked() and pci_try_reset_bus() capture
devices into struct pci_reset_scope and call pci_reset_scope_iommu_prepare(=
),
pci_reset_scope_restore(), and pci_reset_scope_done().  Routing four test
cases (including reset_test_real_shared_group(), which also calls
pci_bus_restore_done_locked() while still holding pci_bus_sem, unlike
production pci_try_reset_bus()) through these shadow helpers leaves the
production pci_reset_scope_* paths untested for those cases.

> diff --git a/drivers/pci/pci_kunit_group_test.c b/drivers/pci/pci_kunit_g=
roup_test.c
> new file mode 100644
> index 0000000000000..23fc5a24eb124
> --- /dev/null
> +++ b/drivers/pci/pci_kunit_group_test.c

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(rg->dev); i++) {
> +		if (rg->pci_bus_ref[i]) {
> +			rg->dev[i].dev.bus =3D &reset_test_bus_type;
> +			subsys_put(rg->pci_bus_ref[i]);
> +			rg->pci_bus_ref[i] =3D NULL;
> +		}

[Severity: Medium]
Can overwriting dev->bus while the fake device is still registered in sysfs
cause a NULL function pointer call in dev_uevent()?

reset_test_real_group_init() calls device_add() on reset_test_bus_type (who=
se
.uevent is NULL), then overwrites pdev->dev.bus to &pci_bus_type (whose
.uevent is pci_uevent).  reset_test_real_group_exit() swaps dev.bus back to
&reset_test_bus_type before device_del(), racing with lockless uevent_show(=
):

CPU0 (uevent_show)                    CPU1 (reset_test_real_group_exit)
dev_uevent()
  if (dev->bus && dev->bus->uevent)
  /* sees pci_bus_type, non-NULL */
                                      dev->bus =3D &reset_test_bus_type
  dev->bus->uevent(dev, env)  <-- NULL function pointer call

[ ... ]

> +	device_lock(&rg->dev[0].dev);
> +	device_lock(&rg->dev[1].dev);
> +	down_read(&pci_bus_sem);
> +	last =3D &rg->dev[1];
> +	pci_bus_restore_locked(&rg->bus, last, &do_iommu);
> +	pci_bus_restore_done_locked(&rg->bus);
> +	kunit_deactivate_static_stub(test, pci_restore_state);
> +	kunit_deactivate_static_stub(test, pci_restore_state_early);
> +	kunit_deactivate_static_stub(test, pci_restore_state_late);
> +	up_read(&pci_bus_sem);
> +	device_unlock(&rg->dev[1].dev);
> +	device_unlock(&rg->dev[0].dev);

[Severity: Medium]
Can calling kunit_deactivate_static_stub() while holding pci_bus_sem and
both device locks deadlock the KUnit thread on abort?

__kunit_activate_static_stub() does not check for kunit_alloc_resource()
failure, so on OOM a stub is left unregistered and
kunit_deactivate_static_stub() aborts the test via KUNIT_ASSERT_PTR_NE_MSG(=
).
That skips up_read(&pci_bus_sem) and both device_unlock() calls, leaking
pci_bus_sem globally and causing reset_test_exit() -> device_del() ->
device_lock() to self-deadlock.  Moving the three
kunit_deactivate_static_stub() calls after device_unlock(&rg->dev[0].dev)
avoids this.

[ ... ]

> +static void reset_test_real_group_bus_refcount(struct kunit *test)
> +{
> +	struct reset_test_real_group *rg;
> +	unsigned int before, during, after;
> +
> +	before =3D reset_test_pci_bus_kref();
> +	KUNIT_ASSERT_GT(test, before, 0);
> +	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
> +	rg =3D reset_test_current_real_group(test);
> +	during =3D reset_test_pci_bus_kref();
> +	KUNIT_EXPECT_EQ(test, during, before + ARRAY_SIZE(rg->dev));
> +	reset_test_real_group_exit(test);
> +	after =3D reset_test_pci_bus_kref();
> +	KUNIT_EXPECT_EQ(test, after, before);
> +}

[Severity: Low]
Will asserting exact equality on the global pci_bus_type kref flake under
concurrent driver-core activity?

Any concurrent async PCI probe, hotplug event, or sysfs traversal acquires
and drops references on pci_bus_type while this test runs.  This also
requires including the driver-core private header ../base/base.h just to
inspect sp->subsys.kobj.kref.

> diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
> new file mode 100644
> index 0000000000000..d479d8270246b
> --- /dev/null
> +++ b/drivers/pci/pci_kunit_test.c

[ ... ]

> +	for (i =3D 0; i < 1000; i++) {
> +		publication_wait =3D mutex_get_owner(&fx->slot[0].reset_lock) =3D=3D
> +				   (unsigned long)worker &&
> +				   (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
> +				   !completion_done(&ctx.done);
> +		if (publication_wait)
> +			break;
> +		fsleep(1000);
> +	}

[Severity: Medium]
Does this break linking when CONFIG_PREEMPT_RT=3Dy?

mutex_get_owner() is only defined inside #ifndef CONFIG_PREEMPT_RT in
kernel/locking/mutex.c, and PCI_KUNIT_TEST does not exclude PREEMPT_RT.
reset_test_destroy_is_waiting() and reset_test_abba_lock_worker() also call
mutex_get_owner() unconditionally.

[ ... ]

> +static int reset_test_hotplug_destroy_worker(void *data)
> +{
> +	struct reset_test_hotplug_destroy_ctx *ctx =3D data;
> +
> +	complete(&ctx->started);
> +	pci_hp_destroy(ctx->hotplug);
> +	kfree(ctx->hotplug);
> +	complete(&ctx->done);
> +	return 0;
> +}

[Severity: Medium]
Does calling pci_hp_destroy() unconditionally break linking when
CONFIG_HOTPLUG_PCI=3Dn?

pci_hp_destroy() is only built in drivers/pci/hotplug/pci_hotplug_core.c
under CONFIG_HOTPLUG_PCI and has no inline stub, while PCI_KUNIT_TEST does
not depend on HOTPLUG_PCI.  Guarding this test with CONFIG_HOTPLUG_PCI or
adding HOTPLUG_PCI to PCI_KUNIT_TEST dependencies would fix the link failur=
e.

[ ... ]

> +	worker =3D kthread_run(reset_test_write_hold_worker, &ctx,
> +			     "pci-reset-retrain-writer");

[ ... ]

> +	rc =3D pcie_failed_link_retrain_locked(dev);
> +	up_read(&pci_bus_sem);
> +	complete(&ctx.release);
> +	KUNIT_EXPECT_EQ(test, kthread_stop(worker), 0);

[Severity: Medium]
Can kthread_stop(worker) trigger a use-after-free on worker's task_struct?

reset_test_write_hold_worker() returns immediately after ctx.release is
completed without waiting for kthread_should_stop(), and kthread_run() does
not pin an extra reference on worker before waking it:

CPU0 (test)                           CPU1 (worker)
up_read(&pci_bus_sem)
complete(&ctx.release)
                                      wait_for_completion_timeout() returns
                                      up_write(&pci_bus_sem)
                                      return 0 -> kthread_exit()
                                      put_task_struct(worker)  /* freed */
kthread_stop(worker)  <-- use-after-free

Using kthread_create() + get_task_struct() + wake_up_process() and
kthread_stop_put(), as the other kthread tests in this file do, prevents
worker from being freed early.

[ ... ]

> +static void reset_test_restore_pasid_stage(struct kunit *test)
> +{
> +	struct reset_test_fixture *fx =3D test->priv;
> +	struct pci_dev *pdev =3D &fx->dev[0];
> +	struct pci_ops ops =3D {
> +		.read =3D reset_test_config_read,
> +		.write =3D reset_test_config_write,
> +	};
> +	struct pci_ops *saved_ops =3D fx->bus[0].ops;
> +
> +	pdev->pasid_enabled =3D 1;
> +	pdev->pasid_cap =3D 0x100;

[Severity: Medium]
Does this fail to compile when CONFIG_PCI_PASID=3Dn?

struct pci_dev::pasid_cap is compiled out unless CONFIG_PCI_PASID is
enabled, and pci_restore_pasid_state() becomes a no-op stub, while
PCI_KUNIT_TEST only depends on PCI_ATS (which does not select PCI_PASID).
Guarding reset_test_restore_pasid_stage() and its KUNIT_CASE entry with
CONFIG_PCI_PASID (or depending on PCI_PASID) would avoid the build break.

[ ... ]

> +	down_read(&ctrl->reset_lock);
> +	rc =3D pciehp_configure_device(ctrl);
> +	lockdep_assert_held(&ctrl->reset_lock);
> +	up_read(&ctrl->reset_lock);
> +	kunit_deactivate_static_stub(test, pciehp_check_link_status);
> +	kunit_deactivate_static_stub(test, pciehp_query_power_fault);
> +	KUNIT_EXPECT_EQ(test, rc, -EEXIST);
> +	KUNIT_EXPECT_EQ(test, fx->link_checks, 1);
> +	KUNIT_EXPECT_EQ(test, fx->power_fault_queries, 1);
> +	KUNIT_EXPECT_FALSE(test, mutex_is_locked(&pci_rescan_remove_lock));

[Severity: Medium]
Will pciehp_configure_device() and pciehp_unconfigure_device() crash with a
NULL pointer dereference in pci_domain_nr() when CONFIG_PCI_DEBUG=3Dy or
pciehp dynamic debug is enabled?

Both tests leave bus->sysdata as NULL on the fake pci_bus instances, so on
x86 (where pci_domain_nr() dereferences to_pci_sysdata(bus)->domain), the
ctrl_dbg(..., pci_domain_nr(parent), ...) calls in pciehp_configure_device()
and pciehp_unconfigure_device() dereference NULL.

[Severity: Low]
Can KUNIT_EXPECT_FALSE(test, mutex_is_locked(&pci_rescan_remove_lock)) fail
spuriously if another thread holds the global pci_rescan_remove_lock?

mutex_is_locked() checks global lock state rather than whether the current
test leaked it; reset_test_expect_lock_held(test, &pci_rescan_remove_lock,
false) already checks current-task ownership.  The same check appears in
reset_test_pciehp_unconfigure_lock_handoff().

[ ... ]

> +	rc =3D pci_reset_scope_capture(&scope, &fx->bus[0], &fx->slot[0]);
> +	KUNIT_EXPECT_EQ(test, rc, 0);
> +	for (i =3D 0; i < scope.nr_devices; i++) {
> +		if (scope.devices[i] =3D=3D &fx->dev[0])
> +			found =3D true;
> +	}
> +	KUNIT_EXPECT_TRUE(test, found);
> +
> +	downgrade_write(&pci_bus_sem);
> +	up_read(&pci_bus_sem);
> +	wait_for_completion(&ctx.done);
> +	KUNIT_EXPECT_FALSE(test,
> +			pci_reset_scope_matches_top(&scope, &fx->bus[0], &fx->slot[0]));
> +	pci_reset_scope_unlock(&scope);

[Severity: Low]
Does an allocation failure in pci_reset_scope_capture() leak the device
locks and pci_dev references acquired by pci_slot_trylock()?

When pci_reset_scope_capture() fails, scope.nr_devices remains 0, so
pci_reset_scope_unlock(&scope) only unlocks scope.root->self and leaves
fx->dev[0,2,3,4,5] locked with leaked references instead of unwinding via
pci_slot_unlock(&fx->slot[0]).

> +	if (!pci_dev_trylock(&fx->dev[0]))
> +		KUNIT_FAIL(test, "device lock leaked after scope cleanup\n");
> +	pci_dev_unlock(&fx->dev[0]);

[Severity: Low]
Should pci_dev_unlock(&fx->dev[0]) be skipped when pci_dev_trylock() fails?

Calling pci_dev_unlock() after a failed trylock produces an unbalanced
unlock if a leak is detected.  reset_test_capture_failure_unlocks_all() has
the same unconditional pci_dev_unlock() after KUNIT_EXPECT_TRUE(test,
pci_dev_trylock(...)) for fx->dev[i] and fx->upstream.

[ ... ]

> +#if defined(CONFIG_PCI_QUIRKS) && defined(CONFIG_PCIEPORTBUS)
> +	KUNIT_CASE(reset_test_pcie_retrain_locked),
> +#endif

[Severity: Low]
Should reset_test_pcie_retrain_locked be registered with KUNIT_CASE_SLOW()?

reset_test_link_config_write() intentionally omits PCI_EXP_LNKSTA_DLLLA at
8.0 GT/s, so pcie_failed_link_retrain_locked() always polls for the full
1000 ms PCIE_LINK_RETRAIN_TIMEOUT_MS while holding pci_bus_sem with a queued
writer, exceeding KUnit's 1-second normal-speed threshold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D9
