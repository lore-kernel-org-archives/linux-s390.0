Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583223;
	b=oUyo0PBCVP528uGjkq/pS4T2IdwYq65eE4DMmxzp7UKbofQXTASdKMF0Jg96YkjjmPTf
	 yp1W4f6Z7ceqo1DIC7EbhKZS9IjG+3581cC0vkQdIqfhUjqoTLub7Nu6Y+PFyVC/1Ie3A
	 hRDXI/VLEnafjZrUVM//2zC7ou3h5zIvsJU23wvoIhpuNimGB/RZQmAwmp0It+L5414Hz
	 IFBT9k8vZ8eZQ5/eNzU62/OyjSnSHjn8O7gbuQd14Gm0InFU3FlQhc7+TkfOt6+27bx5S
	 83YOIqmkwK3CYteQC0b9ESlD3etoV7XnDoB7HZoTgwpzg5yC3rz9BN3iZlPgcaOFkhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lcUKS2hXYyicr4eIyyn0Mf6dxau/hJkIuczyJuSPrR4=;
	b=cERtQu3V3RxeeRZ1pPkjSkCjkQukbjXZGXhDPbYmCBKv8EZ075cvlpunxpzr/lLpb81f
	 Ina7EreL1AfRpVGa5XRPvOYa5QY7AUTEmo/BTHtU/MGSRyIeX6xZoiQ2oKHYem/56Wp5Z
	 3ZE/mdvCvtlP5JAADwvzZktRlbfLpsFldszcqZRC2wSvS/VWiepnlgpYkL8SKLb/GyL5S
	 se0nnQhzJM2kChxo3FZwZwgpuL+4BIrcQSKVimNiJVS5/JCy2T5rLDYuUI9qf4tnfvf67
	 kOmKRPPs7qMiPOhgiYNdjFR8eQyyzEcXx61G7Yd8I/JRGWUaBloYJml2DoixwlcYurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brP5X2YK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A1F606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 18:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brP5X2YK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8441F0092B;
	Sun,  6 Dec 2026 18:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583223;
	bh=lcUKS2hXYyicr4eIyyn0Mf6dxau/hJkIuczyJuSPrR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brP5X2YKKgksBfcvwCNNPLNlnGkHh4FXmjtSVC6Hm0MD2XmgWND7B1mgSnuWjn5cO
	 X8O4dL3X8P/pdz4EAt0jtQyMNz44kpK/Yq3+h3kkI0QeBMOIEvTJ9m6+dPVAxdOCiC
	 gMxREZaMm/ek2iDWOFh9e8l+sdSowY3QFFDRVoMGUyClLKjuTHGqvkL9wCuU2Dm7bP
	 jHPGgTgwYzH1QxwUnkEFQWvYu7KBM9nsJ8NoLNhorDaaAirLRx8YDJ/nuXs7ElkAA3
	 oHI1cCeeCzrMxn/qRLWaHvWuszZiUIo+0JyTwyP8RBArR2oNJwUUwVoX62agX3nRSx
	 3kRWHl3fZPjGg==
Message-ID: <sashiko-outbox-252731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/20] s390/mm: Serialize kernel page table changes
 with init_mm mmap lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-8-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-8-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:53:42 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] s390/mm: unused linux/set_memory.h include in dump_pagetables.c
- [Low] s390/mm: missing Fixes trailer for concurrent direct mapping bug
- [Low] s390/mm: asm/set_memory.h loses header dependencies after
  dropping mutex.h
--

commit ce9074afb8dbdc0989c087ccc858b8f962180258
Author: Heiko Carstens <hca@linux.ibm.com>

> s390/mm: Serialize kernel page table changes with init_mm mmap lock
>
> s390 serializes kernel mapping changes with two unrelated mutexes:
> cpa_mutex for pageattr and vmem_mutex for memory hotplug.
>
> Both modify the kernel direct mapping, and can split e.g. the same
> 2GB region-third table concurrently, which can lead to an inconsistent
> mapping.
>
> Use mmap_write_lock(&init_mm) everywhere, and drop the old locks.
>
> This also matches riscv, loongarch and what the generic page table
> walkers and ptdump expect.
>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

[Severity: Low]
This fixes a concurrency bug introduced when cpa_mutex was added separately
from vmem_mutex.  Should this include:

  Fixes: e8a97e42dc98 ("s390/pageattr: allow kernel page table splitting")

> diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/s=
et_memory.h
> index 036295215a1a5..b453dd2d6a8ec 100644
> --- a/arch/s390/include/asm/set_memory.h
> +++ b/arch/s390/include/asm/set_memory.h
> @@ -2,10 +2,6 @@
>  #ifndef _ASMS390_SET_MEMORY_H
>  #define _ASMS390_SET_MEMORY_H
> =20
> -#include <linux/mutex.h>
> -
> -extern struct mutex cpa_mutex;
> -
>  enum {
>  	_SET_MEMORY_RO_BIT,
>  	_SET_MEMORY_RW_BIT,

[Severity: Low]
Does dropping linux/mutex.h break standalone compilation of
asm/set_memory.h and linux/set_memory.h?

This header is now left with no includes, but it still uses BIT(),
PAGE_SHIFT, bool, and struct page, which were previously pulled in
transitively through linux/mutex.h.  Running headercheck on
arch/s390/include/asm/set_memory.h or include/linux/set_memory.h will now
fail on s390.

Including linux/bits.h, linux/types.h, and vdso/page.h (plus a forward
declaration for struct page, or asm/page.h) would keep the header
self-contained.

> diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetable=
s.c
> index c3d7f49d0b092..21eb1243c9d20 100644
> --- a/arch/s390/mm/dump_pagetables.c
> +++ b/arch/s390/mm/dump_pagetables.c
> @@ -250,9 +250,7 @@ static int ptdump_show(struct seq_file *m, void *v)
>  		.marker =3D markers,
>  	};
> =20
> -	mutex_lock(&cpa_mutex);
>  	ptdump_walk_pgd(&st.ptdump, &init_mm, NULL);
> -	mutex_unlock(&cpa_mutex);
>  	return 0;
>  }
>  DEFINE_SHOW_ATTRIBUTE(ptdump);

[Severity: Low]
Can the #include <linux/set_memory.h> in arch/s390/mm/dump_pagetables.c
also be dropped now?  It was only added in da1694ad9e8d ("s390/mm,ptdump:
hold cpa mutex while walking for kernel page table dump") for cpa_mutex,
and nothing else in this file uses it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D7
