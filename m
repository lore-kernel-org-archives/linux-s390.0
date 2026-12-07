Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655709;
	b=ZIm9kRt0+8LETIPZ6TfSKLDkI27OKmvaoYg2+OoIJWLhQZynYdIhgei4xz09to+dKH2p
	 0QI6fOx3M7PUzsCPfTEnNoBTgP/W6FxbmVtKKZJY7+Jtbcc+X9OGENEAKBBMR6I6bxwJ9
	 nQIi7P8zokgSE66HmHTOY56I61qU9spVVckbyJA/oYJ1LaWF3Bo3gQX/f+l3lL42WkwEK
	 GYEA8hrDUBECznzDxwImwCmy5nrKmHTIXgNQx12dsxsjRJpWUp42KDV68J80H0kgGFy35
	 p0idrGLVuneTfRD+xJSonT0kM0VtHVrO1PyOwj7JCcLcVC7PDp5iMmnE1Ptx0dfzTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NW7peMSckFrOCbGFxByzu1z3buIlL/woViasY2mnw6g=;
	b=AAs5J2vNRRwLQ5cK3Ou9a8uD6tC9Rm456r69v88LAEW1pgUkpuC+LAPpN+ZFSPhg8f2m
	 1r0eKkwy4teEt4KK7IrPcmJAZCZjymimJrFRYxTZGu1cF6RxbxG3/96U6P/JAOlBei75x
	 uk2lJS2+4OhSqt7+a/ynwGpSB7QiyjvNHIuWp0P3Z4BFEjdtEWhyzy03w0JlYcxGYLH2y
	 TQkhjNpDDwqeo7x4rYNBUyU0JJerj+fl7fpSl1Hby7hMNmWM12r5DV/WifbEYif8tAoWH
	 CI9YWGBtmvQhAvn7vdpohMy2ObEBr56s3UCjh5Nivurjp9EnFHteYMbWYAAsmu6fC8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BhvHRyzS;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFA0606A6BB;
	Mon,  7 Dec 2026 15:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFA0606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BhvHRyzS
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUF791924315;
	Mon, 7 Dec 2026 15:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NW7peMSckFrOCbGFx
	Byzu1z3buIlL/woViasY2mnw6g=; b=BhvHRyzSGxVW6yRk/+2AsBoSiq6EqZQ1y
	FS2+CevPe31WaJ4D161sVOabzXVJ9SPHMOa56R5VBdSN1J/FPkozZkdMHdUOCHVS
	h/ADlwo50/iA3VgC7KcH0bPwRTDxDVf48ZO6YSG1gf3mKpywplDfiEZ6Ax7BU81r
	nN5pBGJWDX5VScvaq1gRKbb0N4q/KjDv8Uxm8NXz1H15uejkSBNrjR6Ha8U0KCsy
	JLukYMcPz7O0YC+C32Fvur5Vr9UXMdwE/88EQ4ag1Q7kfobNOq5R7+zb8ONCk+/o
	wSshdKXVBymbNfa3bwrMMjVf81raGM8eLpQ1xApQPRI5MFhVSbe/A==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdbk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ER3eK3471727;
	Mon, 7 Dec 2026 15:01:42 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5n5w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1eTv32506362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBD7058066;
	Mon,  7 Dec 2026 15:01:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6474F58061;
	Mon,  7 Dec 2026 15:01:39 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:39 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 07/19] s390/vmem: Use generic page table allocators for vmem page tables
Date: Mon,  7 Dec 2026 16:01:15 +0100
Message-ID: <20261207150127.1701117-8-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX7oar17jno/EL
 8p6QUK/gEyHyENglbF5IQ4Kd1ZQNwfeweGhnsZmdeEIR/ZgVlD2IayeUonUSPX0js8r7Zss1+0D
 xvpQ5fa9Npt19cubxwtC68+Lp1ADo4gN28SUQLdpuvh1lc0BumgzO9KZ6JEUDnODwoZ+11Exy9C
 Njqi8+exbhnppsY2FJsBWVWwlZ1XZ6t5WF9qNG+kcH3UfZELMKe+Jz/6dt7DmAinASsakai0SDo
 aECLHBZBlzCxr7w8Jol7zs2oZg/MVqwdHgfvYX/z9WxA0gTpNG4IIw/CMU1jkfEBhcppZOAim7G
 NJ1A7qm/BLOYTjCfSwgBDuWHHIlmI7kWanAuTM/32UXCxMrEJWkvFFQzYWbwLWIBidbmt1x32Pk
 qzoGCrr/T4/mx4y+IK3g61RFzO2HVntOv+xE5VdfPKo+5MLe0+BskkPk9E6sxnqll7SNyWCio3U
 pxbFHw9ldVABobg1Xjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX87Ez7RMjRKlL
 upakRjjlIYZF0f9mCNvPoYn4yBL2dY/XJG4OliAZffgmfM3tQuTkfLbub8fMbA2Dov7nf02V0Ny
 ceu4Q80dDOPDaBB2Tg4y7Th/nyuJ+Ss=
