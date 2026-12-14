Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232209;
	b=bcPZGa5nefAJK3mgB7QCz13+d0k69HW57FY1YZvN1nEDfviUHQ8MuGZ+IpiKl+yBaZNj
	 igKvLdTLwNYs8/qFtyobbzlkTgLu8w8+bomvXkkDEtLCrjqjAX7RCWMEndn5dHysFgB+v
	 3IPdwId0hdcYCwJDYTA/qOfZ1VYdHSHIOmIUvB6ubmr7GBADADSpRdjeXEyNF4ChD4yi8
	 BzsGrcbpdQcmCK9YNA5VDiNuXCv4pzbj0RK5xUwmOLigj6IN/4vp8PA4sNf7Y7l+2RAOP
	 4mThmBNkq1w3BxihwY6u0HmqiUOSA8uxHWDMmSi5bA0DIRRBfN73Kq8xdYe4zKGv/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bkTZrZHJsc2FzLb1g0bdYO2WZrQxAfNFWoF76A4WMck=;
	b=DVmgMEVQSu5/dNebgEC/Ga1THy3/mlMsumk7mJz13cmKbMpowpHBvVTug0sn5AFtjFRc
	 LuwNRlgAEnCruFSJdulMVzzL1daIGQtULcpLohRp3d1nS4amK886VxX0zcAE7i/K6Wh+g
	 VT/N3MGwNrNJUTn0R3bgpHs3vPZLii5IstLvoFpxofaNO0jUbCmuAM7SL+14yFOgTVKu2
	 fMW70z9IZkymfRa6e0w2eYQu7tgKiuwD6uPzXBaEsw5JzJ6+h7tgNGpBYdHjmI885TYC+
	 6PTq+/ZuI2kJAXquMn8rXBoKLRNZzaUGHtch2rXwC/WT6A9C/b5JaApiRjAkcdaPiqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlwlS6Dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307F8606A31D;
	Mon, 14 Dec 2026 07:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlwlS6Dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9EB1F01564;
	Mon, 14 Dec 2026 07:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232208;
	bh=bkTZrZHJsc2FzLb1g0bdYO2WZrQxAfNFWoF76A4WMck=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XlwlS6DcDjtkdbINlf8PIpZwSQnhd+JE/KAEC8+ujWiey0OjLirrpYZ6e1bjeBTY0
	 MAoQMSiBfZVeQ4movgJEw8ihcYuK7b72JOQl7+kr0Yt0RQVMOiiukQ+Qc81wENwCn9
	 6VlrxOPrk8t4xb+YLYq8nSLmCUqTB6+l2/1DW9tBfVB/OvuqG9WQZF3dmngr1NacHm
	 BlGk+rhzC4jWZbhcriPcA6VOSYdVOBqMJKnMDWJRNNBx45XySYGs+/KqiuLcDI6xtr
	 zCVXqg8jeYs9Pi1jHfuZ/j4McZZqyPU+JWx5U/2nHoPsTnokRIq1YuEE/LTmnHtixi
	 KcgQPb9hdAyrQ==
Date: Mon, 14 Dec 2026 09:10:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <ax-WS4bh27T7kXfC@kernel.org>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <179692144863.4191794.15200932864109670458.b4-review@b4>
 <20261211145847.9023B0e-hca@linux.ibm.com>
 <ax5-7Xrok9Iq7WnD@kernel.org>
 <d3c88135-c3ac-4ff4-83a0-3a4ccc64e946-agordeev@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d3c88135-c3ac-4ff4-83a0-3a4ccc64e946-agordeev@linux.ibm.com>

On Sun, Dec 13, 2026 at 06:11:58PM +0100, Alexander Gordeev wrote:
> On Sun, Dec 13, 2026 at 01:18:05PM +0200, Mike Rapoport wrote:
> > On Fri, Dec 11, 2026 at 03:58:47PM +0100, Heiko Carstens wrote:
> > > Hi Mike,
> > > 
> > > > > +static void __ref vmem_crst_free(unsigned long *table)
> > > > > +{
> > > > > +	if (slab_is_available())
> > > > > +		crst_table_free(&init_mm, table);
> > > > > +	else
> > > > > +		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > > > > +}
> > > > 
> > > > My bot found this:
> > > > 
> > > >   The slab path here is missing pagetable_dtor(). Every table freed through it
> > > >   leaks CRST_ALLOC_ORDER pages of NR_PAGETABLE accounting. This happens when
> > > >   try_free_pmd/pud/p4d_table() run during memory hot-remove or DCSS unload, and
> > > >   after patch 15 also on every collapse_pud_page().
> > > >   
> > > >   crst_table_free() can also receive a reserved boot-time table that was never
> > > >   constructed, so the destructor must run only on the non-reserved path. For
> > > >   example:
> > > >   
> > > >   	if (!slab_is_available()) {
> > > >   		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > > >   		return;
> > > >   	}
> > > >   	ptdesc = virt_to_ptdesc(table);
> > > >   	if (pagetable_is_reserved(ptdesc))
> > > >   		free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
> > > >   	else
> > > >   		pagetable_dtor_free(ptdesc);
> > > > 
> > > > and I think it's right.
> > > 
> > > Any chance you applied this series on a tree without:
> > > 
> > > commit fb1f52bca3cc18ab9b78c3d2144e59eb964c1ae1
> > > Author:     Muchun Song <muchun.song@linux.dev>
> > > AuthorDate: Fri Oct 30 16:37:59 2026 +0800
> > > Commit:     Andrew Morton <akpm@linux-foundation.org>
> > > CommitDate: Tue Dec 1 20:10:48 2026 -0800
> > > 
> > >     mm: remove pagetable_dtor_free()
> > > 
> > > With that patch your bot should be wrong. I was looking for
> > > pagetable_dtor_free(), and couldn't find it, that's why I ask :)
> > >
> > > This series is based on linux-next 20261204.
> > 
> > For me b4 applied it on an earlier tree that didn't have Muchun's commit.
> 
> FWIW, the Muchun's commit hash changed from fb1f52bca3cc to 41102f527778.
> Any chance you re-run your bot with the series on top of 41102f527778,
> or better on top of the whole Muchun series?

Re-ran it with v3 on top of s390/features merged with 41ee3769aa8c, the bot
is happy this time :)
 
> commit 41ee3769aa8ce03a17025371fae62f4c5bccc1de
> Author: Muchun Song <muchun.song@linux.dev>
> Date:   2026-10-30 16:38:00 +0800
> 
>     mm: remove redundant pagetable_dtor() calls
> 
>     pagetable_free() now runs pagetable_dtor() for constructed page tables.
>     Calling the destructor immediately before freeing the page table therefore
>     duplicates the lifecycle handling at each caller.
> 
>     Remove the redundant calls and let pagetable_free() handle the destructor.
>     No functional change is intended.

-- 
Sincerely yours,
Mike.
