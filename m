Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876000;
	b=Hc95D23Vd6SeXygjKjTuhIP5AIMi1k7sdt65HxSqI1NpjJZS7Ygxo7UqmIRVCrqFPAxF
	 2bpFjZA3nc+nhIISjxSNUBPHQZCMmE2icCqghcuzW+vM+UPwo1g7Kfy5chxCv/gz49PWA
	 TKp5E8SMDDaIidmcidBIkn6wo5ITBFxlFRb0lr6nPYQzBNZ2O+IDNBEX4x4RcIQKcgCyU
	 rua5K17FjJUD2PfDziKlG5LPoDMhu1eQf24FIlzr1wOEnKKfX2mfGjdu/M34VTCEwpT6j
	 g2eFVPy30F8QKJlotyqvKLu3G6SBEV5feH64DWYhWM/sCuCYtKI+CYl5WI1jT5AZaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mE/zSpZExxlgtHpXvelKR+JioBhG/yHDOZn3tmrB6Xk=;
	b=TRCZm9VdBxXIKb6NA+9AkRIaIbS26cYkXiSiGbfT+2eh74T6l2Ut2NPhA2e/6KNGeepF
	 LIMlZU2zYp3Tc4P3z81UJYjb9jIzYgeL7pwcJxKVmyrVheKvqUwAFycJvkcGLBKHAA9oy
	 ReSVng1I4/sdcDgOMIJBG6ryuPPqjcBebg8NFqIVZuPmHAmiH4u0iZ1tXCyhme16tLc7q
	 SaDZruUKJFj6MfnOZ3yLXxcx1/8Edtz1qNzx062t8XlAeeXMIRIjaS0RAN0h3+VrW5hwL
	 tZiwHm4WYpREcbDlTCaJxOi6OZmF/Ev+TDyNprjFIo+rRb69me3BcIhUQxK/vfEe5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ddMsN/Mt";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A12606DA5A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A12606DA5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ddMsN/Mt
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUR1d709622
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mE/zSpZExxlgtHpXv
	elKR+JioBhG/yHDOZn3tmrB6Xk=; b=ddMsN/MtljgzZPqx362DoMlH+RIYTh0Ue
	y4BlHmgmDcnU1PGdu1Q+STdA002PeqH56og8mdVPmIWHB4L8ZE/vZlKF7buXAqHQ
	NKUHRBLta+2OOB+iithy294oiVbPfLQUghjqMYpD5kxXzhrLLm5RujqCvBkLOmgz
	fh9fxYNF0Vhkko3AFtIGdnQVYt+q5gM2o4NfYnVZGL+VVwHQ/7q2PhvdOwOiPX95
	mcnRn9SisTIjFMatvPq2dHBiLDSHMfAApf86vqGjkF28uagv60uMrarY5XolkA1k
	i3EBeeTF7/Vg+00EoJEWiZpCU1Wwi1wt8FI+yqJz0Zt5566l8I1dA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfq6tr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:58 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYPmC3599780
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:57 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xydj6s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHxtxU21431006
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:59:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C8C6258054;
	Mon, 21 Dec 2026 17:59:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B2075805C;
	Mon, 21 Dec 2026 17:59:54 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.247.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:59:54 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v1 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses
Date: Mon, 21 Dec 2026 09:59:47 -0800
Message-ID: <20261221175948.925-4-alifm@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221175948.925-1-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: IdKprQ37ZCAPv72Eq5JvDcRTN4v1BbXC
X-Proofpoint-GUID: IdKprQ37ZCAPv72Eq5JvDcRTN4v1BbXC
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29691e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=RTbwDf2RL0zg5JfeBkAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX4ZxuCIS+NxrM
 VNwJB0lHKUWwXFscqUBktopQv6KxwHC2LDDspEve1p7xq5aC094CXfig6tUxxp0SAZatOnJsgzB
 E9S7zSJHsE1E2RXF7Lr5kwWAz9r2w2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX/WNIyEPz0g4I
 deaIoItIXn2a2urB3J9UA0NKUtJ2+oCtQtgLdnLfIEHmgzUD3mLMFeSuBXhBvqXKvaLSvrE0Bu9
 bfKZFsZuxId4umyWLr1K/V8OxSqAo4W7w81+auhNcxUL7WTehjJJFHPcemxeSGedfE+27wnEzTk
 dmj+ficSEtFMx3A4DQ65SPulk43o8Gpv+mQTpCK6FxCmkoMGk+dwLaVYkprmN/k1ahV+yd2JgsB
 iT+Usq5Vdp4L1CBwMq7nF9fPOD7mV9ip0fH3eiHLopSbaYeMpOvnrjvHbYqioAWuCgCcA0sbM2Q
 9LQQQ51pja/0bgJhQf73WogPkvFKULkZTDekzuCGfBIfazcjAnWq2FnLRp40i+uGwQoYk2akcuE
 FHcVocOgiXrs3krOnlBeD4BEPXGMOv33/3/slyCoE3Y5U+eUNKMatrB8odb/68Z29zzzKoUK0kE
 plA75p2lz2Lgw4/nblQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

