Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584222;
	b=bzS+VsIALiExXn+xSa4OnKoQ6hAfw9VGCIT1F3fX53GMUrArxuMvB9y1XjJm1+Yh4LES
	 gGCiA4aIrDTiKSKOr72p4NfL2doq6UkWC8kP4HpqA9EfhQMm8Dp4MFH3ryK48bThjhq8R
	 q4wfyFYBSxftRkgR+0G2WldAlAdHxBQA5DuVEbXYt2kGfyeOIP7iULNd/Cbd7sOFoMOAb
	 cg1Vv95xiInyU7mBFp1sipMZYy6PEpuzuN/kvTpUrTPEhtSZh/k2iO5a9wJ4xDdkXKYTM
	 tBo/2EciAXm1O4y/TA/f28RcW3cOxb11BML+V3Xxu/PYN8AV/AVHvqqpgT31b1jNfsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WHS4bGJMx1EkULwcsF6GwN7G3OSG1LAazBBi3Qgwidg=;
	b=NUubhaJnCQ0Idztpmj3JiOlo1OfZZnPpepYBONdZ9DYjGTRwS3T6suXH2TV48oc9qdSc
	 BmuQicjHvexcNKUpSzh1RKlptzPcbukoB9Ufeyb3/WijZF8DPLcwtIW2v87upxc64CoBu
	 cXCy8JR2oiGMpcqOJMXn4csrhzBcAqKEftr/WchWSTO3nywomHp9PFYav9c6N9Arb+fNE
	 l60Z7VX/CE6nZDXzzRFn87IRzyVKDd9JwHH7atlI+GNxuuKAsgltf1XDlO9liDIbaOHp7
	 VdwHh2KaGdC2xsZletBy9j0ctfQujoqZ4XcK+cB7n7eNe4INPsX64Qi0IrobftDdP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP5OOErw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC082606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 19:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP5OOErw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE741F0093B;
	Sun,  6 Dec 2026 19:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584222;
	bh=WHS4bGJMx1EkULwcsF6GwN7G3OSG1LAazBBi3Qgwidg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KP5OOErwYKT9+6kKi62yQf++nuCsuuShzNOVQZpSBkmJ9E53I2Mmc8iDue3+VAt42
	 I4pncqZqIJ7njRB3WN38YOegp7izAFheoyeEi+d4aB5ym3jc+a9R+hDSJ6q/j4wRyp
	 tupulxwdjhewzJfGKXk/Mf8ZPaHpkuleyrtzQnkotx7XLXXkWnFaAxA0qMA1WTotyl
	 LFT326+P3jmcE30Xt+EJxQSKpEXFOpcf5CMQnKuuQN22l6Zp5dHCrbHiO/poP7uuLt
	 lc1ojTe0JKBaZ3u0Ki7wL1jPXEJSasFmYOOFf+tV+7gBbDaFJFHGu0BfL27JtP+Soi
	 vwizgwIMvufvg==
Message-ID: <sashiko-outbox-252756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/20] s390/execmem: Select ARCH_HAS_EXECMEM_ROX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-21-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-21-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:10:21 +0000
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
- [Medium] s390/mm: UAF and torn-PMD race between collapse_pmd_page()
  and vread_iter()
--

commit 65d8f54160c76eb40b0fc181acd629213b9e0162
Author: Heiko Carstens <hca@linux.ibm.com>

s390/execmem: Select ARCH_HAS_EXECMEM_ROX

This commit selects ARCH_HAS_EXECMEM_ROX on s390 and enables
EXECMEM_ROX_CACHE for module text, kprobes, and ftrace when EDAT1 is
available, while keeping EXECMEM_BPF and EXECMEM_MODULE_DATA writable.

> diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
> index 0cac76ddb700b..139ca6461fc81 100644
> --- a/arch/s390/mm/init.c
> +++ b/arch/s390/mm/init.c
> @@ -312,39 +312,70 @@ void arch_remove_memory(u64 start, u64 size, struct=
 vmem_altmap *altmap)
[ ... ]
>  struct execmem_info __init *execmem_arch_setup(void)
>  {
>  	unsigned long module_load_offset =3D 0;
> +	enum execmem_range_flags flags;
>  	unsigned long start;
> +	pgprot_t pgprot;
> =20
>  	if (kaslr_enabled())
>  		module_load_offset =3D get_random_u32_inclusive(1, 1024) * PAGE_SIZE;
> =20
>  	start =3D MODULES_VADDR + module_load_offset;
> =20
> +	if (IS_ENABLED(CONFIG_ARCH_HAS_EXECMEM_ROX) && cpu_has_edat1()) {
> +		pgprot =3D PAGE_KERNEL_ROX;
> +		flags =3D EXECMEM_KASAN_SHADOW | EXECMEM_ROX_CACHE;
> +	} else {
> +		pgprot =3D PAGE_KERNEL;
> +		flags =3D EXECMEM_KASAN_SHADOW;
> +	}

[Severity: Medium]
Can enabling EXECMEM_ROX_CACHE race with /proc/kcore readers and cause a
use-after-free of PTE page tables in __vmalloc_to_page()?

With EXECMEM_ROX_CACHE enabled, 1MB PMD mappings in
[MODULES_VADDR, MODULES_END) are repeatedly split into 4KB PTEs by
execmem_force_rw() and collapsed back into 1MB PMD leaves by
execmem_restore_rox() -> set_memory_rox() -> collapse_pmd_page().

collapse_pmd_page() holds mmap_write_lock(&init_mm) and frees the old
PTE table immediately via vmem_pte_free() after pmdp_replace_kernel().
Reading /proc/kcore over the module range calls vread_iter() ->
__vmalloc_to_page(), which walks the page tables without init_mm.mmap_lock.

CPU0                                CPU1
read_kcore_iter()
  vread_iter()
    aligned_vread_iter()
      __vmalloc_to_page()
        ptep =3D pte_offset_kernel()
                                    execmem_restore_rox()
                                      set_memory_rox()
                                        collapse_pmd_page()
                                          pmdp_replace_kernel()
                                          vmem_pte_free()
        pte =3D ptep_get(ptep)        <-- use-after-free

If the freed PTE page is reused with _PAGE_INVALID clear, pte_present()
succeeds and __vmalloc_to_page() returns a bogus struct page pointer to
copy_page_to_iter_nofault(), causing a kernel oops or corrupted
/proc/kcore reads.

__vmalloc_to_page() also reads *pmd multiple times without READ_ONCE();
if *pmd becomes a 1MB leaf before pte_offset_kernel(), pmd_deref(*pmd)
indexes into the module's 1MB code page as if it were a PTE table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D20
