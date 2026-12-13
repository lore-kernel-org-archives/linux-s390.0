Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160692;
	b=X3HBq7q9fj1S+TImpKw/LgBvC9g+xfUoGpn11+3K5FlcmlfAw820I40Tj1hyqgX7ULaR
	 c5dwP360Obf/PMXn5R0+0lTo4Wo5aGCS/KHx5fl6c3EqKcJZ/fx34h9XPJzAYcYoRLwR0
	 xgKlv75DToNX6StFgZSN6KZxH9HRxF6kJ3JptvJzVBVPuv4bVgm7/wluYOuv5fDxzwStK
	 zJxnhdSOyvCWgvAUW+C85nlF/UfCKmyA7If22g9a9N2jlzN0LU0DMI9t3S3fCX8Jb3mpM
	 zJ6CJG6SRhF3vLpGbBH/cT+LQm9gIfV9SPFf7hQrrgPRcXonXOj4EJB9X5SStlqdq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=433TJxq9IbuXxY4cd/7XT+Tg8EiQoNuELTrCV3gp+Lo=;
	b=qDVePL1RVPa5s2Kk8wlGfuCYILna/QpNuffJfJPSVwIoTmfPdxSe+OWZqssJAZti5ykR
	 F6BBJbZjpp20W6wtngDZ334vF9zGxrbItAnkKGR2ZwtnIJLRSc+7F4BwopQlWXyFCo7Rg
	 RWU7FZifTKv3TrWkgzKeqGX810w/pBsoiY58s/FiaTyWsNUzKmMdRuOK+QElGRQJxqW2r
	 XCLpjsrwd8gyBvjMO9yiDHFI383RgI/0UuQGoPz0m9qD010UByatKrBG1tI02XHpLeRcl
	 r10JPO91R9kvZA/EExqfEz+MTOuPAQ2ZaZ+Wzpiizl1EL/L/h3q14eD+4Xz2BzaQgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjnbLusc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AE4606A31D;
	Sun, 13 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjnbLusc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7F41F01562;
	Sun, 13 Dec 2026 11:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160692;
	bh=433TJxq9IbuXxY4cd/7XT+Tg8EiQoNuELTrCV3gp+Lo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjnbLuscaCOsufgKgZcfFUn+ercKFOzePLrvbR+qYRmpi9Nyr8cFASY1mNUsgcJB2
	 L8YGJCEdX8387LqPow/qPely807AxPJbGP9rM/505RdTCLzkm9xUgguwAOSkSr83L/
	 VSjzwsMUFr6GbEA+kcuNIwbAzqYFMZje037KH2nHbIC0xkQsibp6u1TOM6dThHFlYF
	 XKywYBP0vz7LHVMTG+VO0dUrA3IOkYiPdrEUeMJDGbqu1rp4bJCzRYEryZ0manLTsD
	 4lp23wHaEjk0lmwMIvRo5QwkajH+8sAAEG89V9yYk/2+n5N0pVWiYvbVa6rWNBDnW2
	 nyJKEGtG9NmQg==
Date: Sun, 13 Dec 2026 13:18:05 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <ax5-7Xrok9Iq7WnD@kernel.org>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <179692144863.4191794.15200932864109670458.b4-review@b4>
 <20261211145847.9023B0e-hca@linux.ibm.com>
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
In-Reply-To: <20261211145847.9023B0e-hca@linux.ibm.com>

On Fri, Dec 11, 2026 at 03:58:47PM +0100, Heiko Carstens wrote:
> Hi Mike,
> 
> > > +static void __ref vmem_crst_free(unsigned long *table)
> > > +{
> > > +	if (slab_is_available())
> > > +		crst_table_free(&init_mm, table);
> > > +	else
> > > +		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> > > +}
> > 
> > My bot found this:
> > 
> >   The slab path here is missing pagetable_dtor(). Every table freed through it
> >   leaks CRST_ALLOC_ORDER pages of NR_PAGETABLE accounting. This happens when
> >   try_free_pmd/pud/p4d_table() run during memory hot-remove or DCSS unload, and
> >   after patch 15 also on every collapse_pud_page().
> >   
> >   crst_table_free() can also receive a reserved boot-time table that was never
> >   constructed, so the destructor must run only on the non-reserved path. For
> >   example:
> >   
> >   	if (!slab_is_available()) {
> >   		memblock_free(table, PAGE_SIZE << CRST_ALLOC_ORDER);
> >   		return;
> >   	}
> >   	ptdesc = virt_to_ptdesc(table);
> >   	if (pagetable_is_reserved(ptdesc))
> >   		free_reserved_pages(ptdesc_page(ptdesc), CRST_ALLOC_ORDER);
> >   	else
> >   		pagetable_dtor_free(ptdesc);
> > 
> > and I think it's right.
> 
> Any chance you applied this series on a tree without:
> 
> commit fb1f52bca3cc18ab9b78c3d2144e59eb964c1ae1
> Author:     Muchun Song <muchun.song@linux.dev>
> AuthorDate: Fri Oct 30 16:37:59 2026 +0800
> Commit:     Andrew Morton <akpm@linux-foundation.org>
> CommitDate: Tue Dec 1 20:10:48 2026 -0800
> 
>     mm: remove pagetable_dtor_free()
> 
> With that patch your bot should be wrong. I was looking for
> pagetable_dtor_free(), and couldn't find it, that's why I ask :)
>
> This series is based on linux-next 20261204.

For me b4 applied it on an earlier tree that didn't have Muchun's commit.

-- 
Sincerely yours,
Mike.
