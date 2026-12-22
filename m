Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936271;
	b=Aop2VQaflBSCPT4x1eJ1L8aHIm3qv7fBOF/07AaC/Jy/HHbC6C+uichpgX3x+LAl7vdD
	 YHc09NtLGYMmtUk9Ilqq+nDYN2uJ/Gd6DNMTZD++Z0cqmg/S0yMCMaAaYRsNQDG6Lt3pk
	 UnVmqjAhDjb292mWrrLDC4E8GOgRiCrTqvvHJrsxMvEqGQ4fK1PAt2qeip0wBSDY9274j
	 YXcsgD/isO2xtTrR9z7G5BsX2eXLB67vzxBh4E8v7xCSYRvsxO/Wprld2XEkT4Sfokwep
	 I59IgBSUt1za5VGkctLYOmIlgZgpWcqL2SLELVSB21SlPca1Xe6LkmE/qGIfcHKQsBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h/rdpGDV52ZLKmlmbWyae2wanELBz1mIO/5P/txuSsA=;
	b=UOnx4OV6e+ZJX66AH8pDIkEqGqwR7Js/7kD2I8Qw9NoS4ROWRdvIvWRpaeMn4xKitqM4
	 7LtbxRm1KR/MkxjO/Hg4fasUARZhpGqkfev7CgNGyWBTkUHAi09k8Wt4I8esp8bkhO5Xg
	 Vo7qYuUI+a0iXA1tJAhcWy8voESHGGoTR2YV8Y+yQjwnl/qK+0aDrduZdiEAZ7rzG+lRn
	 Dir7jj0Rpo2hkU/KqH0qSsbC2axhLpOB9IyjS4mZVgcEXO9deWyoC0zqQq9sO8JM3IIyo
	 0rhL1eJWsXe7mxynNbDH0Q4iOyZWZmLH9fsd++ScehPjuYDF7fz9Gud4pj42bv3qJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJKS0tbY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BCB606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 10:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJKS0tbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2CA1F000D9;
	Tue, 22 Dec 2026 10:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936271;
	bh=h/rdpGDV52ZLKmlmbWyae2wanELBz1mIO/5P/txuSsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJKS0tbYgFZ0EHJWv6pnhqpJvaAQsJy+lOlxOqvT/Vfy/MwvB3W6Rmh/X9qqJg9Ln
	 tnSNRPszVOZ2Rdk0h3lakRIyMoGfx2gZOU2x+Jn02fTCp9mXljVf8pwXW2r8jvpUyb
	 N/ku/Xe+AQ3XFSRFm34y+WTmjDN7KK4gn1W2R747CVE/A83+Ei3U9r+AX0SGjFyc4j
	 2U9/+pAglISaAxhQ3ya4w7GsOZJIctDdD4F9tP8r0qnTaW52Yi0H6XaTgJO2Veor+V
	 W+IKhr5uqBxZRDLL0L9uLG0CKfT82WNKIrZS2jdT0pzTOAxz+2TO+tWdQVrfLfIo1I
	 j73YF0P1ICZbw==
Message-ID: <sashiko-outbox-284166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] riscv: mm: treat PROT_NONE PUD entries as present
 in pud_present()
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
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-4-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-4-ad2d165c88a4@gmail.com>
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
Date: Tue, 22 Dec 2026 10:44:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: follow_pfnmap_start() bypasses PROT_NONE on 1 GiB PUD
  leaves
--

commit 13491171cc9c66252ef938a6b301254bd411d257
Author: Pavee Zheng <pavee.zheng@gmail.com>

riscv: mm: treat PROT_NONE PUD entries as present in pud_present()

This patch includes _PAGE_PROT_NONE in riscv64's pud_present() so that
PROT_NONE 1 GiB HugeTLB and huge PUD leaf entries are treated as present.

> diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm=
/pgtable-64.h
> index eb7708e35cf92..7b8ea0b6a79f5 100644
> --- a/arch/riscv/include/asm/pgtable-64.h
> +++ b/arch/riscv/include/asm/pgtable-64.h
> @@ -210,7 +210,7 @@ static inline u64 riscv_page_io(void)
> =20
>  static inline int pud_present(pud_t pud)
>  {
> -	return (pud_val(pud) & _PAGE_PRESENT);
> +	return (pud_val(pud) & (_PAGE_PRESENT | _PAGE_PROT_NONE));
>  }
> =20
>  static inline int pud_none(pud_t pud)

[Severity: High]
Does making pud_present() return true for _PAGE_PROT_NONE cause
follow_pfnmap_start() to bypass PROT_NONE on 1 GiB VM_PFNMAP PUD leaves?

In mm/memory.c:follow_pfnmap_start(), the pud_leaf() branch never checks
pud_protnone().  Previously on riscv64, pud_present() returned 0 for
PAGE_NONE, so follow_pfnmap_start() failed and callers fell back to
fixup_user_fault(), which rejected the PROT_NONE VMA.

Now follow_pfnmap_start() succeeds on a 1 GiB MMIO BAR revoked with
mprotect(PROT_NONE) and returns its PFN with a PAGE_NONE pgprot.  Because
hva_to_pfn() -> hva_to_pfn_remapped() skips VM_READ checks on VM_PFNMAP
VMAs, a KVM guest read fault can map the revoked 1 GiB BAR as readable.

In addition, generic_access_phys() passes the non-present PAGE_NONE pgprot
to ioremap_prot() and faults in memcpy_fromio().  Should
follow_pfnmap_start() reject pud_protnone(pud) before setting up the
pfnmap args?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D4
