Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622716;
	b=bHURB5NLWlurhR7x6IX3qF7T/JtumlkjC5B4CnOSd7vSqBSIGeuCzF4UUL6bTr+EcL/M
	 vKnG+6xE+vCKbNszmJ2dVQWD1m5VYoZ/S4QEPc4+B+jumwd2JFvQwk2T5o/tfdQ4Rmds1
	 ET5lZldmZHgXCXIo1KTtU52GnOaUdMBzKkh7YrKkFMQAQ1faU8Tq4WDtGCNzRsPSEj7NW
	 bY1Wxe7zsu2IfladcKikdJ3c1TJm+AFrjSFznLGnU50MzLjs3c7we8LQb55C8iK5EVt87
	 oDevtnEViw5j8a47Qisv1gCzhnc3IIHcGCVOqUwJjcpU2zcJRXAaGbshLRGbH1rEKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1wuPhUY9OFmUcO6gWTllNfsgOkWrNldvccbfPVI6kqk=;
	b=tMTQC6nL9Mups0b/zecUBRuecWufXKlC2G8b847r0BRUEFYIt9gRO9lcZzOyOdW9QavF
	 XA9KMX2fDsR5c+ImF/RPwTsV+SbFdcPE3ZnnT6AOiCTxoVaxbUXJwWinirc274FYe0CC1
	 MkIBVENzoJgkGLelv7GAF/pMFGi+jq1DlnRn2xH19Kp55nT6mjml/Ceet8qGYyLDdJOQF
	 Jfu4JEeN6Tk8/eahqZ0/BgvrlMSyXH6rYXbN7HSDgsBFwDZ+OIH2J0ypW7IUamIgD9hEs
	 qzuCYSGM46S/+MbQNQGbMdxV8eicIIpOucBe3e45zxmupYUpb2He1kV2dd6wG7w60uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUscWyQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6529F606A31F;
	Wed, 30 Dec 2026 09:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUscWyQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99181F000D9;
	Wed, 30 Dec 2026 09:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622716;
	bh=1wuPhUY9OFmUcO6gWTllNfsgOkWrNldvccbfPVI6kqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUscWyQOu6cz0xLFgPSECDJWLhmLqQxmFDouhe6ogqgpBpG0mfj89wECMvltdw1tC
	 66fCz/wyG1LaqwDXXqFBrnztGxnnntGCAj7FQ6S47oIeKGoGqTJA49yPhuYgQddLwz
	 h55YTKvbrZDgMd0olMJcF/hgi7JxzbvonV2dmRBVuUUy5TE0DYabRDoj5ONJDmoEGp
	 WwK96qA2X0v3bayUcDjHu1XRsnm9HQOklNqZVyKy4x3BlZ6iplbLTPj9qtBtXuOuzg
	 Nc8usQ3VmaSBHqwqi9fJJMp859dwiC7S1SFirKDIecBEmOtstYpdEvsSGMruuMLzPs
	 8Ox5EAheITCsQ==
Message-ID: <sashiko-outbox-292589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] PCI: Serialize public bridge resets with
 rescan/remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, kvm@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <3b548e1d561a7c382b8c1ef67c25f275a6693bfe.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
 <3b548e1d561a7c382b8c1ef67c25f275a6693bfe.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:25:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] powerpc/eeh: __eeh_pe_reset_full() turns -EAGAIN into -EIO
  without backoff
- [High] powerpc/eeh: __eeh_pe_reset() leaves PE frozen and CFG_BLOCKED
  on -EAGAIN
- [High] pci: trylock in pci_bus_error_reset() aborts AER, link-down,
  and EEH recovery
- [High] pci: trylock in sriov_numvfs_store() breaks sriov_numvfs sysfs
  ABI
- [High] pci: holding pci_rescan_remove_lock across 60s resets stalls
  PCI and VFIO
- [Low] pci: missing locking documentation on exported
  pci_bus_error_reset_locked()
--

commit e7e948435a4024105eeedf5df89b20d9c05826df
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Serialize public bridge resets with rescan/remove

