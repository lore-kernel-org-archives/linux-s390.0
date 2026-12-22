Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936276;
	b=z2aM6JwJLTOuLEomrT1z4Kln2d25bYDRHiuooznaLTVnFko5Qj/Bemgol2pTC6j7a+Xs
	 3s0RkQUEhmQjDbz/4Oaih0iqPMP/7naKZH+gHn8S9vx+jccmzkRxglhUXqeUwoLy12aSC
	 hq4T7Kzx15bxihX09TKTOZkrRSzhMzwoPdeIwaBoQZyea+y4HYsbfICu4mxf64Dv+YQZs
	 R8uzwOdSpAAALd7swJoW48LWR5f5rsOWm9yrmQ0cPd5+kNZn27L+61EUo9vKeSiWiolHC
	 pNf0B+lYCf/Tij45RTEcswVaFB9xQksqBXd1JevNAg5k3AGW+kwQeS/4rKzITDFzAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sw7I8aASrT3JOmgEGHa8/M9IeO6zboG22zPEvsqGkQc=;
	b=U9A8QOq8WBYj5pWe+EVAVJW0ITDfg1Pavtl1HXtxMIUjSMes+naBkE76kWXYRAtgHL70
	 /w1snF5iDRxdaYkjO2lpUABOLr5sSz7bqN1M//88qZwce1Wcoazvox4d9vwhKQLHwshUR
	 XxDm7H8IWVe/EJEpBAPq3Cl/410JdmEpoj5dfqh6qB89JriWsUZyOkVWSE4pIJ4Gi9bm6
	 xHfSHn4KgGVY7LkdcIANpx76LkveEfZjKQ5KG0z7q4MUbpSX6yocJTn5vn0w6LggEK+M6
	 BNFuP/QwFM/WTBzVcqSKOYw21uAsWOHjEPbtE/MHJkdTxb+ZrI981RzewTfl/jNbtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEOQ1uQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02B3606A333
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 10:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEOQ1uQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBA81F000DA;
	Tue, 22 Dec 2026 10:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936276;
	bh=Sw7I8aASrT3JOmgEGHa8/M9IeO6zboG22zPEvsqGkQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEOQ1uQ9YKljP2/iIfcOlcZM45jkZBz1Bukdprye0ZZD4XkJWLs2JdsvEwgz9N5G8
	 FE+DGoewBe4Uwx3S8Y2o7gzjgrhP+rmMpZMLuc6P9ehNnOeRYTiMl2lg8sW4KR7zDa
	 lagTs8R2RHeaAFpCZMpSfmJS3UH2ORFknwWa3jMlSwpDxsLVLMAxntKjBMza7Zwx8o
	 Fg6uF+4bRmu+uJLwWtfDbaJM0xcFg4vowwWzw3jibd6jP1vd9BaGy7UCQUOyu85ND/
	 hvEsPpMyjAOcS3GuvKpRyUaCQHwKbtWX4s5irXlKqzvEaNGr10aXZ+r3Xkq8qtvOQJ
	 XdmL0BTNvaA5A==
Message-ID: <sashiko-outbox-284167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] mm/debug_vm_pgtable: add pud_protnone_tests()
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
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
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
Date: Tue, 22 Dec 2026 10:44:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing pud_protnone documentation in
  arch_pgtable_helpers.rst
--

commit c65b21a65db597929c600a5fcc0209098ad6622d
Author: Pavee Zheng <pavee.zheng@gmail.com>

mm/debug_vm_pgtable: add pud_protnone_tests()

This commit adds pud_protnone_tests() to mm/debug_vm_pgtable.c to check
that a PROT_NONE huge PUD entry satisfies pud_protnone(), pud_present(),
and pud_leaf().

> diff --git a/mm/debug_vm_pgtable.c b/mm/debug_vm_pgtable.c
> index 2875fd22d7bb0..403894df1c286 100644
> --- a/mm/debug_vm_pgtable.c
> +++ b/mm/debug_vm_pgtable.c
> @@ -696,8 +696,30 @@ static void __init pmd_protnone_tests(struct pgtable=
_debug_args *args)
>  	WARN_ON(!pmd_protnone(pmd));
>  	WARN_ON(!pmd_present(pmd));
>  }
> +
> +#ifdef CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD
> +static void __init pud_protnone_tests(struct pgtable_debug_args *args)
> +{
> +	pud_t pud;
> +
> +	if (!IS_ENABLED(CONFIG_ARCH_HAS_PTE_PROTNONE))
> +		return;
> +
> +	if (!has_transparent_pud_hugepage())
> +		return;
> +
> +	pr_debug("Validating PUD protnone\n");
> +	pud =3D pud_mkhuge(pfn_pud(args->fixed_pud_pfn, args->page_prot_none));
> +	WARN_ON(!pud_protnone(pud));
> +	WARN_ON(!pud_present(pud));
> +	WARN_ON(!pud_leaf(pud));
> +}

[Severity: Low]
Should this also add a pud_protnone entry to the PUD Page Table Helpers
table in Documentation/mm/arch_pgtable_helpers.rst?

Both mm/debug_vm_pgtable.c and Documentation/mm/arch_pgtable_helpers.rst
state that changes to the tests and the documentation must be kept in
sync, and the PTE and PMD tables already document pte_protnone and
pmd_protnone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D5
