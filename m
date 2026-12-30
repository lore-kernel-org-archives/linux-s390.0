Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622506;
	b=4xLVKQ5wBecIgLyJ9PSPvkDauoFQT+5jSQiB5GFgRvyDhVQE+7ZWi1ea++kJZk2LAbHM
	 9fAwOePJ3nlGfz5bCAHQ+r+7y88oywXxBwpDbPGKRYg3RS764kll5qYgOcaV5ot7k6k7o
	 BX96aQlrTN8srKINi5HHFxuFOZ7vhyRCKdXUeJQFl9I08pOfVAlG+uk0Zw+rTeP7Sve9u
	 UrN18lwI3n3Qr+WJjXlUCzQesdgPLmTitjS2Ulj9cNbGWdLmH9Di6VaxfuC4a/kzsr5eK
	 uBTt0AOioN0c6D5xzaKO39RVAJ+rCbQogq4wYoIWUmN/uSQqQvrss8kOBI7Ong+hIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fIKcVCpF9UQ37MXMBfLdLz5egCMCHflhXGzVJWtiENw=;
	b=n1fymUf6mHm2crxYxDG07872IElH81NAXWerEZh869gbpPx1nxGeGp4YB0y0AMD3L4IC
	 OnA/XbNO/+x7ubGmBGGFclMnuJeX+SH8mOb6jKpj/deNz25wLEnbfo79XWrCdNdyS+CRj
	 iS2jkYdEO52ZBx5KR06x0l8YO5HYQEJsms/OYOUwZXji+TPVQ7p5DqmgOCij+zaXz/NYa
	 f66UVKPegzBJgh0jESPL52LfYo0Iq4Pyd6c9cnLR66e1V3MEhMxYDfb4J24Mx9iFinxyy
	 DMOzz1ZeUQqrJrwSLGCaurH/vtnCNgX6WJY16ovcQG9085n+WmLvTxVBcPBuss6fMww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpGvIVdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EEB606A31F;
	Wed, 30 Dec 2026 09:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpGvIVdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6DB71F000D9;
	Wed, 30 Dec 2026 09:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622506;
	bh=fIKcVCpF9UQ37MXMBfLdLz5egCMCHflhXGzVJWtiENw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dpGvIVdXxxpyfIb54BTTSluJuxZfLOxnhrOex/XSPL3JPSEIbzR8ZYRLQfqi5yNgV
	 SoKiKLeNeW/Nx1lQsBGX3uW2PlX9Urt1ZvIq7gM6KdC+kHiskZr+uHHMBXHjvLAh0H
	 PSu5AExAke74vUSKAYTL3ZqIuwy7ZQivTo4GA2PZT+YYRkR0EjlDH1ob2bHWuqWoSp
	 VMnsf7zmLczCSwbPvPmnXiuVw/7ZuajpPY/kfiL0WBiPXtWMp/L97mqNXuoonQ0xL5
	 AA8uUid6mQncvWx/5opK9CuTQrnQaljA6Tf3ZnmB5OQDWtdr1CQOccSD4rQnT076eo
	 DdXPO5Ie0fddg==
Message-ID: <sashiko-outbox-292582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] IOMMU: Add safe group handling for PCI resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <c4a16977d39c2a8c87d79aabec15d77352700976.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <c4a16977d39c2a8c87d79aabec15d77352700976.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:21:45 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] iommu: -EOPNOTSUPP on unblocked DMA alias breaks
  pci_init_reset_methods()
- [Medium] iommu: lock-drop race in pci_dev_reset_iommu_done() wedges
  recovery_cnt
- [Medium] iommu: mid-reset IOMMU probe triggers -EAGAIN and WARN_ON in
  reset_iommu
- [Medium] iommu: global iommu_probe_device_lock held across slow reset
  and teardown
- [Medium] iommu: rejected alias probe still clobbers shared RID
  hardware state
- [Low] iommu: inaccurate commit message and stale
  pci_dev_reset_iommu_prepare() doc
