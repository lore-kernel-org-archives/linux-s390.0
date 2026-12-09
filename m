Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788404;
	b=vZMVyj3CU59IV+ADMq1JZdFvktVb45Tz0Nk5GAE9zJOHRFpScxOnQh5wsN1L+GNA69AT
	 pyF6o4zqDxwqvi8n9iGuBcKqcpx/Uv9P1X0C+J4nWtlZFYTLGr6sd53ZdFgSEATQ4mFM1
	 r9ZudPw1ll7KRrgPlOR22j99f44KEZwkZV5flHUpQ43vhic1N0+uWsH2C0UOZVEDegbiR
	 M3ZFgjU3zUz/LrFIqiK9GfFRUKw7QlFENMkwwLzOk9igkoBHHs/yr660976w5l0Cy70Va
	 F6SsNGU9RmaDGOLb5we5PgQzDcF4nNyx7cOeau1/eGSQx9A0n/1Mk8mpkLFMPNfzsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788404;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ITwyQrdCYRlmy6em2hp44/uyy3npFbKsqJ1GXL5Np4Y=;
	b=hiiiEbk6qhHLwef/AEwGaf/rw8wsp/LAHdBeg339rZkLROgYOml1qvBrbsN+S9yoBQkm
	 JpgcNuwqaybmKYq8+TNVvd+M+5iqEfNfyKAtRur3wrn2GK/Vb3UcMGpp2mVFDlmuAr3Xa
	 jrgqHmSs0vqYIEZgCYbZwYmX4dcVuzg2BPYFtGiwchsSaZdrE57Bf/TDW9MUFQNvg/RrO
	 OugDkJ1o0QUskKE9+Gl9HmC21ogtqaVgW9j6I6dAWetLDb4pemjczK5cB/VDx1IJcPtSl
	 NcFe8YqsOxEMXI2nsRc4Nvu3pXmvLfMKJFZfvzg4feZPXO4IrBm3tw4VxA7LNEHybyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C7nPgj7q;
	arc=none smtp.remote-ip=91.218.175.98
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9264F606A320
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 03:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9264F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C7nPgj7q
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cYwmS0t3wfyt/g65EPt9X+U+6+SbxrKK6LmKK4es2LE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796788401; v=1; x=1797393201;
 b=C7nPgj7qsYyyb6/kvRr6OwLSQ59NAKyYoz87OZDpGuwQlPs5kNT3ZZThc2xKJfapzrQQuaVM
 kWn5/XUmYcTfVE72Qi8tJHEKf6H2ZqPBnuzW3BTNqFpIFW6wdZGdxd2EcROiD8vg4i665dmZ3Z/
 A33bw+E/leaukUeGXJ6QfS5I=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d1540771c12ec1f5;
	Wed, 09 Dec 2026 03:53:21 +0000
X-Mizu-Trace-ID: d1540771c12ec1f5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-257885@kernel.org>
Date: Wed, 9 Dec 2026 11:53:05 +0800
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
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
 <sashiko-outbox-257885@kernel.org>
To: sashiko-reviews@lists.linux.dev,
 Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] s390: vmemmap_populate() lacks pre-HVO support, corrupting =
2GB
>  bootmem pages
> - [High] s390/mm: vmemmap_wrprotect_hvo() bypasses
>  arch_vmemmap_replace_pte()
> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>  paths
> --
>=20
> commit 6f1f6e7b3aad2eea76b41d6024c1d3f3266d832d
> Author: Heiko Carstens <hca@linux.ibm.com>
>=20
> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>=20
> This commit implements arch_vmemmap_replace_pte() and
> arch_vmemmap_replace_pmd() on s390 using ptep_replace_kernel() and
> pmdp_replace_kernel(), and re-enables =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP.
>=20
>> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
>> index 7138d923d86f8..50969070609d5 100644
>> --- a/arch/s390/Kconfig
>> +++ b/arch/s390/Kconfig
>> @@ -167,6 +167,7 @@ config S390
>> 	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
>> 	select ARCH_WANT_KERNEL_PMD_MKWRITE
>> 	select ARCH_WANT_LD_ORPHAN_WARN
>> + 	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>> 	select ARCH_WANTS_THP_SWAP
>> 	select BUILDTIME_TABLE_SORT
>> 	select CLONE_BACKWARDS2
>=20
> [Severity: High]
> Can enabling ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP corrupt 2GB bootmem
> hugepage struct pages because s390's vmemmap_populate() does not =
support
> section-based pre-HVO?

I'm not sure if s390 could use section-based vmemmap optimization =
infrastructure.
if not, we have two options to enable HVO.

  1) Use folio-based vmemmap optimization and disable HVO during vmemmap =
population.
     Please refer to:

     =
https://lore.kernel.org/all/20261201150801.2239894-7-jthoughton@google.com=
/
     =
https://patch.msgid.link/20261107043122.25650-4-songmuchun@bytedance.com

  2) Convert s390 to use generic vmemmap_populate_hugepages(). Please =
refer to:

     =
https://lore.kernel.org/all/20261205032627.4745-8-songmuchun@bytedance.com=
/

I'm more inclined toward the second option, if we can pull it off.

