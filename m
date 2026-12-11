Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020898;
	b=GKOrxK0N9n7s6Pw64OGvdJFrPhOvbL0DdvsRruAKoejDevn34szMZt5XMBr8cypczYbx
	 MPitvepwQdqP/Fg/RXCDxkELH2PFl1jOrvujs4RDTw8MJ7S36o6OQfsrulH7wlZrrO0l6
	 wuQef7fEcqN4cxeb4g8WiZhWkFnB1dafm2hkAnm7pQQGS+M3B91eRFKt03Gs7os/K3awn
	 HkMd6WowEgfgKhNamgmYT/w5BmQcYb/cp3uu1sBGURdDBDE/Q1H0y1X9D9aAjGf7Kb3IZ
	 yZkb8N7/hwOeiKT/HKRpUDtd8ieMUW5pwzFBkuKxg6Eb0BUm7jFRmVR7J/6x8aFA3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020898;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VXqxMFaRtwmHKMibeZvEIIXGqvNS1zPMjgzmGq8XE7o=;
	b=pai/rIQvYomeSt68U27x2prfjMlmPsGq6gxe+SrJcKr5bhHdQPUfhqUs11DyMxGG0U9M
	 uY5Yt3eQay94CWS7lNdg6Hl7cdg3t8XAb6n2kXLIuZC3FDwLgS5Ro2di8p+Wz5HMju6C2
	 aR5MkcTWhK4QVqQU9ua/QZAndCGWwYcFodhZH6VVScc5EYmqbBWByeu33ETf4tbAUnqVq
	 3k6KLv+jIAUlYUt86HiaXpLweZ+atz5wZoyUns6/91mTh9TLM59iwavSZagPj9X1Jm0d7
	 JkxGz/kN0U2tYDigNGbvK53Sf5gdBS1mPsjSSX3WhI76BLEBzMLGKDfc1wWx/0gSFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLzBMGyx;
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20760606A31D
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 20:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20760606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLzBMGyx
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QrevDcruU9A95B9hd7zO4cbmMPLdEr60cCK+6z1ZgYs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797020895; v=1; x=1797625695;
 b=PLzBMGyxHq+B+94g3IFxCpVz7OWEtF6e597L7eKYYLMnwG9vrpCq1oPmX5KNm3yAz5/a1+Wj
 bzhgMyk7/7SA7lyuOC5UANGCPBoQTHSD48ve3teYKqY1Fp1dkKaahRLkWexW8tvypbVGMpFe405
 +8Q9h4zwpTnDA+WXk/r9ZfCc=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ef29b24e742771d;
	Fri, 11 Dec 2026 20:28:14 +0000
X-Mizu-Trace-ID: 5ef29b24e742771d
X-Migadu-Flow: FLOW_OUT
Message-ID: <55054a10-30fb-4867-befa-595afc32b8fc@linux.dev>
Date: Fri, 11 Dec 2026 15:28:10 -0500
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
To: Heiko Carstens <hca@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>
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
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261211193500.17564Bed-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/26 2:35 PM, Heiko Carstens wrote:
> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>>>> mm selftests. Everything seems to work as expected.
>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
>>>> mappings.
>>>
>>> I performed similar tests:
>>>
>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
>>
>> Thanks for your testing.
>>
>>>
>>> All passed now, with the exception that I'm getting this new WARNING
>>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
>>
>> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
>> population").
> 
> ...
> 
>> It is unrelated to HVO, which is why it also shows up with HVO
>> disabled.
>>
>> Minimal fix is to restore the check in vmemmap_populate():
>>
>> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
>>                                 struct vmem_altmap *altmap)
>> {
>> +       /* The vmemmap area ends below the absolute lowcore. */
>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>> +               return -EINVAL;
>> +
>>
>> This keeps populate and free in sync and restores the previous
>> behavior (the out-of-range chunk is rejected at memremap time).
>>
>> Please note that this will still trigger a warning, now at memremap
>> time instead of memunmap time.
> 
> I believe this needs to be revisited when I'm back from vacation -
> initially I though this would be just a trivial patch set, but.. :)
> 
> Thanks a lot to both of you for helping.
> This is highly appreciated!

Nothing is ever easy, we can only hope it's fun :)

Enjoy your time off!
