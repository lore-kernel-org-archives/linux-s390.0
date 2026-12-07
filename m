Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666796;
	b=nRqjgt+TK7/lj8bjTLm325cDmO1r770Fil/4pkakDRLeX/KV4SV94UwD2lfKjbgaqIZh
	 30itRzJCZ4yToQWPxQs5PHD9HcCZRI/cHJ6pKcjXCWGiN6x4RqlgVIH8QsaNAvR+7BiKg
	 X3ckoTbfRbHx9DmZ5X6vABfJwRzuOHeGJ77m7yHL78ymTiCvHQ+zuMpXL4XeJF3WCEY2+
	 HzqyFX+qsz8J70Hluk4M9B/CBh9JbnDFF6rwGhcMj2XvuBMfelJwgfi6Ra3Zvyazfc0LH
	 7lviTilvfB/qV/UU+BKu/U7ETe2SN7m2OW6WVCvrQ30Pmwr3OVX6uy2WZdjeVYFJOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=noFWZZX/yP63/2ApxfswTIcgd80F2/+k10EZQ+pm+NE=;
	b=d9NCoiWRYsK2H+6k40Fl6mzATN6m+L/ayXXrsFv/aRghKrikhytcvcqDZwNWfBd9Ft+9
	 gtQSj4aEESf64Z+YbBYbJwU7x1NarTEpz+y92iAMm8bX/j+xiRSoE85japiVf4fn99gyM
	 8Y1SXZ36G9OjcKp3+6SDwRk5x0pTE2KL8szeJUxF+O7tzh107QUwk8T45Yt34jNKu2Q01
	 gkWCetoLR18RakvoRowouwQxLxCg8KRwgJuoD0E1s4C00e1yCmdu4HgC7dgAsWIDfChk/
	 0xpsUgFzG7yeer+kKYgr/PqAadu+JTMRLABgYA/DrQContQG5UczKXB7XIaKa8QfQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpN0McaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95D9606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 18:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpN0McaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E221F00936;
	Mon,  7 Dec 2026 18:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666796;
	bh=noFWZZX/yP63/2ApxfswTIcgd80F2/+k10EZQ+pm+NE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OpN0McaRd/yknpL8IKLZD8XuY5CpYPP82ru7ATAQNaC4bJvxsGiGr4orPNy5xqzyh
	 92/Vy0W4hAxTeio1lH5+i2vuFWSRS1LGlZUXW2OfKnRVzvyAjQJLzFHiV02gzSNMOW
	 9So69+A68vcZ9AyuASFGTm2OAQkin+D1imdOKHevKCu4IV4uuAhd5wmEtmbZqozIkC
	 qIjmWwgFg+3/XJz4YRi4oPluPOWzy3AIq5xUioNn1XbnCm/Ea6TOqNPbps9EJDuxUT
	 badZu2EnbRhvulypSsw2XIMpv5MitZsraK0u2/9UVdz1560Oc2LVADeF6jXyd/FmRV
	 fEDaRH8qUivjg==
Message-ID: <sashiko-outbox-254692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-8-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:06:35 +0000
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
- [Low] s390/vmem: unrelated set_memory.h and dump_pagetables.c hunks in
  commit
--

commit 9d4c28bd9a83c90d1b8fbace2064bb76f53f138a
Author: Heiko Carstens <hca@linux.ibm.com>

s390/vmem: Use generic page table allocators for vmem page tables

This commit switches vmem_crst_alloc() to use generic pXd_alloc_one()
allocators once slab is available, updates crst_table_free() and
vmem_pte_free() to handle both memblock and generic allocations, adds
vmem_crst_free(), and makes vmem_pte_free() globally visible.

> diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/s=
et_memory.h
> index b453dd2d6a8ec..76323fe0851f1 100644
> --- a/arch/s390/include/asm/set_memory.h
> +++ b/arch/s390/include/asm/set_memory.h
> @@ -2,6 +2,10 @@
>  #ifndef _ASMS390_SET_MEMORY_H
>  #define _ASMS390_SET_MEMORY_H
> =20
> +#include <linux/types.h>
> +#include <linux/bits.h>
> +#include <vdso/page.h>
> +
>  enum {
>  	_SET_MEMORY_RO_BIT,
>  	_SET_MEMORY_RW_BIT,
> @@ -56,6 +60,8 @@ __SET_MEMORY_FUNC(set_memory_rox, SET_MEMORY_RO | SET_M=
EMORY_X)
>  __SET_MEMORY_FUNC(set_memory_rwnx, SET_MEMORY_RW | SET_MEMORY_NX)
>  __SET_MEMORY_FUNC(set_memory_4k, SET_MEMORY_4K)
> =20
> +struct page;
> +
>  int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
>  int set_direct_map_default_noflush(struct page *page, unsigned int nr);
>  bool kernel_page_present(struct page *page);
> diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetable=
s.c
> index 21eb1243c9d20..3643a8cac284e 100644
> --- a/arch/s390/mm/dump_pagetables.c
> +++ b/arch/s390/mm/dump_pagetables.c
> @@ -1,7 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0
> =20
>  #include <linux/cpufeature.h>
> -#include <linux/set_memory.h>
>  #include <linux/ptdump.h>
>  #include <linux/seq_file.h>
>  #include <linux/debugfs.h>

[Severity: Low]
Do these changes to arch/s390/include/asm/set_memory.h and
arch/s390/mm/dump_pagetables.c belong in commit "s390/mm: Serialize kernel
page table changes with init_mm mmap lock" instead?

That earlier commit removed linux/mutex.h and cpa_mutex from
asm/set_memory.h and dropped the last cpa_mutex user from ptdump_show() in
dump_pagetables.c, leaving asm/set_memory.h missing declarations for BIT(),
PAGE_SHIFT, bool, and struct page.

Keeping these fixups here leaves them undocumented in this commit's
changelog and can break standalone compilation of asm/set_memory.h when
bisecting at that earlier commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D7
