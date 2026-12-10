Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921455;
	b=cHxzXgWnPupok7rNkcyqBthjt57vxlR1JIQrE45V6jwnwISdTtvW+MR/gk79K/79QoT8
	 0Tjwk5ahAQuJncKe0dyx7YcFAi9KsR0rHjng1rnkia44MyShinGbSgE/3x6j2MFvW3SJr
	 tEk6Yi4oSezX3v692HEkx3h1BwlkL+scxNBay3zM94C09nRDhw0OhEp3OFsdQaXiJ3j+1
	 eTFnsJyqfp6ZW2aAjzWeBO34vLdvin5kkjJjfkEmA0/C4bPYW6FNYwZV9iBxayHbOCm+2
	 HNw9AB929gnpcFuO7WB1E0nuFSvOAe0X3DNUXjATX7cXpNbjsYPSD1cpuebT+BKvuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921455;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=sx38G7ThbinWDLEx+43uHoiP7rCahqnJp05V7KWOL/4=;
	b=095i7+jCgTzcdIyWcvV6+adYyehXmd5b0GhEyqdr5j8O/m1n3l93n8sV6+eoVQvPGD0Y
	 ioJ2xgvEEMS2MAjnSQoTEG1XkZrB0hcCH7OwqWUPjT0DUm1oF3ulAGIiLCdc0wg/LdzM+
	 zYcMg4KUh9OH8KI7lgyRksFGkfx3xA8IjdUdeiJZlrZk4rCiDRtyyzOZmu1ZDaz2wPzMM
	 Apv5Y+YnnzGXfOfMQbC30iuxahWYmjAZWb734iv75USRWXLl/sBruTKEyDjxjG+vWwHkA
	 0030PozZMzPfk8G8KA66uIpwrlr+a0ORvoFVESQtbxM6/RMwrRb4OqhXirfL6usKpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F95zClHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F36606A31A;
	Thu, 10 Dec 2026 16:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F95zClHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5201F00936;
	Thu, 10 Dec 2026 16:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921454;
	bh=sx38G7ThbinWDLEx+43uHoiP7rCahqnJp05V7KWOL/4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=F95zClHrIVqaAixzIHtqMHQ0ENGCLd3eKVrTG525cA9BYfPwFM5v0jyAPk6rxXIZz
	 yz3VZRtqJybxvBPdx7CLjAxKeljOoOVqvysSG05wxbF5292FXjByZME8Tfwq2i1Mc6
	 0W+BOiDuiEE0/oNs9L+hzW50WdLB7BDW4s/JLYiAr5hE6MM9v5nShPARacvgq1iJ6/
	 8BWeJaHN3TmI3oxFX4OGc2GRPH9FgvFMhKkHWj/AxdQp+PJWeWRc7eOzZDml42Omzy
	 YsR4XQhIVVGnLOL40pZucKDD3gF0kgDtqtOmFyedCGWt1cq0jubyTKnznNQ3xIamDv
	 Vqcy6LU+zqjhg==
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Mike Rapoport <rppt@kernel.org>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
In-Reply-To: <20261207150127.1701117-8-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 18:50:48 +0200
Message-Id: <179692144863.4191794.15200932864109670458.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Heiko,

