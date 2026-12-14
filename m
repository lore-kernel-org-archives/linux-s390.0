Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274642;
	b=z+jtV+wUNYzWi6HHvidnR0qZanVkNi7NyIQg4IzcThKk4x2hxFNHqbuGKy0hTtS0l61u
	 9C11+BYEBNE/VjagY4G1WO34csNihmd++SyUH/vOUGdZOZDDChGD2yhE+FoaNAyB8F6nn
	 9nOpBE8IImB47ElIv3+HR4dOEq05ROpM23Cid+vXBG7Utcexh3PFBachDb3M5vTW1l125
	 SFJwK712fWAgHj54p1ahBJWpsq87wIxVxBJzzJNoAQCwYWGoYw2UkPDztMjHDfDIIatOF
	 31YlcHqPFh0ve1ujEurhdwvDOj1unQRLvOczt1YB5GN1NjRlH7ubo0LHvuZlEvxCykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274642;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R7TcJs5IyuNps+XU0R5cN8KLxkla2EDRjmz/WpWHgNc=;
	b=iA8LX5g/ZFxCD58Yo3/RyV9of/U6YCuoTiJgbU35j62oKd2g0dWdtltMmr55YvJLubrk
	 5D0uyOYgsTfEbBVEFdomJ5A3SpsrBTWxnzUhwJZe99rID7Urk6irtwKK0JuTN6hSWbKn3
	 fEAyADW5lzUOm1HSEe1AyVuyN0az7mCsZsszt25xhUBCHyVDQS93ppmdroIEQ/4Za49Zm
	 h29gRywPbi4KxR6Y7rej5dlog6bAKoGs1SDRFiuPQ7aDa1tLtnvQIsYL8SijlGPVhnXQq
	 ZqmA7Fq7j5NUBud2sU2I/LZhhbzWUvZ2QDk1yH2zv1WuNdSQXHgrc75JtIbDmQ3siYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qPluA5B8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA38606A31D;
	Mon, 14 Dec 2026 18:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qPluA5B8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6371F00936;
	Mon, 14 Dec 2026 18:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797274641;
	bh=R7TcJs5IyuNps+XU0R5cN8KLxkla2EDRjmz/WpWHgNc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=qPluA5B8Bj5StW3EZtbPr/IEFqKANbnGhjmHhzqaeqM9yQew+zcAkMqCj4p7bVrX2
	 hr0cUhP42bxz38QobDO+c6IBYhPybXWcO1yYT2hW8J1RA+uZbXnabYB9uVD1o71UN8
	 B1P+3OJL/teyQDbDgRBTqeYLFkMnAA8tvybtO/wA=
Date: Mon, 14 Dec 2026 10:57:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in
 vread_iter()
Message-Id: <20261214105720.8bba26739b704f6482180ecd@linux-foundation.org>
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
References: <20261214183458.976462-1-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 19:34:58 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> 
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
> 
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:

Seems this also affects x86:

"A race needs a concurrent set_memory_rox(), such as a BPF program pack
or a module load, to collapse a vmalloc range while someone reads
/proc/kcore"


> "
> __set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
> live vmalloc and module areas through read_kcore_iter() -> vread_iter()
> -> aligned_vread_iter() -> vmalloc_to_page() without taking
> init_mm.mmap_lock.  Live initialized areas such as BPF program packs
> (alloc_new_pack()) call set_memory_rox() while visible to vread_iter().
> 
> CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
> __set_memory()                     read_kcore_iter() -> vread_iter()
>   mmap_write_lock(&init_mm)          aligned_vread_iter()
>   ...                                  __vmalloc_to_page()
>   collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
>                                          ptep = pte_offset_kernel(pmd, addr)
>     pmdp_replace_kernel(pmdp, ...)
>     vmem_pte_free(pmd_deref(old))
>                                          pte = ptep_get(ptep)
>                                            <-- use-after-free
> "
> 
> Address this by acquiring the mmap read lock of init_mm in vread_iter().
> This pairs with the write lock held in the page table collapse paths (e.g.
> cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
> poke_vmalloc_pages() when walking vmalloc pages.
> 
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> 
> Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")

I'm thinking no cc:stable.  Race is tiny and /proc/kcore is 0400 and
requires CAP_SYS_RAWIO.