This commit requires pci_rescan_remove_lock in pci_reset_bridge() and
switches pci_bus_error_reset(), pci_try_reset_bridge(), and
sriov_numvfs_store() to use mutex_trylock() returning -EAGAIN on
contention.  It also switches pci_host_reset_root_port() to
pci_bus_error_reset() and propagates -EAGAIN from pnv_eeh_reset().

> diff --git a/arch/powerpc/platforms/powernv/eeh-powernv.c b/arch/powerpc/=
platforms/powernv/eeh-powernv.c
> index 4f71dc097e6e1..058f589d38ffa 100644
> --- a/arch/powerpc/platforms/powernv/eeh-powernv.c
> +++ b/arch/powerpc/platforms/powernv/eeh-powernv.c
> @@ -1116,6 +1116,8 @@ static int pnv_eeh_reset(struct eeh_pe *pe, int opt=
ion, bool rescan_locked)
>  			rc =3D pci_bus_error_reset_locked(bus->self);
>  		else
>  			rc =3D pci_bus_error_reset(bus->self);
> +		if (rc =3D=3D -EAGAIN)
> +			return rc;
>  		if (!rc)
>  			return 0;
>  	}

[Severity: High]
Does returning -EAGAIN directly from pnv_eeh_reset() break
__eeh_pe_reset_full() callers under lock or slot-reference contention?

__eeh_pe_reset_full() retries __eeh_pe_reset() three times with no delay
and overwrites any non-zero return with -EIO.  Since
pci_rescan_remove_lock can be held across multi-second PCI operations, all
three retries fail immediately.

On the unlocked eeh_dev_open() -> eeh_pe_change_owner() path, returning
-EIO skips incrementing edev->pe->pass_dev_cnt while
vfio_pci_core_finish_enable() ignores the error, leaving the VFIO device
enabled on a frozen PE.

On the locked eeh_handle_normal_event() path, a transient -EAGAIN from a
dying slot kobject in pci_reset_bridge() similarly exhausts the retries
and triggers recover_failed, permanently removing the PE's devices.

[Severity: High]
When pnv_eeh_reset() returns -EAGAIN, does __eeh_pe_reset() leave the PE
frozen and marked EEH_PE_CFG_BLOCKED?

__eeh_pe_reset() freezes the PE with EEH_OPT_FREEZE_PE and marks
EEH_PE_CFG_BLOCKED before calling eeh_ops->reset(), with no rollback on
error.

If a VFIO user calls VFIO_EEH_PE_RESET_HOT via
vfio_spapr_ioctl_eeh_pe_op() while another tenant or host operation holds
pci_rescan_remove_lock, the ioctl returns -EAGAIN without resetting the
bus, leaving the PE frozen and config space blocked.

[ ... ]

> diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
> index 9185934a900f2..fc3562044a2d6 100644
> --- a/drivers/pci/iov.c
> +++ b/drivers/pci/iov.c
> @@ -470,7 +470,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
> =20
>  	if (num_vfs =3D=3D 0) {
>  		/* disable VFs */
> -		pci_lock_rescan_remove();
> +		if (!mutex_trylock(&pci_rescan_remove_lock)) {
> +			ret =3D -EAGAIN;
> +			goto exit;
> +		}
>  		ret =3D pdev->driver->sriov_configure(pdev, 0);
>  		pci_unlock_rescan_remove();
>  		goto exit;
> @@ -484,7 +487,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
>  		goto exit;
>  	}
> =20
> -	pci_lock_rescan_remove();
> +	if (!mutex_trylock(&pci_rescan_remove_lock)) {
> +		ret =3D -EAGAIN;
> +		goto exit;
> +	}
>  	ret =3D pdev->driver->sriov_configure(pdev, num_vfs);
>  	pci_unlock_rescan_remove();
>  	if (ret < 0)

[Severity: High]
Is returning -EAGAIN from sriov_numvfs_store() an ABI regression for
/sys/bus/pci/devices/.../sriov_numvfs?

