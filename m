Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906211;
	b=W0YfdDcKR5LcJ9R74F9DtnBou3akOwrAr86de3e0bgZcPoxy4ZlSeWBpzrChDxrLX6gX
	 m4Ef1ggrQUyoCF3b5clUoOEn4VT2FLDAh6Jc4IvWmVDzA48Pvgn0Aa52MPUthxU5z74oe
	 hX0k0+I1Hyfdc84WVLdcd9n5AZ5CY9m+2ECx/yfwbnWQ3MYD8NFrF0m/pCHGdPJEjxrtc
	 NtDNLKJ0s/XmIpIAv8Bam5DIiEm3dTq9lYEnLEKe19oVptFiDkpeF5drtlwpQddNWT0yX
	 b8qfkrtomMiI4ykZW08/MIRKVMVcxJgNMC3MBK874VpS1DrhZ9u4XA2TK6AvkKNGS0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQKCFgHt6j/n8hxTvBfh4+gfebmZJ6qV6ecxFk/gJ68=;
	b=NyaFIuYx3pwNGqPeXMmw/4JbWFo09YDHuhGwdOy1nRKT48Cgj4BSBuwhvpWxpVdKqIkL
	 aq6DaEbokNlUFYFHInGpT4dh16qCQkqBRtYTj8VpYmp58DeXTwgsC46xL4wxdzX3mHnQX
	 wcCLqHthjVWdNy+qjlAmAHxXooj8VVioGPkuhzOi1urvroj+ZQrJLx5aa0QQeh05pwG2w
	 b3sF9UqiMTOUL+/sz3u7wdqGHmW9ilwnuiIwMQ9tg+yi0FOEmokDcrDABwVLnF5uMuLkh
	 8muyQlU8xL8irFWYlAhU8dsSBtGO/y3rqk9ugk4aytkj7y5rGZ8Jd0ZlifHRYSCdqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JY4CS/wr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBBE606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY4CS/wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6893B1F0092B;
	Thu, 10 Dec 2026 12:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906211;
	bh=KQKCFgHt6j/n8hxTvBfh4+gfebmZJ6qV6ecxFk/gJ68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JY4CS/wr6Oun0dxtJK5puj3pDE1A7zGsCk++6Ojk/iggFUOtVIdDhBRuvu5u9/Npd
	 y+Baymh/na2NegJe6xNxx+zNYmsnY86/eeyl4gCsBgNWzKgcDjvwV9uhzO20pwALgJ
	 kxCLejNI4RqzjhuFaOx58U0RzjsJHJWPx5CTHgjiog/oBpc2XJaEFjSRS0wyM94VfK
	 kCXWsd+mkFTueg92Gko5bhko3+9Hh34SEOz5ehbj8km/T+LWG3SnTxSCjXoVM5OL/p
	 UTx9d+aBcm2RBEVVgny7+Q9d09ypUVNbyV2Yx49sG8nhOkr+N/XVtMrbrsWfrFETTs
	 AQ6jVFQxoViLQ==
Message-ID: <sashiko-outbox-261060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] s390: Re-enable
 ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Arnd Bergmann" <arnd@arndb.de>, kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261210115613.2684136-8-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 12:36:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
  after crdte/cspg
--

commit c91886297d70d1f258d3938885b0f8c74d74a0f5
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
implements vmemmap_update_pte() and vmemmap_update_pmd() using
ptep_replace_kernel() and pmdp_replace_kernel().

> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgta=
ble.h
> index f7ebe667b9c62..e16be3c55a6a4 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -2059,4 +2059,18 @@ extern pte_t *vmem_get_alloc_pte(unsigned long add=
r, bool alloc);
>  #define pmd_pgtable(pmd) \
>  	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
> =20
> +#define vmemmap_update_pte vmemmap_update_pte
> +static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, p=
te_t pte)
> +{
> +	ptep_replace_kernel(ptep, pte, addr);
> +}
> +
> +#define vmemmap_update_pmd vmemmap_update_pmd
> +static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, p=
te_t *ptep)
> +{
> +	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
> +
> +	pmdp_replace_kernel(pmdp, pmd, addr);
> +}
> +
>  #endif /* _S390_PAGE_H */

[Severity: Medium]
Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?

Both ptep_replace_kernel() and pmdp_replace_kernel() go through
pgt_replace(), which uses crdte() or cspg() to replace the entry and
synchronously purge stale TLB entries across all CPUs.  Generic HVO still
calls flush_tlb_kernel_range() afterwards in vmemmap_split_pmd() and
vmemmap_remap_range().

On s390, flush_tlb_kernel_range() ignores the range and flushes the entire
kernel address space TLB on all CPUs via __tlb_flush_kernel().  Every
single-folio hugetlb_vmemmap_optimize_folio() or
hugetlb_vmemmap_restore_folio() call hits this path because those callers
do not set VMEMMAP_DEFER_TLB_FLUSH.

When optimizing a 2GB gigantic hugepage whose 32MB vmemmap is still mapped
by 1MB PMDs, vmemmap_split_pmd() runs up to 32 redundant full-kernel TLB
flushes while holding init_mm.page_table_lock, followed by another at the
end of vmemmap_remap_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115613.2684=
136-1-hca@linux.ibm.com?part=3D7
