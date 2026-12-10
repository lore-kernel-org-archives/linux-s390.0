Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903825;
	b=D0qYBNv68ovNC+gRlEGB2ewaXb+rJhbguT7oxGOws9YoPkoex8JBh45OFebBMmCKLVdW
	 5Jl2T8PmL/1soYQtv59XLpd5tHWOyW6WxIlRM1hO1b6ezOCRrjYzDbrEIcNJiy5by1fwa
	 CvL/kgX29eji4ZCYtj3P43HfDig2w6t2cRXkB5gxHnS8bwlNTz3CTahPTkrmFAs3D1LY7
	 erz9nF+RaXDRKVm26TkjMXzNFEuQvHy+yj3aZ6CIVDYAmLmU6w1b35PvMMqizT+dE4PHT
	 c8WtAeu+aq6wlA4Dsc6/myA8f55BujDuo8+PDyfi+coUx6iG5vswmd1E1tnQkuuWRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e4Ku0M7E12YQWNwcwmCYNqhzbGfpSgGkHAt2Yllqv90=;
	b=dxVshW656agEB5NlxB0aY19T8whmomRjwW+7h6akTVtrD66ww64UmSGup0zFk2XNsrd8
	 AuuV8YQq7PJXLZk4ArApc7hJqIhoV3CuGwT1ReR61kEjRjHHpO8O7q+KYdF4uY9lFxahH
	 8g7rYm4yw77BUCWww/+XDXFT5zuIezGM5HU7nqnDWiRRuOTBbSXfoMs22CkuFdTOZn9f7
	 sF4Ivm4tP+i3KfdWOrJbwo3mXA4iBmet/KapDkBiAuFZqaCbw4Jrs9tpvH8j3ciQtdNlp
	 LBrcRaxF0zR6drMpqmpC0KofkygFhszKIiQbhgOvI7ZVGBfQ3wFVInpvQmIbhNgtm9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jnNzs1Ad;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D962E60A2635;
	Thu, 10 Dec 2026 11:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D962E60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jnNzs1Ad
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NN98E1844562;
	Thu, 10 Dec 2026 11:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=e4Ku0M7E12YQWNwcw
	mCYNqhzbGfpSgGkHAt2Yllqv90=; b=jnNzs1AdiAIgPZxvmNoeyPy/Da9+hK+Aq
	9THSf/sjrniIRJfeaGrKmmtRZtOm0/Che9IYoE1gmampAO4b5XmSMXsKoWFY0KAC
	1HY9mdmD7kXnluak8GSF7lh3LhcCQOvqTZArxWXcPGXbImes8xIs8skR7QAkgAJR
	kfixgyhY1YBNeY62ZhExuAntjHApr6CfOv+gkN5Ie+oX1ULxWb/h9HlTwrxwRbwh
	PDmcM7Vm0j43SOBjudpBS8FSSLfNnmha0xelsG712ju16xfa0096ITAPpWm1iqm+
	yHa/NoXQk2KZ3VX2UuA/OLgkI/v+i6Ao2TXJyKUhgUW0HCEGXfTKw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r104n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7A2Xh3523598;
	Thu, 10 Dec 2026 11:56:31 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuspjg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:31 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuTep30474814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:30 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C3C8758066;
	Thu, 10 Dec 2026 11:56:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0A6D5805F;
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] s390/vmemmap: Use the generic vmemmap population
Date: Thu, 10 Dec 2026 12:56:10 +0100
Message-ID: <20261210115613.2684136-5-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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
X-Proofpoint-GUID: OzFUdoB5Bm8Eem4zpkmui01DlXsyhojG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzsU24tPUtgXm
 I96N56/tTdOrExMZkhGkz3B9wnXpBbvTCtYRUf3t00XFEEeGgg/GZ9+sPSx5KrhghAeP/fE+SeV
 4zSLJse7mqPCqek+D9jvgERQWu+oRBmrwMxw01V/OmeysPYsCQQofhZw8o78K2xZ6gzzDdCUcgO
 hD9BJmGhKoI2NswTneCSxCAb25f4g+LQtxnt5DK5BX5qE5CVyLDwpKNAhNBN1mXVb1BBZYh6r8f
 Bfa/dkB2cIJTFkxQaZZKcPv5HdGd4oKQRy9MCossAEXAFYBTyANlWojif8LU27o+X1W5mFDT7kj
 JG44ubYFITRV5POzNbM+y/0t63hmUPwOga6xkIjyP0zaa4YisPTp/xPjTV9qNzv8SQfSfFbWcEd
 T5+Gbz3aJAt9MR227ccVQKiCYQ8sHAaZhVoRMhcH1c5izTbW19htdEpgG8RcO1F1vjbAjr8rzr+
 qfZf0s8AvQIJJ61h54Q==