The function handle is updated by zpci_update_fh() under state_lock, but
many readers (config space, MSI, IOMMU flush, FMB, sysfs) run without it.
Using plain loads can lead to undefined behavior.

Add a zdev_fh() accessor using READ_ONCE() and use it for lockless
readers. Pair it with WRITE_ONCE() in zpci_update_fh().

Suggested-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/include/asm/pci.h        |  9 ++++++--
 arch/s390/kvm/s390/pci.c           |  6 +++---
 arch/s390/pci/pci.c                | 34 +++++++++++++++---------------
 arch/s390/pci/pci_clp.c            |  4 ++--
 arch/s390/pci/pci_event.c          |  2 +-
 arch/s390/pci/pci_insn.c           |  2 +-
 arch/s390/pci/pci_irq.c            |  8 +++----
 arch/s390/pci/pci_sysfs.c          | 11 ++++++++--
 drivers/iommu/s390-iommu.c         |  6 +++---
 drivers/pci/hotplug/s390_pci_hpc.c |  2 +-
 drivers/s390/net/ism.h             |  6 +++---
 drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
 12 files changed, 52 insertions(+), 40 deletions(-)

diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
index 1ae90020d97b..bf326329ed0a 100644
--- a/arch/s390/include/asm/pci.h
+++ b/arch/s390/include/asm/pci.h
@@ -156,7 +156,7 @@ struct zpci_dev {
 	struct mutex state_lock;	/* protect state changes */
 	enum zpci_state state;
 	u32		fid;		/* function ID, used by sclp */
-	u32		fh;		/* function handle, used by insn's */
+	u32		_fh;		/* function handle, used by insn's. */
 	u32		gisa;		/* GISA designation for passthrough */
 	u16		vfn;		/* virtual function number */
 	u16		pchid;		/* physical channel ID */
@@ -223,9 +223,14 @@ struct zpci_dev {
 	spinlock_t dom_lock;		/* protect s390_domain change */
 };
 
+static inline u32 zdev_fh(struct zpci_dev *zdev)
+{
+	return READ_ONCE(zdev->_fh);
+}
+
 static inline bool zdev_enabled(struct zpci_dev *zdev)
 {
-	return (zdev->fh & (1UL << 31)) ? true : false;
+	return (zdev_fh(zdev) & (1UL << 31)) ? true : false;
 }
 
 extern const struct attribute_group zpci_attr_group;
diff --git a/arch/s390/kvm/s390/pci.c b/arch/s390/kvm/s390/pci.c
index d79bd3bdc68e..d647875b4817 100644
--- a/arch/s390/kvm/s390/pci.c
+++ b/arch/s390/kvm/s390/pci.c
@@ -157,7 +157,7 @@ int kvm_s390_pci_aen_init(u8 nisc)
 /* Modify PCI: Register floating adapter interruption forwarding */
 static int kvm_zpci_set_airq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT);
 	struct zpci_fib fib = {};
 	u8 status;
 
@@ -176,7 +176,7 @@ static int kvm_zpci_set_airq(struct zpci_dev *zdev)
 /* Modify PCI: Unregister floating adapter interruption forwarding */
 static int kvm_zpci_clear_airq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT);
 	struct zpci_fib fib = {};
 	u8 cc, status;
 
