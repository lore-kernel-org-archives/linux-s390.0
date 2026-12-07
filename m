Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655722;
	b=yLOkdGPMxDNQ+kZKSzVMmQMhkuTV36v7xvkWcyR6u+pOIMd2O15VYAzdzqHbkJTk4bP+
	 aO18SB9wSTlIuu6TFdzuOY4jhLF7NBYQjfmWkyuu4Vd3a86y/YgGVZ4fH686FVBhPk7rG
	 SM4rpRq0ifulmiSvBw7/DPkb1qpik2OSEXR6pVNpX8J7pmD5p9LiPijWeuzisfz5Ufbqz
	 o1WTS1SuvgGdLNt/K8o5TaY75ML8pPi4RJPFzi8c1TJGZV3gfwQm/clUJLoGPiVa3Ftka
	 IQvmDUzYcLJVbRz9fbt5aIkfkEoDsZzGyBDgjZpQq3JlcNnVndJnkhkePkm/xialNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Segf1eJovUlbFRzsxxO3ChY+E9JhLhbD/5vxJw8UiOE=;
	b=4/GW0pUGkNSpR5pDFH+BoqPUFJoRnGrVK/QoAIneEU1xsv1c11pfD9YioRWO1Bx5U7dg
	 u7ZV8i99pKnX+Ms57YDeNLYo7S8uqzlKaciOQw/FMheLXm8Ntj+U68x//6cBA9VQv67iq
	 DeHuQI4fM2PfxnLfnCyfGnnZSLIohF5F45Ug9hOoNp3J+npgpcDu/3IXinYsKIyvgDN2H
	 62C1k1aegid6GKr6d9dUmN1viqXpC5Nnm2MALYhBACFOsaYACtwg0PfUTKPomT40EpL2h
	 4LnMwprQjyhMU3gK87gzpcDBEp9AYEpe71TUJ8koKijq8d75BnJnVMwtkM7by3La7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lexaY69V;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A02960A263B;
	Mon,  7 Dec 2026 15:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A02960A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lexaY69V
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUQLB1898769;
	Mon, 7 Dec 2026 15:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Segf1eJovUlbFRzsx
	xO3ChY+E9JhLhbD/5vxJw8UiOE=; b=lexaY69Vq+dM3ZZqFE1vMX3GqPvKm/hG9
	2jKJ1Sxo0QfD6YejiIWor54KV4V4JHO89N02pNR8I6GM9N7N2FZP1L6jWpnRf1kw
	uSmA7+DacLQRkLoRfHBrqTc0tV9AWyL1BlAg0HWlZTGCm+Ji+aYA/sXxvfBm3JyF
	xg7SgfcjIEWR4uYVzwvGcFexT7gzVXW6wCxfFsXjZUp0ekFxJNTVSsU0RthuzRqC
	7jAxC2j/jvCxRw1U3DVqbzQ5paQR5RnAu8uXZgNoyE8z2BPVhQB9i2ax/6KJ/oe+
	sCtwHc9hqGMOAir3MJgIBQ3ut4dnLPgHHnE15JHl97b0wof7tZ3YA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9epv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:44 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EFF093798833;
	Mon, 7 Dec 2026 15:01:44 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5qy7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1gGD15532618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:42 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 617BD58062;
	Mon,  7 Dec 2026 15:01:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0890B58057;
	Mon,  7 Dec 2026 15:01:41 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:40 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 08/19] s390/mm: Implement HAVE_ARCH_HUGE_VMAP
Date: Mon,  7 Dec 2026 16:01:16 +0100
Message-ID: <20261207150127.1701117-9-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca58 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=WAHhl-g4UyuB3Gc1JeUA:9
X-Proofpoint-ORIG-GUID: H8OZhNWb8IIl1HUQ0YgBnsjWoGvGGmU5
X-Proofpoint-GUID: H8OZhNWb8IIl1HUQ0YgBnsjWoGvGGmU5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXwt54O1WaX/AU
 8baCH3eOf9FUxdWtvx7BOZqDQZOho6wfGQY956kbqRJwyY+LYOc5S73k2gH/PiwABMVJOrr4Xq8
 SQZ5m3DdMOtNRh88Z2fcOLCo1iMDVKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXzZq5rtiRLe0v
 jYhW7FCyvc4Dy4uJEd9I8FmkNOb6wgBJCPpsVMCFV3+P5gIqm4UHQkmDWGhh37HGxzj4+n/hP2+
 u0t9PRFbONdP7eWS0bvtDXCZE+aVHuNuR8eAFLMQDak48gyt2bKhZBEmRD6C6fDLXyzYt4KALIX
 NXRXmOqDSmBZU4qtnmpaj7+DiZn2iIeVei9EqQWyqCWPewcjTMClYAA1sx94TthgcKR1ioootEh
 gJyJ2W591f5T3PEGPi65PcinkmPsSSQvsuSpR3WR/nyXSFC+E1KkGMGkJ0fDdxEHrcCdAa/bTTO
 9LATdyXsp+OODbWfypBJJ8GpUtw99SnGYxkqrYeD5uOgc53+V/tLCDy2GXzv7GqQ1cACOD30Od5
 N4UbMBrrMuJpEJHimbchDWohU0r0EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070049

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