X-Proofpoint-ORIG-GUID: OzFUdoB5Bm8Eem4zpkmui01DlXsyhojG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6g1WV/YOTJx+
 PuxowVzJII35C71KEW2NrqNH4OylVyPkLn/uQV+HWQvqrJrcU6p85sOGW5RusxwvnirOcW13BvD
 18a/KmBO3IpsWzJ2Qsi4BCupjXzrJtY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a9370 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=qrmLvETITM6H8_FDgFkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

From: Muchun Song <songmuchun@bytedance.com>

The s390 vmemmap population has a private implementation because its
region and segment tables are 16K and their empty entries are not zero.
The generic early path can now honor architecture page-table orders and
initialization hooks.

Define the s390 orders and initialization hooks, then use the generic
hugepage or base-page population path. The PMD callbacks preserve the
tracking of partially used 1M frames, and the private non-direct
population branches are no longer needed.

Runtime vmemmap tables allocated after slab is available now carry
page-table constructors. Release those tables through pagetable_free(),
while retaining the existing raw-page path for early and direct-map
CRST tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 3 files changed, 90 insertions(+), 70 deletions(-)

diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
index d554c475c61f..a6436c0bc5db 100644
--- a/arch/s390/include/asm/pgalloc.h
+++ b/arch/s390/include/asm/pgalloc.h
@@ -17,8 +17,6 @@
 #include <linux/gfp.h>
 #include <linux/mm.h>
 
-#define CRST_ALLOC_ORDER 2
-
 unsigned long *crst_table_alloc_noprof(struct mm_struct *);
 #define crst_table_alloc(...)	alloc_hooks(crst_table_alloc_noprof(__VA_ARGS__))
 void crst_table_free(struct mm_struct *, unsigned long *);
@@ -27,11 +25,6 @@ unsigned long *page_table_alloc_noprof(struct mm_struct *);
 #define page_table_alloc(...)	alloc_hooks(page_table_alloc_noprof(__VA_ARGS__))
 void page_table_free(struct mm_struct *, unsigned long *);
 
-static inline void crst_table_init(unsigned long *crst, unsigned long entry)
-{
-	memset64((u64 *)crst, entry, _CRST_ENTRIES);
-}
-
 int crst_table_upgrade(struct mm_struct *mm, unsigned long limit);
 
 static inline unsigned long check_asce_limit(struct mm_struct *mm, unsigned long addr,
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..7b309c21f946 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -20,9 +20,11 @@
 #include <linux/radix-tree.h>
 #include <linux/atomic.h>
 #include <linux/mmap_lock.h>
+#include <linux/string.h>
 #include <asm/ctlreg.h>
 #include <asm/bug.h>
 #include <asm/page.h>
+#include <asm/page-states.h>
 #include <asm/uv.h>
 
 extern pgd_t swapper_pg_dir[];
@@ -340,6 +342,11 @@ void setup_protection_map(void);
 #define _CRST_TABLE_SIZE (_CRST_ENTRIES * 8)
 #define _PAGE_TABLE_SIZE (_PAGE_ENTRIES * 8)
 
+#define CRST_ALLOC_ORDER 2
+#define PMD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define PUD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define P4D_TABLE_ORDER	CRST_ALLOC_ORDER
+
 #define _REGION1_SHIFT	53
 #define _REGION2_SHIFT	42
 #define _REGION3_SHIFT	31
@@ -382,6 +389,39 @@ void setup_protection_map(void);
 #define PTRS_PER_P4D	_CRST_ENTRIES
 #define PTRS_PER_PGD	_CRST_ENTRIES
 
+static inline void crst_table_init(unsigned long *crst, unsigned long entry)
+{
+	memset64((u64 *)crst, entry, _CRST_ENTRIES);
+}
+
+#define kernel_pte_init kernel_pte_init
+static inline void kernel_pte_init(void *addr)
+{
+	memset64((u64 *)addr, _PAGE_INVALID, PTRS_PER_PTE);
+	__arch_set_page_dat(addr, 1);
+}
+
+#define pmd_init pmd_init
+static inline void pmd_init(void *addr)
+{
+	crst_table_init(addr, _SEGMENT_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PMD_TABLE_ORDER);
+}
+
+#define pud_init pud_init
+static inline void pud_init(void *addr)
+{
+	crst_table_init(addr, _REGION3_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PUD_TABLE_ORDER);
+}
+
+#define p4d_init p4d_init
+static inline void p4d_init(void *addr)
+{
+	crst_table_init(addr, _REGION2_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << P4D_TABLE_ORDER);
+}
+
 /*
  * Segment table and region3 table entry encoding
  * (R = read-only, I = invalid, y = young bit):
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index d2879ce860a1..c53bbc3409e7 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -54,6 +54,20 @@ static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *a
 	}
 }
 
+static void vmem_free_pgtable(struct page *page, unsigned int order)
+{
+	/*
+	 * Tables allocated by the page table allocators carry a constructor
+	 * and must be released through the matching destructor.
+	 */
+	if (PageTable(page))
+		pagetable_free(page_ptdesc(page));
+	else if (PageReserved(page))
+		free_reserved_pages(page, order);
+	else
+		__free_pages(page, order);
+}
+
 void *vmem_crst_alloc(unsigned long val)
 {
 	unsigned long *table;
@@ -81,11 +95,6 @@ pte_t __ref *vmem_pte_alloc(void)
 	return pte;
 }
 
