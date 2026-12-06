Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583956;
	b=BypYXqscP/K/cUjLZThu1LIVlGyRq/qsKgJxLfBnkQzl6kc19Djnni5p1i1sUrO7s+eT
	 zGrVwYZ7+P75uEJ6V6pEVVU5ovaDSDS5bjKJ2ZXBJ8KL4lTOtgxifzF+zoAjxLSpg6E9d
	 Tv5XtM/nopIrYvsK5r6zBxA3PYcWOJutIxtW2urhm6dcGmOOcHG/NCaQg6dVmWgw+Enlv
	 hj+1x74sAjJu7M/gsCFdId29JoBfKjpxMT9rY/gIRrt2PvcRQz8ga3vtII0/9Jz2zdtzy
	 DFhW8NH7WChZ/eFvomYH176uM05614sLK3N2fKZ6ugCRfIvQtO5NknBZEyaxYI+C87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y1n4aO4ZaywBZuEjI9oE20zxDrN4ZkW0ONqTuZFdeNA=;
	b=0XOmurc+0HPArUUJaHrOnCuPPNKW36o7HgYJxPzHX1+Udbba3mu8anxGnYyvBBnHPYjH
	 P/cxaVAMcu6P6FaBwEgRPYDXHK+XS2D4pI6NjLu1C1p58rSwbVi8Pu37TNggQuggG343k
	 EJOzQj787zpjurLI/l7zmJ6JK/70HsnBnMmHnJQQjBaE7uDljJaLOZyj8jDuGolR3MUrd
	 KAPqLqhSlxYHL0W11SqeKPKtebVp6h9GwSw8Ngxf4W8/9LIzHYWTlFbopm90n8MXHBadR
	 b/ci77UaysWdVhF9lHucU0otzxEZe2Zz4BAYKgMaNOXYWc9PA3NSbdxK3TH0hha02KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUCXZS3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30369606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 19:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUCXZS3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ABAE1F0092B;
	Sun,  6 Dec 2026 19:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583955;
	bh=y1n4aO4ZaywBZuEjI9oE20zxDrN4ZkW0ONqTuZFdeNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUCXZS3G/9GE4mnM+/GakQSeQ6qUqBatlTo8/KM+G7MEc2NukV8w20UuixjzXbbcK
	 u9K+yxAOqi1E2+rqhl6a7elLZex5ygs9wwAhDGI5eU4WczfCzf0aFkv4nuAPQp66CY
	 Pqm92OgOb5ypMgWboPh8ZDV9LqTB+LU1qIXSrrM5QN+7aEeLYJiEXERps8qXOOvZzI
	 CJ+GeNL8Gy5Alsy9kkr2H28CzqpxjFMx/j9+41id/o1AotePG4A6njkbajq87gUjGB
	 kMNIarzQ/HfippscbXqXdeZNB77y4pxGzNhgki8Gj4/oTkBtPrHaFgECR1z9NmQ5Jk
	 bUfNciSqa/geA==
Message-ID: <sashiko-outbox-252751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/20] s390/pageattr: Collapse kernel mappings after
 changing page attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-17-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-17-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:05:55 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/pageattr: page table collapse races with lockless
  __vmalloc_to_page()
--

commit 66f3e6e598068ad2bec0cd66bf7e810dec2cae5c
Author: Heiko Carstens <hca@linux.ibm.com>

s390/pageattr: Collapse kernel mappings after changing page attributes

This commit collapses 4k page tables into 1MB (and 2GB) mappings after a
successful set_memory_rox() when alignment and permissions allow.

> diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
> index 53c50b8d91cc7..3f4b05eda0ffa 100644
> --- a/arch/s390/mm/pageattr.c
> +++ b/arch/s390/mm/pageattr.c
> @@ -389,6 +389,119 @@ static int change_page_attr(unsigned long addr, uns=
igned long end,

[ ... ]

> +static bool collapse_pmd_page(pmd_t *pmdp, unsigned long addr)
> +{
[ ... ]
> +	new =3D __pmd(pa | prot);
> +	old =3D pmdp_replace_kernel(pmdp, new, addr);
> +	vmem_pte_free((unsigned long *)pmd_deref(old));
> +	update_direct_map_count(addr, PG_DIRECT_MAP_4K, -PTRS_PER_PTE);
> +	update_direct_map_count(addr, PG_DIRECT_MAP_1M, 1);
> +	return true;
> +}
> +
> +static void collapse_pud_page(pud_t *pudp, unsigned long addr)
> +{
[ ... ]
> +	new =3D __pud(pa | prot);
> +	old =3D pudp_replace_kernel(pudp, new, addr);
> +	vmem_crst_free((unsigned long *)pud_deref(old));
> +	update_direct_map_count(addr, PG_DIRECT_MAP_1M, -PTRS_PER_PMD);
> +	update_direct_map_count(addr, PG_DIRECT_MAP_2G, 1);
> +}

[Severity: Medium]
Can freeing the old PTE and PMD tables here race with lockless
__vmalloc_to_page() walkers?

__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
live vmalloc and module areas through read_kcore_iter() -> vread_iter()
-> aligned_vread_iter() -> vmalloc_to_page() without taking
init_mm.mmap_lock.  Live initialized areas such as BPF program packs
(alloc_new_pack()) call set_memory_rox() while visible to vread_iter().

CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
__set_memory()                     read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)          aligned_vread_iter()
  ...                                  __vmalloc_to_page()
  collapse_pmd_page()                    pmd =3D pmd_offset(pud, addr)
                                         ptep =3D pte_offset_kernel(pmd, ad=
dr)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(pmd_deref(old))
                                         pte =3D ptep_get(ptep)
                                           <-- use-after-free

The same use-after-free applies to collapse_pud_page(), which frees the
old PMD table immediately via vmem_crst_free().

In addition, if CPU0 installs the 1MB leaf PMD after CPU1 checks
pmd_leaf(*pmd) and pmd_bad(*pmd) in __vmalloc_to_page(),
pte_offset_kernel(pmd, addr) re-reads *pmd via pmd_deref() and returns
the direct-map address of the 1MB executable page instead of a PTE table.

Either race can fault on a freed page table or derive a bogus struct page
pointer passed to copy_page_to_iter_nofault(), crashing the kernel or
exposing arbitrary physical memory to /proc/kcore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D16
