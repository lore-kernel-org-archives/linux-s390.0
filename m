Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678892;
	b=MTOTJ+QhXVnH768QSvXDhhIwSewdyNC/wEW8uaSIYMBJpZDEcmg2zFi239Uahi+dWEf+
	 B1UjqcLEPfiDxKFtrRYZXJNC8wlDgm7skrei+TzYxXPF4s1U700QvzTjePVQCBqKuaiWv
	 fMAE3oi9Ldtes+CHNkOUT70flQmOcDbpOnu4vqfSiRp0cdLXNBHscpBh0LM6EU6PC0Jjt
	 d/NDa+HRK/3Wd3aCpice0Oyrk/zRa8qRcMSDwmy1/sxS1uwL+wqyzq1XbIpUTy/K/BfvF
	 yc9laJ4Nj4MLp2cayKHw7ijfla4CVWLOPiI9u7uXFDKKLg2whL+NGxVvRSPj4P4M5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C77hzpdbs16gqu2Rv7qEflkZlUxUQ1oBmbLnuF0kEnY=;
	b=Tqhi07+pPNqPWpJyCPrJT4SpjeGF9xmBqd2R562PxvWCBeT3hTuxVpKuwUNBdcfKd9DT
	 BRmo3rGyDMMd2HyogSoHLb81FS/+6xinchpyCAjDR02Fht3SgZkoAeFlWwoA6q0Hc5dep
	 l+Ic2bnhZMuFX9c9jFvkwIrAbOELnwz2Njx0te4OFA9mvD7g/7K3W34FRXaIoVvT0Pbci
	 sIyYGjwPXryItPUVtVZWeyN+rPD3HYiWgjO4i2KWQkVNm7VPFBmELVgthJ1aqU/0FqQil
	 akLJOMXhqfSmf1nzcR7hrF83OsF0xno/R6DgH+FXzry642t19d1Ie62ged+Z4dWOV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8Ndx6wb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA96606A31C
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 21:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8Ndx6wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB161F00936;
	Mon,  7 Dec 2026 21:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678891;
	bh=C77hzpdbs16gqu2Rv7qEflkZlUxUQ1oBmbLnuF0kEnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D8Ndx6wb+de/oAtSkKITVJaVGXOkbSTxzl8SzwTLZmZQXFkv1uukHk3sO+ufbWwFJ
	 zNCu2xkKBKHbJvt7dyVkzo9J7M6R+HDd4sQzukQ8vVjvMIx8I1uhYtvb28PIprVZ08
	 p2NR5vIVOLyajWXpW9a3kiFd3Z/+Z+J3QTbpS2t1MFyjAgnJrpKFkCMmSt+Uz6bLy3
	 Zg9ib/3jPdZ8C4zJILSt7G4vvlt0G0cg4Sk6Rn0WCxd/aWxIcHbjhCc8ViyWktVMP3
	 QdeeqKUS37+0zEi9xHFhOK3D6MEKB2257RGQuZcjr5Rr9rL2Hw/4HKcka9sZ02jPzM
	 oAcWjFoNTb7mA==
Message-ID: <sashiko-outbox-255162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/19] s390/execmem: Select ARCH_HAS_EXECMEM_ROX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-20-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-20-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:28:11 +0000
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

commit 731b8f7c8d688e0cabad1b54384d2f2899c5bcc8
Author: Heiko Carstens <hca@linux.ibm.com>

s390/execmem: Select ARCH_HAS_EXECMEM_ROX

This commit selects ARCH_HAS_EXECMEM_ROX on s390 and enables the execmem
ROX cache for module text, kprobes, and ftrace allocations when EDAT1 is
available.  It also adds execmem_fill_trapping_insns() and defines the
writable EXECMEM_BPF and EXECMEM_MODULE_DATA ranges explicitly.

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
Can enabling EXECMEM_ROX_CACHE trigger a use-after-free of collapsed PTE
pages when /proc/kcore reads module space concurrently with
execmem_restore_rox()?

With EXECMEM_ROX_CACHE enabled on EDAT1 systems, 1MB PMD mappings in
[MODULES_VADDR, MODULES_END) are split into 4KB PTE tables by
execmem_force_rw() and collapsed back into 1MB leaf PMDs by
execmem_restore_rox() -> __set_memory() -> collapse_pmd_page().

collapse_pmd_page() holds only init_mm.mmap_lock and immediately frees
the old PTE page via vmem_pte_free() after pmdp_replace_kernel().
Meanwhile, /proc/kcore registers module space as KCORE_VMALLOC, so
vread_iter() walks it via __vmalloc_to_page() without init_mm.mmap_lock.

CPU0                                    CPU1
read_kcore_iter()                       execmem_restore_rox()
  vread_iter() [vn->busy.lock]            __set_memory() [init_mm.mmap_lock]
    ...                                     collapse_pmd_page()
    __vmalloc_to_page()
      ptep =3D pte_offset_kernel(pmd, ...)
                                              pmdp_replace_kernel(...)
                                              vmem_pte_free(...)
      pte =3D ptep_get(ptep)  <-- use-after-free

Reading the freed PTE page faults immediately under CONFIG_DEBUG_PAGEALLOC,
or can pass a bogus struct page pointer from pte_page(pte) into
copy_page_to_iter_nofault() if the page has been reused.

__vmalloc_to_page() also reads *pmd multiple times without READ_ONCE().
A concurrent collapse can trigger WARN_ON_ONCE(pmd_bad(*pmd)) or make
pte_offset_kernel() index module text as a PTE table; a concurrent split
between pmd_leaf() and pmd_page() can return the new PTE table's page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D19
