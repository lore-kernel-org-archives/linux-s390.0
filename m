Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786519;
	b=oWDP9zPu+2MSc7fydc6Ey/3fp2BJ55fsYNXkWr99f+Awh15oEV1KK7lIbTTGqPGnw/6N
	 oWEb4FjKPAQzRKKm/8tSfnMn0InWZjBZM6Xc7flNZ9DM1LT2eONbm21dhX7/NmGlwOgoe
	 wbGii0mYHHpqxOwJzRodsYkirSkCwBshLAtgovv/ICM0p54cCvnkNy9v3RQa5BXwFm64g
	 SchXKR4Cl/lh2RePU4bCy6rnufdwzyuiyQyjtu1LIoDqXsgQ5txmBLdM3VzZOR5wXjfhg
	 O05DWaf+tGA0IGTXniUmLAwhAKen8lRbHOtjVT3AckZRIHXtGQpn9viv/X+nH9H6jLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786519;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=sJ7+4VLXTbxpld3QPSB2r2WChgcu/U0Vg6tG57Mrc4U=;
	b=sH9WeP5ScUWzS1SGXVS6ej7hF4I8m+j4Jlmq64iBJH7MXljUZ4Zz2pClez5xkE27wLC5
	 fMeEPRazt5NYhE+xDPh8yi8r40+JGT89ZsPQ9WMZAw8ieXroIyB2qrNRCDooZ80Bgsg3m
	 pBrQa+WOF4aweLIm1ntI9kUm9A3PHLs2AiaUfwL5F1sVnYcCr0wj9jieIQyAoV8ULr5HV
	 vET8jHA5fslLxteInBE7tYgVK/BKtk0UU6m++Gzw9ix6N2qw7bE7ioMZVnDSdIAUJfSJb
	 Nrt4sYXt6YoSRpzllSrXZgYuFd0T96pbeX8mf7HKeML4ipTr1OvTdgKeDVY5BvMPVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPalPcuU;
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF5F606A320
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 03:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPalPcuU
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jJaisfy8PKQyCOeaOYJQ9gmn1rUaBWilWiO98B4eafQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796786516; v=1; x=1797391316;
 b=aPalPcuUxBERA8ioeLXcTjoUbB9oTGqZSzfnZQy/D1tQxCfGTeun6d+UaFq5cOqu+0dpuO7p
 BglrwU5mnWngx+bvkjABKTzCFt8ih60cgMTYi3v6Tgr0zsdn9hikdbr874Vk1eeglCEmjpp/Gob
 HObn5v1DpZ3A6nLqZLnX+47s=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4345ba2ea294fc33;
	Wed, 09 Dec 2026 03:21:56 +0000
X-Mizu-Trace-ID: 4345ba2ea294fc33
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208133219.1559914-2-hca@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:21:40 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5BFD3E8B-C3E9-4FBF-B114-628F0CF26FA7@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 21:32, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
>=20
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page =
table
> entry transitions need to perform the replacements differently, e.g. =
by
> using special instructions.
>=20
> Introduce overridable arch_vmemmap_replace_pmd() and
> arch_vmemmap_replace_pte() macros for this purpose.
> The default implementations preserve existing behaviour.
>=20
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
> include/linux/pgtable.h | 16 ++++++++++++++++
> mm/hugetlb_vmemmap.c    |  6 +++---
> 2 files changed, 19 insertions(+), 3 deletions(-)
>=20
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 66d369870a74..654486210ad6 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, =
unsigned long addr,
> #endif
> #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, =
1)
>=20
> +/*
> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are =
called by
> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page =
table entries.
> + *
> + * Architectures that do not permit direct valid-to-valid page table =
entry
> + * transitions (e.g. s390) must override these macros to perform the
> + * replacement correctly.
> + */

I'd like to rewrite those comments to:

  /*
   * Replace a live vmemmap PTE with another valid entry. The entry may =
be in
   * use on other CPUs, so an override must not leave an invalid entry =
in
   * between. Architectures that cannot replace a valid entry with a =
plain
   * store must override it.
   */

> +#ifndef arch_vmemmap_replace_pte

I'd like to use the word "update" and drop the "arch" prefix. Like: =
vmemmap_update_pmd/pte.

> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, =
addr, ptep, pte)

Generally, we usually use an inline helper. How about:

#ifndef vmemmap_update_pte
static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, =
pte_t pte)
{
	set_pte_at(&init_mm, addr, ptep, pte);
}
#endif

> +#endif
> +

Add a comment for PMD here.

  /*
   * Replace a leaf vmemmap PMD with a page table mapping the same =
range. The
   * PMD may be in use on other CPUs, so an override must not leave an =
invalid
   * entry in between. Architectures that cannot replace a valid entry =
with a
   * plain store must override it.
   */

> +#ifndef arch_vmemmap_replace_pmd
> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) =
pmd_populate_kernel(mm, pmdp, ptep)
> +#endif

Can we move both definitions to hugetlb_vmemmap.c since there is no =
users outside of
this file?


> +
> #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
> extern int ptep_set_access_flags(struct vm_area_struct *vma,
> 				 unsigned long address, pte_t *ptep,
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 9aa8af5c8856..8e2b7744f3e9 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -84,7 +84,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page =
*head, unsigned long start,
>=20
> 		/* Make pte visible before pmd. See comment in =
pmd_install(). */
> 		smp_wmb();
> -		pmd_populate_kernel(&init_mm, pmd, pgtable);
> +		arch_vmemmap_replace_pmd(&init_mm, start, pmd, pgtable);
> 		if (!(walk->flags & VMEMMAP_SPLIT_NO_TLB_FLUSH))
> 			flush_tlb_kernel_range(start, start + PMD_SIZE);
> 	} else {
> @@ -231,7 +231,7 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned =
long addr,
> 	}
>=20
> 	list_add(&page->lru, walk->vmemmap_pages);
> -	set_pte_at(&init_mm, addr, pte, entry);
> +	arch_vmemmap_replace_pte(&init_mm, addr, pte, entry);

There is a comment in vmemmap_dup_page_from_list() which need update as =
well.

/* Ensure updates to @dst page are visible before set_pte_at(). */

Thanks.

> }
>=20
> static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
> @@ -258,7 +258,7 @@ static void vmemmap_restore_pte(pte_t *pte, =
unsigned long addr,
> 	 * before the set_pte_at() write.
> 	 */
> 	smp_wmb();
> -	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
> +	arch_vmemmap_replace_pte(&init_mm, addr, pte, mk_pte(dst, =
PAGE_KERNEL));
> }
>=20
> /**
> --=20
> 2.53.0
>=20

