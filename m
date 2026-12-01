Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157840;
	b=q53DsZfc8KhON1F105k3NzH7NccrlqhrPIQ/I7n+rf8Sh9jddvvDVX0eS/sJ42LEfIsv
	 dKPRdmP1RgyDnPrvqdyNo5eC20rXm+UHtyJLq4ou4Vo/u57bEFtdIC8K20gVUdArsawdS
	 FBK2dGIgF6B0TnARlGJmensCuNxoBZRJJuH867OYm8yADoQmZ94NRAzN1jm6opchBsFj5
	 Ow2eqNExMvFifxtmmNNpCljqi2Rk0F8cYB+Z/Gt7Krp5YpcRXjGoviR6iDopq70Hqqet2
	 tHaqgQxdtIFOdDU4qe1ahGiBPaJ4rWvLfK4suaNiudtEg3yn/Qzzf8G0v/nvU6j/gzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
	b=aowtJiVWbt03enac37/OxwnBdJ4OOoNjE7FzftTfL8OFrW1rIf8YsgYyPKWr+m2eDIZe
	 tLrhkK42iWy3fuDG9l4efDnkjVv7V9PGl2YFuXraN+EBtm7XhHIx3k7bj3creBLur4eGV
	 m94A+PdFuYv+UXgvU4HHBBjEj2KzKb9a4fehzYhXOADZkYnaZJQoJijEGjZKgoXDir62v
	 ArzyjH2cPicnOoeD+75ARUOCQwRRfnUuCtFJubMDsH5E6h7BOpCzI3FxxmC3VtocTsoJN
	 L5raY9XhdTBkk+USQZHMe1Wo3FcFBNqsQyYPRZjDnrH9XotDmBb18Coi4H2fC2+fVeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye+WTLcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB059606A320
	for <linux-s390@vger.kernel.org>; Tue,  1 Dec 2026 20:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB059606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye+WTLcp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1524241866b.1
        for <linux-s390@vger.kernel.org>; Tue, 01 Dec 2026 12:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=Rwvf2KiwXtSF53DblSwv5m19ivSia5dAiaBRgJ7chcvJTP4PMdcf2ZjKlGd+hfR6BA
         qjSXAJ/uKiRY/L/6R7oaTlBCkJsexsafYmA+N6Dj24rBDJJMpWxK58iJZRaJbXsZwqOT
         MJKiKHGnSfjPxMNjmZXViaCq1pLb/KXfheDWoZ89HxSxr+40KbmRsGc7dmPWeiHJVOdb
         CNWNSdEVqxa3TaIyojQc4Uo7kgJtbGZWWIXo5LomLTEXz31Ik1jnRuf60GmtamEfnXOR
         FimtMLTfIZkvoTX6Y43heeI4b5eXY/D7M9ECp3FGtFLLCMV/lYOE6kGxL94ACyvtaL37
         PJGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=t0U+hx47Fahay9kBKyUcKDIYFCpwg/ZEt8y7qSv8H0c=;
        b=iI6GupPNgDktLuNa6tqKakATFMoP5LOXsKSgRvfr/yFc3xDCRhX+caoiFSMMvwOzT0
         oWruhAJg97Xpp254eI20mMwFJ4Yvv4DESAQ7cg39bGgvZNsaqVAtu/8UaZx3tn98Yzqi
         c0tP/DhtZmLYcCux8Jsp9P4DK4BtjpRwT76gkyYclHmgGbBKVGEQ3aJQkTE3iKd3pgWl
         RY2CWt4fzcKlMZJrWzoKZM64vlagEKxcHTu8R82Dyq7AQ6b7lE3BgZ7ImIrBBtCS4OMb
         JmvDrPcmzw8MKMetaaWKG7gU5sxyNeI1ZqAkM8kbFa5Q+ey5h+1P80wnP8YJvmDxmjbk
         KtSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=Ye+WTLcpu+PJRYFo3i9xtNv8Vq0RHSkp345Psoa2YkUbctPtDBF9RWCcntk68pksV9
         XeryuxOO5ilNz65ScrjxIWo/LHPsMP85jsuYbMVr9t8u0CM92I4XJvDTH3TbNKXiGsRe
         5WN+jPOSBsZwbNYd43eGE/Pn7RL3xHr/9fEFmpZ9c8tZoGGHoqc9HHNkMOgg6/P05cU3
         Gs7ozZqNvDmOEmIVZvcjt/4XoMyckr2aP0A2V6dISf8bOQ8OW24YYjTnd4aNky3oWwjv
         m0q7OQW9/TWP3+43h9d3UrYx2SsgvoBdWiqileHJCdzoIQa1GX0q9/rQdQHyVXUX5D7z
         GD/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=ZehBr5KyZuwG9EPKuuNbogLKBRA+wuIRViV2oIv382mZzeqfm5NgA2fHMA38FzKhhl
         Z6yXfHl2hL27EoWOFdv84GsXb9f+qHj6vzsAUuE+3rh+nbpRiK+kVEW2m8YkqKqRtpdj
         e6tijhE54jxETKwt7SvNXa0Ko2bBBDqklgRIhvtJeY1hSe9zMwvmU8D7VP5R2otJ/YTq
         VBSfd0m2IyBHRBFgFD8CUm1nOf4k+1RJN2WRKU+WJwhqjEE5CXhpt0ls+wEqgMMMU5zJ
         x4mNAP2M/Hojg4vgal3DkPTGFumhJ1J2HCxHTxlO/wgPCbiNM6M4Jz7lQVhq/2pTYiAi
         WiAw==
