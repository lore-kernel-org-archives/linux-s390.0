Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280994;
	b=5NsQbZAAcNzAknR5qK21QKsVuMyP5nyYOfAg7X3xuEnm978q9Ymd0+08AbixaWXgJzaa
	 wGITVlgRoZiUgKdyKCAdLVNiDlss5XGNFDkRp+A5uPOAXkg81h9zAio72kDOBnr7ZbTpz
	 SqGBPmkvbyaGIjb9PoNRcCDIbPr9vfL2dH8ifSVFTI8xQmaZ2Uj23DCjTZc3qp/O6n8Nx
	 AqGV3OQNoojYADzMzFVaZHDCkSNhgphKEncsSbVUWqL2tI70E5Gw1avEjjz0hWwjA91lt
	 UXvwN3d+ASYPchAURPTdLwYN+BTDmJiOAh7INPfZgm/DlFKXxJqfMCXIEwwknRNtoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280994;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7DGRBmz0/V48o8yOWaJJ2o/W+Wjbn0Rs265mt6P6njs=;
	b=wUAdympjSENWTS7BMMnyCkMIQiUljlCJUxUrYkbd/KiP94PDnVwCxUaEQyrh6OACuYTn
	 pliqMapaAoTGvuZaS3o5lPbCU7mfwYzR4GukhN7SZnHWDKOwms/HEH1i4oU6Y1OvYFCYI
	 qcuOHb39kCA1WGVdm5NhW8LjhvysIW9k/i/2gYdtg33jww703AeunLVF0SeVCzEXXrlzf
	 lsdNVGzphrscdbq/xvLeF6wTUm7kufCL76wGW+MwbqlUadGqdl+oQ1bJ9g46ygay7CJkx
	 TUZ56nr410DhJagOPof4dhwhaEX7Mh5KJx82ofXhLnyTjl5yec2DWY6Cax1L0+TEBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mfIhhht0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F1F606A68B;
	Mon, 14 Dec 2026 20:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F1F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mfIhhht0
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJUlTv1241719;
	Mon, 14 Dec 2026 20:42:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=7DGRBmz0/V48o8yOW
	aJJ2o/W+Wjbn0Rs265mt6P6njs=; b=mfIhhht0x+ocJqZ8crQirbfKPxgbpDzkW
	avTtJ+YdMGEddjy4I5Vt3vR+dLHeKtTWhHmsw0TRcCZXsWB6l4FjXGsc67WqZXe8
	V7KCLvdoItq/pcA830sriJgInKH9OJL6aN7aBQhmOLP/DxFF5Lz0pvAZg52DCtXv
	fbAe9tBi9hOoxA81w/GSuHnr52hsF8o/+iUrdbhK2TzvI1GBLW+fcZo//nWHEDPq
	QGuzDBtQD3f9nYmgaL/LzVunp3sUQdhlUySlNINlfAUf8G/SxsN2sbTGoyw3ec6+
	aZhdHYJYscIDjlC3Yqspu6OJ/LehS//7Ix5NsHm9bHAA2aQsVSMCw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfk03x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:58 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJKqH225893;
	Mon, 14 Dec 2026 20:42:57 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgef6v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEKgtZB9306938
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:42:56 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C265558057;
	Mon, 14 Dec 2026 20:42:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73F5A58059;
	Mon, 14 Dec 2026 20:42:55 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 20:42:55 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 3DE0A161580; Mon, 14 Dec 2026 21:42:54 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        Sven Schnelle <svens@linux.ibm.com>
Subject: [PATCH v3 1/3] iommu: sva: allow SVA without PASID
Date: Mon, 14 Dec 2026 21:42:44 +0100
Message-ID: <20261214204250.1165227-2-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214204250.1165227-1-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Ft69BCApb69NGrHM_0CB_ieY42P089xq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX+wgGAPUpxnpH
 YNa+ZHgJkjluZ21DKwHIVm3KCqWWuNWZYStkCCcEF2uSp8vFZwFMlDaUGvy/ZGo2Xv5WBrCQPBk
 b3DOS7oaz+eckqS6/1X3dvuSAMTlHug=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX8F2RWeIMJ1m3
 OZNDIrbRkKzX/U03xJLLLmH8ycP9sQztLBXl3Utl/xClgG0J1qnH1JdZr6FnApwUq3w8r7EF6O9
 QpfVIPJbadbXo13RnWSbjVo+nNyMNp/yn3Qy/tePGv+vrrOMJ6jkBGCHQEd/fCFlDkMF8fAVIuT
 p242dG1vreeba6wU/UNFya3UwIsSAywVC+3XF6XSvUF2XiYOKbh1wqPwwx2iVFeeKHuQmucd/jt
 Z+CjN9XaetFCNIXK7JANclEencJhlhhr/Vhw2+yCWSdMQxzOjWCYxtTRwuGhFH7SvwFU3BvfcEQ
 W8g9eFGc14MrsSC9tYXCaVEvosKT1t55QOj/xCEjqYRuJ2i9z1hrxq/btDdUHN8NlofMp10tm70
 aWpd5wiCkoCVI3SYI54VzEwp3pKaxVxJbYuHHzI1dlNRV1O708GeQ3R5936UUdITDGqAIW1Rxl8
 UozJAvzzZIrlX4N0yFg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b2054d2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=KLbBlA4IYUuR1QsM6LUA:9
X-Proofpoint-GUID: Ft69BCApb69NGrHM_0CB_ieY42P089xq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140081

From: Arnd Bergmann <arnd@arndb.de>

On devices that are tightly integrated with the CPU and use the regular
page tables for synchronous commands, the PASID is ignored and the
actual ASID is used in its place, on Arm CPUs this is in TTBR0_EL1.

