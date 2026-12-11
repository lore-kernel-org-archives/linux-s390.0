Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961507;
	b=k1TrXcybFQyPB71OqkAUb5Ez87fhvRDDgBuQ1+MkT4IikEl8zCnUYRhZzopo8RUcAuJM
	 UY2j9+hTwHv/v7N/Mo70J8Tp/Nl5Z97kUE+vJsPuh22Yfv1nbti3PcCEF1ZIEG0A4E8rH
	 FNGvdHjYqQqrOIHil2PU0kG9GN0Xcnyj5SrT31scfhth6a8QxrpjQATEGQaNZhuzQ+HNl
	 X4xJrrbpFY0Ec0ULMp2WiVM6+rMIZ34ZqCaMlD0Bp4lXl1DW93TiLaZLnmZWGITTDUB4i
	 J0v8HmchtInIPWsIcuduIyTfzYjBAQ00ncRWnTLZzxDp3gfwno8545Goeyaf8ZXoW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961507;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z2Zbdkas/2l3fdnf82Ny7te6qyLQ2i3VQzXWCwnLbWY=;
	b=duzxp2PFzJaDe339ARUhETTRv7yXopfk94QVtLoMUIdF/PJKG+vqmBnr63fZEmzi44oP
	 G6J59woaZyH5EFwV2r497UvtrN5c8SjbSn7oRSh2X2Lv+JrNr7kmg99w7RbQ3Tl/l/GFb
	 Cz/bOtiyrj2sEWpXzTEAFEcoSB6h2vsBS3KdA3YCOHuTGrUb2V6Eu/bE44B2oJnkJUxVo
	 F7fx83ymX6HTSuMxw4aS1nN1W+YWsJJbU4TSbksdDOdlqHfTq4GtGa4I0O/xEXJswbG+5
	 /EqudOJMoh5VfWB0UaekqYvlKL4UmPbGCVnjHCPg1GBD/AE8yZfmt00NpGA7ARFuxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gjK3SqUj;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFADC606A329
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 03:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFADC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gjK3SqUj
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SJWcW1dOOwuB/Yncr0j8onok9xd1o5n+TNKbza4/bMk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796961504; v=1; x=1797566304;
 b=gjK3SqUjyoU4rk5ZZgKTHgNf8MrSCqYBI1ngHNIFDX9iKr0HXyDF2iXuWF7QNm0mrF0SxYi1
 eV0YhYFKk7JOKjfKBpMnX8yrghhyjsMNv1w/OW8K2jP1u6wpGS2yrdDyZNcCfbcm1coTRGXCfoJ
 GIXdcT1xV2cik+sEK2/zb8cU=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id def871e1a970b64a;
	Fri, 11 Dec 2026 03:58:24 +0000
X-Mizu-Trace-ID: def871e1a970b64a
X-Migadu-Flow: FLOW_OUT
Message-ID: <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
Date: Thu, 10 Dec 2026 22:58:20 -0500
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 6:56 AM, Heiko Carstens wrote:
> Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
> HVO code performs live valid-to-valid kernel page table entry replacements
> using plain stores via pmd_populate_kernel() and set_pte_at().
> 
> On s390, modifying a live valid translation entry directly into another
> valid entry via plain stores violates architecture rules and leads to
> stale TLB entries, translation errors, and crashes.
> 
> This series introduces overridable hooks for live page table replacements
> in the generic HVO code, reuses the existing set_memory() primitives for
> s390 kernel page table updates, and re-enables HVO.
> 
> Patches 1-4 are from Muchun Song [2] (many thanks!). They make the
> generic early page-table paths honor architecture-specific allocation
> orders and initialization, and convert s390 to the generic vmemmap
> population path. They are a prerequisite for HVO on s390.
> 
> Patch 5 adds the vmemmap_update_pte() and vmemmap_update_pmd() hooks
> to mm/hugetlb_vmemmap.c, patch 6 adds s390 helpers, and patch 7
> re-enables HVO.
> 
> Side note: patch 6 is identical (except for context diff) to [1], since
> it is also required for other page table updates in kernel address
> space.
> 
> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
> mm selftests. Everything seems to work as expected.
> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
> mappings.

I performed similar tests:

- 1M run-time all mm selftests (HVO enabled & disabled)
- 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this

All passed now, with the exception that I'm getting this new WARNING
even when HVO is disabled. It doesn't happen on mm-new w/o this series.

[   99.799302] WARNING: arch/s390/mm/vmem.c:422 at vmemmap_free+0x80/0x90, CPU#1: hmm-tests/25943
[   99.799311] Modules linked in: test_hmm(E) xfs(E) virtio_blk(E) virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) dm_mirror(E) dm_region_hash(E)
dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
[   99.799326] Unloaded tainted modules: test_vmalloc(E):1
[   99.799334] CPU: 1 UID: 0 PID: 25943 Comm: hmm-tests Kdump: loaded Tainted: G            E       7.4.0-rc6.hvo+ #2 PREEMPT(full)
[   99.799337] Tainted: [E]=UNSIGNED_MODULE
[   99.799338] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
[   99.799340] Krnl PSW : 0704e00180000000 0000025d2d8d6ac4 (vmemmap_free+0x84/0x90)
[   99.799344]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:2 PM:0 RI:0 EA:3
[   99.799347] Krnl GPRS: 00000000fffffe00 000002d57fe00000 0000025d2ed52020 0000000083552c00
[   99.799349]            0000000000000000 00000001fe673660 0000000000000000 0000000000200000
[   99.799351]            000002d57fc00000 000000ffffc00000 000002d57fc00000 000002d57fe00000
[   99.799352]            0000000000000000 00003fffffffffff 0000025d2d8d6a74 000001dd2deff7a0
[   99.799358] Krnl Code:
[   99.799361]            0000025d2d8d6ab8: af000000     mc     0,0
[   99.799363]            0000025d2d8d6abc: a7f4fff5     brc    15,0000025d2d8d6aa6
[   99.799365]       PGM >0000025d2d8d6ac0: af000000     mc     0,0
[   99.799367]       PSW >0000025d2d8d6ac4: a7f4fff1     brc    15,0000025d2d8d6aa6
[   99.799368]            0000025d2d8d6ac8: 0707         bcr    0,%r7
[   99.799370]            0000025d2d8d6aca: 0707         bcr    0,%r7
[   99.799371]            0000025d2d8d6acc: 0707         bcr    0,%r7
[   99.799372]            0000025d2d8d6ace: 0707         bcr    0,%r7
[   99.799373] Call Trace:
[   99.799375]  [<0000025d2d8d6ac4>] vmemmap_free+0x84/0x90
[   99.799381]  [<0000025d2dce345c>] section_deactivate+0x2ac/0x2c0
[   99.799388]  [<0000025d2dca72de>] __remove_pages+0x6e/0xa0
[   99.799391]  [<0000025d2dd4f5b6>] memunmap_pages+0x246/0x2c0
[   99.799395]  [<0000025cadd61b76>] dmirror_device_remove_chunks+0x146/0x1e0 [test_hmm]
[   99.799400]  [<0000025cadd6275e>] dmirror_fops_unlocked_ioctl+0xfe/0x310 [test_hmm]
[   99.799402]  [<0000025d2dd7aa3a>] __s390x_sys_ioctl+0xfa/0x130
[   99.799407]  [<0000025d2e54e312>] __do_syscall+0x1c2/0x4c0
[   99.799411]  [<0000025d2e55d03a>] system_call+0x72/0x90
[   99.799414] Last Breaking-Event-Address:
[   99.799415]  [<0000025d2d8d6a8c>] vmemmap_free+0x4c/0x90
