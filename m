Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882074;
	b=FSn+4USarzD69Z8CRJq+dSylM227SPrBo6jK/itpeP8DmYDxUgDQLeAWrPLxBw3/gB+S
	 dOYfDMhN0LTOWkAtK5Ifc5dIFcSv2mqG2i36+jmevKLpry1QZ0yXuJOggJOPYHbmIzW3m
	 klTFCwfxECuMGSXzLbtJfZcTcxf07/zHmrS54PmNpJDNcVK4DMSyLgpLSZVlUajMWFAXu
	 5pCgcIEHZhAsfmVuKN0a8Ikcqv6b0AICMaca1/21jIcsQNChVBDqtF+p1CKPwM6TplZoP
	 8KoYk3p9HhLQrbXyTrboP4XMqvvrItKxcQnckkcuAtwRy5V/pFIbxeHeMkcGb6rMbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
	b=XDDzNKQUDiG+b2Q5exwVLPYYiUca2B9BF6f2/7ZmClhplnatZmVaUpWx+oMG4QpLaImg
	 MYoK/X6Qi+Y2KyK2TiMHl9sWV2JsfQ41m34c3nypZPxR8zexIS/sTvz4U2zYwP4Fy3bm7
	 94zhopxEGEOimLp3+7DSijyh6Iy3IxaFKTuO6DNwYUUPGLmD1pr9GACgs+7fN2IJ6ZTF7
	 W2eymzWrqNmLYAhnnKNzSULXahM3VARUDUGGc0bVvT+6dAphEsA4e76XUB4QsvgfP11tv
	 3qnKxCDWn6K5uBefG1Ni7CswndPngBYxNl7MqiWMMTz8eo0jEd2T++nADDnz7/f8aZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hxPf62xZ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAC4606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hxPf62xZ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so681673eec.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 21:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882073; x=1797486873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
        b=hxPf62xZaXCVFvUCSes57qRbtVw7YnUISFYX0wo6/6PyYM+lum+W76HfvOlSP0OSds
         Gac7D3oBtWf4nlRWkb343P0E4M9eBXTKWGIDtbeg31OzqHElMaN10Vwp9roBKS4/gncg
         ueaNepiPzJjn8OJqmoPEtIvjWzFDsrHhPidYqu4OfUdkdMjeueCy8mwahnQw2xGg4MyD
         lHVGA6G78RRU260qoAj73+SdMLNuXLm70HXaKZnmMpk/o4C+SpgiJH+ir6zNcAoPDY89
         nj60eP/ShzBt8fHIJsxXAhvSG338+4+lNgI/0BBAvWcW50i10FxSNOXgVeuwoqNsm2pE
         VWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882073; x=1797486873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
        b=xQ2O2t7GNBlIuhbZ4FMH7AgPy21Q0/ziaDlRFxGTSkfYZXoCuE3fJ/nsvHuMIUU48g
         RgAsDIfYu2195Nlax8fc2VX43AJ9iSmWPtNuCaMTg8W+57y6AWbjEYz+aKFz0tdShdMw
         MVrpJyWUHncO05t5lp8VQuMOnmdEVAd6DN1YGlLz0Cx0n7rip065lvqerekZNmOGJGDo
         bp8/MwZiD9f/p7UzB1c/vCizhH6WYfI8hHZbd4IwzfWCAxSI/yMp5I4mXkTbJXuJse6z
         Tkb8+inP9IDDFTEdC7MdnpcYzV/W/WdhS7c4e6DZvB/vMbb9xQ855eLu1BcmwAXFIlTP
         NgJQ==
X-Forwarded-Encrypted: i=1; AL+hErG6R0JiA907gLckFVnxFNz0mBcOjArsL6PCgLfPnkRvqDRj4YHL0SkE7gqkWbWi7R4f2zTB8ppKxUUS@vger.kernel.org
X-Gm-Message-State: AB4q+uGV7ZzZUbQVj0HLH/TE3AM8aRWGpGkLiHBQ4W8ZIv7ViFWQzqNp
	qzj0v4mPYMrYepIGUck5+h2GrS9p5BYdOvGZZ/uPfc4lIdd30sV5dqM7yB2UrRgD/fc=
X-Gm-Gg: AZFdTZdumsWi4Hw02ulBnfd+Lejwp3tpxBQybGIdjsB+WB08ioLvD/XIHtBxzMcmOl5
	cchlw59KPsUOW94rRuTLddvZb5ZOw3AZ22n4RKhZV85uyU/EIAE2d6ws1o9hnm5jzDbdQBIBWtb
	nbp5XN/tHqP/pS3f5fAkA9U142bGMpgsJpCBNEKEfgGK0JX8szgcAs1cUqPQI1d8WtlWEYhV+VA
	pAz148KhM3wOwGaCg+xYyTW0GM6BBpjeyM/iZ3qSFD8I0p1gJMcapWhqkuiVjNTq7cL4IO+3aTT
	GMTPLxad8+WpRPt+v7rFsVxizzIjYy6czyf5HF5kni7MwXKMjRcuStSpgGgOhCGwC9IL16dRiW2
	2eThcOBZVewx3GjCGV5TWDAZrbbMrVz/A3AQ9vb2weDBayt9I0+ulffm4Bw4L5h4VpxIdGff057
	LP6R+EZrK7rG+s4QvUjXunrpnOXdgRR6Kte/oHy3O9oP505eRO/HSByoclLZ6YVbmJIwohzb/9o
	knq6FolhnarnSkJ33mDVlgeXBYMvcAdxQwdHPUsQy5ltInx5Sp18kK7Ha8Qk/f/kEXt4Dr4M/6N
	iM/ih7No0eXNbDLm1FWvn4Oz2kzNQe2ckhYwfK8dobclbcbDSgovopReM9TBmeRzeDM=
X-Received: by 2002:a05:693c:8951:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-389bc36b2cdmr4768973eec.24.1796882073390;
        Wed, 09 Dec 2026 21:54:33 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:33 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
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
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] s390/vmemmap: use the generic vmemmap population
Date: Thu, 10 Dec 2026 13:54:09 +0800
Message-ID: <20261210055409.21985-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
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
2.54.0