Create a new iommu_sva_bind_device_no_iommu() interface that lets device
drivers install an iommu_mm object in an mm for such devices.

As before, multiple SVA devices can be used by the same process as long
as all of them are able to use the same PASID. When a device without
an IOMMU enables SVA, the process will still allocate a PASID that can
be used for any other devices accessed by the same process after a
successful call to iommu_sva_bind_device().

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 drivers/iommu/iommu-sva.c | 33 ++++++++++++++++++++++++++++++++-
 drivers/iommu/iommu.c     | 21 ++++++++++++++-------
 include/linux/iommu.h     |  8 ++++++++
 3 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/iommu-sva.c b/drivers/iommu/iommu-sva.c
index 9827cb804363..cf837fd1cc3e 100644
--- a/drivers/iommu/iommu-sva.c
+++ b/drivers/iommu/iommu-sva.c
@@ -29,7 +29,7 @@ static struct iommu_mm_data *iommu_alloc_mm_data(struct mm_struct *mm, struct de
 	iommu_mm = mm->iommu_mm;
 	/* Is a PASID already associated with this mm? */
 	if (iommu_mm) {
-		if (iommu_mm->pasid >= dev->iommu->max_pasids)
+		if (dev->iommu && iommu_mm->pasid >= dev->iommu->max_pasids)
 			return ERR_PTR(-EOVERFLOW);
 		return iommu_mm;
 	}
@@ -156,6 +156,37 @@ struct iommu_sva *iommu_sva_bind_device(struct device *dev, struct mm_struct *mm
 }
 EXPORT_SYMBOL_GPL(iommu_sva_bind_device);
 
+/**
+ * iommu_sva_bind_device_no_iommu() - Bind a process address space to a device without iommu
+ * @dev: the device
+ * @mm: the mm to bind, caller must hold a reference to mm_users
+ *
+ * Allow the use of shared virtual addressing on devices that transparently
+ * use the CPU's page table instead of an IOMMU. A global PASID is allocated
+ * in case the same process uses another device with an IOMMU later.
+ *
+ * Must be called from a driver that owns the device, typically from
+ * ->mmap_prepare() or ->ioctl(). The iommu_mm is permanently bound to the
+ * mm and does not need to be freed separately.
+ *
+ * On error, returns a negative error number, or zero on success.
+ */
+int iommu_sva_bind_device_no_iommu(struct device *dev, struct mm_struct *mm)
+{
+	struct iommu_mm_data *iommu_mm;
+
+	if (dev->iommu_group)
+		return -EINVAL;
+
+	mutex_lock(&iommu_sva_lock);
+	/* Allocate mm->iommu_mm->pasid if necessary. */
+	iommu_mm = iommu_alloc_mm_data(mm, dev);
+	mutex_unlock(&iommu_sva_lock);
+
+	return PTR_ERR_OR_ZERO(iommu_mm);
+}
+EXPORT_SYMBOL_GPL(iommu_sva_bind_device_no_iommu);
+
 /**
  * iommu_sva_unbind_device() - Remove a bond created with iommu_sva_bind_device
  * @handle: the handle returned by iommu_sva_bind_device()
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..1470bb9c1ca8 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3827,17 +3827,24 @@ EXPORT_SYMBOL_GPL(iommu_detach_device_pasid);
 ioasid_t iommu_alloc_global_pasid(struct device *dev)
 {
 	int ret;
+	unsigned int max_pasid;
 
-	/* max_pasids == 0 means that the device does not support PASID */
-	if (!dev->iommu->max_pasids)
+	if (!dev->iommu) {
+		/* no IOMMU but capable of enqcmd/st64bv0: pick any PASID */
+		max_pasid = IOMMU_PASID_INVALID - 1;
+	} else if (dev->iommu->max_pasids) {
+		/*
+		 * max_pasids is set up by vendor driver based on number of
+		 * PASID bits supported but the IDA allocation is inclusive.
+		 */
+		max_pasid = dev->iommu->max_pasids - 1;
+	} else {
+		/* max_pasids == 0 means that the device does not support PASID */
 		return IOMMU_PASID_INVALID;
+	}
 
-	/*
-	 * max_pasids is set up by vendor driver based on number of PASID bits
-	 * supported but the IDA allocation is inclusive.
-	 */
 	ret = ida_alloc_range(&iommu_global_pasid_ida, IOMMU_FIRST_GLOBAL_PASID,
-			      dev->iommu->max_pasids - 1, GFP_KERNEL);
+			      max_pasid, GFP_KERNEL);
 	return ret < 0 ? IOMMU_PASID_INVALID : ret;
 }
 EXPORT_SYMBOL_GPL(iommu_alloc_global_pasid);
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a36..64aaec87b671 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -1663,6 +1663,8 @@ static inline u32 mm_get_enqcmd_pasid(struct mm_struct *mm)
 void mm_pasid_drop(struct mm_struct *mm);
 struct iommu_sva *iommu_sva_bind_device(struct device *dev,
 					struct mm_struct *mm);
+int iommu_sva_bind_device_no_iommu(struct device *dev,
+				   struct mm_struct *mm);
 void iommu_sva_unbind_device(struct iommu_sva *handle);
 u32 iommu_sva_get_pasid(struct iommu_sva *handle);
 void iommu_sva_invalidate_kva_range(unsigned long start, unsigned long end);
@@ -1673,6 +1675,12 @@ iommu_sva_bind_device(struct device *dev, struct mm_struct *mm)
 	return ERR_PTR(-ENODEV);
 }
 
+static inline int iommu_sva_bind_device_no_iommu(struct device *dev,
+						 struct mm_struct *mm)
+{
+	return -ENODEV;
+}
+
 static inline void iommu_sva_unbind_device(struct iommu_sva *handle)
 {
 }
-- 
2.56.1

