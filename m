Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882066;
	b=jxvtoaD2SSrixJ6DLg8lgV0hhJcTHcbFJgv1xdXEGFvh1V6T2WsiDcKoSoGp2DAVhSCb
	 w852ZKi9G6Kn9YKHk6R+1yGnh5jy83c5C3nDmFs/6RDz0ZMiYn6R7LKctqSe/MpJzZR2O
	 9mKZHvwhOmAbxeTo28Oj+NpGV5FHxLXE1lMFa0f3VmQuo8BGYMfdykwmlQFVUeUbbvbl9
	 3dAMJ7gbQjmoilRFn9BZ291ekzSgDRaP+4NUq2PAMbHTI7vJ04vSN5hUxfHHWkZGvo3Fq
	 1ZAYzt8owXKRaNXdoc3W0QVKmdrPd3DtEoayHxaikEcQfVIXvMi+QqTS+pIUUE6GcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
	b=1/c2L9E6mWqp7PrpAPalRrUifeLy0cBs+/ojn45YU3Ebrd3KZkRIQHO5w5zJL6t0WxeV
	 zkEtG5s8/6tu9eqBFVLuAvyugFZ9prbF5UsqeDaEbqy8Cw00S00fH+z8cycRZiV3paLdx
	 m2yfrkKwLxk5VtOGpqBqP2EL7U6qq/teskYAn6KTB0OCnA41YsCbXCooYib56gJKopyyu
	 5e8OV3KtF2mFd2GAaC577dk4mcuVzUNKvm9ZUR5qS4uXLhmGYKLewFSBm4ONBugvoBofe
	 UyxqG4gGtSeLMc3PmpSc5eiAJIPRl6tH0tGhd9q68aBFDa8rh44KVhBQXfpQIctMhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PAwdp3zB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDF2606A325
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDF2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PAwdp3zB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so2566661eec.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 21:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882065; x=1797486865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=PAwdp3zBIlfPHMYicP98xsLLzrjxs4ozxujrQO5VRZGqFtcrVQ/auQEnyDBsuEw667
         v12R5u4Rd1kiVJOWhx/Niq1KOCG1cCY543CrH9YHvKTXhLhJsNgg1Ls+DZR6pBz8eGyr
         i0jzU+WN+xRTnTsbLFdSQLdT3m1a5WDKNugINi/WHNXoh4DPu19157+JmZN08AuLZaFq
         uzjK6fm3v3lHNBfeZNDQUktyekQeA/TsXP7BSRei7mihwXz7NDQoT0ON/h6sT61RXu/k
         dbKZhP1jKWVztI05PTpWCV7F67Z82PgOPDQ94nXU/HIwh+F0oErzSoT7IR0u5NS2PvOM
         n/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882065; x=1797486865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=Lajj+BbnTvwFs2i1+Qf+t5l5Lpyg3D87X95yvFauqsClhUqSDvV3xsjg66jLCzKQvb
         NNmo1Xh86SxGCyJVRmnjO3WeEcj7eKCqdZL4vRjR3/RjYonwPAds30n/2cDkuHpIudCR
         +lZ5cm6dcWADxwCLzUVnmQFNhaRtxRBMWfcqQMyPxjPeFNiVW319CkOeJh7CgA5pPlOn
         KCQ9DH/68HIJOV4F+Rj8TgutSgd1VkhPiRGWCUAzhrmPuv4ablnabq7jIE3PsEr+hc/x
         7uTiczl8rVjGNVHgwXZf84nrNUn38leXXcWGuEU+0xkYTj9cdFs+ALDay+KJ4nkcnf0T
         3ong==
X-Forwarded-Encrypted: i=1; AL+hErGv7fVWi+iOcMqucsl3uCNyb3ZMoo+H42Q+DuNQqejypLW4ugGfAerwae4e0aUfiOPQsDWFM+ynk4oJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGsUgYz86icbTx33WJDC0IF1P/up2sobl4P6ndwQcFxe6tlZpb5
	fKMlScxbJcP+hplMYTDIioL15Cp2/+W88m1trLeZaZgL5kVFFYhG8jUYzeki7sfZ/V8=