Previously both VF enable and disable paths blocked on
pci_lock_rescan_remove(), so concurrent writes across multiple PFs
serialized cleanly.  Userspace tools and boot scripts do not expect
-EAGAIN from sriov_numvfs on unrelated PCI topology lock contention.

Because sriov_configure() holds the global pci_rescan_remove_lock across
VF creation or removal and this commit also holds it across bridge resets,
parallel multi-PF SR-IOV configuration will now fail immediately with
-EAGAIN.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index e4843c43cb0f7..96e554c7442c0 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5952,6 +5952,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
>   * This function will first try to reset the slots on this bus if the me=
thod is
>   * available. If slot reset is not available, this will fall back to a
>   * secondary bus reset.
> + *
> + * Context: The caller must hold pci_rescan_remove_lock.
>   */
>  static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
>  {
> @@ -5961,6 +5963,7 @@ static int pci_reset_bridge(struct pci_dev *bridge,=
 bool restore)
>  	unsigned int nr_slots =3D 0, i;
>  	int ret =3D 0;
> =20
> +	lockdep_assert_held(&pci_rescan_remove_lock);
>  	bus =3D pci_bus_get(bridge->subordinate);
>  	if (!bus)
>  		return -ENOTTY;

[Severity: High]
Should pci_reset_bridge() require holding the global
pci_rescan_remove_lock across the entire hardware reset and readiness
wait?

pci_reset_bridge() pins bridge->subordinate with pci_bus_get() and
snapshots bus->slots under pci_slot_mutex, yet callers keep
pci_rescan_remove_lock held while __pci_bridge_wait_for_secondary_bus()
polls for up to PCIE_RESET_READY_POLL_MS (60 seconds).

This stalls unrelated PCI hotplug and rescan across all domains and turns
parallel reset_subordinate_store() calls into -EAGAIN failures or
serialized waits.

On PowerNV, an unprivileged VFIO guest issuing VFIO_EEH_PE_RESET_HOT can
also hold this host-wide lock across slow resets and cause unrelated host
or sibling-tenant resets to fail.

[ ... ]

> @@ -6039,7 +6042,13 @@ static int pci_reset_bridge(struct pci_dev *bridge=
, bool restore)
>   */
>  int pci_bus_error_reset(struct pci_dev *bridge)
>  {
> -	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
> +	int rc;
> +
> +	if (!mutex_trylock(&pci_rescan_remove_lock))
> +		return -EAGAIN;
> +	rc =3D pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
> +	pci_unlock_rescan_remove();
> +	return rc;
>  }
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset);

[Severity: High]
Can mutex_trylock(&pci_rescan_remove_lock) in pci_bus_error_reset() abort
PCIe error recovery on transient lock contention?

aer_root_reset() does not retry -EAGAIN: it skips the link reset, clears
PCI_ERR_ROOT_STATUS and re-enables AER interrupts anyway, and returns
PCI_ERS_RESULT_DISCONNECT, causing pcie_do_recovery() to report permanent
failure to all subordinate devices.

In pci_host_reset_root_port(), switching from pci_lock_rescan_remove() to
pci_bus_error_reset() turns contention (such as pciehp_ist handling the
same link-down event) into PCI_ERS_RESULT_DISCONNECT without running
host->reset_root_port().

In pcie-qcom this leaves OUTBOUND_BLOCKER_EN latched, and without
CONFIG_PCIEAER pci_host_recover_root_port() discards the disconnect
result.  On PowerNV, pcibios_set_pcie_reset_state() also ignores -EAGAIN
from eeh_ops->reset(), returning 0 with the PE still frozen and unreset.

[ ... ]

> @@ -6051,7 +6060,13 @@ int pci_bus_error_reset_locked(struct pci_dev *bri=
dge)
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);

[Severity: Low]
Should the exported pci_bus_error_reset_locked() have a kernel-doc comment
specifying that callers must hold pci_rescan_remove_lock?

The locking precondition is only documented on the static helper
pci_reset_bridge(), while adjacent _locked() helpers in drivers/pci/pci.h
require different locks (for example,
pci_bridge_secondary_bus_reset_locked() requires pci_bus_sem).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D6