X-Proofpoint-GUID: m4kHIKR622VvmtHvPbMFbi4rjWwIwxMt
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16ca57 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=2NY99f--9Mf4KVOUNigA:9
X-Proofpoint-ORIG-GUID: m4kHIKR622VvmtHvPbMFbi4rjWwIwxMt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

CRST tables allocated with __get_free_pages() or memblock in
vmem_crst_alloc() are not accounted as page tables, and cannot be freed
by generic code.

Use generic page table allocators (pXd_alloc_one()) for CRST tables as
soon as slab is available. Also update vmem_pte_free() and
crst_table_free(), and add vmem_crst_free(), to handle both early
memblock and generic page table allocations.
Make vmem_pte_free() globally visible, similar to vmem_pte_alloc(),
for upcoming changes.

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h    |  1 +
 arch/s390/include/asm/set_memory.h |  6 ++++
 arch/s390/mm/dump_pagetables.c     |  1 -
 arch/s390/mm/pgalloc.c             |  7 +++-
 arch/s390/mm/vmem.c                | 52 +++++++++++++++++++++---------
 5 files changed, 49 insertions(+), 18 deletions(-)

diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
index d554c475c61f..f5adddc10946 100644
--- a/arch/s390/include/asm/pgalloc.h
+++ b/arch/s390/include/asm/pgalloc.h
@@ -168,6 +168,7 @@ void pte_free_defer(struct mm_struct *mm, pgtable_t pgtable);
 void vmem_map_init(void);
 void *vmem_crst_alloc(unsigned long val);
 pte_t *vmem_pte_alloc(void);
+void vmem_pte_free(unsigned long *table);
 
 unsigned long base_asce_alloc(unsigned long addr, unsigned long num_pages);
 void base_asce_free(unsigned long asce);
diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
index b453dd2d6a8e..76323fe0851f 100644
--- a/arch/s390/include/asm/set_memory.h
+++ b/arch/s390/include/asm/set_memory.h
@@ -2,6 +2,10 @@
 #ifndef _ASMS390_SET_MEMORY_H
 #define _ASMS390_SET_MEMORY_H
 
+#include <linux/types.h>
+#include <linux/bits.h>
+#include <vdso/page.h>
+
 enum {
 	_SET_MEMORY_RO_BIT,
 	_SET_MEMORY_RW_BIT,
@@ -56,6 +60,8 @@ __SET_MEMORY_FUNC(set_memory_rox, SET_MEMORY_RO | SET_MEMORY_X)
 __SET_MEMORY_FUNC(set_memory_rwnx, SET_MEMORY_RW | SET_MEMORY_NX)
 __SET_MEMORY_FUNC(set_memory_4k, SET_MEMORY_4K)
 
+struct page;
+
 int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
 int set_direct_map_default_noflush(struct page *page, unsigned int nr);
 bool kernel_page_present(struct page *page);
diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
index 21eb1243c9d2..3643a8cac284 100644
--- a/arch/s390/mm/dump_pagetables.c
+++ b/arch/s390/mm/dump_pagetables.c
@@ -1,7 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/cpufeature.h>
-#include <linux/set_memory.h>
 #include <linux/ptdump.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
diff --git a/arch/s390/mm/pgalloc.c b/arch/s390/mm/pgalloc.c
index 1b7061498adc..c9c39988927e 100644
--- a/arch/s390/mm/pgalloc.c
+++ b/arch/s390/mm/pgalloc.c
@@ -32,9 +32,14 @@ unsigned long *crst_table_alloc_noprof(struct mm_struct *mm)
 
 void crst_table_free(struct mm_struct *mm, unsigned long *table)
 {
+	struct ptdesc *ptdesc;
+
 	if (!table)
 		return;
-	pagetable_free(virt_to_ptdesc(table));
+	ptdesc = virt_to_ptdesc(table);
+	if (pagetable_is_reserved(ptdesc))
+		return free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
+	pagetable_free(ptdesc);
 }
 
 static void __crst_table_upgrade(void *arg)
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 66071085f5a3..46a5ba2d3713 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -26,15 +26,6 @@
 #include <asm/set_memory.h>
 #include <asm/physmem_info.h>
 
-static void __ref *vmem_alloc_pages(unsigned int order)
-{
-	unsigned long size = PAGE_SIZE << order;
-
-	if (slab_is_available())
-		return (void *)__get_free_pages(GFP_KERNEL, order);
-	return memblock_alloc(size, size);
-}
-
 static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *altmap)
 {
 	struct page *page;
@@ -52,11 +43,29 @@ static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *a
 	}
 }
 
