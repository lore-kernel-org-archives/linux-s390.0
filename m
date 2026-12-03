Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295831;
	b=pdvwPwZwl5qnC/24TrPBRzj7LN0u1/dbkwficFeI3xvlD5RtiUgU0OccQMsrsvKmal33
	 kbo+1junjhpzQIAPGZdmQKPgts02bP8ayJU0J5Fxf7UEFEjF7tF/JK/qOMQN1xZ+BXz+0
	 qmWmJmieh31eBj/DxxliTE3BIzi91wt5gyuXQKAkK1Zb5hQbcHqK09cwcQSRcXqegigkC
	 z9D1qihbbR8OHTQzePh9fervgD+ssFaCIfbYoQdDU44bSctyZ4JfMwEGPLkFhVDY//uhd
	 9IWMhiodrtkegTnrmGGLIxl2eRJf25dxxvx7dkloSuMe3XwBWiAbTqBxruJ4pMVPo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/WNRiYNBMADFjkfexzcGfsn/dZzkCcL7sZ0dnk53jqA=;
	b=eHAVxamYvf+xAOb4t9sKv5fudPmgi+bNnJ8/h4bMy+BBa5o3m09TmD+jQtVgNzJTxqmy
	 5kKGBoIF2wxKez29Duv1twR9eF57v9XGejAek/8GhzZlloFiM2OeDhDCTNIs5jSJ+5LvA
	 RVBsjwEgzG8vV4luk0y1ukeycH/4SlRzY6ocgI1/vdJYsObVnyFnDkB5ZWsMh/oEfiIUc
	 QriMhtsbgZJR4k/+LO9K7urZXrkDHKPS7mcbL5LEMFvul5yBxy6ef1g0JUyqS7oaN5TUR
	 PoT2lT3FPJKZ/SmG1mRBhiqTHGhFay5nCb1qVtykE95Mrz6yGXxyO6VI6A+/pXlFJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHCgsRBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26249606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 11:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHCgsRBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5C21F000C1;
	Thu,  3 Dec 2026 11:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295830;
	bh=/WNRiYNBMADFjkfexzcGfsn/dZzkCcL7sZ0dnk53jqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MHCgsRBpREwumOpWG/QGHYwGJdYBHjT3WOunZcpu0FZZmFCzDtRjcCmMBwWlImNPo
	 zvOT5SNNqhQoc2M03aZgxDG7nrj8Ed/dtMH/wRXcQV/Dsdl28U58QPuAV8Or9PYyeE
	 lo2pFfV4ETvYvzdqQKOOeDL39p9LgFHZ/XmJPYQkISo82R+lqnq+tWaMCG6ZqmYmJ7
	 QKUXDBi08e8cCmeJ8i+wxWnVckMTm/D9OmwH8VEdLF8JYpt1NBgYBBCYrL/qEiRZGh
	 1trtmqpTugZKkajhgT+0l5YG2syzsXxaDX8R75z5MRiIbTPExqjLttKRFlK82ge0fq
	 ejbfvIr0QuehA==
Message-ID: <sashiko-outbox-247640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/17] s390/mm: Implement HAVE_ARCH_HUGE_VMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203103345.1206548-7-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
 <20261203103345.1206548-7-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 11:03:50 +0000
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
- [Medium] s390/mm: pmd_pfn() and pud_pfn() corrupt huge PCI MIO
  physical addresses
--

commit b614d2b3a4e7719aa09a492c3e0cd3673b3dea6f
Author: Heiko Carstens <hca@linux.ibm.com>

s390/mm: Implement HAVE_ARCH_HUGE_VMAP

This commit selects HAVE_ARCH_HUGE_VMAP on s390 and implements the huge
P4D, PUD, and PMD set, clear, and page-table-free helpers for vmap() and
ioremap().

> diff --git a/arch/s390/mm/pgtable.c b/arch/s390/mm/pgtable.c
> index da076928b63ba..0cb65f1475ce6 100644
> --- a/arch/s390/mm/pgtable.c
> +++ b/arch/s390/mm/pgtable.c
> @@ -353,3 +353,84 @@ pgtable_t pgtable_trans_huge_withdraw(struct mm_stru=
ct *mm, pmd_t *pmdp)
[ ... ]
> +int pud_set_huge(pud_t *pudp, phys_addr_t addr, pgprot_t prot)
> +{
> +	unsigned long val, pte_prot;
> +
> +	pte_prot =3D pgprot_val(prot);
> +	val =3D pgprot_val((pte_prot & _PAGE_PROTECT) ? REGION3_KERNEL_RO : REG=
ION3_KERNEL);
> +	if (!(pte_prot & _PAGE_NOEXEC))
> +		val &=3D ~_REGION_ENTRY_NOEXEC;
> +	val |=3D pte_prot & mio_wb_bit_mask;
> +	set_pud(pudp, __pud(addr | val));
> +	return 1;
> +}
[ ... ]
> +int pmd_set_huge(pmd_t *pmdp, phys_addr_t addr, pgprot_t prot)
> +{
> +	unsigned long val, pte_prot;
> +
> +	pte_prot =3D pgprot_val(prot);
> +	val =3D pgprot_val((pte_prot & _PAGE_PROTECT) ? SEGMENT_KERNEL_RO : SEG=
MENT_KERNEL);
> +	if (!(pte_prot & _PAGE_NOEXEC))
> +		val &=3D ~_SEGMENT_ENTRY_NOEXEC;
> +	val |=3D pte_prot & mio_wb_bit_mask;
> +	set_pmd(pmdp, __pmd(addr | val));
> +	return 1;
> +}

[Severity: Medium]
Can installing PCI MIO addresses here cause pmd_pfn() and pud_pfn() to
return corrupted PFNs?

pud_set_huge() and pmd_set_huge() let ioremap_wc() and pci_iomap_wc() map
huge leaf entries with PCI MIO addresses and mio_wb_bit_mask, which can
reach or exceed __kaslr_offset.  In arch/s390/include/asm/pgtable.h,
pmd_pfn() and pud_pfn() round-trip the address through __va() and __pa().

For any x >=3D __kaslr_offset, __pa_nodebug() takes the kernel-image branch
(x - __kaslr_offset + __kaslr_offset_phys) instead of subtracting
__identity_base.  When set_memory_*() splits a huge MIO mapping,
split_pmd_page() and split_pud_page() then install wrong physical addresses.

Under CONFIG_KASAN and CONFIG_DEBUG_VIRTUAL, ptdump_pud_entry() and
ptdump_pmd_entry() also call pud_page()/pmd_page() before pud_leaf()/
pmd_leaf(), risking a VIRTUAL_BUG_ON() panic in __phys_addr() if __va(phys)
falls in [VMALLOC_START, MODULES_END).

Masking and shifting the entry value directly in pmd_pfn() and pud_pfn(),
matching pgd_pfn(), p4d_pfn(), and pte_pfn(), avoids the round-trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203103345.1206=
548-1-hca@linux.ibm.com?part=3D6