-static void vmem_pte_free(unsigned long *table)
-{
-	page_table_free(&init_mm, table);
-}
-
 #define PAGE_UNUSED 0xFD
 
 /*
@@ -161,13 +170,11 @@ static bool vmemmap_unuse_sub_pmd(unsigned long start, unsigned long end)
 	return !memchr_inv((void *)page, PAGE_UNUSED, PMD_SIZE);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pte_table(pmd_t *pmd, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long prot, pages = 0;
-	int ret = -ENOMEM;
 	pte_t *pte, entry;
 
 	prot = pgprot_val(PAGE_KERNEL);
@@ -181,25 +188,16 @@ static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
 				vmem_free_pages((unsigned long)pfn_to_virt(pte_pfn(entry)), get_order(PAGE_SIZE), altmap);
 			pte_clear(&init_mm, addr, pte);
 		} else if (pte_none(entry)) {
-			if (!direct) {
-				void *new_page = vmemmap_alloc_block_buf(PAGE_SIZE, NUMA_NO_NODE, altmap);
-
-				if (!new_page)
-					goto out;
-				set_pte(pte, __pte(__pa(new_page) | prot));
-			} else {
-				set_pte(pte, __pte(__pa(addr) | prot));
-			}
+			set_pte(pte, __pte(__pa(addr) | prot));
 		} else {
 			continue;
 		}
 		pages++;
 	}
-	ret = 0;
-out:
 	if (direct)
 		update_page_count(PG_DIRECT_MAP_4K, add ? pages : -pages);
-	return ret;
+
+	return 0;
 }
 
 static void try_free_pte_table(pmd_t *pmd, unsigned long start)
@@ -213,14 +211,13 @@ static void try_free_pte_table(pmd_t *pmd, unsigned long start)
 		if (!pte_none(ptep_get(pte)))
 			return;
 	}
-	vmem_pte_free((unsigned long *)pmd_deref(pmdp_get(pmd)));
+	vmem_free_pgtable(pmd_page(pmdp_get(pmd)), 0);
 	pmd_clear(pmd);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pmd_table(pud_t *pud, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long next, prot, pages = 0;
 	int ret = -ENOMEM;
@@ -252,38 +249,16 @@ static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
 		} else if (pmd_none(entry)) {
 			if (IS_ALIGNED(addr, PMD_SIZE) &&
 			    IS_ALIGNED(next, PMD_SIZE) &&
-			    cpu_has_edat1() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat1() && !debug_pagealloc_enabled()) {
 				set_pmd(pmd, __pmd(__pa(addr) | prot));
 				pages++;
 				continue;
-			} else if (!direct && cpu_has_edat1()) {
-				void *new_page;
-
-				/*
-				 * Use 1MB frames for vmemmap if available. We
-				 * always use large frames even if they are only
-				 * partially used. Otherwise we would have also
-				 * page tables since vmemmap_populate gets
-				 * called for each section separately.
-				 */
-				new_page = vmemmap_alloc_block_buf(PMD_SIZE, NUMA_NO_NODE, altmap);
-				if (new_page) {
-					set_pmd(pmd, __pmd(__pa(new_page) | prot));
-					if (!IS_ALIGNED(addr, PMD_SIZE) ||
-					    !IS_ALIGNED(next, PMD_SIZE)) {
-						vmemmap_use_new_sub_pmd(addr, next);
-					}
-					continue;
-				}
 			}
 			pte = vmem_pte_alloc();
 			if (!pte)
 				goto out;
 			pmd_populate(&init_mm, pmd, pte);
 		} else if (pmd_leaf(entry)) {
-			if (!direct)
-				vmemmap_use_sub_pmd(addr, next);
 			continue;
 		}
 		ret = modify_pte_table(pmd, addr, next, add, direct, altmap);
