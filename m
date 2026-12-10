Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882062;
	b=HHC7hVtnAxk3Bj42MVowZzMX5sujJ+zA3B8sjrcsPOwhLqRsHjSxTA6DKBL7bcNDymwe
	 Yhufka2v6UN6r6r1pl8TNUojYrPFf3EbqeoH5KysByeDAXI6uGwiOux/XmichUoQ708kP
	 WJLrkN64rdEqruL/0AXj9KxvttuSP6odg1LUqtW90ysl7NOuE3NxOBSj8lb8YsElq94WC
	 OsjYD1bvvsUNkt2gOzpCrzndk31kjXAhXFiczIGVe2rjivItnlAfR9jhLrBrKgJOdeLkB
	 R3gmj4LMPL9NwMSxASwoJ+0qEhIFE2G/9Uni4FBd1uPCtorUzosYcLRk6aMEJPS6rGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
	b=G+DR1NzCkDM98J2PKV6eV6EGq5JZNq/6FZvUYd12tO8NbPTO6umgRy50jS+h8nd3nzPY
	 74qCRp+7tpFl6YKVXCZ9qsrZ2bV+OQZHCCctKW1aTTSYU69Md45pHBEKc8qBXJahgcB6f
	 jnu9UENdMEWwacTvAgxSsCldfX+Kgvd0OpwgJN9jd0Jvose5iQ/eVTYu0ZTEG74kmmsoS
	 W62RuVJr7uOEzvnyXkp9qVVVCtMj294J/fUNUCIWxGiEBsl3FKVq7av/effgtTwe8PGcX
	 oFklCGHP9xqhTx7qDc5RowgTAT2UJFwCpieuOw07lfQUc4NstK4eH4QrnuJmbcC4/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bl01S08D;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB61606A323
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB61606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bl01S08D
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so681281eec.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 21:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882061; x=1797486861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=bl01S08DCUV3Wb4k637+b9ihE6NmqKU1cG30K6Tk0OBSji9AvI3Ol3oW7TFeXI8OFg
         2BTeYzw2TATRRRwXkzBd+eehjVJQyIXAEfqkriIEL1p+XaXiXEC7SecnFUBiyFGLG062
         fzAHoQdhrakIuVJ/N4jSF4Hv1qmllNRz2Q+sQnq9wLFZ76Hx2QIh6eCOGRKB6PJVeHTG
         NgrjFaHgZUk/Qwcv0Ys6Rrcm8nQrOya8ilT8ALkdwEuDx+yzT4PUzTl0lc3U2/uAdPdm
         NQQEUm0xkBj4sEAu2CPBBqsSB1DaHS2t+U2MUSrTj6NQSwU8mLwcL3cKZYnbzKNaGtct
         XZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882061; x=1797486861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=BmDvkKGleYwIIyzznx6gB6vxsi7d5s8iN0kazcYNH3gc3plXFXxAiQzOHAkztp4Rry
         wZV76YLpkRFI8kCiE9TRcMRLQoxZmH0T0jiLZoQuwSNwlsI914L/FNhYCMmNzBYmIoxC
         Zk5b9TArNOoagpw9pvvuON2mytpkNzoJzyhh4aTqmeRJhTUdjvwVDzUS9JMPts9wwjZo
         5J8kH8PpFnGxC70n5dCwlTlWwi1OvbqAJJU0heBjDHGfhK+Y/RRZwEKx828SMuvOaQby
         z/Li1NqWYXU7B4X8Cleu+FNFrmZz3017FdBn8rWuftlafAmsHyJdR3mY5X8poF5Wqgam
         GVmQ==
X-Forwarded-Encrypted: i=1; AL+hErFD2BT8Dx0OBtdPdlhgqlKLO5rBpBw24gLV3k3J286wblFojBFh5gPxPgbd/DV6n1F0SfOQLqvtvJSU@vger.kernel.org
X-Gm-Message-State: AB4q+uG6syNcvDz/Jt/lOqznud8L5OIb05/zkmnur+u18/1qEI2ebLxA
	sIRmJ5dj8Cj4yKD09DRgJFZ1+r+JsVk9NRJg6n4jqGV1Lc62ASnNPepZc1h7srGvKKk=