X-Forwarded-Encrypted: i=1; AL+hErGi2V0z+JnteKZvLNlTZgCSHZg4YAkYCc9ffVyrVrAL7dXZ9ZL+lLxhYc+OX6VfwJgow1WqRAHUUQYt@vger.kernel.org
X-Gm-Message-State: APuU4Z8rgC7yRP0yv/APrw0kAxDXSYbRLXyWyFq2UsyYuJRsob8j5QNS
	jyRjRD5gJHAqJS3IbV/PnNZbxoz6QVCASbRTNEA/FaiafSo8xoRD8dTLGPcHKY4da/8oM1PIa/h
	yuOwB4CzKEeI7wR4gOCHKti3zpSmAJno=
X-Gm-Gg: AZFdTZcrbc6zQRcI12gSK4pNg/VebtA8PWl/vFIxXOkDoHD7OWn6P97gs87n2WLqOJS
	9zID9vdmlQYpDjhFw2v5YhMT3zlO5VUs5oQKhXhtTnnlKX+wRKMTdxlbW6ocQmgK+JHapzb3Dts
	PBCDCpnU4Dely2/X0aL550X+4EoHHvtGJ7br2ni3TVXT92sAZabDH8ryBz2Ag3TFEyauoFvPaxZ
	Lb+WFh42HfubvrHZR6oxBTJWpKHc1DpHPRMcL4ECIydByLEBT4qIljXvAbbIKyr2BKDK0dY3Lyi
	vtu5Y5nZr2geDUiLSUWXXLYlUtNmJ3GdNPg8A25pv/ymWTgfcWUfhNLVlSUYTdaa/aUjHoyWGeQ
	prmjjQRFiD7aOeQQNkEkqp9P4NsbR9mr/
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> The core keeps a counter of the direct map entries at every page table
> level. A split moves an entry to the level below and counts a
> direct_map_level2_splits or direct_map_level3_splits event in /proc/vmsta=
t.
> The counters start from what the architecture mapped.
>
> arm64 never counts its linear map, so the core finds no large pages to ta=
ke
> a split from, and the split events stay at zero.
>
> Count the linear map when it is created at boot and on memory hotplug, an=
d
> when memory is removed. map_mem() maps the kernel alias and the KFENCE po=
ol
> before it maps all of memory over them, so only the entries that were emp=
ty
> count. The split of the linear map at boot, when not all CPUs support
> BBML3, bypasses the core, so count its splits as well.
>
> Report the counters in /proc/meminfo.

Hi Mike,

I had been working on this a couple of months ago. Please refer to
this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279=
-1-yang@os.amperecomputing.com/

There are three tricky things for ARM64 if I remember correctly (my
memory is a little vague):
1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
for them too.
2. Memory hotunplug. The current memory hotunplug code doesn't handle
CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
the direct mapping entries.
3. Locking. IIRC, x86 protects the counters update with pgd_lock.
IIUC, ARM64 should need such a lock too.

Anyway I don't think I'm going to have time to work on this. So please
feel free to take the patch.

Thanks,
Yang

