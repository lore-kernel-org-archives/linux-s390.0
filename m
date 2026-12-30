Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621383;
	b=PYWGkH0f8wLTebyokQT1rlVQG9ig+2gjjpwlUg4JY0XNbAlhJ2YN+CgrGOlxvnzOciGc
	 61zH2oUo/GsymdQrW7Ar2p+TcSDSvEwovFqoQg7uJWTP7bxPhK5LV1PsbtTkGTHa3NWN6
	 UPGSMNGyoDeqSDC4zGzNWRgDdTgb1qLFGh+3d+vl5NS1V/tBEhbKYU8P3NV3w8+k5RlyV
	 Pit7tmzVCGzJDqj4XxIR3xnUPE538d1fUOBW6angZ6f963rERdZtFlZo7CvA7e1kkDtTD
	 TtrORw6DdXc4kOL6wqFHqkB+HWar7DFlHVUO3ZQp5jtV3KBDnnhf84xYjahicGFzo6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621383;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fusmm4ZBwc53bEgVozgLi8jt0VxswxTuDomLYl2ZkDc=;
	b=enR9Y77IPECY6yGaKlynugUgZiJoYrGGJQrzdFm/kBVPmazBmTU7hKDLTQUXDRy8rAzR
	 NkP2XW6cv5c26mMf969XL9GBTOpL4OTYsPlWcw9tgp424MY1sz+35GpJaOtHTuYs+JYnM
	 H0+jhI0P09o34Vz7Egi55708K+OamBv3JeM+xMqXKJzZFfVBNcZJcNiyK2fp5qzEFOpdN
	 h6dufTC9PGIw2ZGpyvP5ZMseGE95ofBhwCoq68mirUjwbHsHMCEy/N0800/q/39fhKJyU
	 LEjHziuDEwCg7UIC9JT+nSML1ts3kjD04TGsM+07rX99faI92Gv4csTutqR2hzAOTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UoE8kYjP;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F67F606A688;
	Wed, 30 Dec 2026 09:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F67F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UoE8kYjP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621379; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Fusmm4ZBwc53bEgVozgLi8jt0VxswxTuDomLYl2ZkDc=;
	b=UoE8kYjPepXO827BSysjGSmFK5ixs/S7S45Kg6XtMH4xRK+inb/611tKOhDkPobpG8YWM2WFTNMu+GU4UX6SGBPM3XIe2ZXQQQDG6MUv4bsNt1lUOcLrR32BKfp6p57CtayuAuZMwk/ZA674HuTwkoYH579n5DXLftsth1zHm5I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R851e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfPJ_1798621376;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfPJ_1798621376 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:57 +0800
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
Subject: [PATCH v4 5/9] powerpc/EEH: Propagate rescan lock state through PE resets
Date: Wed, 30 Dec 2026 17:02:30 +0800
Message-ID: <4dc22d54723936fbc82e5705244a7b4b11110782.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

EEH normal-event recovery already holds pci_rescan_remove_lock, while
manual recovery and VFIO reset paths enter the same platform callback
without it. Pass the lock context explicitly through the internal full
reset helpers and eeh_ops.reset.

PowerNV uses the no-lock bus lookup and locked PCI error reset only when
the caller already owns the lock. Existing public EEH entry points keep
the original locking behavior, and pseries remains unchanged apart from
the callback signature.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/powerpc/include/asm/eeh.h               |  2 +-
 arch/powerpc/include/asm/ppc-pci.h           |  1 +
 arch/powerpc/kernel/eeh.c                    | 46 +++++++++++++++-----
 arch/powerpc/kernel/eeh_driver.c             |  2 +-
 arch/powerpc/platforms/powernv/eeh-powernv.c | 13 ++++--
 arch/powerpc/platforms/pseries/eeh_pseries.c |  3 +-
 6 files changed, 49 insertions(+), 18 deletions(-)