@@ -653,7 +653,7 @@ static struct zpci_dev *get_zdev_from_kvm_by_fh(struct kvm *kvm, u32 fh)
 
 	spin_lock(&kvm->arch.kzdev_list_lock);
 	list_for_each_entry(kzdev, &kvm->arch.kzdev_list, entry) {
-		if (kzdev->zdev->fh == fh) {
+		if (zdev_fh(kzdev->zdev) == fh) {
 			zdev = kzdev->zdev;
 			break;
 		}
diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
index 283eac13740b..ae08b9ad4535 100644
--- a/arch/s390/pci/pci.c
+++ b/arch/s390/pci/pci.c
@@ -130,7 +130,7 @@ EXPORT_SYMBOL_GPL(pci_proc_domain);
 int zpci_register_ioat(struct zpci_dev *zdev, u8 dmaas,
 		       u64 base, u64 limit, u64 iota, u8 *status)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, dmaas, ZPCI_MOD_FC_REG_IOAT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), dmaas, ZPCI_MOD_FC_REG_IOAT);
 	struct zpci_fib fib = {0};
 	u8 cc;
 
@@ -152,7 +152,7 @@ EXPORT_SYMBOL_GPL(zpci_register_ioat);
 /* Modify PCI: Unregister I/O address translation parameters */
 int zpci_unregister_ioat(struct zpci_dev *zdev, u8 dmaas)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, dmaas, ZPCI_MOD_FC_DEREG_IOAT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), dmaas, ZPCI_MOD_FC_DEREG_IOAT);
 	struct zpci_fib fib = {0};
 	u8 cc, status;
 
@@ -167,7 +167,7 @@ int zpci_unregister_ioat(struct zpci_dev *zdev, u8 dmaas)
 /* Modify PCI: Set PCI function measurement parameters */
 int zpci_fmb_enable_device(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_SET_MEASURE);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_SET_MEASURE);
 	struct zpci_iommu_ctrs *ctrs;
 	struct zpci_fib fib = {0};
 	unsigned long flags;
@@ -207,7 +207,7 @@ int zpci_fmb_enable_device(struct zpci_dev *zdev)
 /* Modify PCI: Disable PCI function measurement */
 int zpci_fmb_disable_device(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_SET_MEASURE);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_SET_MEASURE);
 	struct zpci_fib fib = {0};
 	u8 cc, status;
 
@@ -230,7 +230,7 @@ int zpci_fmb_disable_device(struct zpci_dev *zdev)
 
 static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
 	int rc = -ENODEV;
 	u64 data;
 
@@ -252,7 +252,7 @@ static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
 
 static int zpci_cfg_store(struct zpci_dev *zdev, int offset, u32 val, u8 len)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
 	int rc = -ENODEV;
 	u64 data = val;
 
