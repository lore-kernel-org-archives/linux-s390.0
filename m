Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683809;
	b=kCSE9JRKL22ycEu6ThNFPVb1o94prpxsCkmIrfX3XzGxrSHQ2Wk5JHQbV7jUQu10X8Di
	 JQznHno3Z0BMRCKjjUCKORw0AFlkIOMnfTDZ8GbOfhXO+ELcD0yc2z5q0Qem1xACiu2JJ
	 smBdzCPEmT+dx9/SNVFGgKxGJRxxE21PKp96VnXaQK653/PjUSXgVJSsogtIr5/6yYN9g
	 q8baNvJO5D3KCJJuMtXyjhe64pcPEPkQ5VUTMxXgs7fxqDlGctUzGxbT8khvLONtfkpsh
	 qrM2vu7Ob8tRj1hmvuWLpKPUhW7msi1utvS8mKaUYUPtF3Rik5Ygkmx32g2WhdxhPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
	b=fN+LzJIkVs4R4upDDX1mjT86EXc8+h27TBj46/4n/bNukIQO6pWm72iH7rvuAkk1+X0q
	 QRZc2J4Va2Aw3wn5M2m5C44K+j/KSMdWrqNmCCFZqcPB3oSoaH4FYN3ixY3S+W/SpbyCB
	 GXDE4koyZu9H5eKY1XfrjNlyFxpphOe5kKY6ugPmnACyk1ge8247bjdr0Refphlt72ZCH
	 KmgYvkv4hmtKwczXq4hIYDk00DT5UVVryXqC7BbOsMlljbzdoEMvpZShYzs5W0r31OHdv
	 acH8yCzWoO2wzdTvLKRAs3SZurrCSVIMKWp9BmlJ97oPACzt36lxcJMNcp4R6oLYVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KB372qk2;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DBA606A683
	for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DBA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KB372qk2
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5073184a91.1
        for <linux-s390@vger.kernel.org>; Wed, 30 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798683807; x=1799288607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=KB372qk2Sv3lBWDs4WISUp5xwEOrDK0b8yqA+UK18x2OeIKXH2szyxsHGhCsbT7INX
         +Dr8HZblpuribg21PCekVMEA6TaPVRO3uwkzQNkU3Gva534en7ZaX6RnYxSGneUWIljA
         VLf8EKELTKV917OICI8JdQngNFi+c4t5ZfVKHKqb56BYxncfesZN/xI+aJOEBvx827kR
         4nl+/CJwBpDZXAm31yGY/WWbWF3LV2oPYQpIE+JkphhwytBvcgK35zA8rEGOooaFWlXY
         4YL+N9H7WAsjL/ZmNWXKTSGWPCS2nCJYPL+W6kGO0yZEPiY6n9bZrLZXqguUBudpZoEy
         HjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683807; x=1799288607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=zgtA8fhG7Qp5yuHZ0MloQ6lklUqlV8eNrbico6guXWRnMWCZjOfB6uerFNVtZx7RCQ
         Pkcpz99grls8YAoKq+kTz98KNVzk4rx7+2rqWgClIX10JxduRtLQhe33EebNSUNcPKhq
         Z2tP+cyU/lUIP2qkk5zT3hFRyaUiyWM05Y41ygQfImXYWixagRqfDq9E27JRqj0ILRP9
         0xQ7aEJUXFyYErXPlrhQmImSZNJKr4cBb3LNk/a9Gm5YqAaxWsrWQbPJPN0vRYwg58vB
         F2O4vc5T2u0DLFmACloto4K1tHvLKYCvfYX4Dd/lVQDrs6WhjAsbZWVe+IHQPkFUlFAJ
         8UZQ==
X-Forwarded-Encrypted: i=1; AL+hErEjqBhTppqU189Y0PwdgWVRhQrG+HS9jVGYlf/lmJim33On96KEU8S993x3+m2dwYB+K5HXT2RfioTi@vger.kernel.org
X-Gm-Message-State: AB4q+uFtitUzfKXnq2NbBBRTBXn4dgxPnqJCkY/VxB7jXKO9nKf/qX7X
	SItL9cisjvv5mt7no+rc4N3epUjp34h9k4Z6mD8UU8QGiie4sWl2YffnPLlRkgSaPPKCoS7GzUj
	oNe51
