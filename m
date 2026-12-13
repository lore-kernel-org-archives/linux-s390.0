Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150451;
	b=xWyAAa9lH2OzDL/ebPPPlSv4yToeLXGrXN1BlU4xQA1VzrB5nKIrI8i71rINnj53XS1D
	 jaq7YG/vaZgUBP6ekkPdW2g+Zeyytumut/6o3eh4jTFnc7+UdGrcVIOAIZDdxQo8+dGK3
	 8WAarQqE2xYcJkHJpowKtRygeYcAxUVwJK3mfseUsfIUYWmGQjtKaph4xwF0aS55Qj3wi
	 ZMcp3o1m0aB6VhLMvvdnBuSil6bvdPIzAJBqcaq922md8mle1x9gjt3m3abCc/szMCWEv
	 fXRYUWOswOKIAaADD0TJQ5xhKzhhIdS9BnlWLb9TgJ8RLCexBf5dxKokc4nwU07UL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150451;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VNM+qkgclERkkewkJVLLZAa2zXSZxWEUd8x7wx0wSuo=;
	b=pf5/aNddPfWn1GtfXs/QF+GPImo9d2wQYDQJZQAAGW0D4qW5EpQYDlWPXg6z6K5qZsw0
	 2ahadJfifgx8unjey2FUwvs7sEbJ/iEuSSgOxsyPDePnD5YnHZshA3R+b5IryiItar6Ds
	 qvbj5JO4qlTehpJO35okP1scL1JU5UJqBVIK21pzWv17yZyUBzd1WF3BYOQmYUmTrTvI9
	 ATpkzNP++Ow49iY4SaCzRD8qQ/uZww4Y5bQRYDy7PzIR6U7T93A6HLe70roMycJehLMpj
	 PNnYP0wt6pYu5kTRB2DySH7jX1bU448VSXJjzDgSN6EYt3u1dMv2ffpFVyZg3Ah+U3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L0n/d33c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE6606A31D;
	Sun, 13 Dec 2026 08:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0n/d33c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FBD1F00936;
	Sun, 13 Dec 2026 08:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150451;
	bh=VNM+qkgclERkkewkJVLLZAa2zXSZxWEUd8x7wx0wSuo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L0n/d33cojtBfGh6Vnmyn2KKClfSN7BAuIID3yqejs5lV3p+SVx3LjBwphO2UTaAS
	 uv+9ooWJLRDv55TnAYv7ZF3LZ6Qph/H6tc0Goq8awr2R2mDEuLrotCRIdIPEYQxYaf
	 EUc6aZ8RP6Gxfk2UGW/tcxg8Y+a+kI6v9/kL9aJBoPSIyPoZSpHkk26+aBWfwDYgHd
	 r1i6u10ZKojojqMCBeNk3SxzB66tZ6kECPrk0T76wsG06lZyu6/GLYmSIdmyaQiRWl
	 BFobD0VCFR4ga2rR4vmV16CNilbt3W198zqbB4zxCsaHhzjHdsEUicqWxDP32f8eyc
	 XAUJBh2hx1t7g==
Date: Sun, 13 Dec 2026 10:27:24 +0200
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
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <ax5W7LOWYK4qoN-K@kernel.org>
References: <20261207103311.3071224-1-hca@linux.ibm.com>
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
In-Reply-To: <20261207103311.3071224-1-hca@linux.ibm.com>

On Mon, Dec 07, 2026 at 11:33:11AM +0100, Heiko Carstens wrote:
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
> Address this by acquiring a write mm_lock of init_mm in vread_iter().
> This is similar to a recent fix in mm/ptdump [2].
> 
> The "Fixes" commit introduced acquiring init_mm lock on huge vmap.
> Therefore select that commit to make it more complete.

Maybe use 41d88484c71cd ("x86/mm/pat: restore large ROX pages after
fragmentation") for Fixes: so this fix gets into v6.18.y?

 
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> [2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")
> 
> Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.