@@ -308,7 +283,7 @@ static void try_free_pmd_table(pud_t *pud, unsigned long start)
 	for (i = 0; i < PTRS_PER_PMD; i++, pmd++)
 		if (!pmd_none(pmdp_get(pmd)))
 			return;
-	vmem_free_pages(pud_deref(pudp_get(pud)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pud_page(pudp_get(pud)), CRST_ALLOC_ORDER);
 	pud_clear(pud);
 }
 
@@ -343,8 +318,7 @@ static int modify_pud_table(p4d_t *p4d, unsigned long addr, unsigned long end,
 		} else if (pud_none(entry)) {
 			if (IS_ALIGNED(addr, PUD_SIZE) &&
 			    IS_ALIGNED(next, PUD_SIZE) &&
-			    cpu_has_edat2() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat2() && !debug_pagealloc_enabled()) {
 				set_pud(pud, __pud(__pa(addr) | prot));
 				pages++;
 				continue;
@@ -379,7 +353,7 @@ static void try_free_pud_table(p4d_t *p4d, unsigned long start)
 		if (!pud_none(pudp_get(pud)))
 			return;
 	}
-	vmem_free_pages(p4d_deref(p4dp_get(p4d)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(p4d_page(p4dp_get(p4d)), CRST_ALLOC_ORDER);
 	p4d_clear(p4d);
 }
 
@@ -425,7 +399,7 @@ static void try_free_p4d_table(pgd_t *pgd, unsigned long start)
 		if (!p4d_none(p4dp_get(p4d)))
 			return;
 	}
-	vmem_free_pages(pgd_deref(pgdp_get(pgd)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pgd_page(pgdp_get(pgd)), CRST_ALLOC_ORDER);
 	pgd_clear(pgd);
 }
 
@@ -511,15 +485,28 @@ static void vmem_remove_range(unsigned long start, unsigned long size)
 int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 			       struct vmem_altmap *altmap)
 {
-	int ret;
+	if (cpu_has_edat1())
+		return vmemmap_populate_hugepages(start, end, node, altmap);
 
-	mutex_lock(&vmem_mutex);
-	/* We don't care about the node, just use NUMA_NO_NODE on allocations */
-	ret = add_pagetable(start, end, false, altmap);
-	if (ret)
-		remove_pagetable(start, end, false, altmap);
-	mutex_unlock(&vmem_mutex);
-	return ret;
+	return vmemmap_populate_basepages(start, end, node, altmap);
+}
+
+void __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
+			       unsigned long addr, unsigned long next)
+{
+	set_pmd(pmd, __pmd(__pa(p) | pgprot_val(SEGMENT_KERNEL)));
+	if (!IS_ALIGNED(addr, PMD_SIZE) || !IS_ALIGNED(next, PMD_SIZE))
+		vmemmap_use_new_sub_pmd(addr, next);
+}
+
+int __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
+				unsigned long addr, unsigned long next)
+{
+	if (!pmd_leaf(pmdp_get(pmd)))
+		return 0;
+	vmemmap_use_sub_pmd(addr, next);
+
+	return 1;
 }
 
 #ifdef CONFIG_MEMORY_HOTPLUG
-- 
2.53.0

