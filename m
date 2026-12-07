Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675588;
	b=bvvy2m/QLHA43MQQ4MN8zRzx7D7ulhNrHrUfAwyMpzzOK7sM0qj+s0wuqsQOeNtBoxp4
	 qWvgEsfNwxuuvqp6cZVEdcYf/liRpgm+GKXq9QwQmTGi21WnVeihwrUX43sxV05a5mpLA
	 qi8jnAmZs8A+LLQFZcb5D03IhQsWjQiOeNil4kzV63BB5wNBsrkd+6Y8TJswh6+XK9tYN
	 KziKG8hefIQH0r5Ys/tC27in0jptxebYvnypOjOLOMO8Vqa8UjuhjIIF6TSOO/byX2YrG
	 KuHiQ4C/qXfAJIHUPZGhthOycNiXWC+/o0W+uGcMie1yUONMgRnpagxN7BS9Al4zswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kM4MG8ojC8N/Co/JjA/9aJZlu2ap1pcpV1akbY0eWLc=;
	b=LDabHFrRYa6X+2V0Cu51zf4Xc+qkqU4yM0pqbibHKFtXa2+iiO7Qi91G5pccagrspyuR
	 vCvFRy4YV0udEpusyBJXrR6AkJppztzQxOqnCxjKlOB895GyG8d8dyUTmY2eMGxQNYj+d
	 RZSchtukwAT0i4yPrJ77p9MsfMrKcI25zj7OPuH/DjQZEWxZdfKhD1ADlGbvBZ/daPOu2
	 iRSvi7Fy+yrhn1D6pgGMDsogLY/EJVcfhdy//CkND0YNXaCyd9D9GzAy726r8kp41SEYt
	 pbICKcPEJ4QNzZFjGwwAdP5X0l3TBByWIvDU6bQGY/LN+I2L8kKBxGR94+FUvmJFWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij5PhOef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD45C606A685
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 20:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij5PhOef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF281F0093B;
	Mon,  7 Dec 2026 20:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675588;
	bh=kM4MG8ojC8N/Co/JjA/9aJZlu2ap1pcpV1akbY0eWLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ij5PhOefUw5Sy2/R9tFL5KQqeHJY6EjGL53jfy4UZJ80zZxsaodiIgJQ2VTowZMOn
	 md2Gv1uHIItUMHRiGWmAChNWTJ4Rah0PMyMriWhRJTU/5dE1oGJPZ2ieoMGPsB4mtM
	 M00aIzUDYx6wS4jvCqqw16rIwDHz3ulKQd6yi1sVfuFW2T10otZgOeIxr+JxlICc3P
	 BSXjKideE08XJ5dLhvIW0qOdtDovzXvw1K2EWUmFCERRrIkuPk2H4hq2RVTfBfsqw5
	 f1Cx/X5ATZewgNr8sGglm1y45trmkZDyTDu9L9h+dWGtBOSKHwFaYQDLVfINH3CxHt
	 Wguxd5tkisugA==
Message-ID: <sashiko-outbox-255026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/19] s390/pageattr: Collapse kernel mappings after
 changing page attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-16-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-16-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:33:08 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] s390/pageattr: collapse_pmd_page() races with lockless
  __vmalloc_to_page()
- [Medium] s390/pageattr: UAF racing collapse_pmd_page() free with
  vmalloc_to_page()
--

commit 8d967a00ba50128c360e0a458ab17ab6799dd0dd
Author: Heiko Carstens <hca@linux.ibm.com>

s390/pageattr: Collapse kernel mappings after changing page attributes

This commit collapses 4KB page tables into 1MB PMD mappings (and 1MB
mappings into 2GB PUD mappings) after a successful set_memory_rox(),
leaving direct map aliases and _PAGE_KERNEL_4K mappings untouched.

> diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
> index 53c50b8d91cc7..3f4b05eda0ffa 100644
> --- a/arch/s390/mm/pageattr.c
> +++ b/arch/s390/mm/pageattr.c
> @@ -389,6 +389,119 @@ static int change_page_attr(unsigned long addr, uns=
igned long end,

[ ... ]

> +static bool collapse_pmd_page(pmd_t *pmdp, unsigned long addr)
> +{

[ ... ]

> +	new =3D __pmd(pa | prot);
> +	old =3D pmdp_replace_kernel(pmdp, new, addr);
> +	vmem_pte_free((unsigned long *)pmd_deref(old));
> +	update_direct_map_count(addr, PG_DIRECT_MAP_4K, -PTRS_PER_PTE);
> +	update_direct_map_count(addr, PG_DIRECT_MAP_1M, 1);
> +	return true;
> +}

[Severity: Medium]
Can collapse_pmd_page() race with lockless __vmalloc_to_page() walks?

__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
over MODULES_VADDR..MODULES_END call vread_iter() -> aligned_vread_iter()
-> vmalloc_to_page() under vn->busy.lock without taking init_mm.mmap_lock.
Because set_memory_rox() runs on already-initialized module and execmem
mappings where VM_UNINITIALIZED is cleared, vread_iter() does not skip
them.

CPU0 (set_memory_rox)             CPU1 (/proc/kcore)
__set_memory()                    read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)         spin_lock(&vn->busy.lock)
  ...                               aligned_vread_iter()
  collapse_pmd_page()                 __vmalloc_to_page()
                                        pmd_leaf(*pmd) =3D=3D false
                                        ptep =3D pte_offset_kernel(...)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(old_pte_table)
                                        pte =3D ptep_get(ptep)
                                          <-- use-after-free

pmdp_replace_kernel() only flushes hardware TLBs, and vmem_pte_free()
returns the old PTE page synchronously to the page allocator.  CPU1 can
fault on an unmapped page under CONFIG_DEBUG_PAGEALLOC or read reused
memory and pass a bogus struct page pointer to
copy_page_to_iter_nofault().

In addition, if pmdp_replace_kernel() installs the 1MB leaf entry after
CPU1 checks pmd_leaf(*pmd) but before pte_offset_kernel() reloads *pmd,
pmd_deref() masks _SEGMENT_ENTRY_ORIGIN_LARGE and indexes into the 1MB
code frame itself, interpreting executable instructions as a pte_t.

> +static void collapse_pud_page(pud_t *pudp, unsigned long addr)
> +{

[ ... ]

> +	new =3D __pud(pa | prot);
> +	old =3D pudp_replace_kernel(pudp, new, addr);
> +	vmem_crst_free((unsigned long *)pud_deref(old));
> +	update_direct_map_count(addr, PG_DIRECT_MAP_1M, -PTRS_PER_PMD);
> +	update_direct_map_count(addr, PG_DIRECT_MAP_2G, 1);
> +}

[Severity: Medium]
Does vmem_crst_free() here have the same unsynchronized page table
freeing issue against lockless init_mm walkers?

Like vmem_pte_free() in collapse_pmd_page(), vmem_crst_free() frees the
replaced PMD table synchronously via crst_table_free() without waiting
for an RCU grace period, even though callers such as vread_iter() ->
vmalloc_to_page() only hold vn->busy.lock and not init_mm.mmap_lock.

Deferring the replaced page table frees via RCU (e.g., pte_free_defer()
or call_rcu()) avoids the use-after-free against spinlock-protected
walkers, and snapshotting entries with pmdp_get()/pudp_get() in
__vmalloc_to_page() (or synchronizing with init_mm.mmap_lock) prevents
table-to-leaf confusion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D15
