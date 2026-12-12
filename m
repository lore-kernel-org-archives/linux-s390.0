Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096896;
	b=QFQhlF5IntbAqCTulpTsFOhA0ZvRraulYZlgW5GbQdHvDH+GmLvQgEosyPhXbuw/jVUR
	 uLd/pu6XpXPFKfpR9O/qQIVQfr1IWsMeFNITiwwwCBO/Fpr8qDm9ddjsh6Y6L+8AnvWH3
	 ucbJnPGRTOGJH5mNa9ojqhBgoCeMWyQy9gCXltVHGDr0uoQmcHtjYEh5QnFRd6z2GzWk9
	 bxq7JYVForJfrtiKYRUHADkp1URovqmglPzedbRPnsT+aoiJvZEG0Yg3wDXomrP9AehYx
	 /vRBA8LijHWJsyGTHOleu82LlZwHWdlzUbUtkhk3D77M4EepW97V8Bc4SMBgEKYch9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096896;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=11D3KDoEPa/5FWqHoHfG2n/P94cQY3DQEremVGRK/h0=;
	b=CtkmqCDlZqH3zZ/bq1TRNs0w0btR7n8SJ67ou3cBGhdeG/uVA1zR6EEGqF6HK5vyMSpg
	 oy8R/buYpYRa7KrJvOZWBxLNPBmdDuHB3ERH8ISNBmRbnzH0eFzvDPWD6hUGqRFtDY81+
	 Q3mxaEclUV8NGFoaK3hze6V4Ar+WGApyJ5CeU4/zOS1XMf92js0vejFevhu95R3iOsex/
	 g+znxn6VWkEieZaas9pI2YVWvn/ECIOfcYFt8CZA+yU1GtQmvzYnBDHQbdDKQj6yEpRDJ
	 L/6mRuUITif/8+ekUOs6mgKkFJnPdLgTuh60nZ6Vs12AkwavBWCFtXsbAk+IoMJIEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="E2VSVJ8/";
	arc=none smtp.remote-ip=91.218.175.8
Received: from mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9000C606A31A
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 17:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9000C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E2VSVJ8/
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8m5HmixKDAyaJFAc8pFSYukD2NM6sOnJ2qmHMMtzAxk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797096892; v=1; x=1797701692;
 b=E2VSVJ8/u7j80aPQ5ypWJErKkN0T7MXCXa+TL3Oxb+g4qFH7rSAHKEXJEWOM4Xa4oZso/eUA
 fpVVFAQPtlKtbZg7F2YnA9TP4P6s8oJpgjyYR+vIKNQ3u0fpAgVZLcVzxJS/cR4fz6UydWu0Fjz
 7pQnB7pd3gWmfJZuKIlSrzWA=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c6cedb4e1cff8aa;
	Sat, 12 Dec 2026 17:34:51 +0000
X-Mizu-Trace-ID: 5c6cedb4e1cff8aa
X-Migadu-Flow: FLOW_OUT
Message-ID: <ca8e0c31-6035-465c-b7d0-a4b770cc5b1b@linux.dev>
Date: Sat, 12 Dec 2026 12:34:49 -0500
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
To: Muchun Song <muchun.song@linux.dev>, Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/26 8:09 PM, Muchun Song wrote:
> 
> 
>> On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
>>
>> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>>>>> mm selftests. Everything seems to work as expected.
>>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
>>>>> mappings.
>>>>
>>>> I performed similar tests:
>>>>
>>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
>>>
>>> Thanks for your testing.
>>>
>>>>
>>>> All passed now, with the exception that I'm getting this new WARNING
>>>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
>>>
>>> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
>>> population").
>>
>> ...
>>
>>> It is unrelated to HVO, which is why it also shows up with HVO
>>> disabled.
>>>
>>> Minimal fix is to restore the check in vmemmap_populate():
>>>
>>> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
>>>                                struct vmem_altmap *altmap)
>>> {
>>> +       /* The vmemmap area ends below the absolute lowcore. */
>>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>>> +               return -EINVAL;
>>> +
>>>
>>> This keeps populate and free in sync and restores the previous
>>> behavior (the out-of-range chunk is rejected at memremap time).
>>>
>>> Please note that this will still trigger a warning, now at memremap
>>> time instead of memunmap time.
>>
>> I believe this needs to be revisited when I'm back from vacation -
>> initially I though this would be just a trivial patch set, but.. :)
> 
> Never mind, it's already a pre-existing issue.
> 
> The diff below makes request_free_mem_region() and mhp_range_allowed()
> avoid or reject ranges above ident_map_size, so vmemmap_populate() and
> vmemmap_free() never see an out-of-range range.  It matches other
> architectures: riscv defines it as the vmemmap-covered range ("Needed
> to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
> their actual direct map limit.
> 
> I haven't tested it, but I think this should fix the issue. I don't have
> an S390 machine to test on.

I do :)

I applied your diff on top of this series and re-ran my tests. The
hmm-test WARNING is gone and my tests still pass.

Feel free to add my Tested-by to this patch and to Heiko series:

Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>

> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..b497d06351b1 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>   #endif
>   #define ident_map_size         vm_layout.identity_size
> 
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> +
>   static inline unsigned long kaslr_offset(void)
>   {
>          return __kaslr_offset;
> 
>>
>> Thanks a lot to both of you for helping.
>> This is highly appreciated!
> 