diff --git a/arch/powerpc/include/asm/eeh.h b/arch/powerpc/include/asm/eeh.h
index b7ebb4ac2c71..33ded0705bc7 100644
--- a/arch/powerpc/include/asm/eeh.h
+++ b/arch/powerpc/include/asm/eeh.h
@@ -217,7 +217,7 @@ struct eeh_ops {
 	struct eeh_dev *(*probe)(struct pci_dev *pdev);
 	int (*set_option)(struct eeh_pe *pe, int option);
 	int (*get_state)(struct eeh_pe *pe, int *delay);
-	int (*reset)(struct eeh_pe *pe, int option);
+	int (*reset)(struct eeh_pe *pe, int option, bool rescan_locked);
 	int (*get_log)(struct eeh_pe *pe, int severity, char *drv_log, unsigned long len);
 	int (*configure_bridge)(struct eeh_pe *pe);
 	int (*err_inject)(struct eeh_pe *pe, int type, int func,
diff --git a/arch/powerpc/include/asm/ppc-pci.h b/arch/powerpc/include/asm/ppc-pci.h
index a8b7e8682f5b..38f6262d2976 100644
--- a/arch/powerpc/include/asm/ppc-pci.h
+++ b/arch/powerpc/include/asm/ppc-pci.h
@@ -56,6 +56,7 @@ struct eeh_dev *eeh_addr_cache_get_dev(unsigned long addr);
 void eeh_slot_error_detail(struct eeh_pe *pe, int severity);
 int eeh_pci_enable(struct eeh_pe *pe, int function);
 int eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed);
+int eeh_pe_reset_full_locked(struct eeh_pe *pe, bool include_passed);
 void eeh_save_bars(struct eeh_dev *edev);
 void eeh_pe_state_mark(struct eeh_pe *pe, int state);
 void eeh_pe_mark_isolated(struct eeh_pe *pe);
diff --git a/arch/powerpc/kernel/eeh.c b/arch/powerpc/kernel/eeh.c
index 2d7898ef6b8c..679f07016653 100644
--- a/arch/powerpc/kernel/eeh.c
+++ b/arch/powerpc/kernel/eeh.c
@@ -745,7 +745,7 @@ int pcibios_set_pcie_reset_state(struct pci_dev *dev, enum pcie_reset_state stat
 
 	switch (state) {
 	case pcie_deassert_reset:
-		eeh_ops->reset(pe, EEH_RESET_DEACTIVATE);
+		eeh_ops->reset(pe, EEH_RESET_DEACTIVATE, false);
 		eeh_unfreeze_pe(pe);
 		if (!(pe->type & EEH_PE_VF))
 			eeh_pe_state_clear(pe, EEH_PE_CFG_BLOCKED, true);
@@ -759,7 +759,7 @@ int pcibios_set_pcie_reset_state(struct pci_dev *dev, enum pcie_reset_state stat
 		eeh_pe_dev_traverse(pe, eeh_disable_and_save_dev_state, dev);
 		if (!(pe->type & EEH_PE_VF))
 			eeh_pe_state_mark(pe, EEH_PE_CFG_BLOCKED);
-		eeh_ops->reset(pe, EEH_RESET_HOT);
+		eeh_ops->reset(pe, EEH_RESET_HOT, false);
 		break;
 	case pcie_warm_reset:
 		eeh_pe_mark_isolated(pe);
@@ -768,7 +768,7 @@ int pcibios_set_pcie_reset_state(struct pci_dev *dev, enum pcie_reset_state stat
 		eeh_pe_dev_traverse(pe, eeh_disable_and_save_dev_state, dev);
 		if (!(pe->type & EEH_PE_VF))
 			eeh_pe_state_mark(pe, EEH_PE_CFG_BLOCKED);
-		eeh_ops->reset(pe, EEH_RESET_FUNDAMENTAL);
+		eeh_ops->reset(pe, EEH_RESET_FUNDAMENTAL, false);
 		break;
 	default:
 		eeh_pe_state_clear(pe, EEH_PE_ISOLATED | EEH_PE_CFG_BLOCKED, true);
@@ -816,10 +816,14 @@ static void eeh_pe_refreeze_passed(struct eeh_pe *root)
 	}
 }
 
+static int __eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed,
+			  bool rescan_locked);
+
 /**
- * eeh_pe_reset_full - Complete a full reset process on the indicated PE
+ * __eeh_pe_reset_full - Complete a full reset process on the indicated PE
  * @pe: EEH PE
  * @include_passed: include passed-through devices?
+ * @rescan_locked: caller holds pci_rescan_remove_lock
  *
  * This function executes a full reset procedure on a PE, including setting
  * the appropriate flags, performing a fundamental or hot reset, and then
@@ -829,7 +833,8 @@ static void eeh_pe_refreeze_passed(struct eeh_pe *root)
  *
  * This function will attempt to reset a PE three times before failing.
  */
-int eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed)
+static int __eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed,
+			       bool rescan_locked)
 {
 	int reset_state = (EEH_PE_RESET | EEH_PE_CFG_BLOCKED);
 	int type = EEH_RESET_HOT;
@@ -851,10 +856,10 @@ int eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed)
 
 	/* Make three attempts at resetting the bus */
 	for (i = 0; i < 3; i++) {
-		ret = eeh_pe_reset(pe, type, include_passed);
+		ret = __eeh_pe_reset(pe, type, include_passed, rescan_locked);
 		if (!ret)
-			ret = eeh_pe_reset(pe, EEH_RESET_DEACTIVATE,
-					   include_passed);
+			ret = __eeh_pe_reset(pe, EEH_RESET_DEACTIVATE,
+					     include_passed, rescan_locked);
 		if (ret) {
 			ret = -EIO;
 			pr_warn("EEH: Failure %d resetting PHB#%x-PE#%x (attempt %d)\n\n",
@@ -890,6 +895,16 @@ int eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed)
 	return ret;
 }
 
+int eeh_pe_reset_full(struct eeh_pe *pe, bool include_passed)
+{
+	return __eeh_pe_reset_full(pe, include_passed, false);
+}
+
+int eeh_pe_reset_full_locked(struct eeh_pe *pe, bool include_passed)
+{
+	return __eeh_pe_reset_full(pe, include_passed, true);
+}
+
 /**
  * eeh_save_bars - Save device bars
  * @edev: PCI device associated EEH device
@@ -1438,16 +1453,18 @@ static int eeh_pe_reenable_devices(struct eeh_pe *pe, bool include_passed)
 
 
 /**
- * eeh_pe_reset - Issue PE reset according to specified type
+ * __eeh_pe_reset - Issue PE reset according to specified type
  * @pe: EEH PE
  * @option: reset type
  * @include_passed: include passed-through devices?
+ * @rescan_locked: caller holds pci_rescan_remove_lock
  *
  * The routine is called to reset the specified PE with the
  * indicated type, either fundamental reset or hot reset.
  * PE reset is the most important part for error recovery.
  */
-int eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed)
+static int __eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed,
+			  bool rescan_locked)
 {
 	int ret = 0;
 
@@ -1460,7 +1477,7 @@ int eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed)
 
 	switch (option) {
 	case EEH_RESET_DEACTIVATE:
-		ret = eeh_ops->reset(pe, option);
+		ret = eeh_ops->reset(pe, option, rescan_locked);
 		eeh_pe_state_clear(pe, EEH_PE_CFG_BLOCKED, include_passed);
 		if (ret)
 			break;
@@ -1477,7 +1494,7 @@ int eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed)
 		eeh_ops->set_option(pe, EEH_OPT_FREEZE_PE);
 
 		eeh_pe_state_mark(pe, EEH_PE_CFG_BLOCKED);
