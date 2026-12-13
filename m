Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191566;
	b=HwG/vuDd5VITqNh378Ghvw06guxQ224JL4z8GIBATJ5CG2aTmoNFzow/UXfbD4vI1Ngt
	 eDwCBLOIcHHNscOLdmATQ2GEnG7ecKm+/B5vbNUBiyfRH0URcvSmGlZdhYV91Z4vBz2CU
	 LD38jmqTqNcoQRFMfAoem3iTp4Vd0tdsam9zLjy+IsIEVn/ZAwWCOsDAMV1Va4MNSXeQY
	 d+F2GGEV/om3/wIn+35AlF0u6kKSeEeRnuuBbsmWKmymHJ38BN7THwV8Ivx2XQSIz93rX
	 RWXorWHAhZOJwkkn/9sC6RD2mpUgGZz40ZEmQ7ZB5h3vyxWwhp1axBnTrXkap3y6IpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191566;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QKTGxwZMSD5E+VNWlJFi+EoxJufvWodapOEwGHwnles=;
	b=m0GsoaivixESswC/adHJMoaZTZyS0T+XFVp71ONIpwYUd3BIKt99ekOHTE4dnOSq1sDk
	 k50X4Q3q6hi6E+Hv2yf3zthZS5cJMHAhLpICekMuVeBveKVvbIb6kcfGTDJsxm8aJdEJ7
	 XmDyGoWQUKG+1B1hs5fxYRu7JoXn3AH00+fGAZA9o1d3/WkieCZab2Sn/qmkxm9s9GLxa
	 tsw1VcqavGOlHUUoeKyWJnQbwBX9ftrgYod3jzp/BV1qxmhGQ3t/yVjk3rFKAKusgqrtG
	 CM97OG7nsgtD6q54xt3B9pNwlizv3ugCj6a6wOQVoRuWb9uskBt299V0k4UQpvHAkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qsJo64rJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAE4606A31D;
	Sun, 13 Dec 2026 19:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qsJo64rJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFD21F00936;
	Sun, 13 Dec 2026 19:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797191566;
	bh=QKTGxwZMSD5E+VNWlJFi+EoxJufvWodapOEwGHwnles=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=qsJo64rJdUO1NS20WEVeHqzIGb7eXC9jNuqBooMMTAMlet2/sEr0py+O+fPyJ0x8f
	 +BBifO81kpu9JN+hbuoa1G+5NGbjbYqTeJdPCyNMcyJ5Immb9ZTP3ot6RpHedrVWNX
	 iV4dVHOiu369QPJsLFZieXfArgpom8Sksc4QIZUQ=
Date: Sun, 13 Dec 2026 11:52:45 -0800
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
Message-Id: <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
In-Reply-To: <20261213174504.10198Ac4-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
	<1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
	<20261211193500.17564Bed-hca@linux.ibm.com>
	<DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
	<20261213174504.10198Ac4-hca@linux.ibm.com>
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

> > >> This keeps populate and free in sync and restores the previous
> > >> behavior (the out-of-range chunk is rejected at memremap time).
> > >> 
> > >> Please note that this will still trigger a warning, now at memremap
> > >> time instead of memunmap time.
> 
> Andrew picked the series already up,

Well, not officially ;).  That's why I suppressed the added-to-mm email
storm.  I added it to mm-new then forgot to comment the series out when
rebuilding and pushing.

It's super late in the cycle but this series seems important.

I'm planning on getting all of mm.git's MM material over to David in
the next few days.

It's presently looking like I'll have to accumulate a little pile of MM
material for the second week of the merge window so we can squeeze this
material into that, if you feel it's important?

> I don't want to cause more curn

Churn is a way of life ;)

I do think a v2 series is needed, please - something which does oops at boot!