>=20
> With 2GB bootmem hugepages and HVO enabled on an EDAT2 system,
> hugetlb_bootmem_alloc() marks the 16 sections with
> section_set_compound_order_range() before sparse_init().
>=20
> s390's vmemmap_populate() -> modify_pmd_table() ignores
> section_vmemmap_optimizable() and maps 32 unshared 1MB leaf PMDs =
instead
> of 4KB PTEs pointing to vmemmap_shared_tail_page().
>=20
> gather_bootmem_prealloc_node() still marks the folio optimized, so
> prep_and_add_bootmem_folios() skips tail initialization and calls
> vmemmap_wrprotect_hvo().  There, virt_to_kpte() -> pmd_deref() returns
> the 1MB struct page frame address for a leaf PMD.
>=20
> ptep_set_wrprotect() then interprets struct page bytes as PTEs,
> corrupting struct page memory in-place and issuing IPTE on a data
> address.
>=20
> Tail struct pages beyond the first 64 also stay zeroed and
> uninitialized, and sparse_metadata_init_nid() accounts only 1 boot
> vmemmap page instead of 8192, leaking about 32MB if the folio is later
> restored.
>=20
> [Severity: High]
> Does vmemmap_wrprotect_hvo() still violate s390 kernel page table =
update
> rules even when vmemmap is mapped with 4KB PTEs?
>=20
> For bootmem gigantic hugepages, __hugetlb_vmemmap_optimize_folios()
> calls vmemmap_wrprotect_hvo(), which was not converted to

I deleted that function a while ago. It looks like you're not working =
off
the latest codebase.

> arch_vmemmap_replace_pte():
>=20
> mm/sparse-vmemmap.c:vmemmap_wrprotect_hvo() {
>    ...
> 	for (maddr =3D addr + headsize; maddr < end; maddr +=3D =
PAGE_SIZE) {
> 		pte =3D virt_to_kpte(maddr);
> 		ptep_set_wrprotect(&init_mm, maddr, pte);
> 	}
> }
>=20
> On s390, ptep_set_wrprotect() calls ptep_xchg_lazy() ->
> ptep_flush_lazy().  On one CPU, it modifies active init_mm PTEs via
> plain set_pte() stores and sets init_mm.context.flush_mm, which is =
never
> flushed since flush_tlb_all() is a no-op, leaving stale writable TLBs.
>=20
> On SMP, ptep_flush_lazy() calls ptep_ipte_global() before set_pte()
> restores the entry, creating a transient invalid-PTE window where
> concurrent CPUs accessing the vmemmap can fault.  Should
> vmemmap_wrprotect_hvo() use arch_vmemmap_replace_pte() instead?
>=20
>> diff --git a/arch/s390/include/asm/pgtable.h =
b/arch/s390/include/asm/pgtable.h
>> index a4ad6eb361d3b..bb833908890a5 100644
>> --- a/arch/s390/include/asm/pgtable.h
>> +++ b/arch/s390/include/asm/pgtable.h
>> @@ -2019,4 +2019,20 @@ extern pte_t *vmem_get_alloc_pte(unsigned long =
addr, bool alloc);
>> #define pmd_pgtable(pmd) \
>> ((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
>>=20
>> +#define arch_vmemmap_replace_pte arch_vmemmap_replace_pte
>> +static inline void arch_vmemmap_replace_pte(struct mm_struct *mm, =
unsigned long addr,
>> +					   pte_t *ptep, pte_t pte)
>> +{
>> + 	ptep_replace_kernel(ptep, pte, addr);
>> +}
>> +
>> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
>> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, =
unsigned long addr,
>> +					   pmd_t *pmdp, pte_t *ptep)
>> +{
>> + 	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
>> +
>> + 	pmdp_replace_kernel(pmdp, pmd, addr);
>> +}
>> +
>> #endif /* _S390_PAGE_H */
>=20
> [Severity: Medium]
> Do the generic HVO paths trigger redundant global kernel TLB flushes
> after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

I think we should run some performance tests. If the impact turns out to
be minor, I'd rather leave the code as is to keep it clean, unless =
there's
a significant performance hit.

Thanks.

>=20
> On s390, pmdp_replace_kernel() and ptep_replace_kernel() already purge
> stale TLB entries across all CPUs via crdte() or cspg().
>=20
> On single-folio paths like hugetlb_vmemmap_optimize_folio(), neither
> VMEMMAP_SPLIT_NO_TLB_FLUSH nor VMEMMAP_REMAP_NO_TLB_FLUSH is set, so
> vmemmap_split_pmd() calls flush_tlb_kernel_range() under
> init_mm.page_table_lock per PMD, and vmemmap_remap_range() calls it =
again.
>=20
> Since flush_tlb_kernel_range() calls =
__tlb_flush_idte(init_mm.context.asce)
> on s390, optimizing a single 2GB hugepage executes 32 redundant
> full-kernel-ASCE global TLB purges while holding =
init_mm.page_table_lock,
> plus another after the PTE loop.
>=20
> Could the generic HVO hooks let architectures whose replacement =
helpers
> already flush TLBs skip these flush_tlb_kernel_range() calls?
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261208133219.1559914-1-hca@linux.ibm.com?=
part=3D3

