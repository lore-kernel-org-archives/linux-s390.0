Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583529;
	b=PEzBwazVqCp87Bub1O1Zrbiilcm8PDpJVRULRNYCYdnEO7VoT0aC+UGHJrb/e3zfIWxe
	 2fKE+A/ayWgUmywrrGx1n6h5xKFD8fGbmOd3TWZqbCC8qMbhKUOHYirHjek9RUw5f1Hi1
	 a3Q3k2JQeeQJUNvLU3O9ErEaVLftgIYgjSV+icklAPTa8fCWZZAJA/mtlTnNHVvvLimX0
	 bYhqIcVOuseADRydWrufFmPqBh+KgAIUv7JTIRyZnxcVJ4rYGsklaLhE73yKaMJAk32G8
	 nVpeMUSQwtyDIN+RUnibMQoxVrkrYUQF9adzUb6aJ2MnWBJx8LjE0kXd9VBgOzGoF9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xM8/J339fQqcbL7J+sCfgMp2cmWbCB1fQtp8JzQthpA=;
	b=CvJmHzez+DvGlz+Ycbawk56RAIHV6e28sXq3qik8gQ7F8NkG2NivlLsdceHFn8PDuFfz
	 kNm+EsAyPG11WzG+qtAe40zFWOSEEGu+l5RWnF4XfoXbDlqWvtNGEad4bPF7t7mqpwYDX
	 mYZO953DYHGa0582+wlH2LSN88pbz38l9k8YXDc9nmwymdfGoAGDuXqJh2Tjk565AmQg9
	 FwMFNh4g4puXsR1Rmejy9p6ppGfEHooDoXAAJ3qVPezSx/mH+Hq/pLTk08sBbpq+TiLdN
	 hVF1JWxSFP+duLs+t/AEnXbZlw320blOLGYCmIDU/wORihVUcxv4b58FdHuKQcbWFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy1qKfqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6622606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 18:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy1qKfqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675B21F0092B;
	Sun,  6 Dec 2026 18:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583529;
	bh=xM8/J339fQqcbL7J+sCfgMp2cmWbCB1fQtp8JzQthpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vy1qKfqhnaILa4Z8oEI4jeeUWEQFEzlK8xP2IBXsCfd2+485zNXitaRcWAoxYPGVl
	 Z6f+EbGK6OTGouhzEJDnyz9xV8vlBAZFGOMBRtHl3nQ9dFJfDIzAYCmgnHFW8tmdjo
	 SZOasEmGdK1XauwtjAUOmaLYUqBrQYpJx8DxiQ55NSYTOebX43XLIOBqGTCCA0iWVm
	 3Sb6Xlx9QmgXAVOYNtj9NNk3hjd7sWpubwAL90aGlnqihDDxIBu+DDp2zC/EhLZmdR
	 E9mmPK5ufPMQGnRWW/nA42cUq4zH9Un8oVVqNOAQRgsvmgCe6rqtbGpr4VDn3LH8MA
	 yCQdd8WgC3tSg==
Message-ID: <sashiko-outbox-252742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/20] s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-11-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-11-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:58:47 +0000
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
- [Medium] mm/kmsan: kmsan_vmap_pages_range_noflush() maps PMD without
  contiguity check
--

commit 618705240583122671f292a18aece7377042a487
Author: Heiko Carstens <hca@linux.ibm.com>

s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC

This commit selects HAVE_ARCH_HUGE_VMALLOC on s390 so vmalloc users
passing VM_ALLOW_HUGE_VMAP can be backed by 1MB mappings when EDAT1 is
available.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 7f51a95e4d718..04b401e9b6803 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -192,6 +192,7 @@ config S390
>  	select HAVE_ALIGNED_STRUCT_PAGE
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_GET_SECUREBOOT
> +	select HAVE_ARCH_HUGE_VMALLOC
>  	select HAVE_ARCH_HUGE_VMAP
>  	select HAVE_ARCH_JUMP_LABEL
>  	select HAVE_ARCH_JUMP_LABEL_RELATIVE

[Severity: Medium]
With CONFIG_KMSAN enabled, can selecting HAVE_ARCH_HUGE_VMALLOC cause
kmsan_vmap_pages_range_noflush() to map non-contiguous shadow or origin
pages with a single 1MB PMD?

Previously, __vmap_pages_range_noflush() clamped page_shift to PAGE_SHIFT
on s390.  Now vmap_pages_range_noflush() forwards PMD_SHIFT from
vmalloc_huge() to kmsan_vmap_pages_range_noflush(), which passes it on to
__vmap_pages_range_noflush() for s_pages[] and o_pages[].

vmap_pages_pmd_range() only checks PMD_SIZE alignment of s_pages[*nr] or
o_pages[*nr] in vmap_try_huge_pmd() and skips the remaining 255 entries
without checking that those metadata pages are physically contiguous.

Because page_is_buddy() does not check KMSAN metadata contiguity, reserved
pages freed via free_initrd_mem() -> free_reserved_area() can coalesce
with adjacent lower-order memblock-freed chunks into an order-8 block
whose shadow or origin pages are disjoint across sub-blocks.

If the first metadata page happens to be 1MB-aligned, the resulting leaf
PMD aliases unrelated physical memory and corrupts it on subsequent KMSAN
instrumentation accesses to that vmalloc range.

Should kmsan_vmap_pages_range_noflush() pass PAGE_SHIFT to
__vmap_pages_range_noflush() (like vmap_pages_range_batched() does), or
verify metadata contiguity before allowing a huge PMD?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D10
