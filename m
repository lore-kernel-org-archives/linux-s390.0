Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882070;
	b=CqVofssyyXYmUZk22SVtzJAYOokYFugLls6RD2YtoamOt9lvKK7tWo/GtZWi8E+sQjaj
	 4pMNluFt54QeO1bzBUuhzmxt6yeeKseWvnovGhimp09wm+I6HWz5635sUdwVBIueIaISh
	 iGQu/m+IqrAW6HY3F34r5wHhBTikQjDugVAO6s9j9isrZlXG+avOLQLcwksy6gBOLwhG1
	 3T5uYQx7miFLEaS1OKA0+lhbSAIaiWYfJE9Q58tDUnXAPPQzFsRgKsOTrLcdt4BvBsCWO
	 d+RoIV0yzThu9eye3fjpgEBsW0cmTqhqFAKcIhok8Xbw2BslvSKDDpiQwr00VnoyLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
	b=f48ZHYga3grpC4bY7s/SoIFcfoSEnXO9ZRqVn4GkZ7MnTh5oROhw6geZ7eY0skAo6DAC
	 eikimgoAa4IcZJVhyhAQa9dzg4Jz6IIQ3c9noORnMjhdJJkmasYbxxnfj7K3d4B3bzopv
	 qmxATXYYVK3ItnssGUmocvKXyP9krwGshqR5j3FvUG/R4Hl07g49WVNmhzfBaDEUg7yOf
	 2LT0O80aIsajg5WH7d2JlOAaiGKZavgYdD4Z0R4w3eWclYLlVDNRKmHHCmbFGmOSWXv9Y
	 hCc1oldDujEJeg8jJ2dpxyzJgmjTkajPUzwBpXqKJHbPsvuE8q5N7SZ9EbCwBs/kdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=F5i6Ne5J;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AE7606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32AE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=F5i6Ne5J
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so3821164eec.1
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 21:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882069; x=1797486869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=F5i6Ne5JulpmJd1nlwOrWckvuMPolXjcd0sQt9i0p/XN0com/NIE5BWcut9JwR7H9d
         djKJL9DsqjJ+i8vpTDc2LZXCFCZcP0BuKjYP9iFKk5xv2WVwgaBF87CrVd1Vy8alXIZy
         BExzQU9aBM9gydNvd+LkrxQtPo0tskgTLRy94Q3i83r2tzs1VtpTbtObZgiOUR1HtR7J
         R51VtKAk/Hq6ig20nZsd/GlvoT7+BZQSXpCL5yAuwVc7ywJ6poHdBKUPJgHavaYqWw2L
         lxWb5XO74QekOiOuYMXwEjjRYsGe66Lb2A61xFnveGYuMYWcNv8l6uLABFrPGhEOXO/r
         hqRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882069; x=1797486869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=a1wbn1EP7yzQUgb4Q6N3xpNDkKnZCvVAaNCKFBIBElw6+3lqhe1KbBbU3gtqWsWyqj
         8NObEuLXXzyKopVlr8xmLw0+TN0K3gb3Ass7ZMsVYpXGDM/moSDjx3GEvns/J7LqBvna
         sxG2b2cj7HmwJPHF+AUp2DL1WkuLjH39R6SW2UybZSmIajuuDMOuRrT87+GpwKYSlbiz
         s33nICkYPiicZRPBhiNjMrW58XmICcCP1cTOoY2Dzcy8C62QLabrPDHvJe26jlJzJcIM
         Lh9d0s6kjKu1SxXtEjqY6REde6DE2bQpIzUtIun5YrL1qsWwOWh91CNDClk6Q5bT4Lda
         DWag==
X-Forwarded-Encrypted: i=1; AL+hErEFS0Ijifw7hihBckMczerYC38SMji/EbtHn21vcBYqgQqYnLZTVUXU3MI+5NxOVwjnX7fxt0LOk5Lc@vger.kernel.org
X-Gm-Message-State: AB4q+uEp/IhojCF/MZiREaLCVVq6nOCTuLs44MVpXYQKpBkQVhicZtZZ
	0oDgTvdryL0yAUfA2Gpp72U8s/IoPnnk6hDOqtJOw2w9jnqlQXrzpQBQMeVWfq+1wFQ=
