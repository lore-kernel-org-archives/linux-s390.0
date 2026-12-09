Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783240;
	b=0wBNxxLmGBRBQ1ZNULNqc02Eme/X0DSfqlRgNWPhR5EgDMbioGpoEt/M75SoVtfsVYo0
	 41QNNif10J5p4DZ7QiOp+smvnGEFWlzHfh9Eh/5GVpraY95v0HKJGswvFrbwotN/8KmhQ
	 BdMiamMHiOp/pPHEReTQ69Z8FIosRmP/IPz+Db/+rCssL5OWYxNikx+v+KxGLHosetGbB
	 LvxnydTRxB+I/lxIw45fyCsfBN89mDMuu1Qm92ZhGWBRcD+F0sg/FZ+u1DsDOMZoNe8f2
	 pJ67rPgD81vmur0ntlUvzKzBku3a3ksmfp/OVHpkOzVPpOWIZsrbofPmzga5hAdGyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IZib8c5PvF2QvDlZ89bJtLNMZxnPRPJw34TYnFERdq4=;
	b=hjLqsPpefeHNnBs5+IRURV87nAIDTK/NXWgLS+oZhDOSqjJiF8BZd0Na+aMDn20/TUkZ
	 44Q6lTX00BXfX9dq6etjEIi9sWd5oH8EXMbPmaAur8XMh6pgGRKx1+qF258M6qMddcudR
	 N31g/w1HXlK0X/ZB7KvU6PMFgYiER60S8LblTDO1aNa4CTfNUQSOrz/0IK2vbf8pz6EXU
	 yppmj6w51PSon7NGr7DoIyJg1hHIxbhv0RNG7dIByAAocJZBfEoFCdbRzRh0vuoguiios
	 LKmAsIeA5SwkyyUT+VGMQ93yUefb6SSuiAhd4yU9C4J3Wg5wR7wSFZj/Bhklricmb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbFh9aT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81B9606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 02:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbFh9aT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E391F0092B;
	Wed,  9 Dec 2026 02:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783239;
	bh=IZib8c5PvF2QvDlZ89bJtLNMZxnPRPJw34TYnFERdq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbFh9aT3gcufk285uyDJqAyKJtxVUEO5V4sdP3YTiXhil9rmG00MDZV4dJOrZGQVb
	 7lJpJOKukIjN6r92nVq3PO5vJBviuk5Xmj6s1GPcwgSklh0oGJSRQ1wK/HLOh7lQFG
	 EcMNrBiyZUXzuqsYkau7xaL/QvgguvAAXlib+65u9aifnDVOeGkNyuTSf5k/Hg9kJ8
	 i8ISAdHLTjuzu0wERBSFVtZYwRdtGFUOQKyKL7ZNHt7Mn43uIcShX6zwsAIBeJoa1p
	 ec9dvHnJPPVAM5TUdiIGa+V9YXjwRKsCq4Xg6+JdDN4tVIuj1ugb3P0kZdVBnUdMUY
	 blB0bUZejnJeQ==
Message-ID: <sashiko-outbox-257885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261208133219.1559914-4-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:27:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] s390: vmemmap_populate() lacks pre-HVO support, corrupting 2GB
  bootmem pages
- [High] s390/mm: vmemmap_wrprotect_hvo() bypasses
  arch_vmemmap_replace_pte()
