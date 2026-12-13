Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138764;
	b=LvYEP9MEfvgkfi9loDvYpusYjhFfkx2lUXGckijMAxoiHHMUAYi/v1knN38kANanlSys
	 PqYg7rlbk2aA8IAsG9ep1T6R4jHMqTFt56T2sdBZi5Nqnk4th0/Jhbl8XC2HTlIXUQpZG
	 ui2EfMz7X5UXGUKAomsg0bUwLihMUzMHDj1n79vdafbzmImcQkGhJyD3FzhB+eyn9VCib
	 JunjV+XNmaamwW0NIzdYCyG8z4C+0ttSoifgsEVnOtPLsP1wfcptML2dG4Ls4fuKRw8Ff
	 QnchUXEp895Jvylt3b592EhOocePgjwDVorI7cbqmGf/AKgaI8oRAJaTp+wjVsOCxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138764;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L0xI8mHw9GxTDyv7w+bMSUMk+eviu56QpTYbNVhdRMc=;
	b=ixl4n/IGQmfOP0EIlvHnc1YpENfuaVtrWlbgVqsKtepeq4hr39OpI5JWDYOEP2aJsg+K
	 5woIEePPWeenvrs47t/d78Bn+aQnCZ3lkdmzmta5aRHgjyco2Vvnh0Za5Rs2saALmmdTy
	 cUzEZrVDKdjXUawlyTHlXbTYrB3eJqCoHuC8AYpEzRvhgJl0a0aNn7oFGiS95HV03X0lH
	 91fndsrkwAisro9NqF3Xu74L0H+XgNopc1QnpJvIIWHGG9T/sxONM+RczDeXUmFGz8bJ8
	 hJQebCkcC1BKai6INqoT4fXJPdSguAPQwCgFtoOBUDh7TSMYgdFqw3FPykx1fc6AXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XIzT3hG7;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67419606A327
	for <linux-s390@vger.kernel.org>; Sun, 13 Dec 2026 05:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67419606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XIzT3hG7
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zKHmCSuziXIf9TKnbZdCT6nEs0KM0vgh/MtWBsPiIZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797138761; v=1; x=1797743561;
 b=XIzT3hG7mBBvtoGn+OzqJeZxVp7DBof2dfM4fUGon0LNVZvNfBs4sYMbvw8IUpCM5EolRKIP
 g0939XSqaDkxTbYwMbpTZIp/MI7ifcc/jxTpNvc1tqihzi2HdBIMJDrIb4FS7FdKcmC3BYYD1Gz
 ITduGdoLSSClSrURohdrd7A8=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a95ce490c0c75224;
	Sun, 13 Dec 2026 05:12:41 +0000
X-Mizu-Trace-ID: a95ce490c0c75224
X-Migadu-Flow: FLOW_OUT
Message-ID: <ef662947-6630-4ea3-89f6-ca8bd2aaf1c4@linux.dev>
Date: Sun, 13 Dec 2026 13:12:31 +0800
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
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: honor page-table allocation
 orders
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-3-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-3-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> From: Muchun Song <songmuchun@bytedance.com>
> 
> The early sparse-vmemmap page-table path allocates one base page at
> every level. Architectures whose intermediate tables occupy a
> higher-order allocation cannot use this path even when they provide
> initialization hooks.
> 
> Pass the required order to vmemmap_pgtable_alloc(), use it for the
> allocation size and alignment, and initialize P4D tables like the lower
> levels. Runtime allocation continues to use the standard page-table
> allocators once slab is available.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Tested-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/sparse-vmemmap.c | 18 +++++++++---------
>   1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
> index 7c41b751cc03..310951f4ff3e 100644
> --- a/mm/sparse-vmemmap.c
> +++ b/mm/sparse-vmemmap.c
> @@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
>   	return 0;
>   }
>   
> -static __ref void *vmemmap_pgtable_alloc(int node)
> +static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
>   {
> -	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
> -					       __pa(MAX_DMA_ADDRESS),
> -					       MEMBLOCK_ALLOC_NOLEAKTRACE,
> -					       node);
> +	phys_addr_t size = PAGE_SIZE << order;
> +	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
> +					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
>   	if (!pgtable)
>   		panic("Failed to allocate page table for vmemmap\n");
>   
> @@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
>   		return pte_alloc_kernel(pmd, addr);
>   
>   	if (pmd_none(*pmd)) {
> -		pte_t *pte = vmemmap_pgtable_alloc(node);
> +		pte_t *pte = vmemmap_pgtable_alloc(0, node);

Ah, PTRS_PER_PTE * sizeof(pte_t) is always exactly PAGE_SIZE, so a PTE
table never needs an order.  That is also, I guess, why there is no
PTE_TABLE_ORDER.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

