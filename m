Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621378;
	b=WbYzzN7R9WUJtZ3N7HtTrlrzAodo6puDtrrg2C7b39BcgMD8uxJzerwW6aaMmaoAkWkF
	 hSuHdgvx5UcdCWq7bxZQmroih9PcFWBbtK1/D80Nq+Ak3vMml6ER971Lm8Lpz2xxl6iMC
	 d4pABak3rvPYrK+I1rRl075n1goK4LGdgVvl+qPivhnWBueO3SmZlbUB5x2jMiq2LmWCh
	 dU1FOC1ITTEOWgsHuohbRC5E0K93Dok7EQ9wqbKmVxRBnpQIbOyh40HJGTMU+MHN9VJLn
	 BPzck/uRfAcFLxaL5mzpY0iCP+FQepW+oj3t9bg/o+Ao1lleIXTYxQX1ttKLJuhVl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621378;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R37HhKOBKAIX8MULjcF3XpOgJU7UMZtY1zPIVZ5WBcg=;
	b=qvoiwccxZ6ggsLzU8aLQvRIRFsr3HffviRcWv08nAVV4F9D726QodR4MBEYE9revS1qw
	 i+o3t7UsYNka6nlDt0S4AILjpn1rsvJHy+ek8KGD+nLdFoyd3/eW9fT5iR27h7KFcivyb
	 gxIAksxIzbU9YGV4iVup7lnFiwQoJmQP75oIUMsIuXrOrVd/jYeA06tg4QfK4j+Z6yqwX
	 /D+NCukfNBcCZ7VyjETDNyUTwwkTkr3HPnoR0YexDfVlZrq+CmjnOTXH2jGWHkSWhKWvU
	 cwxJ8t8YRhl9zcPfvhTlZbbrW7t5aBanL2woQ3hexdP5UUz8w06iZ9DljlSpIanRCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="HUWxVD/p";
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E35606A335;
	Wed, 30 Dec 2026 09:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E35606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HUWxVD/p
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621368; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=R37HhKOBKAIX8MULjcF3XpOgJU7UMZtY1zPIVZ5WBcg=;
	b=HUWxVD/p/SGqeJLwkU2QsAT1lyRd8f9E+Ng/X4LE8FtI5Nz8+YJIN2BbgSiMLLZIFiTuar33THhdjVEnC8WiqbklXDYnObr0KF6FqivNhi0HA2ctCQx5ChD+3Yea4bNPyz55WrINmFBlk257u6BMrouKR6clya7z57P8n3ZeCWA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfGw_1798621363;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfGw_1798621363 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:45 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 0/9] PCI: Block IOMMU activity during slot and bus resets
Date: Wed, 30 Dec 2026 17:02:25 +0800
Message-ID: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Slot and bus resets can reset several functions and downstream devices.
This series blocks IOMMU activity before the physical reset and restores
it before driver reset_done callbacks.

The reset path uses referenced scopes and rechecks the topology. It
restores PCI config, ACS and PASID state before IOMMU RID/PASID state and
ATS re-enable, then invokes driver callbacks only after the entire scope
has recovered.

It also fixes reset object lifetime and lock context handling for IOMMU
groups, hotplug slots and subordinate buses, and propagates transient
reset serialization failures through PowerPC EEH.

Ordinary function reset behavior is unchanged. AER PCI_RESET_NO_RESTORE
is outside the new IOMMU blocking coverage.

---

Changes in v4:
- Complete locked link retraining and rollback, fail-fast public reset
  locking and PowerNV -EAGAIN propagation.
- Track reset cookie/depth across nested completion and release/reprobe;
  reject blocked-alias probing and avoid release-domain attachment after
  pre-attach rejection.
- Use stable VFIO slot membership, per-slot multi-slot reset and precise
  -ENOTTY-only fallback.
- Expand production-path KUnit coverage to 39 cases, including hotplug
  alias probing, deinit, retrain contention and multi-slot cleanup.
- Fix intermediate-build dependencies, reduced-configuration stubs and
  kernel-doc.

Validation:
- ARM64 W=1 object builds at each of the nine patches.
- LOCKDEP, no-LOCKDEP and KASAN+DEBUG_KOBJECT_RELEASE QEMU: 39/39 each.
- PowerPC PowerNV hotplug, EEH and pseries objects built with Clang 17
  and LLD.
- Reduced builds: no-IOMMU, no-IOV, no-KUnit, PCI_QUIRKS=n and
  PCIEPORTBUS=n.
- L3 security review: no findings.
- checkpatch: no errors.

AI-assisted code analysis and KUnit development were used during this
rework.

v3: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>

Jiangtian Feng (9):
  IOMMU: Add safe group handling for PCI resets
  PCI: Retain slot and bus references during resets
  PCI: Serialize hotplug resets and add locked bus wait
  PCI: host-common: Use locked reset during root-port recovery
  powerpc/EEH: Propagate rescan lock state through PE resets
  PCI: Serialize public bridge resets with rescan/remove
  PCI: Block IOMMU activity during slot and bus resets
  VFIO: PCI: Retain reset slot references
  PCI: KUnit: Test IOMMU-aware slot and bus resets

 arch/powerpc/include/asm/eeh.h               |    2 +-
 arch/powerpc/include/asm/ppc-pci.h           |    1 +
 arch/powerpc/kernel/eeh.c                    |   46 +-
 arch/powerpc/kernel/eeh_driver.c             |    2 +-
 arch/powerpc/platforms/powernv/eeh-powernv.c |   15 +-
 arch/powerpc/platforms/pseries/eeh_pseries.c |    3 +-
 drivers/iommu/iommu-priv.h                   |   11 +
 drivers/iommu/iommu.c                        |  354 +++-
 drivers/pci/Kconfig                          |   10 +
 drivers/pci/ats.c                            |    7 +-
 drivers/pci/controller/pci-host-common.c     |    2 -
 drivers/pci/hotplug/pci_hotplug_core.c       |    9 +-
 drivers/pci/hotplug/pciehp.h                 |    6 +-
 drivers/pci/hotplug/pciehp_ctrl.c            |    2 +-
 drivers/pci/hotplug/pciehp_hpc.c             |   22 +-
 drivers/pci/hotplug/pciehp_pci.c             |   30 +-
 drivers/pci/hotplug/pnv_php.c                |   12 +-
 drivers/pci/hotplug/s390_pci_hpc.c           |    3 +-
 drivers/pci/iov.c                            |   10 +-
 drivers/pci/pci.c                            | 1046 ++++++++--
 drivers/pci/pci.h                            |    9 +
 drivers/pci/pci_kunit_group_test.c           |  691 +++++++
 drivers/pci/pci_kunit_test.c                 | 1941 ++++++++++++++++++
 drivers/pci/pcie/bwctrl.c                    |   33 +-
 drivers/pci/quirks.c                         |   30 +-
 drivers/pci/slot.c                           |   13 +-
 drivers/vfio/pci/vfio_pci_core.c             |   55 +-
 include/linux/iommu.h                        |   12 +
 include/linux/pci.h                          |   17 +
 include/linux/pci_hotplug.h                  |    4 +-
 include/linux/vfio_pci_core.h                |    1 +
 31 files changed, 4157 insertions(+), 242 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_group_test.c
 create mode 100644 drivers/pci/pci_kunit_test.c


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.3