> CRST tables allocated with __get_free_pages() or memblock in
> vmem_crst_alloc() are not accounted as page tables, and cannot be freed
> by generic code.
> 
> Use generic page table allocators (pXd_alloc_one()) for CRST tables as
> soon as slab is available. Also update vmem_pte_free() and
> crst_table_free(), and add vmem_crst_free(), to handle both early
> memblock and generic page table allocations.
> Make vmem_pte_free() globally visible, similar to vmem_pte_alloc(),
> for upcoming changes.
> 
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/include/asm/pgalloc.h    |  1 +
>  arch/s390/include/asm/set_memory.h |  6 ++++
>  arch/s390/mm/dump_pagetables.c     |  1 -
>  arch/s390/mm/pgalloc.c             |  7 +++-
>  arch/s390/mm/vmem.c                | 52 +++++++++++++++++++++---------
>  5 files changed, 49 insertions(+), 18 deletions(-)
>
> diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
> index a5de9e61ea9eb..98bf2b47faeea 100644
> --- a/arch/s390/include/asm/pgalloc.h
> +++ b/arch/s390/include/asm/pgalloc.h
> @@ -172,6 +172,7 @@ void pte_free_defer(struct mm_struct *mm, pgtable_t pgtable);
>  void vmem_map_init(void);
>  void *vmem_crst_alloc(unsigned long val);
>  pte_t *vmem_pte_alloc(void);
> +void vmem_pte_free(unsigned long *table);
>  
>  unsigned long base_asce_alloc(unsigned long addr, unsigned long num_pages);
>  void base_asce_free(unsigned long asce);
> diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
> index b453dd2d6a8ec..76323fe0851f1 100644
> --- a/arch/s390/include/asm/set_memory.h
> +++ b/arch/s390/include/asm/set_memory.h
> @@ -2,6 +2,10 @@
>  #ifndef _ASMS390_SET_MEMORY_H
>  #define _ASMS390_SET_MEMORY_H
>  
> +#include <linux/types.h>
> +#include <linux/bits.h>
> +#include <vdso/page.h>
> +
>  enum {
>  	_SET_MEMORY_RO_BIT,
>  	_SET_MEMORY_RW_BIT,
> @@ -56,6 +60,8 @@ __SET_MEMORY_FUNC(set_memory_rox, SET_MEMORY_RO | SET_MEMORY_X)
>  __SET_MEMORY_FUNC(set_memory_rwnx, SET_MEMORY_RW | SET_MEMORY_NX)
>  __SET_MEMORY_FUNC(set_memory_4k, SET_MEMORY_4K)
>  
> +struct page;
> +
>  int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
>  int set_direct_map_default_noflush(struct page *page, unsigned int nr);
>  bool kernel_page_present(struct page *page);
> diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
> index 21eb1243c9d20..3643a8cac284e 100644
> --- a/arch/s390/mm/dump_pagetables.c
> +++ b/arch/s390/mm/dump_pagetables.c
> @@ -1,7 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0
>  
>  #include <linux/cpufeature.h>
> -#include <linux/set_memory.h>
>  #include <linux/ptdump.h>
>  #include <linux/seq_file.h>
>  #include <linux/debugfs.h>
> diff --git a/arch/s390/mm/pgalloc.c b/arch/s390/mm/pgalloc.c
> index 4b160eedc5a0d..8a0612860db2b 100644
> --- a/arch/s390/mm/pgalloc.c
> +++ b/arch/s390/mm/pgalloc.c
> @@ -32,9 +32,14 @@ unsigned long *crst_table_alloc_noprof(struct mm_struct *mm)
>  
>  void crst_table_free(struct mm_struct *mm, unsigned long *table)
>  {
> +	struct ptdesc *ptdesc;
> +
>  	if (!table)
>  		return;
> -	pagetable_free(virt_to_ptdesc(table));
> +	ptdesc = virt_to_ptdesc(table);
> +	if (pagetable_is_reserved(ptdesc))
> +		return free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
> +	pagetable_free(ptdesc);
>  }
>  
>  static void __crst_table_upgrade(void *arg)
> diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
> index 66071085f5a30..46a5ba2d37130 100644
> --- a/arch/s390/mm/vmem.c
> +++ b/arch/s390/mm/vmem.c
> @@ -26,15 +26,6 @@
>  #include <asm/set_memory.h>
>  #include <asm/physmem_info.h>
>  
> -static void __ref *vmem_alloc_pages(unsigned int order)
> -{
> -	unsigned long size = PAGE_SIZE << order;
> -
> -	if (slab_is_available())
> -		return (void *)__get_free_pages(GFP_KERNEL, order);
> -	return memblock_alloc(size, size);
> -}
> -
>  static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *altmap)
>  {
>  	struct page *page;
> @@ -52,11 +43,29 @@ static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *a
>  	}
>  }
>  
> -void *vmem_crst_alloc(unsigned long val)
> +/*
> + * Allocate a crst table. Use generic page table allocators as soon
> + * as slab is available, so that the tables can be freed by generic
> + * code as well.
> + */
> +void __ref *vmem_crst_alloc(unsigned long val)
>  {
> +	unsigned long size = PAGE_SIZE << CRST_ALLOC_ORDER;
>  	unsigned long *table;
>  
> -	table = vmem_alloc_pages(CRST_ALLOC_ORDER);
> +	if (slab_is_available()) {
> +		switch (val) {
> +		case _REGION2_ENTRY_EMPTY:
> +			return p4d_alloc_one(&init_mm, 0);
> +		case _REGION3_ENTRY_EMPTY:
> +			return pud_alloc_one(&init_mm, 0);
> +		case _SEGMENT_ENTRY_EMPTY:
> +			return pmd_alloc_one(&init_mm, 0);
> +		default:
> +			return NULL;
> +		}
> +	}
> +	table = memblock_alloc(size, size);

Ugh, I wish we had a generic helper for page table allocation by level
with a fallback to memblock :/

Maybe next year :)

>  	if (!table)
>  		return NULL;
>  	crst_table_init(table, val);
> @@ -64,6 +73,14 @@ void *vmem_crst_alloc(unsigned long val)
>  	return table;
>  }
>  
> +static void __ref vmem_crst_free(unsigned long *table)
> +{
> +	if (slab_is_available())
> +		crst_table_free(&init_mm, table);
> +	else
> +		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> +}

My bot found this:

  The slab path here is missing pagetable_dtor(). Every table freed through it
  leaks CRST_ALLOC_ORDER pages of NR_PAGETABLE accounting. This happens when
  try_free_pmd/pud/p4d_table() run during memory hot-remove or DCSS unload, and
  after patch 15 also on every collapse_pud_page().
  
  crst_table_free() can also receive a reserved boot-time table that was never
  constructed, so the destructor must run only on the non-reserved path. For
  example:
  
  	if (!slab_is_available()) {
  		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
  		return;
  	}
  	ptdesc = virt_to_ptdesc(table);
  	if (pagetable_is_reserved(ptdesc))
  		free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
  	else
  		pagetable_dtor_free(ptdesc);

and I think it's right.

-- 
Sincerely yours,
Mike.