@@ -306,7 +306,7 @@ static void __iomem *pci_iomap_range_fh(struct pci_dev *pdev, int bar,
 	spin_lock(&zpci_iomap_lock);
 	/* Detect overrun */
 	WARN_ON(!++zpci_iomap_start[idx].count);
-	zpci_iomap_start[idx].fh = zdev->fh;
+	WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
 	zpci_iomap_start[idx].bar = bar;
 	spin_unlock(&zpci_iomap_lock);
 
@@ -502,17 +502,17 @@ static void zpci_do_update_iomap_fh(struct zpci_dev *zdev, u32 fh)
 		idx = zdev->bars[bar].map_idx;
 		if (!zpci_iomap_start[idx].count)
 			continue;
-		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->fh);
+		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
 	}
 	spin_unlock(&zpci_iomap_lock);
 }
 
 void zpci_update_fh(struct zpci_dev *zdev, u32 fh)
 {
-	if (!fh || zdev->fh == fh)
+	if (!fh || zdev_fh(zdev) == fh)
 		return;
 
-	zdev->fh = fh;
+	WRITE_ONCE(zdev->_fh, fh);
 	if (zpci_use_mio(zdev))
 		return;
 	if (zdev->has_resources && zdev_enabled(zdev))
@@ -702,7 +702,7 @@ void zpci_free_domain(int domain)
 
 int zpci_enable_device(struct zpci_dev *zdev)
 {
-	u32 fh = zdev->fh;
+	u32 fh = zdev_fh(zdev);
 	int rc = 0;
 
 	if (clp_enable_fh(zdev, &fh, ZPCI_NR_DMA_SPACES))
@@ -738,7 +738,7 @@ EXPORT_SYMBOL_GPL(zpci_reenable_device);
 
 int zpci_disable_device(struct zpci_dev *zdev)
 {
-	u32 fh = zdev->fh;
+	u32 fh = zdev_fh(zdev);
 	int cc, rc = 0;
 
 	cc = clp_disable_fh(zdev, &fh);
@@ -789,7 +789,7 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
 	int rc;
 
 	lockdep_assert_held(&zdev->state_lock);
-	zpci_dbg(3, "rst fid:%x, fh:%x\n", zdev->fid, zdev->fh);
+	zpci_dbg(3, "rst fid:%x, fh:%x\n", zdev->fid, zdev_fh(zdev));
 	if (zdev_enabled(zdev)) {
 		/* Disables device access, DMAs and IRQs (reset state) */
 		rc = zpci_disable_device(zdev);
@@ -838,7 +838,7 @@ struct zpci_dev *zpci_create_device(u32 fid, u32 fh, enum zpci_state state)
 
 	/* FID and Function Handle are the static/dynamic identifiers */
 	zdev->fid = fid;
-	zdev->fh = fh;
+	zpci_update_fh(zdev, fh);
 
 	/* Query function properties and update zdev */
 	rc = clp_query_pci_fn(zdev);
@@ -875,7 +875,7 @@ int zpci_add_device(struct zpci_dev *zdev)
 	int rc;
 
 	mutex_lock(&zpci_add_remove_lock);
-	zpci_dbg(1, "add fid:%x, fh:%x, c:%d\n", zdev->fid, zdev->fh, zdev->state);
+	zpci_dbg(1, "add fid:%x, fh:%x, c:%d\n", zdev->fid, zdev_fh(zdev), zdev->state);
 	rc = zpci_init_iommu(zdev);
 	if (rc)
 		goto error;
@@ -1020,7 +1020,7 @@ void zpci_release_device(struct kref *kref)
  */
 int zpci_clear_error_state(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_RESET_ERROR);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_RESET_ERROR);
 	struct zpci_fib fib = {0};
 	u8 status;
 	int cc;
@@ -1047,7 +1047,7 @@ int zpci_clear_error_state(struct zpci_dev *zdev)
  */
 int zpci_reset_load_store_blocked(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_RESET_BLOCK);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_RESET_BLOCK);
 	struct zpci_fib fib = {0};
 	u8 status;
 	int cc;
diff --git a/arch/s390/pci/pci_clp.c b/arch/s390/pci/pci_clp.c
index 2d7eaf4d9d59..40e45d3bbf30 100644
--- a/arch/s390/pci/pci_clp.c
+++ b/arch/s390/pci/pci_clp.c
@@ -206,7 +206,7 @@ int clp_query_pci_fn(struct zpci_dev *zdev)
 	rrb->request.hdr.len = sizeof(rrb->request);
 	rrb->request.hdr.cmd = CLP_QUERY_PCI_FN;
 	rrb->response.hdr.len = sizeof(rrb->response);
-	rrb->request.fh = zdev->fh;
+	rrb->request.fh = zdev_fh(zdev);
 
 	rc = clp_req(rrb, CLP_LPS_PCI);
 	if (!rc && rrb->response.hdr.rsp == CLP_RC_OK) {
@@ -253,7 +253,7 @@ static int clp_set_pci_fn(struct zpci_dev *zdev, u32 *fh, u8 nr_dma_as, u8 comma
 		rrb->request.hdr.len = sizeof(rrb->request);
 		rrb->request.hdr.cmd = CLP_SET_PCI_FN;
 		rrb->response.hdr.len = sizeof(rrb->response);
-		rrb->request.fh = zdev->fh;
+		rrb->request.fh = zdev_fh(zdev);
 		rrb->request.oc = command;
 		rrb->request.ndas = nr_dma_as;
 		rrb->request.gisa = gisa;
diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
index 44c4daa71fbb..2c790e0d35b8 100644
--- a/arch/s390/pci/pci_event.c
+++ b/arch/s390/pci/pci_event.c
@@ -421,7 +421,7 @@ static void zpci_event_reappear(struct zpci_dev *zdev)
 	 */
 	zdev->state = ZPCI_FN_STATE_STANDBY;
 	zpci_zdev_get(zdev);
-	zpci_dbg(1, "rea fid:%x, fh:%x\n", zdev->fid, zdev->fh);
+	zpci_dbg(1, "rea fid:%x, fh:%x\n", zdev->fid, zdev_fh(zdev));
 }
 
 static bool zpci_event_avail_any_device(struct zpci_ccdf_avail *ccdf)
diff --git a/arch/s390/pci/pci_insn.c b/arch/s390/pci/pci_insn.c
index b5b3ea11ea42..9337e28ed86f 100644
--- a/arch/s390/pci/pci_insn.c
+++ b/arch/s390/pci/pci_insn.c
@@ -427,7 +427,7 @@ static inline int zpci_write_block_fh(volatile void __iomem *dst,
 				      const void *src, unsigned long len)
 {
 	struct zpci_iomap_entry *entry = &zpci_iomap_start[ZPCI_IDX(dst)];
-	u64 req = ZPCI_CREATE_REQ(entry->fh, entry->bar, len);
+	u64 req = ZPCI_CREATE_REQ(READ_ONCE(entry->fh), entry->bar, len);
 	u64 offset = ZPCI_OFFSET(dst);
 
 	return __zpci_store_block(src, req, offset);
diff --git a/arch/s390/pci/pci_irq.c b/arch/s390/pci/pci_irq.c
index 16ae80ed2d13..443d6a1df8e1 100644
--- a/arch/s390/pci/pci_irq.c
+++ b/arch/s390/pci/pci_irq.c
@@ -31,7 +31,7 @@ static struct airq_iv **zpci_dibv;
 /* Modify PCI: Register floating adapter interruptions */
 static int zpci_set_airq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT);
 	struct zpci_fib fib = {0};
 	u8 status;
 
@@ -50,7 +50,7 @@ static int zpci_set_airq(struct zpci_dev *zdev)
 /* Modify PCI: Unregister floating adapter interruptions */
 static int zpci_clear_airq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT);
 	struct zpci_fib fib = {0};
 	u8 cc, status;
 
@@ -67,7 +67,7 @@ static int zpci_clear_airq(struct zpci_dev *zdev)
 /* Modify PCI: Register CPU directed interruptions */
 static int zpci_set_directed_irq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT_D);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT_D);
 	struct zpci_fib fib = {0};
 	u8 status;
 
