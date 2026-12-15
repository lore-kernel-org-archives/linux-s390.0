Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335228;
	b=I9Hn1fV3D5hwR973i2VQ5CpxXGKXH7A92akXZ0A06xJGpNjk/phagxZFPRXmGvcWspw4
	 TL4s1b/s/s8w5Wr3ujUiH7z9twLFEqvvLE3eAOMPhmcwc9lTQ1eIYKllhycMooH4hTlX4
	 wrg3J7wTpXEhXknZZX9yeLyChCwf0gqkzCXW7SOAJlP6YijGI3YYadsrjNQTMG5IaaJHw
	 o/c/KlmpqSnwRBt1T8EGds5jPIkKzD6wkYmmpkC1lHzzxBcMm52l717nP4XCh6WjPGj4J
	 CL050/81CxW1urUgeCwjzOgvKC5vAwKMOeiYYt3l6Zw2U760k/eoT07CcNMKiM+K6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335228;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DKCj4tIN6lA3Mboyk0oeBLJQlNYbN34x2Q9dhODRcRU=;
	b=hwXGXagFZQg3zBrRr/V/1b9TQXqqHpurYlhN/TbWuspSfNW7GoiszTnGxlRxOh5DeDv2
	 Lm0N64kc5EJ5jgNfdqScBPie1WSaTfexl7X6XPtSKaFdPWmeU1CEZsxmTQxcUYCQwqYt3
	 i6exRcVyFTilaWAGUvbFbfW32Fcu9C1hZNTxbmI1Tg98QZVgQpE2t0Dix+vz6fF7/gFdE
	 Ucjpi0Cv0Py+9UsAlXmE3GzFqrkKSylYfQWyPgH9W2qoCZEHZEbQvWCwZ1uzfkMY+qoyR
	 WypnscoTcIIQ8Ks5PKIHJgSRzfBuMv8hApZxsTL2TuOnc5Vozjga90lZatDqxvIt+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkDGvW0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C033E606A31D;
	Tue, 15 Dec 2026 11:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkDGvW0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BE41F00936;
	Tue, 15 Dec 2026 11:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335228;
	bh=DKCj4tIN6lA3Mboyk0oeBLJQlNYbN34x2Q9dhODRcRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XkDGvW0iAKBbED0Fh8FZ7QzsQE3ll0Gn+MWbYhjj8G3uQO8ooePqxYZ+GcgGJRJcH
	 EhRXseV1wSfsFoPV1l5IyOdfm7674GKJGWEpKNmRujOKI8SEYb1jZHwAyvLcd+8+/X
	 iuWwokXVHt/ldIzVBLZaj6S04gwYRSX1mM1566tGWwUpYBxQ0sy5CCvvnt/z0jMr2s
	 sVcK0BlaOQZ1SWfbBDjFJg2H4xhFqU4lEAIFnH4HlJFAIoS0wgBICCzj3h5EhFU/Bb
	 C5SK4L1EWv4CxO3rxMNR2cPfUpeFb3sY1r4stIhLOv7GmcgS32Wl3JAwR4a5e1yKAG
	 /rSml56XGVgMQ==
Date: Tue, 15 Dec 2026 11:47:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Message-ID: <ayEosByI0UE3iZ7c@gremlin>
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

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

> ---
>
>     v2:
>       - Switch from mmap_write_lock() to mmap_read_lock().
>       - Update Fixes tag.
>       - Applies on top of mm-stable.
>
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 24ec24580f13..f918a0dc3ec0 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4912,6 +4912,11 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
>  	if ((unsigned long) addr + count < count)
>  		count = -(unsigned long) addr;
>
> +	/*
> +	 * Avoid use-after-free by concurrent kernel page table
> +	 * modifications, e.g. page table collapsing.
> +	 */
> +	guard(mmap_read_lock)(&init_mm);
>  	remains = count;
>
>  	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);
>
> base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
> --
> 2.53.0
>

--
Cheers, Lorenzo
