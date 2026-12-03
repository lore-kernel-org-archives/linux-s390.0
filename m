Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294040;
	b=VYMZ/+mlWDKrQ1dqCneLMc+fqq3Ud0tzK0gDr4RSl7B7qfnJS8nT35Ss8ZX4gXtGIquY
	 M1j7tXcDx+lCwyocICWYC460+jJV2LFVGe9rGzGzBMc0tyU7yxeIMcK4fCd8bjjPOHrRR
	 udCTm1hVouR79vcLHtJIwz8m8uuvloR9Azj58SGJvmLE8zi3tEo5+ZyvB7Rn+H8K7iZkY
	 ik/VuWpl0awfyNMQ8ddbJrAec57pdXzrl+cJ+DCXiwvhTJciBRjn0JZVVgy7PZmH+doCY
	 nHpFl+ltrHJIncXgW7WVApyDxwbXu/FiTRCSSbbZfG3dhiPwrQ2E/Fy2L1apRLWVBfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Segf1eJovUlbFRzsxxO3ChY+E9JhLhbD/5vxJw8UiOE=;
	b=u0MTDJ7C8CFWeMB7RS5YD2iYehfuT222oLb7XF7CbKmrRP3mPMpxEYaP1PVdjsbYWsZH
	 8WZgcpRFbPAqQHorDHgApG1uduuj/3MGH5/LwWUAV+Os/9ttdIdnmWQgp6ZV0lhMF8Ddt
	 BOOSNail5S1akrnhxWsSOmW3rETSGfGv2fQUrml2iEB5TS8uJeRrUwwmXqlim6dTAYUYl
	 oyAG1xQLJum5AiXvgpeiVm/Uq3TpL8YOpuT3o+UZuPcOgP11c0aJdQng/Y4NCAmrjkuJG
	 Ued713HbTkdYKF2Z9Q/JQQp6b1I7H1kotSLHMqzXrzpqI0JBUuBGUR6ibgvwE5UdP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qozdYfbC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBB5606A334;
	Thu,  3 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qozdYfbC
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374cBG1463514;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Segf1eJovUlbFRzsx
	xO3ChY+E9JhLhbD/5vxJw8UiOE=; b=qozdYfbCT4SV6wvbUHZXeoXUwlXXrLmUX
	8hUYYi/n5pGpRKjSM44BU5NHV6TWdagwbwzs8t2DvZrvKpnWs/N8Hk+l04rdIaSD
	uR4BH0ecZXRnYBtkg1xSMhL+St6nJZeObOYVBsjVVe2O9p2EYCLML0+IgRv/8xd2
	DEGtXmxtcxBMrEpFlHda7gq43KsWZ6zaVzzOxNwfRGG9O2UZU77fG16mLs828APS
	TEBWWHN/o19XgiYMr9dXjSIrRBVg8vxQ23vGoHCjVEZ86o+hH6FcAuyY5dcrF8BA
	lK+RiMt6EvVKPv80d2zbAEg2Nja9u6BPLitfBNaWuZtwJStkSznfA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxgx8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJGM61784713;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0v3m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXlYF48103896
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 21F642004B;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0322A2004E;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 06/17] s390/mm: Implement HAVE_ARCH_HUGE_VMAP
Date: Thu,  3 Dec 2026 11:33:34 +0100
Message-ID: <20261203103345.1206548-7-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203103345.1206548-1-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX0DnCWnPSKZ9n
 QmMCvDp/fiancNBy3FI/Cg2vArCkIOrsiQcpW4Yjq2L2MD9DGbvs/jAkiSGdUM7XtLqUNEpFTRw
 BHXUmwYAQG2+u/EkL0srEWEK2Z1NmZGuDuKDkjO2y+vOiEpE9zlg/t/o34Qs1/RZ/yvtSeoDkER
 aHNmqiDJT12gPkeV1DmBhL0ZyScIj/AMNqD+L6sSPYCxz5f/TPdGH93+UDYCRgY0A7hvavpHUXp
 7ofcXkefl4ZLFtXEFBTVcb6rvdsW6cjFvy+5RTecZZDu6Mma9esBl7/54DBHHhloqipjtxbv8hA
 ZW12Nw8kLUspAFKNA3IpR58dY9gaeYF0Qao3G8AD99ZhuDARt17xfj2ob/6KOWafUFzKAyqBnbX
 GDE1zaP/wNUaAtg0eR92A9L8K7LBd5CI+wxpas1qCdWo8+FHkcqzTPAohnifZxSWUttXcN67vQi
 2AobdiEATCpYO387Ndg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=WAHhl-g4UyuB3Gc1JeUA:9
X-Proofpoint-ORIG-GUID: exZZ4y_deynreBAlinp8Q1SclJYvVSqY
X-Proofpoint-GUID: exZZ4y_deynreBAlinp8Q1SclJYvVSqY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX/ocUzGLLdwXb
 f+dOYfbODftQ1FHreq2s73vcC5VlWorU0lgXCmgon1oEkqSngshiQK//+jqvuvDKAt6p9dzWHG4
 2A0wNTNp5MpgtWKAZvAsjsP5uW+gPpo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Add the required plumbing to enable huge mappings for vmap() and
ioremap() on s390.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 .../features/vm/huge-vmap/arch-support.txt    |  2 +-
 arch/s390/Kconfig                             |  1 +
 arch/s390/include/asm/vmalloc.h               | 16 ++++
 arch/s390/mm/pgtable.c                        | 81 +++++++++++++++++++
 4 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/vm/huge-vmap/arch-support.txt b/Documentation/features/vm/huge-vmap/arch-support.txt
