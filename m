Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139033;
	b=zQdZ2CYw4wshIAq3V0xbhlJ+0j8xU6dOZeQWRsQLv+JXcxqhoIsP0b47x1GJqn3y9tC2
	 4IO5QWx2mLmVxYYRTqoezi+qwk3sAZKSS2CAmsUX3If8ID8WgR/aJJPgKgYU/ZcZYDjyp
	 5bPssRNoi6c3SS4jzEbcIjvqYSSuJhol01xFxG+T9yWd6ShVvEqUUdkBebeCULjkImE4e
	 rEzqFT0zZ3PxfSm3oRc8GVVJvCVJrkJbMlHH24EilFbKX5PFmEHHzrFzhdyzSwgm+hFdO
	 iWNXR9npN8RLqZ5x2iyhlphr0jOu5bqT2eIG3SbTlOFCS85L+MTz7JkP8ex9v8Vz7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139033;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
	b=KvtdAm02HQt2nDjMK2ks0NZCnCFUUcv1NY9EQG8Q5Bfu0wv2mHi4VhcJawMXGtHEweRb
	 u5c21MuG39AdzaRDMIOzzGpSj/IkMa+SL3+z0GVmxPFkGAvKCRlSJarMsByQkR6nbAevZ
	 witqXDYmIbkyEmuqr67gUjj1Lbv6nHWIydSfQM+r34bT/hm63RLKZj5HWleFoCI8Tk4Oa
	 J2G0ByBtKbNnCrsMOybH1FOxex5i46kLLFxtFkckzipc8CuXOrW6cG8zEGA/9IAicFnPL
	 GLO+rbcdJaMF4rFTDE47Kd195ISzGhHLQf2WwejQbBWyLeGd1bm0l4HVZsLirpBq+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iHkRPjuY;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402BC606A31D
	for <linux-s390@vger.kernel.org>; Sun, 13 Dec 2026 05:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iHkRPjuY
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Nioj5sV1WynR4ljb7kD0U+yzmy7lVPFg2kO9bX9Fj1k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797139029; v=1; x=1797743829;
 b=iHkRPjuYQdH+7zefmY0VurLO6tSIWbA1xRuSWQaFOj4dc8OH1x2tCaC8M5zrPozv0pA8ZxOU
 JCWIXHUHnQDidd78IcZdP4mUsMaAxsmg6Sg6jNjZyyOAzMAlC9VpwhbxWPUNwEfLwgFlRFEjxUt
 4G1+ih4U+/fC9j1fWF6GiahY=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 45779b68f3390f9d;
	Sun, 13 Dec 2026 05:17:09 +0000
X-Mizu-Trace-ID: 45779b68f3390f9d
X-Migadu-Flow: FLOW_OUT
Message-ID: <10f4fc7f-4a04-4ade-ad9d-d1d73fc2af48@linux.dev>
Date: Sun, 13 Dec 2026 13:17:02 +0800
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
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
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
 <20261210115613.2684136-6-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 

LGTM, and there is no functional change at this point, so:

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

