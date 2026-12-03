Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294035;
	b=raBRD/CW68nh+aAisJc/wDiY+Keg/pZAPJw3Ceft4viVYy7CQOhr8+xvHfXsVe/qWyos
	 V0tA2duybsJXdLw+f5NDr+LBkLFcHNikGWWNPvBIHJeSJtJlhVUSOJw/fNbuKJKF1TaX+
	 J8ORLRl/41RwkwFkkHz2QGcfYoA1zULv7qVwFYtJ7ypFyYfDrQrPH6ah+92lJKfJjGeI2
	 xb/48zFhurYNVV+9UM1LIF0q3Ym0h8aE0gdg6Om4+mIPhFO0JDVVwZBBWEXc1h23mffcm
	 mZ+2a4NXqIDJX+IjD/jtYiVuAaej6zBNMxxD/9HUzhjIgYCFRfBEmEahPKJ/whQiQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/XbSp0rWzBZxM/20xeIXqLaXSGJ6QZ14ZkWv8SctCok=;
	b=uVzqnNiDDXL72mnFboD/j9TORX5R1NYFznzhOesMomqOw9w2JYKIP8vWWDRNPplkn+B8
	 xkZPQIgZWlsDVx7ZYi62zL3xKZY87prLKlGv6KQB/Sp6ec9ITE9lVB3rFZUZi26Fyl/kR
	 f84gte36DWf+hohMIO2J+LunrHJtLZhpxD/QbHGgTPmirwi6TAaPjc3XgBLh5+kjQ/7ql
	 ZVl4tCP4iaJN2FeVj/X7CyNcBz9iALLfr7An3mmXZOzdGi2H4ajsVRWK6Vp+WQ4dHFiP3
	 lYO83x2qIoz4STmDfw71+BPsvrrq7KYwKDwaZa9KeTl45rPne6uXqHpBB7Q/J+VP4Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZXXXSlcU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93913606A681;
	Thu,  3 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93913606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZXXXSlcU
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B375COj2873711;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/XbSp0rWzBZxM/20x
	eIXqLaXSGJ6QZ14ZkWv8SctCok=; b=ZXXXSlcUmOzK5eei2nRNWZbUmIBaEnRTE
	wNC+kZc2Loro/E3PVZcuT/MEIQEshHuxjy1v5Dr9gvTGE//Hclr2YiTnAyf2DCVD
	CzsAm5O1YVrweK+Gk4p8e5svL7bFMY9Bg4Fjg0B4ndtsNES/ZPJgZ5jCU29odG/P
	U6IBhroSkUMUi/mEahCvy290EFZygNa4iBkS+A/Kd4JaksVbYhRytwAhcRD9M5L+
	Q9ULpRgLmYtxBptqToVxker4ZYOTCtRdAAzh9RSND9wzipf0yj7QGWD19MdztrQU
	FOin1jEmtZV6TO9XiTJbdI89CTeata+0XtzNEtLS9VhL7b4uygyBg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46g1a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJC5u1784670;
	Thu, 3 Dec 2026 10:33:50 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0v3k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:50 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXk4I48103926
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D0D252004B;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2EC52004E;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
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
Subject: [PATCH 04/17] s390/vmem: Use generic page table allocators for vmem page tables
Date: Thu,  3 Dec 2026 11:33:32 +0100
Message-ID: <20261203103345.1206548-5-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX3Ur9mcVCHtAt
 ow5CqzwlDDY7UvyYvxXwMyi4ZQq5mEbACacCe2pEAU9guJLOJZJcR8zfZtXxsQU+XWvNzVleOnw
 7bvJ1zw0TOairzgKw3GKHWm8PcLuGDU=
X-Proofpoint-ORIG-GUID: YW52FDpEDNGskjvVVnf9BmGAehoo-Rvh
X-Proofpoint-GUID: YW52FDpEDNGskjvVVnf9BmGAehoo-Rvh
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=x1qpKUxY47gAC_chrxYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX0A9x1qK/E7pJ
 j9KE5bPJkVBLXPJGnQZbEffrKI/qiz9oeQh8O7Z/4QlFh927bt0SwKfkgxACQQZIcGr9DqhkSQ6
 EUPIA1dU2v6ZUzQnWf8/Lst1grEuVCzMy/7ZdYbLcQ5Z2/iGQrHN/WSasFpxaZas6F1Lj823FSk
 gGbHrES4JFeCBZJ5bGV654fhfn5Xkuv/cxF2FD5sXZel8RccbALy99crEflkaEJamtVv5mf3X4O
 dmDdC5nVsD7tcyGbw0Xgl7G1KvsB6p+urjfCDTAI51inu6HotZTGwl29vROiuyjVPWaIlqNB6gI
 rSPssH1KbRI9uTiz5A6gD3guCqAc8YErPQfcSua85dJnEc1Qifa8Y4N17oQLiHrg0riqPi/fH98
 zGIbX1hvZpPE8QZZ8QHsaUOIuxWp8zuyqH2bLxCsYo0EETNiJhlpeGC6TITUcICZwoNXbuguAZw
 +gfZ5VRECOVZjS4wJxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

CRST and page tables allocated with __get_free_pages() or memblock in
vmem_crst_alloc() and vmem_pte_alloc() are not accounted as page tables,
and cannot be freed by generic code.

Use generic page table allocators (pXd_alloc_one() and page_table_alloc())
as soon as slab is available. Also update vmem_crst_free() and
vmem_pte_free() to handle both early memblock and generic page table
allocations.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h |  1 +
 arch/s390/mm/vmem.c             | 52 +++++++++++++++++++++++----------
 2 files changed, 37 insertions(+), 16 deletions(-)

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
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 66071085f5a3..0436b81d9bc5 100644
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
 
+static void vmem_crst_free(unsigned long *table)
+{
+	if (PageTable(virt_to_page(table)))
+		crst_table_free(&init_mm, table);
+	else
+		vmem_free_pages((unsigned long)table, CRST_ALLOC_ORDER, NULL);
+}
+
 pte_t __ref *vmem_pte_alloc(void)
 {
 	pte_t *pte;
@@ -79,9 +96,12 @@ pte_t __ref *vmem_pte_alloc(void)
 	return pte;
 }
 
-static void vmem_pte_free(unsigned long *table)
+void vmem_pte_free(unsigned long *table)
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

