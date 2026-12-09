Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783238;
	b=cV/NeidfzxvuQCRtopRg/9sxQS3RKlXDKkgxeLTC6tQjeZWPu/SzKsJ+qDLBU/lFgjJu
	 dOEhGgB7CltVXv5V/mJetpwl8M+27TWSbfnjr73uTFRWIC/gTGERtbOmd89bsc0yzKmKN
	 /5nxzYfMZuMbvffHAeIJW2jFLNVPYSTVqvLU7fztufEsWCYnJy6xZotulSCZomy0dDEmo
	 bBemokmS1ewHNI6hRTpvx1Ap2DOFUyJDszklLLpagYydgOqkLb1xKtu0ffa4RFlzjE4fv
	 vQBBqsCP4XfJW7shgv22DV9dXOZRcOfjX78k787DuqLFOHXsCsGnzbIM4uEhBfrsBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zm1zGYRSHTueQKzoS0SgCRWMgNoW2syTYBiwl6IEOME=;
	b=lFIDmsQiaXpwwJD7DK9OcpU9NPy/1eNrRZeo1Ght9sQf6Paw208iD6HHPH1rZhp/VQWF
	 LvQb6oaJGucy4S5VXeH6BKqpX96kzZ5crawyTtieSos4z64GBYcFGHXWZz6VmJqUho1bY
	 SlA8Rl+rChenM5yO+RbAimkY73X8Ebh1zMoyBy1sr/RBrgIYto5BUXcyQJunVDej811yA
	 ESsH+d5EPdewaJIMSroaIUU/+Qhq8j2MO+S0yLWwcYaGHE5a5E6OAGBSTn5LSViwi2PWm
	 z30cac9XfOLqI0uRtZQXLCab2RIeBpHMLydoFOQQS0xeU3wM9Ofnj6ni1xXJGC1P3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Obmz/ZpT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A554606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 02:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obmz/ZpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9A61F00A04;
	Wed,  9 Dec 2026 02:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783238;
	bh=zm1zGYRSHTueQKzoS0SgCRWMgNoW2syTYBiwl6IEOME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Obmz/ZpTQyZioaobCQOg4qzlQEHPn7pvyEbUDHdSW6Q4Xn2S0xtTC93itNeeqr90Q
	 yjftsZOZC+egM06lclXkhgeUSv6zfSdZ9sxyzmYIZKmKH1IqlYrvrBrRgtASnA2nFM
	 +dBOnisEivxwHgDmLCxAsV9ziWW82YVGP23coBrIlCNCmiWzofCCvzq1HH5oG3rCTI
	 X1Pv1+P8oYzetCuhnUTqxMi8hzTwKOdik+IyiWiAwwI1UH2jucnIeImc/Ax5xmkfmv
	 NeLrx2LostZXM18qFIf4D51BeEMAAl+6W2A2anOKf/sb6prDtu4h6P3yK2Onvqkfp9
	 U3xoHY3ArKD/Q==
Message-ID: <sashiko-outbox-257883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261208133219.1559914-2-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 02:27:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: document locking context for arch_vmemmap_replace_pte() and
  _pmd()
--

commit 516ebddcf0ca81b19e74d12159882e4a56d09676
Author: Heiko Carstens <hca@linux.ibm.com>

mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements

This commit introduces overridable arch_vmemmap_replace_pmd() and
arch_vmemmap_replace_pte() macros in include/linux/pgtable.h and switches
HVO PMD splitting and PTE remapping/restoring to use them.

> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 66d369870a740..654486210ad6c 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, un=
signed long addr,
>  #endif
>  #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
> =20
> +/*
> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are called =
by
> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page table =
entries.
> + *
> + * Architectures that do not permit direct valid-to-valid page table ent=
ry
> + * transitions (e.g. s390) must override these macros to perform the
> + * replacement correctly.
> + */
> +#ifndef arch_vmemmap_replace_pte
> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, add=
r, ptep, pte)
> +#endif
> +
> +#ifndef arch_vmemmap_replace_pmd
> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) pmd_populate_kern=
el(mm, pmdp, ptep)
> +#endif

[Severity: Low]
Should this comment document the locking and execution contexts for
arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

The two hooks have asymmetric locking contracts that differ from
set_ptes() directly above, which requires the caller to hold the page
table lock.

vmemmap_split_pmd() calls arch_vmemmap_replace_pmd() under both
mmap_read_lock(&init_mm) and init_mm.page_table_lock, so overrides run
in atomic context and must not sleep or re-acquire
init_mm.page_table_lock.

vmemmap_remap_pte() and vmemmap_restore_pte() call
arch_vmemmap_replace_pte() via walk_kernel_page_table_range() with only
mmap_read_lock(&init_mm) held and no page table lock, so concurrent HVO
operations can run it in parallel on sibling PTEs in the same page.

Documenting these contracts, and that callers still handle deferred TLB
flushing if an override does not flush implicitly, would help prevent
sleep-in-atomic bugs, deadlocks, or races in future arch overrides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208133219.1559=
914-1-hca@linux.ibm.com?part=3D1