-		ret = eeh_ops->reset(pe, option);
+		ret = eeh_ops->reset(pe, option, rescan_locked);
 		break;
 	default:
 		pr_debug("%s: Unsupported option %d\n",
@@ -1487,6 +1504,11 @@ int eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed)
 
 	return ret;
 }
+
+int eeh_pe_reset(struct eeh_pe *pe, int option, bool include_passed)
+{
+	return __eeh_pe_reset(pe, option, include_passed, false);
+}
 EXPORT_SYMBOL_GPL(eeh_pe_reset);
 
 /**
diff --git a/arch/powerpc/kernel/eeh_driver.c b/arch/powerpc/kernel/eeh_driver.c
index 0e183214f1ab..354e6c654651 100644
--- a/arch/powerpc/kernel/eeh_driver.c
+++ b/arch/powerpc/kernel/eeh_driver.c
@@ -665,7 +665,7 @@ static int eeh_reset_device(struct eeh_pe *pe, struct pci_bus *bus,
 	 * config accesses. So we prefer to block them. However, controlled
 	 * PCI config accesses initiated from EEH itself are allowed.
 	 */
-	rc = eeh_pe_reset_full(pe, false);
+	rc = eeh_pe_reset_full_locked(pe, false);
 	if (rc)
 		return rc;
 
