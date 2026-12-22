Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936269;
	b=07QaCPc/MNHtpcSSUHrV1SYwpZaKIDL7JROsQ8cmGzJuPGnCUc1OndxeXh/+eIOVsFxX
	 83rOQojb2WfKA4kIsRImuU4tZ722OZ4Bqlc5rp+KD+3/ujDhjNW9tOyll2dLbLxb9lt21
	 jeOlvvLRtFSb06MJbg/EHvPNFnGkouZPDtyY4R8jcifMBtu48sT/zLtAXCF3UNsjEuYO1
	 C8TczcAS++Zd8g6u4NBvvFFtoFXejvuXSFBp2cWh5nec+gDye98vcx1V7KMdYd8Rica18
	 LmOQz76wBhYAuHL4X6zkXTlrFro9LBTo8BW38ilCFLM0xy56tb+EoA2tDFD5U/y42aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lFg2QmwK08JUnT1tyIdeOxf8ix/ET3AHquLb5Y+Mu0Q=;
	b=4oU8vyB8oJbAIH8uKBt+hTxS5+mSUfhqNzyByLWksoVLjBF7z+hJxeyJLoZMt851fbPe
	 7QPC8cJxkZCk+Es9KK/dF0XfzxZaK6uSh5qnBqsZXSkdqSIgeuMYlNAQGCuJ3FaJW0uXK
	 Q1kIBo8cxfISqDLLiJeTCoL5028m2VQFSkMfSMAf9eJQm0fiAkm0Fd9HOttpZZ6icQWIw
	 d8ldT5f3B4tlsAKprOsS2InWQHyF+NrTfmRcAL1KIoQekTX+lIDnoqmMnzXAhUzrjuS69
	 WCQ5KmeSz0mU5TD3ri/Yltp9l7oRbFOWnO0uPa4KhVhWvveGN7MojUiTUYg8J35AwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfSnMqde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B3606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 10:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfSnMqde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588A71F000DB;
	Tue, 22 Dec 2026 10:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936269;
	bh=lFg2QmwK08JUnT1tyIdeOxf8ix/ET3AHquLb5Y+Mu0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bfSnMqdey+qeGZ+2jCIotbjDyYyXiRHS/PDxG/tUmPJVBDzEkP/8kI6ZP1SJDu5Pc
	 +OEmDXj7ZxpAUG+TIwxGoJLJxQmOtRDAuqJhVU+eADjrbwNF7GUr5bv3nd4gvhzNOQ
	 +K6IsnC1s8CvFD6ybsB2ZYP6AFp7FxYkzE19PwnNGD0ghQwtUP34eQrwwlCpmokh1E
	 14I/XI/y+dAoCllT38yR2/9QrGc7yobBEMk6vMCBzBESTYLRv4UTMXr2f4EkVXFJ01
	 4CL966o5B0xU93e1Zw0TweSch3u1Pe2Sg1l1+ueIEvo5ZaOPwjOCSG1gg4Q2G1sWvB
	 R07ZGlQJEF92A==
Message-ID: <sashiko-outbox-284165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] x86/mm: treat PROT_NONE PUD entries as present in
 pud_present()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Guillaume
 Morin" <guillaume@morinfr.org>, "Anshuman Khandual" <anshuman.khandual@arm.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Martin
 Schwidefsky" <schwidefsky@de.ibm.com>, "Arnd Bergmann" <arnd@arndb.de>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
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
Date: Tue, 22 Dec 2026 10:44:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: follow_pfnmap_start() exposes PROT_NONE 1 GiB PUDs on x86
--

commit c853f1672dfbb5ab5251bd6e292d91c43e892a60
Author: Pavee Zheng <pavee.zheng@gmail.com>

x86/mm: treat PROT_NONE PUD entries as present in pud_present()

This commit updates x86's pud_present() to test _PAGE_PROTNONE in addition
to _PAGE_PRESENT so that PROT_NONE PUD leaf entries are treated as present.

> diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtabl=
e.h
> index c321dc41aedd4..526d32b697889 100644
> --- a/arch/x86/include/asm/pgtable.h
> +++ b/arch/x86/include/asm/pgtable.h
> @@ -1054,7 +1054,7 @@ static inline int pud_none(pud_t pud)
> =20
>  static inline int pud_present(pud_t pud)
>  {
> -	return pud_flags(pud) & _PAGE_PRESENT;
> +	return pud_flags(pud) & (_PAGE_PRESENT | _PAGE_PROTNONE);
>  }
> =20
>  static inline pmd_t *pud_pgtable(pud_t pud)

[Severity: High]
Does this allow follow_pfnmap_start() to expose PROT_NONE 1 GiB PFNMAP PUD
leaves on x86?

When a 1 GiB VM_IO | VM_PFNMAP mapping (such as a passed-through PCI BAR
installed via vmf_insert_pfn_pud()) is revoked with mprotect(PROT_NONE) on
a non-L1TF x86_64 host, change_huge_pud() installs a PUD leaf with
_PAGE_PROTNONE set and _PAGE_PRESENT clear.

With pud_present() returning true for _PAGE_PROTNONE, follow_pfnmap_start()
accepts that leaf because it checks pud_present() and pud_leaf() without
checking pud_protnone().

On a KVM guest read fault, hva_to_pfn_remapped() then skips
fixup_user_fault() and returns the physical PFN, while
host_pfn_mapping_level() returns PG_LEVEL_1G.  This regression lets a guest
map and read the 1 GiB host MMIO range after mprotect(PROT_NONE).

Should follow_pfnmap_start() and host_pfn_mapping_level() reject
pud_protnone() entries before pud_present() includes _PAGE_PROTNONE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D3
