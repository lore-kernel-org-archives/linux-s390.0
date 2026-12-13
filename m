Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190958;
	b=OwMQtzNVzwZpmiH78wMgvu7oiDue9Wc7T/6yAhe4xNtFDvkF0Hg5TadOXCVP0i+euC+j
	 IyUBkB4alL9/Zy3VcLt97BjGvzEQUCZAVpYr47YXQMTZLbxcy+Wb4Xf2EpfmJPP7GB99w
	 xNDDNJQqagOhIdsTyJIVvII43WDRi586SUPY6TGEWg/tgSt9C4MeYvy+28VK7z7XJEkUu
	 e7KNfGp1gy+4t3lHlbVgckllgXTbH+npvL50AdfHUFye7coiB0cb+OHETgNYz7js2iAun
	 PZutszvO3PP+jgo+AWgeVBk9mLx1gv9a03xyW43j/Da/75aZyMzIgEBKK73vQqfgpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8hQvx+DcvDWs6Y8KsOZhFpihPd1GHnQnCoyLLAFU9eI=;
	b=JaxUBj14Xa4Mc3rjCm+3K7kXnhr+UXQjWS4ea/zpy3Dlxe8/A7j5JzvzF0b4aMv6+gGn
	 LC2ku1WlFflKqfu4y5KH75L/lx2QZV6tv60vv38LSEyZm2tRhj/l4AOJ10079XERTcbKf
	 +G75/EZn2zIKENLK4iDcQLj3Sse5ScUuZgesY9aNB5sfXsrhiQDLvlHT17zcqyfVb132G
	 WmP3jbm06bcaYVu299hvAugI8PSQzdGOGOohIpaFwFh5Nj/2Jpus29zUY7Yx0XP7zuZ3r
	 BmXh09ThIMcBGS1Xxr9JGTPIPuHLU4GFIe816fDDTiR0mS7ce9xKOxaLLfvsE2IE++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E3lLJdHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E63606A31D;
	Sun, 13 Dec 2026 19:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E3lLJdHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D51A1F01562;
	Sun, 13 Dec 2026 19:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797190957;
	bh=8hQvx+DcvDWs6Y8KsOZhFpihPd1GHnQnCoyLLAFU9eI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E3lLJdHe9Y5nQwdnEvL16GQR/BCqssLJh12MhnRZIMzWqb6tbIvjNtIf/2qEDmCVs
	 vxf5tMWzReXVP0Kx4nt7RMWm132n6NbOJ7Gw30Uw9qO3Gp/0aX4w+Mb+SvwjnKyeaB
	 2IbWuP7LrOyzVkJhdyldViYGkn6LX7cKwHcs0Lg0=
Date: Sun, 13 Dec 2026 11:42:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Muchun Song <songmuchun@bytedance.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Luiz Capitulino <luiz.capitulino@linux.dev>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 stable@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-Id: <20261213114236.d927c84803683ed273442ade@linux-foundation.org>
In-Reply-To: <20261213174714.10198B51-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<20261213033405.3936029-1-songmuchun@bytedance.com>
	<20261213174714.10198B51-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 18:47:14 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
> > The identity mapping and the vmemmap only cover ident_map_size.  Since
> > s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
> > (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
> > ident_map_size, so mhp_range_allowed() may accept and
> > request_free_mem_region() may allocate physical ranges above it.
> > vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
> > outside the vmemmap area.
> > 
> > Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
> > physical address for which the kernel can create struct pages, so that
> > the pluggable range stays within the area covered by the vmemmap.
> > 
> > Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
> > Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
> > Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> > Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> > ---
> >  arch/s390/include/asm/page.h | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> > index 56da819a79e6..32a13d6d4358 100644
> > --- a/arch/s390/include/asm/page.h
> > +++ b/arch/s390/include/asm/page.h
> > @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
> >  #endif
> >  #define ident_map_size		vm_layout.identity_size
> >  
> > +/*
> > + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> > + * the maximum physical address for which the kernel can create struct pages.
> > + */
> > +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> > +
> 
> Ah, just replied to the other thread. But I think this should be
> max_mappable instead. Guess Alexander can adjust this.

I'm hitting a boot-time oops in test_hmm (s390 qemu).  Due to your
[4/7] "s390/vmemmap: Use the generic vmemmap population".

LLM suggest adding Muchun's
https://lore.kernel.org/all/1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev/
to your [4/7].