- [Low] iommu: undocumented reset predicate exports and redundant
  no-group relocking
- [Low] iommu: missing Fixes trailers for PCI reset group lookup and
  removal fixes
- [Low] iommu: double global lock on non-ATS/non-IOMMU PCI reset paths
- [Low] iommu: quadratic group and alias scans under global probe lock
- [Low] iommu: duplicated lock and group refcount unwind in PCI reset
  helpers
- [Low] iommu: undisclosed pci_ats_supported() change and DMA-alias
  message mismatch
--

commit e050b6e460e8466b90c142d716c2bd50d34d09c1
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> IOMMU: Add safe group handling for PCI resets
>
> PCI reset preparation and restoration can race with group removal,
> reprobe and handle replacement. Serialize group lookup with
> iommu_probe_device_lock and hold a group reference and the group mutex
> through each operation.
>
> Track reset cookie and depth across prepare/done so nested resets,
> release/reprobe and stale completion cannot restore the wrong group
> device generation. Reject new preparation until stale depth is drained.
>
> Check DMA aliases when preparing a reset and when attaching a newly
> probed device. Reject aliases of blocked devices, including non-ATS
> siblings, and skip release-domain attachment only when pre-attach
> validation rejected the device. Preserve non-ATS and non-IOMMU no-op
> paths.
>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