X-Gm-Gg: AZFdTZfgqwTVhXlmpK6DGaFliEdsd/qJfrxXng31mMH/LF/PnhmeddzGeU7ciCVtNh6
	ikO9vhw9DhRKaLrvoYYUmX6LkY45FxAtqTdLDTDgJg5R5qhT8wafvfwdsKR0lM2su0Q90xzFiDw
	nnTCqi6bzGvj95gLFtz7Ib/iak/vVkdKh59AzYUt9qfAiHXZ/40Q3mnH8hzQlPW/586tDAt3j6X
	1C17Bu7VcAI5DIfbGxOrRZrg/9goWNTXij4858pPeQp9fdnMVuEAalMG2UF5VoD2D0MkxZCZqZE
	+FhaaK46RSGeczM7Oy2WT7BSC5SEVh624qaD4VFk2utBgBx6SArwzctVNnTg8JKPLvKiqEPNPbP
	I+pLaDyvCgu56QoE9f0TfiqiKyajaxP4Y3QhYQTCquW3h9QNnDaTZrYS5u7SwIqcFVKuX+OAhLO
	ZBWKDwA23i/S9/ykiBCXIR6/sb42ENo791tmOsnuX/mYjJY8SLf2KOnUysvFXUgz1GEK39+UgoR
	dclML/WYrj6/FfS+BWLsmsph9pWgfLzs0S5YXMQnWcQUvqqxjJFe5yZUkIKypkbHCYnNPTy7rSO
	1AsrMKPfArzHdk1R9bo4VlvQ5XoD3Wx8fz35pTiiq0MbQEIk07QvRPuQa4JpLNbkKBs8rNUUVXU
	7BdBCmbDUaS0sx39K3g==
X-Received: by 2002:a17:90b:39af:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3bbbb6b5b45mr23656640a91.32.1798683807132;
        Wed, 30 Dec 2026 18:23:27 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm44409143a91.11.2026.12.30.18.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:23:26 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/sparse-vmemmap: reject unexpected PMD mappings for HVO sections
Date: Thu, 31 Dec 2026 10:23:20 +0800
Message-ID: <20261231022320.2555944-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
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

An optimizable section can span more than one PMD even when each of
its compound pages occupies less than a PMD of vmemmap. Finding an
existing PMD after installing shared PTEs can clear the section's
optimization state with read-only mappings still in place. Later
struct page initialization may then write through those mappings.

Reject an existing PMD when the section or compound-page vmemmap
covers a full PMD. A neighboring section cannot account for that
mapping.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
On s390, the vmemmap for one sparsemem section spans two 1 MiB PMDs
with 64-byte struct pages. This patch will be needed when s390 gains
HVO support.

 mm/sparse-vmemmap.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index d67272e20b3b..80ce48404287 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -357,18 +357,25 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 			unsigned long nr_pages = 1UL << section_compound_order(ms);
 
 			/*
-			 * A naturally aligned HVO compound page covering a full
-			 * PMD-sized vmemmap range cannot share that range with
-			 * a neighboring section. An existing PMD mapping is
-			 * therefore unexpected.
+			 * An optimizable section is populated as a whole
+			 * section, and an HVO compound page is naturally
+			 * aligned. If the section's vmemmap or the compound
+			 * page's vmemmap spans one or more complete PMD
+			 * entries, those PMD entries cannot be shared with a
+			 * neighboring section, so an existing PMD mapping is
+			 * unexpected.
 			 */
-			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
+			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms) &&
+					 max(nr_pages, PAGES_PER_SECTION) >=
+					 PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
 
 			/*
-			 * A PMD mapping from a neighboring section may also cover
-			 * this section. Reuse its ordinary vmemmap backing and
-			 * disable HVO.
+			 * Otherwise, the section is not optimizable or a PMD
+			 * can span multiple sections, so an existing PMD
+			 * mapping may be ordinary vmemmap backing from an
+			 * earlier population or a neighboring section. Reuse
+			 * it.
 			 */
 			section_set_compound_order(ms, 0);
 			continue;

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
-- 
2.54.0

