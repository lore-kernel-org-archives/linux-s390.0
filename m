Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318331;
	b=4AhI+wyonvZ523pdM7UeY18OqXsM7m2cGjZ23iOKo465YCIga2pZub4I+LlPyEmexOZH
	 Pjd89Z5GlDjsqEpJ0xrlL2wIbqF7IU6WWBXryQK99ik6x5VNlxWNfpe0+ToPr9Cst4y9B
	 dpp4waqFt0GMyo1FdnmF5OrJFfJcQEliMee4LO2C5oYPWHHzKZF7lfugJwIM0ecTImrmG
	 WG1YRm76yMZ8VcLLZzozXvPKJQ0/VMKJhDiuWtWgL6XAyNfrVrheEL2vtqxAEJIw6HGMG
	 +GV7leee0/sI7svERXn2bkUd5NjEQwA+ysX0+k8ftjxdXdZHi0qUf3MAJabBD02B9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=esAyE3oN774Jl/5tBH2HNxCSZeXEW+CtJW5OY8+6y88=;
	b=DJ6ag3Kmzax9nEwU1Yh4d6iS7PxZ+JUjFzE31OTghgbLfklc4VMnzP/Dmq/OVeOgDS0q
	 VNF/tCKLs5B3JPCFpyPRdkmFZa5u5+nI9h1QZDdUVCS+UOprC0DzudC3RouBOkJA3Gu86
	 Bcdfn2qLntjRbTdMvADBglkETr7FekwYrrRA3jo/jZJ3nB97BJDPIdNIBE4RGa8lz9Fel
	 KNmFbNMqlWw1VEH0PNnh/UkjM1ob2CxCYjG3YWmpw8VLZ1IFMGRiYXySTk4L+8bWgQOe1
	 +svc6IHCgZcWLa7yuieoQooD888TLLyjLe95yi6MS3aeulY9tlYkfTNwgDn2T7NFgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGNRozeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C4D606A31D;
	Tue, 15 Dec 2026 07:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGNRozeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2427B1F01564;
	Tue, 15 Dec 2026 07:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318330;
	bh=esAyE3oN774Jl/5tBH2HNxCSZeXEW+CtJW5OY8+6y88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGNRozeO5ma7RKSWzxb5mBsUsCxWtHbJ3579qnAqlAPw7cYe0ujwACynvpQku2RC/
	 F3Rn3riB421C2041QSaD538JcatR2LON9Yn1IQl+RAGx3QFQ7gfXh7YuY+7cOyROQI
	 U49wuAIqj8ts1x5J77DLcpjNEBvsiFOL6z8PI4NodXSTeYzQ1G091OhZfe9E0JAyjC
	 KwnaRZF5a/gTa0fpE57kZr70gWlJIAQ47IfQaVMn41ioHldEQaCzzUfffU5zfAJ7nr
	 kHyMu1nl1wbcCfr5XN/I8+jd4XeQXD8B9GKGeEXKsWreoarQD23syYW1gyZp9OYkJ4
	 NEDQjW86P6xZg==
Date: Tue, 15 Dec 2026 09:05:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Message-ID: <ayDmswwwNKO5UW0a@kernel.org>
References: <20261214183458.976462-1-hca@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>

On Mon, Dec 14, 2026 at 07:34:58PM +0100, Heiko Carstens wrote:
> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> 
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
> 
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:
> 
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
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
> 
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)

-- 
Sincerely yours,
Mike.
