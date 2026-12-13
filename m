Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161010;
	b=BcovJDYo2Vjdy4Exn3moUvgDUT4jKc2jD66C1wgYyXbejDONMCbTONdJLVG9ISN7UCSA
	 keR9PmqCflAmOQ4Wvz8ewKCQmctlYhvTKaqsmtAfHwc26VHiLKZt1uySiz7uDM/iD5S0b
	 Qi/hGGaT0lq89QjIg2Cd5wi34jc02s9TKTyaDKUaun3u7BFMxkLk1Zh0bFXo2ytAa9flD
	 /R+bWO8GozDrvt6E1hx2i/5yp6lNk0B5C+8rP9goN7yAEEpYSmf4jf55PpQBPDPL4UDtl
	 xYZoZRhcYzBdc2bQozBJXtmomz7d5W4nudaLzivsj8/t2BcfB8FhDO7gzJRn5CSH0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7LpSRl6l2ZhDxdIQBk6oWtuFvS9oW/Go8K7WeddqCcM=;
	b=dXUU5FMjQtKm8ADRZ+yc0lReyImO56Y/HH2s8jIbvw+BDqYeBs0ouKtVaMr9Zv2Dv5Jf
	 Zb2Wc26JpnGsC0wVoOK4MlE+E/BU/YMU26ff0JkQdqYmhftHDrcmllHI+J8CSCytUfXC/
	 Cia5GHdq+zi9I3KkqwWnHLBITxevlKKrGIvH9TJ0OjFB1VkgxpakCUcuTCeWAkFYk+jDQ
	 Jvmyl9/reC8z9FD4wHBM5SlwOSBuzd8dQNGzQIMUKrQEph0kSlaQShQWrkH49P6WWmGqf
	 vxmrDHE9aRHm8N8oAyvaK7NGVVsI1Xp0pRcKHjgkoALSxSFYQ8rMa+RI9U725p4d2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9Kor7yN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421CC606A31D;
	Sun, 13 Dec 2026 11:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9Kor7yN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7C41F00936;
	Sun, 13 Dec 2026 11:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161009;
	bh=7LpSRl6l2ZhDxdIQBk6oWtuFvS9oW/Go8K7WeddqCcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h9Kor7yNbE4LD6pORIpqvnzczzbXFiAMVeWLbwlaqKbKT+1iZlNzy3bdfZrz9zqq8
	 m/syE9V3LdV2AB0YKb7QQ3tlUyC7TG9C9Kk+qJgcc1CF3ffNAIZaUbC/uqHAk5MfeI
	 fI1rtRu62dGNj2NjvfrXCRZJLXOLDmgBAXf83rMccVRQXAew5MismLmv2TINITfarg
	 to6dqH8SjaNFhHUwX8wFhHVcbFICQoDY/5bJ7nqoXfXKBDloBQ9TQptoYGoSS9K1+w
	 EhIByc15cEJwDJwWTD1ugVv2DMEz8wJmiO0crhNPCnBzqzimwV0xreD1vlZxLa5Yaf
	 5cMIKXuNn7YsA==
Date: Sun, 13 Dec 2026 13:23:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 17/19] s390/execmem: Add EXECMEM_KPROBES range
Message-ID: <ax6AK8wQqwdvdpSl@kernel.org>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-18-hca@linux.ibm.com>
 <179692144863.4191794.1669971877083894381.b4-review@b4>
 <20261211192848.17564Ac0-hca@linux.ibm.com>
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
In-Reply-To: <20261211192848.17564Ac0-hca@linux.ibm.com>

On Fri, Dec 11, 2026 at 08:28:48PM +0100, Heiko Carstens wrote:
> On Thu, Dec 10, 2026 at 06:50:48PM +0200, Mike Rapoport wrote:
> > Hi Heiko,
> > 
> > > Add an EXECMEM_KPROBES range with PAGE_KERNEL_ROX protection, so that
> > > execmem_alloc(EXECMEM_KPROBES, ...) returns ROX memory. This makes the
> > > s390 specific alloc_insn_page(), which calls set_memory_rox(),
> > > obsolete. Remove it in favor of the generic implementation.
> > > 
> > > All supported machines support EDAT1. For hypervisors which do not
> > > pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
> > > alias is left writable for the sake of simplicity.
> > > 
> > > This needs to be addressed probably in common code execmem.
> > 
> > I'm not sure I follow what exactly needs to be addressed in the common
> > code.
> ...
> > > -void *alloc_insn_page(void)
> > > -{
> > > -	void *page;
> > > -
> > > -	page = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
> > > -	if (!page)
> > > -		return NULL;
> > > -	if (set_memory_rox((unsigned long)page, 1)) {
> > > -		execmem_free(page);
> > > -		return NULL;
> > > -	}
> > > -	return page;
> > > -}
> ...
> > > +			[EXECMEM_KPROBES] = {
> > > +				.pgprot	= PAGE_KERNEL_ROX,
> 
> The "problem" is that with EXECMEM_ROX_CACHE disabled, a call to
> execmem_alloc(EXECMEM_KPROBES, ...) does not result in an implicit
> set_memory_rox() call in execmem core code.
> 
> That set_memory_rox() call would change the direct map alias as a side
> effect. Now the alias stays writable and non-executable. With
> set_memory_rox() the alias would be read-only and non-executable.
> 
> Reason is that execmem_alloc() calls execmem_vmalloc() and then
> __vmalloc_node_range(), which creates the PTEs with the requested pgprot.
> But there is no set_memory_rox() call, so the direct map stays unchanged.
> 
> With EXECMEM_ROX_CACHE enabled however there is such a call in
> execmem_vmalloc_rox(), which makes the alias read-only.
> 
> Just trying to say that there is an additional non-obvious change with this
> patch, which I think should/could be addressed in commmon code. It probably
> doesn't matter at all for s390, since all machines / hypervisors support
> large mappings, and therefore EXECMEM_ROX_CACHE is enabled.
> 
> Hope that makes sense (and wasn't obvious anyway).

Yeah, this makes sense. 

I'll take a look how to deal with the direct map alias in the generic code,
as this is also relevant for other architectures.
 
> > Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> 
> Thank you for taking the time to look at this series!

-- 
Sincerely yours,
Mike.