>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/arm64/mm/mmu.c      | 28 ++++++++++++++++++++++++++++
>  arch/arm64/mm/pageattr.c | 13 +++++++++++++
>  2 files changed, 41 insertions(+)
>
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 40c5ac95f574..c415b81fb6f3 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -160,9 +160,19 @@ static void init_clear_pgtable(void *table)
>         dsb(ishst);
>  }
>
> +static void linear_map_count(unsigned long addr, enum pgtable_level leve=
l,
> +                            long nr)
> +{
> +       if (__is_lm_address(addr))
> +               direct_map_count_update(level, nr);
> +}
> +
>  static void init_pte(pte_t *ptep, unsigned long addr, unsigned long end,
>                      phys_addr_t phys, pgprot_t prot)
>  {
> +       unsigned long start =3D addr;
> +       long nr =3D 0;
> +
>         do {
>                 pte_t old_pte =3D __ptep_get(ptep);
>
> @@ -179,8 +189,12 @@ static void init_pte(pte_t *ptep, unsigned long addr=
, unsigned long end,
>                 BUG_ON(!pgattr_change_is_safe(pte_val(old_pte),
>                                               pte_val(__ptep_get(ptep))))=
;
>
> +               if (pte_none(old_pte))
> +                       nr++;
>                 phys +=3D PAGE_SIZE;
>         } while (ptep++, addr +=3D PAGE_SIZE, addr !=3D end);
> +
> +       linear_map_count(start, PGTABLE_LEVEL_PTE, nr);
>  }
>
>  static bool pte_range_has_valid_noncont(pte_t *ptep)
> @@ -274,6 +288,9 @@ static int init_pmd(pmd_t *pmdp, unsigned long addr, =
unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pmd_val(old_pmd),
>                                                       READ_ONCE(pmd_val(*=
pmdp))));
> +
> +                       if (pmd_none(old_pmd))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PMD,=
 1);
>                 } else {
>                         int ret;
>
> @@ -410,6 +427,9 @@ static int alloc_init_pud(p4d_t *p4dp, unsigned long =
addr, unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pud_val(old_pud),
>                                                       READ_ONCE(pud_val(*=
pudp))));
> +
> +                       if (pud_none(old_pud))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PUD,=
 1);
>                 } else {
>                         ret =3D alloc_init_cont_pmd(pudp, addr, next, phy=
s, prot,
>                                                   pgtable_alloc, flags);
> @@ -750,6 +770,7 @@ static int split_to_ptes_pud_entry(pud_t *pudp, unsig=
ned long addr,
>                 return -ENOMEM;
>
>         split_pud(pudp, pud, pmdp, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PUD);
>
>         return 0;
>  }
> @@ -771,6 +792,7 @@ static int split_to_ptes_pmd_entry(pmd_t *pmdp, unsig=
ned long addr,
>         if (pmd_cont(pmd))
>                 split_contpmd(pmdp);
>         split_pmd(pmdp, pmd, ptep, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PMD);
>
>         /*
>          * We have split the pmd directly to ptes so there is no need to
> @@ -1424,6 +1446,8 @@ static void unmap_hotplug_pte_range(pmd_t *pmdp, un=
signed long addr,
>                         flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
>                         free_hotplug_page_range(pte_page(pte),
>                                                 PAGE_SIZE, altmap);
> +               } else {
> +                       direct_map_count_update(PGTABLE_LEVEL_PTE, -1);
>                 }
>                 /* unmap_hotplug_range() flushes TLB for !free_mapped */
>         } while (addr +=3D PAGE_SIZE, addr < end);
> @@ -1458,6 +1482,8 @@ static void unmap_hotplug_pmd_range(pud_t *pudp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pmd_page(pmd),
>                                                         PMD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PMD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> @@ -1489,6 +1515,8 @@ static void unmap_hotplug_pud_range(p4d_t *p4dp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pud_page(pud),
>                                                         PUD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PUD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index a2f5266b77b2..5e6782ef4b6c 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c
> @@ -9,6 +9,7 @@
>  #include <linux/sched.h>
>  #include <linux/vmalloc.h>
>  #include <linux/pageattr.h>
> +#include <linux/proc_fs.h>
>
>  #include <asm/cacheflush.h>
>  #include <asm/pgtable-prot.h>
> @@ -16,6 +17,18 @@
>  #include <asm/tlbflush.h>
>  #include <asm/kfence.h>
>
> +#ifdef CONFIG_PROC_FS
> +void arch_report_meminfo(struct seq_file *m)
> +{
> +       unsigned long levels =3D BIT(PGTABLE_LEVEL_PTE) | BIT(PGTABLE_LEV=
EL_PMD);
> +
> +       if (pud_sect_supported())
> +               levels |=3D BIT(PGTABLE_LEVEL_PUD);
> +
> +       cpa_report_meminfo(m, levels);
> +}
> +#endif
> +
>  void arch_cpa_decode_leaf(struct cpa_leaf *leaf)
>  {
>         enum pgtable_level level =3D leaf->level;
>
> --
> 2.53.0
>
>