X-Gm-Gg: AZFdTZeJuX6YWREjK4sVLC1jY8ovj8AH0PdvOO9nwrAtm2+hnolGOMS3If3OOygXBCy
	aVvEyRlQGTfLW6gUEqaGj95VBzL5o4brnEmpH8mMqJjsN9lOsdSbCOOKVS6/7gKdyzI0nhCDVfs
	fcsrIojEqMM99j3hZcgQVeWMnk9dio/R+p1f7HaRvsJjhcbp/H8pmKrAeE3zE2iWk8S22Ww3iZB
	Y7uGBSHZqcmKb0TgsMOopEYT7lfzIyGPPAEJwOG3w+pKTY/6FhG9JaV5r4L0vedlAfmyhsiV3ek
	6883dQ9JjBK+ArnLIN4iKKV1bexZFc1zsBbrDeKo+EamgaxAMbR3/6iE9LAhg3w3iW8NnMyyHrx
	QbLMaJTuXFijz6NcPH5iKd+IzAr22G+D70VXYAj8hyrKYz/iUQVfSuLPViM5lLxwiQszxiHtRCW
	pkL5QEn7om9nEGvrq3W24XuD86dB8O3daDhQ43zeVNqGE1MLRxRtXpViBTNAeH1TxyHvJNqhUdU
	g4QDIzQY8k+FPhYvogOcJVjIfvb2MvtQgqe9WQOEzs3b08CLnjhvCS6ubd1JmvgUh/MGZ3xKFSi
	KtnNoam6rW3i9EA7Lenz7LWqcXVrPos0whG96KQmtSvGiy8TwMuYFqFAqmoMOUXUPgHprGgUM7K
	jqL/QyOnVkz9L
X-Received: by 2002:a05:7300:4f26:b0:384:b001:4350 with SMTP id 5a478bee46e88-389bc5418famr4692350eec.24.1796882069089;
        Wed, 09 Dec 2026 21:54:29 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:28 -0800 (PST)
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
Subject: [PATCH 3/4] mm/kasan: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:08 +0800
Message-ID: <20261210055409.21985-4-songmuchun@bytedance.com>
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

The pre-slab KASAN shadow population path allocates one base page for
every intermediate page table. This does not follow the generic
page-table contract for architectures whose tables occupy a
higher-order allocation.

Allocate PMD, PUD and P4D tables using their respective orders and
initialize new P4D tables like the lower levels. Architectures with
order-zero tables retain the existing behavior.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/kasan/init.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/kasan/init.c b/mm/kasan/init.c
index 66a883887987..20eb8797455b 100644
--- a/mm/kasan/init.c
+++ b/mm/kasan/init.c
@@ -168,7 +168,8 @@ static int __ref zero_pud_populate(p4d_t *p4d, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PMD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pmd_init(p);
 				pud_populate(&init_mm, pud, p);
 			}
@@ -210,7 +211,8 @@ static int __ref zero_p4d_populate(pgd_t *pgd, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PUD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pud_init(p);
 				p4d_populate_kernel(addr, p4d, p);
 			}
@@ -271,8 +273,11 @@ int __ref kasan_populate_early_shadow(const void *shadow_start,
 				if (!p4d_alloc(&init_mm, pgd, addr))
 					return -ENOMEM;
 			} else {
-				pgd_populate_kernel(addr, pgd,
-					early_alloc(PAGE_SIZE, NUMA_NO_NODE));
+				p4d_t *p4d = early_alloc(PAGE_SIZE << P4D_TABLE_ORDER,
+							 NUMA_NO_NODE);
+
+				p4d_init(p4d);
+				pgd_populate_kernel(addr, pgd, p4d);
 			}
 		}
 		zero_p4d_populate(pgd, addr, next);
-- 
2.54.0