@@ -82,7 +82,7 @@ static int zpci_set_directed_irq(struct zpci_dev *zdev)
 /* Modify PCI: Unregister CPU directed interruptions */
 static int zpci_clear_directed_irq(struct zpci_dev *zdev)
 {
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT_D);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT_D);
 	struct zpci_fib fib = {0};
 	u8 cc, status;
 
diff --git a/arch/s390/pci/pci_sysfs.c b/arch/s390/pci/pci_sysfs.c
index bbb76113a4d0..6fdb15365c0a 100644
--- a/arch/s390/pci/pci_sysfs.c
+++ b/arch/s390/pci/pci_sysfs.c
@@ -27,7 +27,14 @@ static ssize_t name##_show(struct device *dev,				\
 static DEVICE_ATTR_RO(name)
 
 zpci_attr(function_id, "0x%08x\n", fid);
-zpci_attr(function_handle, "0x%08x\n", fh);
+static ssize_t function_handle_show(struct device *dev,
+				    struct device_attribute *attr, char *buf)
+{
+	struct zpci_dev *zdev = to_zpci(to_pci_dev(dev));
+
+	return sysfs_emit(buf, "0x%08x\n", zdev_fh(zdev));
+}
+static DEVICE_ATTR_RO(function_handle);
 zpci_attr(pchid, "0x%04x\n", pchid);
 zpci_attr(pfgid, "0x%02x\n", pfgid);
 zpci_attr(vfn, "0x%04x\n", vfn);
@@ -156,7 +163,7 @@ static ssize_t report_error_write(struct file *filp, struct kobject *kobj,
 	if (count < (report->length + sizeof(*report)))
 		return -EINVAL;
 
-	ret = sclp_pci_report(report, zdev->fh, zdev->fid);
+	ret = sclp_pci_report(report, zdev_fh(zdev), zdev->fid);
 
 	return ret ? ret : count;
 }