[Severity: Low]
This fixes the pre-existing unlocked pdev->dev.iommu_group lookup in
pci_dev_reset_iommu_prepare()/done() and the group->recovery_cnt leak and
wrong old_domain on blocked device removal.  Should it include:

  Fixes: c279e83953d9 ("iommu: Introduce pci_dev_reset_iommu_prepare/done()=
")
  Fixes: b296ca1fb43a ("iommu: Replace per-group resetting_domain with per-=
gdev blocked flag")

[Severity: Low]
Is the commit message accurate in claiming that handle-replacement races
are fixed here?  iommu_replace_group_handle() and
iommu_replace_device_pasid() synchronize only via group->mutex, which
pci_dev_reset_iommu_prepare() and pci_dev_reset_iommu_done() already held.

Also, the kernel-doc on pci_dev_reset_iommu_prepare() still states that
callers must prevent racy iommu_release_device() calls to avoid a
use-after-free of dev->iommu_group, which now contradicts the
iommu_probe_device_lock serialization added by this patch.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index ad84d450eb926..ed4ed0760005d 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> @@ -628,6 +633,7 @@ static int __iommu_probe_device(struct device *dev, s=
truct list_head *group_list

[ ... ]

>  	if (group->default_domain)
>  		iommu_create_device_direct_mappings(group->default_domain, dev);
>  	if (group->domain) {
> -		ret =3D __iommu_device_set_domain(group, dev, group->domain, NULL,
> -						0);
> +		ret =3D __iommu_group_attach_device(group, gdev, &attach_skipped);
>  		if (ret)
>  			goto err_remove_gdev;
>  	} else if (!group->default_domain && !group_list) {
> @@ -703,7 +708,7 @@ static int __iommu_probe_device(struct device *dev, s=
truct list_head *group_list
>  	list_del(&gdev->list);
>  	__iommu_group_free_device(group, gdev);
>  err_put_group:
> -	iommu_deinit_device(dev);
> +	iommu_deinit_device(dev, group->domain, !attach_skipped);
>  	mutex_unlock(&group->mutex);
>  	iommu_group_put(group);

[Severity: Medium]
Does skipping release_domain in iommu_deinit_device() prevent a rejected
DMA-aliased sibling probe from clobbering the resetting sibling's shared
RID hardware state?

__iommu_group_attach_device() runs after iommu_init_device() has already
invoked ops->probe_device(), and error unwinding in iommu_deinit_device()
still calls ops->release_device() even when attach_release is false.

On Intel VT-d scalable mode, intel_iommu_release_device() calls
intel_pasid_teardown_sm_context() -> device_pasid_table_teardown(), which
clears Present and zeroes the shared alias context entry;
pci_dev_reset_iommu_done() does not rebuild it, leaving the resetting
sibling's DMA permanently broken.  On AMD-Vi, amd_iommu_probe_device()
overwrites the shared alias DTE via clone_alias() before rejection and
never restores it.

[ ... ]

> @@ -4124,6 +4143,43 @@ int iommu_replace_group_handle(struct iommu_group =
*group,

[ ... ]

> +static int pci_reset_prepare_without_group(struct pci_dev *pdev)
> +{
> +	int ret =3D 0;
> +
> +	mutex_lock(&iommu_probe_device_lock);
> +	if (pdev->reset_iommu_depth ||
> +	    (pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev) &&
> +	     pdev->dev.iommu_group))
> +		ret =3D -EAGAIN;
> +	mutex_unlock(&iommu_probe_device_lock);
> +	return ret;
> +}

[Severity: Medium]
Can an IOMMU probe racing with a no-IOMMU PCI reset trigger a spurious
-EAGAIN here or a WARN_ON() in pci_dev_reset_iommu_done()?

Because pci_reset_group_lock() drops iommu_probe_device_lock before
calling pci_reset_prepare_without_group(), a probe occurring in that gap
causes a spurious -EAGAIN instead of preparing the newly attached group.

When pci_reset_prepare_without_group() succeeds, it leaves
pdev->reset_iommu_depth and pdev->reset_iommu_cookie at 0.  If
bus_iommu_probe() -> probe_iommu_group() -> __iommu_probe_device() then
probes the device mid-reset (which does not take device_lock()), it
attaches group->default_domain while the device is resetting, and
pci_dev_reset_iommu_done() later sees matching zero cookies and fires
WARN_ON(!gdev->reset_depth || !pdev->reset_iommu_depth).

> @@ -4150,27 +4206,56 @@ EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, =
"IOMMUFD_INTERNAL");

[ ... ]

> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group))
> +		return PTR_ERR(group);
> +	if (!group)
> +		return pci_reset_prepare_without_group(pdev);

[Severity: Low]
Does this double-lock iommu_probe_device_lock on every non-ATS or
non-IOMMU PCI reset?

pci_reset_group_lock() acquires and releases iommu_probe_device_lock
before returning NULL, and pci_reset_prepare_without_group() (and
pci_reset_done_without_group() in pci_dev_reset_iommu_done()) immediately
acquires and releases it a second time.  Both pci_reset_group_lock() and
pci_dev_reset_iommu_required() also acquire the global lock before
checking pci_ats_supported(), which only reads PCI device fields not
protected by iommu_probe_device_lock.

>  	gdev =3D __dev_to_gdev(&pdev->dev);
> -	if (WARN_ON(!gdev))
> +	if (WARN_ON(!gdev)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
>  		return -ENODEV;
> +	}

[Severity: Low]
The three-line unlock and put sequence (mutex_unlock(&group->mutex),
iommu_group_put(group), mutex_unlock(&iommu_probe_device_lock)) is
repeated 15 times across pci_dev_reset_iommu_prepare(),
pci_dev_reset_iommu_alias_unsupported(), and pci_dev_reset_iommu_done().
A symmetric pci_reset_group_unlock() helper or a goto out_unlock label in
each function would avoid duplicating the release ordering.

[ ... ]

> +	if (pci_reset_group_alias_unsupported(pdev, group, gdev)) {
> +		mutex_unlock(&group->mutex);
> +		iommu_group_put(group);
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Does returning -EOPNOTSUPP whenever any unblocked DMA-aliased sibling
exists break single-device resets and pci_init_reset_methods()?

Previously, single-device resets on an ATS-capable device with an
unblocked DMA-aliased sibling succeeded.  In addition,
__pci_dev_specific_reset() and pci_reset_bus_function() call
pci_dev_reset_iommu_prepare() unconditionally even during
PCI_RESET_PROBE:

drivers/pci/pci.c:pci_init_reset_methods() {
    ...
	for (m =3D 1; m < PCI_NUM_RESET_METHODS; m++) {
		rc =3D pci_reset_fn_methods[m].reset_fn(dev, PCI_RESET_PROBE);
		if (!rc)
			dev->reset_methods[i++] =3D m;
		else if (rc !=3D -ENOTTY)
			break;
	}
    ...
}

Returning -EOPNOTSUPP during probing logs a spurious pci_err() and aborts
the discovery loop early, skipping all remaining reset methods.  Also,
pci_dev_reset_iommu_done() still keeps the FIXME warning for
group_device_dma_alias_is_blocked(), which contradicts rejecting all
aliased topologies here.

[ ... ]

> @@ -4251,6 +4345,90 @@ static bool group_device_dma_alias_is_blocked(stru=
ct iommu_group *group,

[ ... ]

> +static bool pci_reset_group_alias_unsupported(struct pci_dev *pdev,
> +					      struct iommu_group *group,
> +					      struct group_device *gdev)
> +{
> +	struct group_device *sibling;
> +
> +	lockdep_assert_held(&group->mutex);
> +	for_each_group_device(group, sibling) {
> +		if (sibling =3D=3D gdev || !dev_is_pci(sibling->dev) ||
> +		    !dev_has_iommu(sibling->dev))
> +			continue;
> +		if (pci_for_each_dma_alias(pdev, group_device_cmp_dma_alias,
> +					   to_pci_dev(sibling->dev)))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Low]
Can the alias scans in pci_reset_group_alias_unsupported() and
group_device_dma_alias_is_blocked() scale quadratically while holding
iommu_probe_device_lock and group->mutex?

group_device_dma_alias_is_blocked() now runs on every __iommu_probe_device()
into an active group and walks group->devices without checking
!group->recovery_cnt first.  In pci_reset_group_alias_unsupported(),
group_device_cmp_dma_alias() nests a second pci_for_each_dma_alias() per
alias, which for 256-alias devices such as quirk_plx_ntb_dma_alias()
executes up to 65,536 alias comparisons per sibling under the global lock.

> +static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev)
> +{
> +	struct iommu_group *group;
> +
> +	mutex_lock(&iommu_probe_device_lock);
> +	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev)) {
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return NULL;
> +	}
> +	group =3D pdev->dev.iommu_group;
> +	if (!group) {
> +		mutex_unlock(&iommu_probe_device_lock);
> +		return ERR_PTR(-ENODEV);
> +	}
> +	iommu_group_ref_get(group);
> +	mutex_lock(&group->mutex);
> +	return group;
> +}

[Severity: Medium]
Does holding global iommu_probe_device_lock across group->mutex and the
entire reset prepare, done, and release paths serialize unrelated PCI
resets and IOMMU probes system-wide?

While iommu_probe_device_lock is held, pci_dev_reset_iommu_prepare() and
pci_dev_reset_iommu_done() perform blocking-domain allocation, hardware
attach_dev() with ATS invalidation and IOPF workqueue flushes (such as
Intel VT-d blocking_domain_attach_dev()), and per-PASID loops.
iommu_release_device() also unconditionally takes the global lock on every
BUS_NOTIFY_REMOVED_DEVICE and holds it across full teardown.

On multi-VF virtualization hosts tearing down or resetting VFs in parallel
(for example via vfio_pci_core_disable() -> pci_try_reset_function()), a
single slow ATS invalidation or contended group->mutex stalls all
unrelated PCI resets and IOMMU probes/removals across separate IOMMUs.

> +bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
> +{
> +	guard(mutex)(&iommu_probe_device_lock);
> +	return pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev);
> +}
> +EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_required);
> +
> +bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
> +{
> +	struct iommu_group *group =3D NULL;
> +	struct group_device *gdev;
> +	bool unsupported;
> +
> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group))
> +		return true;
> +	if (!group)
> +		return false;

