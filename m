Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582995;
	b=AZn6CDzIGoEaN3n4QuRFnBX6fAjyRfd6PEkfVvhNzWSiQ/xNWy8cZnJEwebDOazksHdg
	 3OPljv3cY3PbHQ99B9nKCcN700Z8fEj/cXIKeYVRkbmxt8Gr/iLNNt60ftKch0Ds9AkP/
	 VGS2wjZkXsVIq1VjC5x8l6AwVNEucufv3CYCEft8J/SScOsuGpmMRnhnZZgWe4yPHTARy
	 yd4hTK4FrnDdFwZ3uEeO5ZiXumNJHqclwvByTBF8DJgX6YqevGOCnC55vlO0sMVBW9IWh
	 ukBrLidCNdaQFyYLxl3T4H1wJZ7Hvh25DYK+ttfGi2OWCnmvrFgTIIuwkNl/eVlqlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NHCxHLsyHsOOZHsYa+3AV4tIhMwj/jw63tA2EtMxg+U=;
	b=FPG3rFI0Mgpt/KlIej21Udq4voj1H6fhYfZfQoFLQLzZQBe/+si6KJ/eKhdsZjOUUumS
	 AYQkP2AXBfU6XzDREY4qi3x0AGDtDoCDqjeWRAM8yaNDeS2by6sselWJhTpcelNI4I8qt
	 hypY3tolCdDOQMbagd/BawUZaoFa/23DRvEZ7KCdNnjEZfDm9CZBobt7pFlT0CACl1jcq
	 31g/1F7KIMGrXw76TJn6xDTJYYsPMSL1A7gLIPsQ1bzp/+n9VtApVOnGSmfCfKKBEK1xp
	 pXx9zmR1qsTGCJn4SQZ/MhmkpTq+8cXOT0j29QKqHVOctMJ8Dtq9BLk+nLAm1LWd/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDTSwdp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281D6606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 18:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDTSwdp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F211F0093B;
	Sun,  6 Dec 2026 18:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582994;
	bh=NHCxHLsyHsOOZHsYa+3AV4tIhMwj/jw63tA2EtMxg+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hDTSwdp5/9IVU9wJh4LIqn5a0gjN750SsxsHqPlEsMGikWuYsbBFQ+WAx+w2EwsEX
	 f4rJ3eNlaDsvahhHqNPq/zVQtf4YC+f8PEIdfHhSzBctT//9sPPKgkYzLNRHGbPHzK
	 AMZP7m7NTKfGgG0Ser8/5VzEq3nMm4QkFSvN5lUGZE7zssBmZqW6P5F3pSzcIfZ8x8
	 ibIn+2B9IPTnCnqXcXw/R/0WPTap6fyHiibC41A+XWwcAngvWimhXayIwgSuhOIm1Y
	 1buJYF+A/oERfVrnu2Sv7WyO33aP4svt275RlyCwNkEhD9Lrt8jzj+tPh/xFa9BRsw
	 Fr9sxzcdOcJ9w==
Message-ID: <sashiko-outbox-252725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/20] s390/vmem: Use generic page table allocators
 for vmem page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-9-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-9-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:49:54 +0000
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
- [Low] s390/vmem: commit message misstates vmem_pte_alloc() and
  vmem_crst_free()
--

commit dd976e18eaf11ad0ccdac90fc7cb9eeb131b1394
Author: Heiko Carstens <hca@linux.ibm.com>

> s390/vmem: Use generic page table allocators for vmem page tables
>
> CRST and page tables allocated with __get_free_pages() or memblock in
> vmem_crst_alloc() and vmem_pte_alloc() are not accounted as page tables,
> and cannot be freed by generic code.
>
> Use generic page table allocators (pXd_alloc_one() and page_table_alloc())
> as soon as slab is available. Also update vmem_crst_free(),
> vmem_pte_free(), and crst_table_free() to handle both early memblock
> and generic page table allocations.
>
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

[Severity: Low]
Does the commit message accurately describe the changes to vmem_pte_alloc()
and vmem_crst_free()?

vmem_pte_alloc() already uses page_table_alloc(&init_mm) when slab is
available and is untouched by this patch; only vmem_crst_alloc() is
converted from __get_free_pages() (via vmem_alloc_pages()) to
p4d_alloc_one(), pud_alloc_one(), and pmd_alloc_one().

vmem_crst_free() is also newly added here rather than updated, replacing
vmem_free_pages() in try_free_pmd_table(), try_free_pud_table(), and
try_free_p4d_table().  In addition, vmem_pte_free() is made non-static and
declared in arch/s390/include/asm/pgalloc.h, which is not mentioned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D8
