Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581773;
	b=Ss+ID9zLGyUGTHtiM24HKRlvuTu+xB9jUapKAD596tf2t8+CGKfRTCLlPQRs6eEnL/vQ
	 VvrR6zZIkaUjoS1Vql0Fflu6pC4Skpr4NvHvxZvXShXg6fdrPZ/pYC8G/xTi/idZHgUMw
	 GFf56jpOW4VGcAg2E6iPLRUcyq3+B+adSSVd0oTi4hHFnr75tiNgH11e3hnCzs/JDf4OY
	 xV+3ObH4Iy/gI6iPSlbNuXKY7wAhp1KMYtKJrlcnuELQ6NpttLBtSJDIwIQVs7t4VBdlU
	 LrZhaoCAr3ZxFTblRyP6A1L7nhwulm8JPqJJMFepXvkx27pBIfW5G0DvGQsjU4i+DrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Segf1eJovUlbFRzsxxO3ChY+E9JhLhbD/5vxJw8UiOE=;
	b=sKowZglTv8J009j91tO73Nl1zDyri/6emUuGaLcKao3BpcqJMyeIZg8w5A76AO6ysMvb
	 NkaEyqGQt7ZpW8e5qTSnEO1pScJucp0shZCQ8vdg5mBdQKSAkbtyKzPXUDE0YIDOCDiIy
	 VbvR1Vaje9ImGC+XEG4toOzIY/RWGCubYCB1POUnrP1RS3bthsfktjKS+llK38mb//IMF
	 Wegsiel3TMjYrnEY1xa8hFby5jHVyhNMuppLWjeFhHXJPT1HBImVTs9jYPJ2PRaB+PmIF
	 y2x6VmvEX4YnSLFx+hW2gPz9s1CWFVc1V4n5HdYJxjsW775kKUo1qKtJF9ntQmc83fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PsGGOsyU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454B0606A6A4;
	Sun,  6 Dec 2026 18:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454B0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PsGGOsyU
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H08OX015885;
	Sun, 6 Dec 2026 18:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Segf1eJovUlbFRzsx
	xO3ChY+E9JhLhbD/5vxJw8UiOE=; b=PsGGOsyUp38gXLZFLCsnDuZ3b/cHTs9X9
	7UUMcTejfMF6ypoR6PkfCpTjoetNCkBkdkANkfST6qPOeYg/cqztI6+GCl3tFvfR
	lQYozvboiB7VLS+npNAibKu1JkCup1yZKKXiDbdpHuEW39SuU0y6CU/BHr/PwcQT
	eGqp7tilS7Fu12Wo4/4kd/81YsqFGu2dNqDttxgofS+hh5YYLoXw/bGvbnW1VbXK
	kbcUQabevVz52OkzSbM/eS2JevpzDKdSSmGmo7Z1IXLt+IClm7uVwWCBbyuzTckb
	esYKGa0xYXJTGf61Em078xh0NpBGrSyuNpLwkfPk8UCYxiPqwxr4w==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42weau-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:30 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnPmP2346050;
	Sun, 6 Dec 2026 18:29:29 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh2952-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITSAS3539908
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:28 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5782D58052;
	Sun,  6 Dec 2026 18:29:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8CAE58056;
	Sun,  6 Dec 2026 18:29:26 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:26 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 09/20] s390/mm: Implement HAVE_ARCH_HUGE_VMAP
Date: Sun,  6 Dec 2026 19:28:39 +0100
Message-ID: <20261206182850.1758673-10-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX2zHfKTcKDZwd
 BzSANXjfm95cQmuisizL/XeJgMfFZdo96kCdy1c6dhBrahHV6OFY5qnsXE4ZtIWdET+2TwNqhXn
 ckzlTeTfwjy7WvvMVqq0aHgHrwXK5nTDFlODfWpwUZh4dAdtzM+4louTnNo+zdtDhpB4MSz/4e1
 PKu+T6BYYzrZGmlBLETlg/9GHHN7/lWZNn3UCGI0gG1Qi6EilRNiLQQCEN2a7ON4YUMtRR84tyS
 cCNTsYbuOa81cE/rrbLMo5vBhwuvO3hvb9JdvVy+id9BWwQ1jHjolcCfjNNvM/bLLOscgQEz2KP
 4VDjn0PLhEkSCuWw6HbGDsWLFQH6Q4xQ+UqR7nxV8BjbbjrIcVV/LGdKbkhA9ocpmMORgKxzRRQ
 uZn2Eka0QTLCqdc/HssY2WTnP53MkzgjMO/oW2ccoFh/GXU5YIVQNxzBqIBBzkOAKEvPYxnhLt+
 0Xb8TqyVLosP0mxeqqQ==
X-Proofpoint-GUID: zm5Scnn8uf6pgcV-tlr2GglYJYC150Oh
X-Proofpoint-ORIG-GUID: zm5Scnn8uf6pgcV-tlr2GglYJYC150Oh
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b15a98a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=WAHhl-g4UyuB3Gc1JeUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXwaxN2Z/m7s8M
 T06nwgwVV0SruAKLlDIupGLZiazR8elQy4OvXWQ/pbIicVBBMfl+bDQRvzJArka5mWah41IFlTm
 nyvJu0JKbXxOxjCmUTITPD4OYT2xl1g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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