X-Gm-Gg: AZFdTZdR8OHeopPBET1QD5EP49918GD2b3cumB+6MYghJMaWxT9FBWifbsGaAkiMyZS
	qmInDt0noI2zT17dpFsBwsyooUvJqTyNc9WOrnPl/v5yjyYVHYz5auDYZspk+GvuQcAN4dzHRoN
	OmjCqdqI8kU/VcYPvT70Cs3HrI5mZZbu/j6YkW31TdcGMwdfFsGcKFiBxTY1h7FOO/Fzwpd5rXA
	Us/7DxX6E61goH45Olt25cVkPvQhPQU7zplqTCXBVi8wb5EglUVBCMbPlqTLDxmTqcwe+GR3tzc
	tjCoHutNxmDHzoUxUB1FxofOs7PEQokLn5+oKCcfyapvOvy4bQL/0E54lv6Mo4BjoqGX9PECtQx
	AhElU/Drfme8bTZZL/cPnn5mFQf54YUUCN5IHyE3HByUvLE/81qnI4numh7KLbESyqjNjAGSXzc
	4IAmvSgivFiJlFx9DUxII5aBAA3wAToavJEpl8BYB7FZaCVGsUHz4OgL4YVQcOpCZKOEFIUIDyj
	zWdEs8KCXAEOf9JL2z86sEJL2Bp388EahuG6nV0hhDXem0+sdKQbYqMDibyK2i2ORFRy7Abmk4v
	MfNsiBo+BpYa5jCxfUZtQwP+44QwRwoCdfwBnElni8xgqTI05KahuiyGlWVRNBL1RpY=
X-Received: by 2002:a05:693c:42c1:b0:387:2030:3894 with SMTP id 5a478bee46e88-389bc3aaba2mr5296220eec.35.1796882060695;
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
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
Subject: [PATCH 1/4] mm: make page-table allocation orders generally available
Date: Thu, 10 Dec 2026 13:54:06 +0800
Message-ID: <20261210055409.21985-2-songmuchun@bytedance.com>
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

PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
backs a page-table level, but their defaults live in
asm-generic/pgalloc.h. Generic page-table users outside that header
therefore cannot rely on them.

Move the defaults to linux/pgtable.h, add the corresponding P4D order
and initialization hook, and make the generic P4D allocator honor both.
Architectures that need multi-page tables can now override the orders
and initialize the complete allocation, while the default remains
order zero.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/asm-generic/pgalloc.h | 11 ++---------
 include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/pgalloc.h b/include/asm-generic/pgalloc.h
index 58847ebcb9dc..69d34f26dbb5 100644
--- a/include/asm-generic/pgalloc.h
+++ b/include/asm-generic/pgalloc.h
@@ -125,10 +125,6 @@ static inline void pte_free(struct mm_struct *mm, struct page *pte_page)
 
 #if CONFIG_PGTABLE_LEVELS > 2
 
-#ifndef PMD_TABLE_ORDER
-#define PMD_TABLE_ORDER	0
-#endif
-
 #ifndef __HAVE_ARCH_PMD_ALLOC_ONE
 /**
  * pmd_alloc_one - allocate memory for a PMD-level page table
@@ -182,10 +178,6 @@ static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
 
 #if CONFIG_PGTABLE_LEVELS > 3
 
-#ifndef PUD_TABLE_ORDER
-#define PUD_TABLE_ORDER	0
-#endif
-
 static inline pud_t *__pud_alloc_one_noprof(struct mm_struct *mm, unsigned long addr)
 {
 	gfp_t gfp = GFP_PGTABLE_USER;
@@ -254,11 +246,12 @@ static inline p4d_t *__p4d_alloc_one_noprof(struct mm_struct *mm, unsigned long
 	if (mm == &init_mm)
 		gfp = GFP_PGTABLE_KERNEL;
 
-	ptdesc = pagetable_alloc_noprof(gfp, 0);
+	ptdesc = pagetable_alloc_noprof(gfp, P4D_TABLE_ORDER);
 	if (!ptdesc)
 		return NULL;
 
 	pagetable_p4d_ctor(ptdesc);
+	p4d_init(ptdesc_address(ptdesc));
 
 	if (mm == &init_mm)
 		ptdesc_set_kernel(ptdesc);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..c3d17046c51f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -72,6 +72,23 @@ static inline unsigned long pud_index(unsigned long address)
 #define pgd_index(a)  (((a) >> PGDIR_SHIFT) & (PTRS_PER_PGD - 1))
 #endif
 
+/*
+ * Order of the allocation that holds a page table of the given level.
+ * Architectures whose page tables need more than one page must override
+ * these and fill the whole allocation in their pXd_init().
+ */
+#ifndef PMD_TABLE_ORDER
+#define PMD_TABLE_ORDER	0
+#endif
+
+#ifndef PUD_TABLE_ORDER
+#define PUD_TABLE_ORDER	0
+#endif
+
+#ifndef P4D_TABLE_ORDER
+#define P4D_TABLE_ORDER	0
+#endif
+
 #ifndef kernel_pte_init
 static inline void kernel_pte_init(void *addr)
 {
@@ -93,6 +110,13 @@ static inline void pud_init(void *addr)
 #define pud_init pud_init
 #endif
 
+#ifndef p4d_init
+static inline void p4d_init(void *addr)
+{
+}
+#define p4d_init p4d_init
+#endif
+
 #ifndef pte_offset_kernel
 static inline pte_t *pte_offset_kernel(pmd_t *pmd, unsigned long address)
 {
-- 
2.54.0