diff --git a/arch/powerpc/platforms/powernv/eeh-powernv.c b/arch/powerpc/platforms/powernv/eeh-powernv.c
index db3370d1673c..4f71dc097e6e 100644
--- a/arch/powerpc/platforms/powernv/eeh-powernv.c
+++ b/arch/powerpc/platforms/powernv/eeh-powernv.c
@@ -1022,6 +1022,7 @@ static int pnv_eeh_reset_vf_pe(struct eeh_pe *pe, int option)
  * pnv_eeh_reset - Reset the specified PE
  * @pe: EEH PE
  * @option: reset option
+ * @rescan_locked: caller holds pci_rescan_remove_lock
  *
  * Do reset on the indicated PE. For PCI bus sensitive PE,
  * we need to reset the parent p2p bridge. The PHB has to
@@ -1030,7 +1031,7 @@ static int pnv_eeh_reset_vf_pe(struct eeh_pe *pe, int option)
  * through FLR. For now, we don't have OPAL APIs to do HARD
  * reset yet, so all reset would be SOFT (HOT) reset.
  */
-static int pnv_eeh_reset(struct eeh_pe *pe, int option)
+static int pnv_eeh_reset(struct eeh_pe *pe, int option, bool rescan_locked)
 {
 	struct pci_controller *hose = pe->phb;
 	struct pnv_phb *phb;
@@ -1078,7 +1079,10 @@ static int pnv_eeh_reset(struct eeh_pe *pe, int option)
 	if (pe->type & EEH_PE_VF)
 		return pnv_eeh_reset_vf_pe(pe, option);
 
-	bus = eeh_pe_bus_get(pe);
+	if (rescan_locked)
+		bus = eeh_pe_bus_get_nolock(pe);
+	else
+		bus = eeh_pe_bus_get(pe);
 	if (!bus) {
 		pr_err("%s: Cannot find PCI bus for PHB#%x-PE#%x\n",
 			__func__, pe->phb->global_number, pe->addr);
@@ -1108,7 +1112,10 @@ static int pnv_eeh_reset(struct eeh_pe *pe, int option)
 		if (option == EEH_RESET_DEACTIVATE)
 			return 0;
 
-		rc = pci_bus_error_reset(bus->self);
+		if (rescan_locked)
+			rc = pci_bus_error_reset_locked(bus->self);
+		else
+			rc = pci_bus_error_reset(bus->self);
 		if (!rc)
 			return 0;
 	}
diff --git a/arch/powerpc/platforms/pseries/eeh_pseries.c b/arch/powerpc/platforms/pseries/eeh_pseries.c
index b12ef382fec7..19267ccb51a5 100644
--- a/arch/powerpc/platforms/pseries/eeh_pseries.c
+++ b/arch/powerpc/platforms/pseries/eeh_pseries.c
@@ -616,10 +616,11 @@ static int pseries_eeh_get_state(struct eeh_pe *pe, int *delay)
  * pseries_eeh_reset - Reset the specified PE
  * @pe: EEH PE
  * @option: reset option
+ * @rescan_locked: caller holds pci_rescan_remove_lock
  *
  * Reset the specified PE
  */
-static int pseries_eeh_reset(struct eeh_pe *pe, int option)
+static int pseries_eeh_reset(struct eeh_pe *pe, int option, bool rescan_locked)
 {
 	return pseries_eeh_phb_reset(pe->phb, pe->addr, option);
 }
-- 
2.47.3

