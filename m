Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581771;
	b=gVeIRaWyPH6KhdsZZkcw5LY25bT1FsbRNDJYzcMcYdrMpDFQxa+2e8Jb5Ki62+jEEe5x
	 F7D6vXLBGo6w411ibQGYZ0+//It2CZPTmfnMlxhIqXkX+l8ssPVQZfHL2UFQzMa1+0VsY
	 jjZST/xoqRvb0AVF0Jir2qW8yGeduGgn6wKd5xjjxSLFYUpKUHae8okbfJSst6HGtuouG
	 KI87P9/BQytV1WCxrt5NgTez0/mzNr1dNAAyXZwFUaeVYhXnkI+32S10z7egFMq3IRF3y
	 xco+EgN4tXzqa9yxTl9wb357f/3E2lQuE3O3i20K3ioVFCY716qb72RSytNv9iuGasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtspedr+ExaMthRyICz1/kUw1Ty752Mf9eSwmnQIPvI=;
	b=X3GDUf+ER/KYb7l1ij7oJR0xBBZJequH9wAq8iKx+Y7OCD8H5u5fqyBPZebqlkVkKJMq
	 FGe2CvuKcH07KH+14nl4KPSWD4TCf2430XPBnZQ6XC8rrSljGEIfmWZW1WVQZauX4Ph4y
	 FpLYlgN93XjmJ18puFAVywE00+pQWPKB30vj5gxVMj0Kck6fVO5TFyHPv6nMwZn5zjx/c
	 KpR2bK0/MXMJpPVoT0RXR+61uXxErXBym23NqZQ/8myU2YYrd6rcKMNb/Bf10F06+nJ6d
	 OsN/nJKuQzASJ0ic17PsVcTSXEHxUJ1WLIh9BHE7OMuTalIIFhdQrjCedF5qIBL3nTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fwPMsJyB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FFD606A69B;
	Sun,  6 Dec 2026 18:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FFD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fwPMsJyB
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0BeE2431468;
	Sun, 6 Dec 2026 18:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dtspedr+ExaMthRyI
	Cz1/kUw1Ty752Mf9eSwmnQIPvI=; b=fwPMsJyBkVz4/XP5ATRt7q5KzaqUzPdYt
	OOw8KTkZ2VTELH9upidnEtDmGuks+YZiYR1DQhyz16RDDL6ZAPiL8P71scPnRAUU
	kUULdPVf/1pYDMKzv4psfUCJLteLVV/1vnj/lg2btArphNoJ69Ew8uugDa3eKjBE
	8NBOftJ1DICrJWuiCdx0yopaMnCKjOGzLNm3lxXmp973eGOB8liu6gcyUYjzk44t
	h+bSWMFpkQq0FET8wtgxt246NVX+r4mQde1+ClpgY3iumPhv4XAAz5uZBXneL2sj
	QOS5QQfp0EWfWmMP+R4uYZ3DBA1I37unDE/1rqpEflLQvkq9fUZUg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qddyd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:28 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnFKr2678383;
	Sun, 6 Dec 2026 18:29:28 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk2bqv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITQwo25428704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:26 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A5E735805A;
	Sun,  6 Dec 2026 18:29:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 444CA58052;
	Sun,  6 Dec 2026 18:29:25 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:25 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 08/20] s390/vmem: Use generic page table allocators for vmem page tables
Date: Sun,  6 Dec 2026 19:28:38 +0100
Message-ID: <20261206182850.1758673-9-hca@linux.ibm.com>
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
X-Proofpoint-GUID: V0usO8aBHirNj6JYcXV37NtMSnsOQV9g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX80pMYoEOEsvF
 d+VA/XuBdPMSuNnAdhaHFYLjG+QUgEGlZBTGD8WvUtk5Jc+zaFosu+eVy4LXowVdKn0PVJiTKpc
 JdV+QHSadDjyLG50IVewjyB+kTmEiJ4QeoknM+xxAGByahM3TCEbE+A4SzJQY2jKD2QYFuO+DPh
 gRrBku+lenVZTk00Xzt0n8684ojdTasqTLIFgyJnryclBQMlgEEOdVrNXPWVp05kT12nCl5+9Yt
 y74JA+aZI/sTMWg5KyiyCqskOIRniZ//YQl7eIytryUex8HEhh2VmDa+K1ZJmO0Rqx84voVdEB9
 oKitRl0rPSTR9gldcy3Y7ECg+m26JsCR8c+ksbFbSKEg9yHptwpIUo2f4kDtyaJ033EFk0ZlwHy
 r8CkZPWUS8OLWMrAFZTxB8gDiJlCGQBEOvs2w+WAGG3YxH63aqvxnylJNUeVE4VyPRNKJuQ7xCx
 /gFRgqlP1GV0pEG9u4Q==
X-Proofpoint-ORIG-GUID: V0usO8aBHirNj6JYcXV37NtMSnsOQV9g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX1O12ftDCiSkg
 cq2peVxUObmnRrsz98cXWcmA4V9Xrc8L4BP2N9jeA51G06LqTF5heL3VrsNXFJssogWhzMNdjRy
 ut21cNhOyDL5cSV6pjTjIwsXZy2vPoI=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b15a989 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=x1qpKUxY47gAC_chrxYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

CRST and page tables allocated with __get_free_pages() or memblock in
vmem_crst_alloc() and vmem_pte_alloc() are not accounted as page tables,
and cannot be freed by generic code.

Use generic page table allocators (pXd_alloc_one() and page_table_alloc())
as soon as slab is available. Also update vmem_crst_free(),
vmem_pte_free(), and crst_table_free() to handle both early memblock
and generic page table allocations.

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h |  1 +
 arch/s390/mm/pgalloc.c          |  7 ++++-
 arch/s390/mm/vmem.c             | 52 +++++++++++++++++++++++----------
 3 files changed, 43 insertions(+), 17 deletions(-)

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
index 187833d24b4d..2c3cab30bb10 100644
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
 
@@ -378,7 +398,7 @@ static void try_free_pud_table(p4d_t *p4d, unsigned long start)
 		if (!pud_none(pudp_get(pud)))
 			return;
 	}
-	vmem_free_pages(p4d_deref(p4dp_get(p4d)), CRST_ALLOC_ORDER, NULL);
+	vmem_crst_free((unsigned long *)p4d_deref(p4dp_get(p4d)));
 	p4d_clear(p4d);
 }
 
@@ -424,7 +444,7 @@ static void try_free_p4d_table(pgd_t *pgd, unsigned long start)
 		if (!p4d_none(p4dp_get(p4d)))
 			return;
 	}
-	vmem_free_pages(pgd_deref(pgdp_get(pgd)), CRST_ALLOC_ORDER, NULL);
+	vmem_crst_free((unsigned long *)pgd_deref(pgdp_get(pgd)));
 	pgd_clear(pgd);
 }
 
-- 
2.53.0