index 2d6de7b04538..10dc2d215c27 100644
--- a/Documentation/features/vm/huge-vmap/arch-support.txt
+++ b/Documentation/features/vm/huge-vmap/arch-support.txt
@@ -21,7 +21,7 @@
     |      parisc: | TODO |
     |     powerpc: |  ok  |
     |       riscv: |  ok  |
-    |        s390: | TODO |
+    |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
     |          um: | TODO |
diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 2cfd7e60e200..7f51a95e4d71 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -192,6 +192,7 @@ config S390
 	select HAVE_ALIGNED_STRUCT_PAGE
 	select HAVE_ARCH_AUDITSYSCALL
 	select HAVE_ARCH_GET_SECUREBOOT
+	select HAVE_ARCH_HUGE_VMAP
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
 	select HAVE_ARCH_KASAN
diff --git a/arch/s390/include/asm/vmalloc.h b/arch/s390/include/asm/vmalloc.h
index 3ba3a6bdca25..444422590d0b 100644
--- a/arch/s390/include/asm/vmalloc.h
+++ b/arch/s390/include/asm/vmalloc.h
@@ -1,4 +1,20 @@
 #ifndef _ASM_S390_VMALLOC_H
 #define _ASM_S390_VMALLOC_H
 
+#include <linux/cpufeature.h>
+
+#define IOREMAP_MAX_ORDER	PUD_SHIFT
+
+#define arch_vmap_pud_supported arch_vmap_pud_supported
+static inline bool arch_vmap_pud_supported(pgprot_t prot)
+{
+	return cpu_has_edat2();
+}
+
+#define arch_vmap_pmd_supported arch_vmap_pmd_supported
+static inline bool arch_vmap_pmd_supported(pgprot_t prot)
+{
+	return cpu_has_edat1();
+}
+
 #endif /* _ASM_S390_VMALLOC_H */
diff --git a/arch/s390/mm/pgtable.c b/arch/s390/mm/pgtable.c
index da076928b63b..0cb65f1475ce 100644
--- a/arch/s390/mm/pgtable.c
+++ b/arch/s390/mm/pgtable.c
@@ -353,3 +353,84 @@ pgtable_t pgtable_trans_huge_withdraw(struct mm_struct *mm, pmd_t *pmdp)
 	return pgtable;
 }
 #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
+
+int p4d_set_huge(p4d_t *p4dp, phys_addr_t addr, pgprot_t prot)
+{
+	return 0;
+}
+
+void p4d_clear_huge(p4d_t *p4dp)
+{
+}
+
+int p4d_free_pud_page(p4d_t *p4dp, unsigned long addr)
+{
+	return 0;
+}
+
+int pud_set_huge(pud_t *pudp, phys_addr_t addr, pgprot_t prot)
+{
+	unsigned long val, pte_prot;
+
+	pte_prot = pgprot_val(prot);
+	val = pgprot_val((pte_prot & _PAGE_PROTECT) ? REGION3_KERNEL_RO : REGION3_KERNEL);
+	if (!(pte_prot & _PAGE_NOEXEC))
+		val &= ~_REGION_ENTRY_NOEXEC;
+	val |= pte_prot & mio_wb_bit_mask;
+	set_pud(pudp, __pud(addr | val));
+	return 1;
+}
+
+int pud_clear_huge(pud_t *pudp)
+{
+	if (!pud_leaf(pudp_get(pudp)))
+		return 0;
+	pud_clear(pudp);
+	return 1;
+}
+
+int pud_free_pmd_page(pud_t *pudp, unsigned long addr)
+{
+	pmd_t *pmdp;
+	pud_t old;
+	int i;
+
+	old = pudp_xchg_direct(&init_mm, addr, pudp, __pud(_REGION3_ENTRY_EMPTY));
+	pmdp = (pmd_t *)pud_deref(old);
+	for (i = 0; i < PTRS_PER_PMD; i++) {
+		if (!pmd_none(pmdp_get(&pmdp[i])))
+			pte_free_kernel(&init_mm, (pte_t *)pmd_deref(pmdp_get(&pmdp[i])));
+	}
+	pmd_free(&init_mm, pmdp);
+	return 1;
+}
+
+int pmd_set_huge(pmd_t *pmdp, phys_addr_t addr, pgprot_t prot)
+{
+	unsigned long val, pte_prot;
+
+	pte_prot = pgprot_val(prot);
+	val = pgprot_val((pte_prot & _PAGE_PROTECT) ? SEGMENT_KERNEL_RO : SEGMENT_KERNEL);
+	if (!(pte_prot & _PAGE_NOEXEC))
+		val &= ~_SEGMENT_ENTRY_NOEXEC;
+	val |= pte_prot & mio_wb_bit_mask;
+	set_pmd(pmdp, __pmd(addr | val));
+	return 1;
+}
+
+int pmd_clear_huge(pmd_t *pmdp)
+{
+	if (!pmd_leaf(pmdp_get(pmdp)))
+		return 0;
+	pmd_clear(pmdp);
+	return 1;
+}
+
+int pmd_free_pte_page(pmd_t *pmdp, unsigned long addr)
+{
+	pmd_t old;
+
+	old = pmdp_xchg_direct(&init_mm, addr, pmdp, __pmd(_SEGMENT_ENTRY_EMPTY));
+	pte_free_kernel(&init_mm, (pte_t *)pmd_deref(old));
+	return 1;
+}
-- 
2.53.0

