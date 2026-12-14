Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249202;
	b=iLddy04ix5gh5SHhiStRWrU62ybEKBXsUvk4jhbamJalI88ukfnftzEZSV0/9I3SNecP
	 btCoa9u8ETKQ6qleEEu5FntE/rrxcmxyr5ObkK9oer4Rco+ySJVv/GQKoYv5W68QBmE7v
	 wY6zukS7aiErk3/WCsbD+MhCr3Dhp0kcDL90HnUfJXQFR5fJnwqYwavcmn3n10fQd9h4s
	 FhJpIFLkwvyhtkc75EknW2vKrste78+lqunczwSQwZHU/LanMN5kUHkRERBdXSeQ//7KC
	 fPrl28Kc1fbjq3x0W27DAoukFBOOuRrJtiVm0Aq8hEuH1S1ucihJt4wElCfMyTqJW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TGdMS925WYW6zb5I0bxhbdiO+0eSVCcW+3N2nrclhTY=;
	b=e5PVT6jdXaKjGrncxUIl7GfdRwoJ489Hmc5ZhBTag7lH0n6n0ap+4H5qkW3WA2YoB0zB
	 CxFRn7uCwD+D6ck0kEGWY0bnsyxSI63Gw/Dz1dviUmwTFtA194zoQfFU63yiC5p5OnJRl
	 E7bY0+Sc3eaGBeYVscnvYJ2rxkM8UZs7f6Z8klt1xN65H4eRG7gtUYEGAdTNhBCLp1i1h
	 df+6Aycs4t+dAUSDpt+mrwHr3NiLCPuiPT3msiRoK7WZsaRHXTkVEVsU5sWLbo/h1Tg6J
	 RkpmOyX2aJmyPqY1eEBSzxou3XPBhkfpdXwUuWrH3EtJvqwl4hKDkEVmGJ4dOPMwphw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1aKYmOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90830606A31D;
	Mon, 14 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1aKYmOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433F41F01563;
	Mon, 14 Dec 2026 11:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249202;
	bh=TGdMS925WYW6zb5I0bxhbdiO+0eSVCcW+3N2nrclhTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j1aKYmOqI9VfwCuI+ZVgG/UdKXEvvfuuXJAYmTkYLUjLMAzqjeaPQgp6WHhafvJ9a
	 xEH5O2mm/THT8YB3oksCi00brzzJN/7XbCb29XF9zqUdsG9NwFWP4HzwpMUh3A/j4C
	 rKMs3+ZXBGAGCENV1FvnI+flTJq9/UoB9EHjAM+xekK6ScsI/dcYx2OSa7zF+Ip/Xv
	 tPlcL2cpq9O0pDobeTJD7ZaNckDHd2h0Wggfz3LDCCQ5dIii9D/MXdGn0J1Gk9s6ZD
	 Z277CclC41imlGxyOjOTWRZR3k3/YkzlBzH1PUxPdtZuoS1gCKOizazTKqX//KG0rO
	 sBBXegctXebzg==
Date: Mon, 14 Dec 2026 11:53:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <ax_YMWOA9qWFuaB2@gremlin>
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
>
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> [2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")
>
> Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")

What Mike said :) 41d88484c71c please.

> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>
> Based on linux-next 20261204.
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
>
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index aeb1cd4a5385..873ca016bd79 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4917,7 +4917,12 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
>  	if ((unsigned long) addr + count < count)
>  		count = -(unsigned long) addr;
>
> +	/*
> +	 * Avoid use-after-free by concurrent kernel page table
> +	 * modifications, e.g. page table collapsing.
> +	 */
> +	guard(mmap_write_lock)(&init_mm);

You don't need a write lock here, a read lock suffices.

>  	remains = count;
>
>  	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);
>
> --
> 2.53.0
>

--
Cheers, Lorenzo