X-Gm-Gg: AZFdTZdvQj+VfTFODne8v0RF8tDXtSPlOZ87qW0OIVtMtsNydZGT5gXvZcrlMn1F8/y
	kN6VjSWo0ddpzf8emJldOccjDC48wr8ESgPYsnaWENINJJqFi7wPhV8RWmztomF/Vb77VpinjHU
	yyEQAQOmCOcBlrRkpLIYu5DcED+rGqpeAlf+oiapQWfbyqENWERO7f7f1QUVM3TM8xUkn610cjx
	7QYby2eH7YXzwELoHevB2AThYzwdRWJ0asx25e7M7/Dbgtbqt7WZZtpdh4TWQye1lYI2d4O/6IJ
	tifFbmx+dkW4dh84581ZoxUJEKtTzQNlnTeVfF2lyV20suOzb0fygnaE8kpbei6NkOap8YwODW9
	5svs8kNhF60Jl0vL4KSEW7778hJaA7rQ2Ix9KGZtK9skoW0fl8+MLt69yy7OGSFcFPEWxRdDLmN
	XEOnwJc5WKJJPSyxLZhEqnmKCqH5rgmbjnMRC6waEJzU9PrcVhYmjkEUUl9qA++rGzTJ7Lh1gMz
	oRH8waZHnPeLKvrFJ6lVugGH0OY5SGHd25IDE17wLvy71TqqHwl5Ecm/L7af2+1JS1ju8zZK9Bn
	sUGrEHvPlqLkVJpf9fNSIJ9MU6B0GnjCSuWL6V1pHjO+jIaMde0c9cPt1L9HYL0GXzf0Nl1vR8T
	VwATfyRcnKQ/o0g==
X-Received: by 2002:a05:7300:2a9a:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-389bc3a3717mr4421957eec.36.1796882064883;
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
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
Subject: [PATCH 2/4] mm/sparse-vmemmap: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:07 +0800
Message-ID: <20261210055409.21985-3-songmuchun@bytedance.com>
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

The early sparse-vmemmap page-table path allocates one base page at
every level. Architectures whose intermediate tables occupy a
higher-order allocation cannot use this path even when they provide
initialization hooks.

Pass the required order to vmemmap_pgtable_alloc(), use it for the
allocation size and alignment, and initialize P4D tables like the lower
levels. Runtime allocation continues to use the standard page-table
allocators once slab is available.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..310951f4ff3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	return 0;
 }
 
-static __ref void *vmemmap_pgtable_alloc(int node)
+static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
 {
-	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
-					       __pa(MAX_DMA_ADDRESS),
-					       MEMBLOCK_ALLOC_NOLEAKTRACE,
-					       node);
+	phys_addr_t size = PAGE_SIZE << order;
+	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
 	if (!pgtable)
 		panic("Failed to allocate page table for vmemmap\n");
 
@@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
 		return pte_alloc_kernel(pmd, addr);
 
 	if (pmd_none(*pmd)) {
-		pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(0, node);
 
 		kernel_pte_init(pte);
 		pmd_populate_kernel(&init_mm, pmd, pte);
@@ -354,7 +353,7 @@ static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int
 			if (!pmd)
 				return NULL;
 		} else {
-			pmd = vmemmap_pgtable_alloc(node);
+			pmd = vmemmap_pgtable_alloc(PMD_TABLE_ORDER, node);
 			pmd_init(pmd);
 		}
 
@@ -375,7 +374,7 @@ static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int
 			if (!pud)
 				return NULL;
 		} else {
-			pud = vmemmap_pgtable_alloc(node);
+			pud = vmemmap_pgtable_alloc(PUD_TABLE_ORDER, node);
 			pud_init(pud);
 		}
 
@@ -396,7 +395,8 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 			if (!p4d)
 				return NULL;
 		} else {
-			p4d = vmemmap_pgtable_alloc(node);
+			p4d = vmemmap_pgtable_alloc(P4D_TABLE_ORDER, node);
+			p4d_init(p4d);
 		}
 
 		smp_wmb(); /* See comment in pmd_install(). */
-- 
2.54.0