- [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
  paths
--

commit 6f1f6e7b3aad2eea76b41d6024c1d3f3266d832d
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

This commit implements arch_vmemmap_replace_pte() and
arch_vmemmap_replace_pmd() on s390 using ptep_replace_kernel() and
pmdp_replace_kernel(), and re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 7138d923d86f8..50969070609d5 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -167,6 +167,7 @@ config S390
>  	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
>  	select ARCH_WANT_KERNEL_PMD_MKWRITE
>  	select ARCH_WANT_LD_ORPHAN_WARN
> +	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>  	select ARCH_WANTS_THP_SWAP
>  	select BUILDTIME_TABLE_SORT
>  	select CLONE_BACKWARDS2

[Severity: High]
Can enabling ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP corrupt 2GB bootmem
hugepage struct pages because s390's vmemmap_populate() does not support
section-based pre-HVO?

With 2GB bootmem hugepages and HVO enabled on an EDAT2 system,
hugetlb_bootmem_alloc() marks the 16 sections with
section_set_compound_order_range() before sparse_init().

s390's vmemmap_populate() -> modify_pmd_table() ignores
section_vmemmap_optimizable() and maps 32 unshared 1MB leaf PMDs instead
of 4KB PTEs pointing to vmemmap_shared_tail_page().

gather_bootmem_prealloc_node() still marks the folio optimized, so
prep_and_add_bootmem_folios() skips tail initialization and calls
vmemmap_wrprotect_hvo().  There, virt_to_kpte() -> pmd_deref() returns
the 1MB struct page frame address for a leaf PMD.

ptep_set_wrprotect() then interprets struct page bytes as PTEs,
corrupting struct page memory in-place and issuing IPTE on a data
address.

Tail struct pages beyond the first 64 also stay zeroed and
uninitialized, and sparse_metadata_init_nid() accounts only 1 boot
vmemmap page instead of 8192, leaking about 32MB if the folio is later
restored.

[Severity: High]
Does vmemmap_wrprotect_hvo() still violate s390 kernel page table update
rules even when vmemmap is mapped with 4KB PTEs?

For bootmem gigantic hugepages, __hugetlb_vmemmap_optimize_folios()
calls vmemmap_wrprotect_hvo(), which was not converted to
arch_vmemmap_replace_pte():

mm/sparse-vmemmap.c:vmemmap_wrprotect_hvo() {
    ...
	for (maddr =3D addr + headsize; maddr < end; maddr +=3D PAGE_SIZE) {
		pte =3D virt_to_kpte(maddr);
		ptep_set_wrprotect(&init_mm, maddr, pte);
	}
}

On s390, ptep_set_wrprotect() calls ptep_xchg_lazy() ->
ptep_flush_lazy().  On one CPU, it modifies active init_mm PTEs via
plain set_pte() stores and sets init_mm.context.flush_mm, which is never
flushed since flush_tlb_all() is a no-op, leaving stale writable TLBs.

On SMP, ptep_flush_lazy() calls ptep_ipte_global() before set_pte()
restores the entry, creating a transient invalid-PTE window where
concurrent CPUs accessing the vmemmap can fault.  Should
vmemmap_wrprotect_hvo() use arch_vmemmap_replace_pte() instead?

> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgta=
ble.h
> index a4ad6eb361d3b..bb833908890a5 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -2019,4 +2019,20 @@ extern pte_t *vmem_get_alloc_pte(unsigned long add=
r, bool alloc);
>  #define pmd_pgtable(pmd) \
>  	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
> =20
> +#define arch_vmemmap_replace_pte arch_vmemmap_replace_pte
> +static inline void arch_vmemmap_replace_pte(struct mm_struct *mm, unsign=
ed long addr,
> +					   pte_t *ptep, pte_t pte)
> +{
> +	ptep_replace_kernel(ptep, pte, addr);
> +}
> +
> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, unsign=
ed long addr,
> +					   pmd_t *pmdp, pte_t *ptep)
> +{
> +	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
> +
> +	pmdp_replace_kernel(pmdp, pmd, addr);
> +}
> +
>  #endif /* _S390_PAGE_H */

[Severity: Medium]
Do the generic HVO paths trigger redundant global kernel TLB flushes
after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

On s390, pmdp_replace_kernel() and ptep_replace_kernel() already purge
stale TLB entries across all CPUs via crdte() or cspg().

On single-folio paths like hugetlb_vmemmap_optimize_folio(), neither
VMEMMAP_SPLIT_NO_TLB_FLUSH nor VMEMMAP_REMAP_NO_TLB_FLUSH is set, so
vmemmap_split_pmd() calls flush_tlb_kernel_range() under
init_mm.page_table_lock per PMD, and vmemmap_remap_range() calls it again.

Since flush_tlb_kernel_range() calls __tlb_flush_idte(init_mm.context.asce)
on s390, optimizing a single 2GB hugepage executes 32 redundant
full-kernel-ASCE global TLB purges while holding init_mm.page_table_lock,
plus another after the PTE loop.

Could the generic HVO hooks let architectures whose replacement helpers
already flush TLBs skip these flush_tlb_kernel_range() calls?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208133219.1559=
914-1-hca@linux.ibm.com?part=3D3
