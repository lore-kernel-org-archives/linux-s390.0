Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219263;
	b=aqV1mNi1EfPz0rZN+wLyFPy8ibdFY/do0nhxrMb2h9MAr7zwie2doocI/SOCBxu9qTZr
	 tSbAm/HC5kMiMyj5ltagY/cPx2rrRVsfhAZn4v3244IUVoxfDXLP6EP0vSKGFYear3QmV
	 /WFcEV6eX3tlp7REU/lRlGvetawk4NC5eve9lP1ZhDPgDlGrRm2V105oxthIkUYLsbedr
	 Mcdziu2abuvjDC5L01fDiqKUDmxsZHUZJ7UW9Kn+yNxio2avCRSbGZTM6r4RprXWu8MzE
	 m/EE5GR3VXegwCP4Jk5ItHGBmIqyDz+8Wjz3DmVo2RQLRuz/qLwjPconh+DopcA582Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t2t7oICCBO82rpXIWItnCGxdzB9pTHhUyv4RBlyD/eY=;
	b=2yvacjVwUhG+kViONE3OXbSl5O0GrFd37lwWby63DkVyLs8/PUDiDC3rWoIvxEXAZxvb
	 zkGjq63GO6MXfjHgepXgbMkPjWrupjM9ozIq9grTo7kY3bZraGvNWK14FDxhdQYqILNDf
	 d9EcQ9uih5eQzrtPHU2ZwPvCofWXYk3VFrDxBThnSFz56k0mRPmmKSr3sRWJPi4LFqMkg
	 Fx3Tqpn79YMATLYpM44TXc23u0vdKJIcQTuo5tyRKepXDR+QCPRBU9Yvan2Kv1DsIPe5H
	 U+NyXSgdqmzI2uDeNsoQJb1A2cjnE9SqkEg/M258BypC5e5nnc3L6O3SJ57+CGYcBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5RRZTHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D313F606A31D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 03:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5RRZTHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77931F00936;
	Mon, 14 Dec 2026 03:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219263;
	bh=t2t7oICCBO82rpXIWItnCGxdzB9pTHhUyv4RBlyD/eY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5RRZTHmY3eAQDgqjiRhRu0sSobCRruoq3VUzx42Gdot+8Z6HbQf7iR/bk0L5oDBq
	 l4//xlm+Jw/qefpvF4WxSPgev48ynz1Cfe7n3Bo4NSeFnJQkS8QZGPgnatmStGR5Ex
	 yXQXR/YCArGu/bSMBZpJiQCZLgOB1R2y3sLZ0VDaY74EZB2DYDEpRFmsbz3JBZigJd
	 OgMpUBJ+eC8RuVKXrsBCGe6d6YKt6xE8DuaYTytDMytEnlIO5cXK62E8rklliYhZPb
	 rSZPkXiMAIeUjTLnKDjQEmCXazFoy84ypt2yPfvTRUMd6bOteP/nnvzCdDdAVBXXjm
	 RcBhe9fYmLF7w==
Message-ID: <sashiko-outbox-267737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-mm@kvack.org, "Luiz Capitulino" <luiz.capitulino@linux.dev>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, muchun.song@linux.dev
In-Reply-To: <20261213033405.3936029-1-songmuchun@bytedance.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:34:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END breaks dcssblk above
  ident_map_size
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END starves
  request_free_mem_region()
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END crashes kdump reusing OLDMEM
  crashk_res
- [Medium] s390/mm: unaligned ident_map_size breaks gfr_start()
  alignment
--

commit 91c4cb9a35e4eea9d49e1b3ca7ac028d2977ae2d
Author: Muchun Song <muchun.song@linux.dev>

s390/mm: fix vmemmap for memory above ident_map_size

This patch defines DIRECT_MAP_PHYSMEM_END as ident_map_size - 1 on s390
to cap the pluggable physical address range and free memory region
allocations.

> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6d..32a13d6d43587 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size		vm_layout.identity_size
> =20
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This=
 is
> + * the maximum physical address for which the kernel can create struct p=
ages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)

[Severity: High]
Does capping DIRECT_MAP_PHYSMEM_END at ident_map_size - 1 break attaching
2 MiB-aligned dcssblk devices above guest RAM?

DCSS segments cannot overlap System RAM in iomem_resource, so on z/VM
guests with under 512 GiB of RAM they sit above ident_map_size up to
MAX_DCSS_ADDR.  setup_kernel_memory_layout() reserves space up to
max_mappable for them, which arch_get_mappable_range() exposes.

Because mhp_get_pluggable_range() clamps arch_get_mappable_range().end to
DIRECT_MAP_PHYSMEM_END, dcssblk_add_store() -> devm_memremap_pages() ->
pagemap_range() -> mhp_range_allowed() will reject every 2 MiB-aligned
DCSS segment above ident_map_size with -EINVAL and abort device creation.

[Severity: High]
Will this cause request_free_mem_region() to fail with -ERANGE on
contiguous-RAM s390 systems?

On systems without standby memory holes, setup_resources() fills all of
[0, ident_map_size - 1] in iomem_resource with System RAM.  Because
get_free_mem_region() searches below DIRECT_MAP_PHYSMEM_END for a
disjoint range, MEMORY_DEVICE_PRIVATE callers have no free space left.

setup_kernel_memory_layout() already reserves [vmemmap, __abs_lowcore)
for struct pages and modify_pagetable() checks end <=3D __abs_lowcore, so
deriving DIRECT_MAP_PHYSMEM_END from the vmemmap window capacity (capped
by MAX_PHYSMEM_BITS) would avoid starving request_free_mem_region().

[Severity: Medium]
Can an unaligned ident_map_size cause request_free_mem_region() to return
misaligned ranges?

parse_boot_command_line() rounds mem=3D down to PAGE_SIZE, so
ident_map_size is not guaranteed to be SUBSECTION_SIZE (2 MiB) or
SECTION_SIZE (128 MiB) aligned.  gfr_start() computes end - size + 1
directly from DIRECT_MAP_PHYSMEM_END without aligning down to align.

When a free hole exists below a non-2 MiB-aligned ident_map_size,
passing the returned resource to memremap_pages() -> __add_pages() hits
check_pfn_span(), triggering a WARN(1) and failing with -EINVAL.

[Severity: High]
Does lowering DIRECT_MAP_PHYSMEM_END to ident_map_size - 1 panic a kdump
kernel that reuses OLDMEM for crashk_res?

In kdump, setup_ident_map_size() caps ident_map_size to oldmem_data.size
(<=3D oldmem_data.start).  With a crashkernel=3D size below ident_map_size,
reserve_crashkernel() reuses OLDMEM for crashk_res and setup_resources()
adds it to memblock.memory above ident_map_size.

mminit_validate_memmodel_limits() then fires WARN_ON_ONCE(1) and skips
section setup for crashk_res without removing it from memblock.memory.
sparse_init_subsection_map_range() later walks memblock.memory and hits a
NULL pointer dereference on ms or ms->usage, panicking during early boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213033405.3936=
029-1-songmuchun@bytedance.com?part=3D1