[Severity: Low]
pci_dev_reset_iommu_required() and pci_dev_reset_iommu_alias_unsupported()
are newly exported GPL symbols that are not mentioned in the commit
message and lack kernel-doc describing their sleeping mutex requirements
and point-in-time snapshot semantics.

Their missing-group handling is also inconsistent:
pci_dev_reset_iommu_required() does not check pdev->dev.iommu_group,
whereas pci_dev_reset_iommu_alias_unsupported() maps IS_ERR(group)
(-ENODEV) and missing gdev lookup errors to true, conflating lookup errors
with an unsupported DMA alias.

[ ... ]

> @@ -4267,28 +4445,60 @@ static bool group_device_dma_alias_is_blocked(str=
uct iommu_group *group,

[ ... ]

> +	group =3D pci_reset_group_lock(pdev);
> +	if (IS_ERR(group) || !group) {
> +		pci_reset_done_without_group(pdev);
> +		return;
> +	}

[Severity: Medium]
Can the lock-drop window between pci_reset_group_lock() and
pci_reset_done_without_group() clear a concurrent reset's cookie and
permanently wedge group->recovery_cnt?

Callers such as ixgbe_check_for_bad_vf() invoke pcie_flr() without
pci_dev_lock(), allowing overlapping reset sequences:

CPU0                              CPU1
pci_dev_reset_iommu_done(pdev)
  pci_reset_group_lock(pdev)
    lock(iommu_probe_device_lock)
    !dev_has_iommu() -> unlock
                                  __iommu_probe_device(pdev)
                                  pci_dev_reset_iommu_prepare(pdev)
                                    gdev->blocked =3D true
                                    gdev->reset_depth =3D 1
                                    pdev->reset_iommu_depth =3D 1
                                    pdev->reset_iommu_cookie =3D C
                                    group->recovery_cnt++
  pci_reset_done_without_group()
    lock(iommu_probe_device_lock)
    pdev->reset_iommu_depth--     <-- clears CPU1's live state
    pdev->reset_iommu_cookie =3D 0
                                  pci_dev_reset_iommu_done(pdev)
                                    cookie mismatch -> WARN_ON(1)
                                    returns without unblocking

Because pci_reset_done_without_group() decrements pdev->reset_iommu_depth
without rechecking for an active group, CPU1's done call hits the cookie
mismatch and leaves the device permanently parked in
group->blocking_domain with group->recovery_cnt leaked.  Handling the
no-group path under the initial iommu_probe_device_lock acquisition would
close this window.

> diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
> index 9cb23780093dd..34147f86376f5 100644
> --- a/drivers/pci/ats.c
> +++ b/drivers/pci/ats.c
> @@ -43,8 +43,11 @@ bool pci_ats_supported(struct pci_dev *dev)
>  	if (!dev->ats_cap || dev->untrusted)
>  		return false;
> =20
> -	if (dev->is_virtfn)
> -		return pci_ats_supported(pci_physfn(dev));
> +	if (dev->is_virtfn) {
> +		if (!dev->physfn)
> +			return false;
> +		return pci_ats_supported(dev->physfn);
> +	}
> =20
>  	return true;
>  }

[Severity: Low]
Why is pci_ats_supported() changed here to bypass pci_physfn() and check
dev->physfn for NULL without any mention in the commit message?  All other
VF checks in drivers/pci/ats.c still use pci_physfn(dev), so this PCI core
change looks unrelated to the IOMMU group handling described in the commit
log.

Similarly, the commit message says to reject aliases of blocked devices,
whereas pci_reset_group_alias_unsupported() rejects resets whenever any
DMA-aliased PCI sibling with an IOMMU is in the group, even if unblocked,
while pci_dev_reset_iommu_done() still retains the now-stale FIXME warning
for group_device_dma_alias_is_blocked().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D1