-void *vmem_crst_alloc(unsigned long val)
+/*
+ * Allocate a crst table. Use generic page table allocators as soon
+ * as slab is available, so that the tables can be freed by generic
+ * code as well.
+ */
+void __ref *vmem_crst_alloc(unsigned long val)
 {
+	unsigned long size = PAGE_SIZE << CRST_ALLOC_ORDER;
 	unsigned long *table;
 
-	table = vmem_alloc_pages(CRST_ALLOC_ORDER);
+	if (slab_is_available()) {
+		switch (val) {
+		case _REGION2_ENTRY_EMPTY:
+			return p4d_alloc_one(&init_mm, 0);
+		case _REGION3_ENTRY_EMPTY:
+			return pud_alloc_one(&init_mm, 0);
+		case _SEGMENT_ENTRY_EMPTY:
+			return pmd_alloc_one(&init_mm, 0);
+		default:
+			return NULL;
+		}
+	}
+	table = memblock_alloc(size, size);
 	if (!table)
 		return NULL;
 	crst_table_init(table, val);
@@ -64,6 +73,14 @@ void *vmem_crst_alloc(unsigned long val)
 	return table;
 }
 
+static void __ref vmem_crst_free(unsigned long *table)
+{
+	if (slab_is_available())
+		crst_table_free(&init_mm, table);
+	else
+		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
+}
+
 pte_t __ref *vmem_pte_alloc(void)
 {
 	pte_t *pte;
@@ -79,9 +96,12 @@ pte_t __ref *vmem_pte_alloc(void)
 	return pte;
 }
 
-static void vmem_pte_free(unsigned long *table)
+void __ref vmem_pte_free(unsigned long *table)
 {
-	page_table_free(&init_mm, table);
+	if (slab_is_available())
+		page_table_free(&init_mm, table);
+	else
+		memblock_free(table, PAGE_SIZE);
 }
 
 #define PAGE_UNUSED 0xFD
@@ -306,7 +326,7 @@ static void try_free_pmd_table(pud_t *pud, unsigned long start)
 	for (i = 0; i < PTRS_PER_PMD; i++, pmd++)
 		if (!pmd_none(pmdp_get(pmd)))
 			return;
-	vmem_free_pages(pud_deref(pudp_get(pud)), CRST_ALLOC_ORDER, NULL);
+	vmem_crst_free((unsigned long *)pud_deref(pudp_get(pud)));
 	pud_clear(pud);
 }
 
@@ -377,7 +397,7 @@ static void try_free_pud_table(p4d_t *p4d, unsigned long start)
 		if (!pud_none(pudp_get(pud)))
 			return;
 	}
-	vmem_free_pages(p4d_deref(p4dp_get(p4d)), CRST_ALLOC_ORDER, NULL);
+	vmem_crst_free((unsigned long *)p4d_deref(p4dp_get(p4d)));
 	p4d_clear(p4d);
 }
 
@@ -423,7 +443,7 @@ static void try_free_p4d_table(pgd_t *pgd, unsigned long start)
 		if (!p4d_none(p4dp_get(p4d)))
 			return;
 	}
-	vmem_free_pages(pgd_deref(pgdp_get(pgd)), CRST_ALLOC_ORDER, NULL);
+	vmem_crst_free((unsigned long *)pgd_deref(pgdp_get(pgd)));
 	pgd_clear(pgd);
 }
 
-- 
2.53.0

