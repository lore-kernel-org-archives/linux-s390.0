Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058676;
	b=Z887gL/Q/jKtLN22pIGBttKlo4uIx7yIwgD49n1/K9oiSigJm+35Yc0fmcf11PazHaaI
	 XU59tWZOKYpbSNS8kFp7Hx5KdZOgMxx7nhUiJN7HtCFbCdpPITNo89W/ocJMhcdSyqAPe
	 mQ+j45MFxQJEsGuIdTxbsxrMacGh9x2d//I9LabbzlQw6endkoY6/+DivFy9v6XvZL0a+
	 GYNLy3Jlb2qAaiSoID1nrDKMvGtRfB+ZwX9XqFVATeAhad90IHce673QzEVJiUB3f4D1x
	 jt9bfupKKV+Fn/Le69gb8yG0XKwKBay6W2vx2T0B8C3Qs5mWp2SpOopqu/iggf4I92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058676;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q49yLnJofFP1MH0YHMr9AJGY3CIbW/2gQHL+e2lcMz8=;
	b=dytRsbK8LMtlr169OSpjy8jetImneOomXngdcyAwRQX9Lt4kUVKmkAcrFBKRkvyY3pUR
	 10emcj/xWTLWVMNRWkxUHNqRwcEhzfZO6qLurpBdi7giw+/V8APgcEWaN4U32Vby2WfAU
	 iTMTnWLZdf5Qz8IGCgOq71+N5ywbwJyHcfIB/4T6COPpUF7G8GMjNBgsNaZU7O8Hr8KeV
	 oRVFAN6Q4AbOYgk0zu+pVY97APY6Na0sROSAY+BUZHnnz9dXuuccSBNySnG/xe+0WgX8r
	 Z6znOGKZqe31z/RKmU2l6yeDf0mO+ATa0v2ez2j7p2tbGqW3p5PJ4M1DpPhMUIc2Etw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o+4OXLjk;
	arc=none smtp.remote-ip=91.218.175.232
Received: from mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9FD606A31D
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 06:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o+4OXLjk
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L592qmodmDpwI0K0YT/4XPpRcbc1x5Zb7MHVNvx3HUU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797058673; v=1; x=1797663473;
 b=o+4OXLjkCSTDP+4M7/TnU+PNUqFejhA4lFLmfiLwBgMg2p3LlZYA8Vp6lGsOST/L/PI+M+FF
 vitjnxrZ+L0pDZeRL8yRGREJSnQomPQvSxtXTSUKV/wHoj/D5rZyhQSCR5h/rLD4bjUQZUJi6kK
 Oa/YyDwoqwiKK1vPZ/8i1/cU=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8b73e6953f7ea8dd;
	Sat, 12 Dec 2026 06:57:53 +0000
X-Mizu-Trace-ID: 8b73e6953f7ea8dd
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: hca@linux.ibm.com,
	muchun.song@linux.dev
Cc: akpm@linux-foundation.org,
	osalvador@suse.de,
	david@kernel.org,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	luizcap@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	arnd@arndb.de,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] mm: make page-table allocation orders generally available
Date: Sat, 12 Dec 2026 14:57:44 +0800
Message-ID: <20261212065744.40528-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210115613.2684136-2-hca@linux.ibm.com>
References: <20261210115613.2684136-2-hca@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, Dec 10, 2026 at 12:56:07PM +0100, Heiko Carstens wrote:
>From: Muchun Song <songmuchun@bytedance.com>
>
>PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
>backs a page-table level, but their defaults live in
>asm-generic/pgalloc.h. Generic page-table users outside that header
>therefore cannot rely on them.
>
>Move the defaults to linux/pgtable.h, add the corresponding P4D order
>and initialization hook, and make the generic P4D allocator honor both.
>Architectures that need multi-page tables can now override the orders
>and initialize the complete allocation, while the default remains
>order zero.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Tested-by: Heiko Carstens <hca@linux.ibm.com>
>Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
>---

We now have:

    Level   Allocation order   Initialization
    PTE     0                  kernel_pte_init()
    PMD     PMD_TABLE_ORDER    pmd_init()
    PUD     PUD_TABLE_ORDER    pud_init()
    P4D     P4D_TABLE_ORDER    p4d_init()

I like the symmetry, nice work!

Reviewed-by: Lance Yang <lance.yang@linux.dev>