diff --git a/drivers/iommu/s390-iommu.c b/drivers/iommu/s390-iommu.c
index a280ad4f63b7..fab185223e10 100644
--- a/drivers/iommu/s390-iommu.c
+++ b/drivers/iommu/s390-iommu.c
@@ -788,7 +788,7 @@ static struct iommu_device *s390_iommu_probe_device(struct device *dev)
 
 static int zpci_refresh_all(struct zpci_dev *zdev)
 {
-	return zpci_refresh_trans(zdev->fh, zdev->start_dma,
+	return zpci_refresh_trans(zdev_fh(zdev), zdev->start_dma,
 				  zdev->end_dma - zdev->start_dma + 1);
 }
 
@@ -819,7 +819,7 @@ static void s390_iommu_iotlb_sync(struct iommu_domain *domain,
 	rcu_read_lock();
 	list_for_each_entry_rcu(zdev, &s390_domain->devices, iommu_list) {
 		atomic64_inc(&s390_domain->ctrs.sync_rpcits);
-		zpci_refresh_trans(zdev->fh, gather->start, size);
+		zpci_refresh_trans(zdev_fh(zdev), gather->start, size);
 	}
 	rcu_read_unlock();
 }
@@ -836,7 +836,7 @@ static int s390_iommu_iotlb_sync_map(struct iommu_domain *domain,
 		if (!zdev->tlb_refresh)
 			continue;
 		atomic64_inc(&s390_domain->ctrs.sync_map_rpcits);
-		ret = zpci_refresh_trans(zdev->fh, iova, size);
+		ret = zpci_refresh_trans(zdev_fh(zdev), iova, size);
 		/*
 		 * let the hypervisor discover invalidated entries
 		 * allowing it to free IOVAs and unpin pages
diff --git a/drivers/pci/hotplug/s390_pci_hpc.c b/drivers/pci/hotplug/s390_pci_hpc.c
index a55967082ef6..426df9116cbd 100644
--- a/drivers/pci/hotplug/s390_pci_hpc.c
+++ b/drivers/pci/hotplug/s390_pci_hpc.c
@@ -37,7 +37,7 @@ static int enable_slot(struct hotplug_slot *hotplug_slot)
 		goto out;
 	zdev->state = ZPCI_FN_STATE_CONFIGURED;
 
-	rc = zpci_scan_configured_device(zdev, zdev->fh);
+	rc = zpci_scan_configured_device(zdev, zdev_fh(zdev));
 out:
 	mutex_unlock(&zdev->state_lock);
 	return rc;
diff --git a/drivers/s390/net/ism.h b/drivers/s390/net/ism.h
index 08d17956cb36..a1c7eb1d0235 100644
--- a/drivers/s390/net/ism.h
+++ b/drivers/s390/net/ism.h
@@ -244,7 +244,7 @@ static inline void __ism_read_cmd(struct ism_dev *ism, void *data,
 				  unsigned long offset, unsigned long len)
 {
 	struct zpci_dev *zdev = to_zpci(ism->pdev);
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 2, 8);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 2, 8);
 
 	while (len > 0) {
 		__zpci_load(data, req, offset);
@@ -258,7 +258,7 @@ static inline void __ism_write_cmd(struct ism_dev *ism, void *data,
 				   unsigned long offset, unsigned long len)
 {
 	struct zpci_dev *zdev = to_zpci(ism->pdev);
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 2, len);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 2, len);
 
 	if (len)
 		__zpci_store_block(data, req, offset);
@@ -268,7 +268,7 @@ static inline int __ism_move(struct ism_dev *ism, u64 dmb_req, void *data,
 			     unsigned int size)
 {
 	struct zpci_dev *zdev = to_zpci(ism->pdev);
-	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, size);
+	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, size);
 
 	return __zpci_store_block(data, req, dmb_req);
 }
diff --git a/drivers/vfio/pci/vfio_pci_zdev.c b/drivers/vfio/pci/vfio_pci_zdev.c
index f47f36314a1c..cc4e7b4a23be 100644
--- a/drivers/vfio/pci/vfio_pci_zdev.c
+++ b/drivers/vfio/pci/vfio_pci_zdev.c
@@ -32,7 +32,7 @@ static int zpci_base_cap(struct zpci_dev *zdev, struct vfio_info_cap *caps)
 		.fmb_length = zdev->fmb_length,
 		.pft = zdev->pft,
 		.gid = zdev->pfgid,
-		.fh = zdev->fh,
+		.fh = zdev_fh(zdev),
 		.ccdf_err_length = sizeof(struct zpci_ccdf_err)
 	};
 
-- 
2.43.0

