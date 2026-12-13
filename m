Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199932;
	b=GkyY3qJoZQWNPBNW/dev3oZPL1FkiXbuQuqwosfB3KUM+1jT4FnJSn6rA06h5Y5KQtqC
	 H690J9Rh66NmwbjDXsOCNatB1S9HuhTg8r/cl9UU2CPJOkUXWl7YoXtLtjvFZ4i27TB21
	 iuI4JvI1XJ4wXX6h0Vu6BR6NpR7rmxXpjh5b/rxVWbi0Hp900cu3ZLndA1pSPTcyI5z5H
	 uGvvuUahnsbH3C48UjyV2QNT6amLwrh6zMa0zhlYT798dgqvJxt93VNQ94F0rlaIYbev9
	 dlcMX76jB+AgSH2ibT51cVyp0oOqae6Z65MgEF4ZguXsUWFJnwp5aRPseZarz6l9tJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199932;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hL8wFy29VEd2mQuUHUU/XKLtClr8kuHsbtDnZPBOx/o=;
	b=fg+1z8URlbWkEAQInXLiDw6tmMcbOxW6z7MgDEqe46dJTpGcVnwfKsWISl3ZXKN+eS5P
	 oae+4AZi79dM/ZuiK4tPViXCvGH0yiXVqjrOpoDY2IEaBdzbxbzeov6urFTZdeqTRToPz
	 onqan8/fqW/lFxdpuaJ8aomayJVNiUakMmmCrv+UjvQsVcKb0jOT0RP4adC3OTnUWJI0n
	 r7/iVITT8mXvTGjiTaLYYeJk8GELoyhHSRNKx41pF5Vv3oqQEKTh8Nat1FgT8QIohAHdK
	 1DeHi5etwj8tgXwk75rEuCFSERAKPCl2+Y2MUIgXF51GL8a2TL+UIKafpSzaCnKurAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xDawojFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156D7606A31D;
	Sun, 13 Dec 2026 22:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xDawojFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A13F1F00936;
	Sun, 13 Dec 2026 22:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797199931;
	bh=hL8wFy29VEd2mQuUHUU/XKLtClr8kuHsbtDnZPBOx/o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xDawojFKkc8zcpcoiow4lhnovuL/ffHC0llk0rWlFv6UIX1O1/IbfZggzyHr/6f0O
	 0AvnM396NSBoFw9Xf8ezyHeeFlXk/Afo6CGcizzP/+Q7+NqdwafrqjvXLtaTm73ifp
	 T/+UMUZ1ehniHoHbA3SxXlhRWVQefV4kfC8ismUs=
Date: Sun, 13 Dec 2026 14:12:10 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, "Luiz Capitulino (Red Hat)"
 <luiz.capitulino@linux.dev>, Oscar Salvador <osalvador@suse.de>, David
 Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Arnd Bergmann
 <arnd@arndb.de>, kasan-dev@googlegroups.com, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-Id: <20261213141210.92d30d146f433655d6c4b7fc@linux-foundation.org>
In-Reply-To: <20261213213234.13603Aeb-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
	<1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
	<20261211193500.17564Bed-hca@linux.ibm.com>
	<DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
	<20261213174504.10198Ac4-hca@linux.ibm.com>
	<20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
	<20261213213234.13603Aeb-hca@linux.ibm.com>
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

On Sun, 13 Dec 2026 22:32:34 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> On Sun, Dec 13, 2026 at 11:52:45AM -0800, Andrew Morton wrote:
> > > > >> This keeps populate and free in sync and restores the previous
> > > > >> behavior (the out-of-range chunk is rejected at memremap time).
> > > > >> 
> > > > >> Please note that this will still trigger a warning, now at memremap
> > > > >> time instead of memunmap time.
> > > 
> > > Andrew picked the series already up,
> > 
> > Well, not officially ;).  That's why I suppressed the added-to-mm email
> > storm.  I added it to mm-new then forgot to comment the series out when
> > rebuilding and pushing.
> 
> Just when I was about to prepare a v3 on top of mm-new :)
> 
> > It's super late in the cycle but this series seems important.
> > 
> > I'm planning on getting all of mm.git's MM material over to David in
> > the next few days.
> > 
> > It's presently looking like I'll have to accumulate a little pile of MM
> > material for the second week of the merge window so we can squeeze this
> > material into that, if you feel it's important?
> 
> This has to wait then. I think there seems to be quite some confusion
> which shouldn't be resolved last minute.

OK.

> The warning (or better: the
> warning from the previous code) should have been there too for Luiz
> and you, but both of you seem to report this as something new.

The hmm_test warning was there prior to this series.  After this series
it became an oops.

> I guess we first need Muchun's DIRECT_MAP_PHYSMEM_END fix, and then
> try again.
> 
> > I do think a v2 series is needed, please - something which does oops at boot!
>                                                              ^^^^^^^^^
> That shouldn't be too hard :)

n't!

> Please drop (or don't pick up) this series then, I will try again next year.

np, thanks.
