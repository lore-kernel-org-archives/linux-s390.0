Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674829;
	b=02zKzD2jmPE0vyeRJo2RyomfJ1CT+Gk0mtn6pQprwbTx4oV4EhmlRtzavt8erW97FhbB
	 d71c8qHCMq0SGdLrPDcAPrjXxTujbkq947/7HOvzFg2lUP9Hlqvg2rr9ZYnMdOOpHvUv4
	 kDH/embd16Dh5eV62c5Hm/sXE9zATEhS+m6L34rf1WNfFElxrd6M2LAWLGZELlu+mbiEI
	 TXggCpnj/D7gUadm4RJBAy0IHpAGl6DoBUDk3Ap3fYV/KzqIEXbYp8i7EztBn6dpjXMvo
	 pKjOaVWgaeD9ouelvxFH1ejmSdkWb5DpOArP6Na0opz4Ja+v2XXPp+yK6NSbKrYT+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lTCfDnEzkhOZs8erhjVmGRIz5wPBVzlCdFn7r7Uucvs=;
	b=xTYGtC+tnf+tblHf9k1oOCDxxBQuL+wedCdt+QJQ8jzqOb/yy54o7lcYrWw1E+Zs6tcQ
	 1fyT1qudJdfIdhlk3BQlUWz9et0Gy5jbAEAgYhLGBH6wjrrw8Gr5DzzCToAXyHxRQ5ysk
	 IheQPL71AEMBZZMHLElU9lPCDwTXL0Amy8liqZPIrdzk3Y1x6L2hoZ5atAWx6Jm88zibn
	 g06PUSbegEaL6xv4B5WaV+/z2xlEswRGCmqMFh4ymnxrztzEDdzWKWjAjg0pc5StpRzjj
	 f7hZW1M+waee8QoGynw8h+4HG2ZWutfmUSBJzNfBmBWpPvTgR81BEzMN7tMJGlblzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpGNSV2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F1A606A31C
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 20:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpGNSV2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED73C1F00A06;
	Mon,  7 Dec 2026 20:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674829;
	bh=lTCfDnEzkhOZs8erhjVmGRIz5wPBVzlCdFn7r7Uucvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dpGNSV2Wdf0xb+OqkzsB9Zb+V2Un3aGdkhUgL84uvt4BFz2FlJRdxbb0sqz4gIfBg
	 +yKL8uKIgrXJ0P9y9tsPpMfJpJ4/G24R7xiNC7+qpSXNu3Ql8d/va2WbYly9WAac4+
	 Ia7Er/AkNZf5cKRy93RSs070Yps+E8M5iyrwEpEXTWBSmHykd8kOEC1MWIWYq19GOP
	 lDjqFJpZQ6yOEbRACspm+JrxOFr7+Sj5mU2OB8RduaPhhF7p1wL/hOLl5Aq8CPqTaF
	 R1dFArXrvjfELRtundBp2mmdq/iVD7aan8gvYolaiulyVY0deWVbOs8b1RptIXLg29
	 y69vCQ+pEUCIg==
Message-ID: <sashiko-outbox-255001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] s390/kdump: Use crashkernel CMA memory in the
 kdump kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-7-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-7-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:20:28 +0000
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
- [Medium] s390/kdump: unmapped hole aborts __set_memory_4k() in
  vmem_map_init()
- [Medium] s390/kdump: uncapped ident_map_size and nokaslr truncate CMA
  ranges
- [Low] s390/kdump: missing KASAN zero shadow above last CMA range on
  z/VM
--

commit 3c628f12d1102ee771fcd7c11dfda47efa9cdaa8
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kdump: Use crashkernel CMA memory in the kdump kernel

This commit stops capping ident_map_size to oldmem_data.size in a kdump
kernel when crashkernel CMA ranges are passed, and registers the primary
crashkernel memory together with the CMA ranges above oldmem_data.size as
usable memory ranges. It also caps the system RAM size passed to
parse_crashkernel() to oldmem_data.size in kdump mode.

> diff --git a/arch/s390/boot/startup.c b/arch/s390/boot/startup.c
> index 111b146a3332f..0d6817aef4e19 100644
> --- a/arch/s390/boot/startup.c
> +++ b/arch/s390/boot/startup.c
> @@ -197,6 +197,24 @@ static void deploy_kernel(void *output)
>  }
>  #endif
> =20
> +static void setup_usable_memory(void)
> +{
> +	unsigned long start, end;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP) || !oldmem_data.start) {
> +		physmem_add_usable_range(0, ident_map_size);
> +		return;
> +	}
> +	physmem_add_usable_range(0, oldmem_data.size);
> +	for (i =3D 0; i < ARRAY_SIZE(oldmem_data.crashk_cma) && oldmem_data.cra=
shk_cma[i].size; i++) {
> +		start =3D oldmem_data.crashk_cma[i].start;
> +		end =3D start + oldmem_data.crashk_cma[i].size;
> +		/* [0, oldmem_data.size) holds the swapped crashkernel memory */
> +		physmem_add_usable_range(max(start, oldmem_data.size), end);
> +	}
> +}

[Severity: Medium]
Does introducing unmapped holes inside [0, ident_map_size) break
vmem_map_init() when debug_pagealloc is enabled?

vmem_map_init() splits the identity mapping to 4KB pages in a single call
and ignores the return value:

arch/s390/mm/vmem.c:vmem_map_init() {
	...
	if (debug_pagealloc_enabled())
		__set_memory_4k(__va(0), absolute_pointer(__va(0)) + ident_map_size);
	...
}

When change_page_attr() hits the unmapped hole at __va(oldmem_data.size),
walk_pmd_level() (or a higher level walker) aborts with -EINVAL. All
crashkernel CMA ranges above the hole stay mapped as 1MB PMD or 2GB PUD
leaf entries.

Later, when buddy allocator operations on those CMA pages call
__kernel_map_pages(), virt_to_kpte() dereferences the unsplit leaf entry
as a page table, causing memory corruption or a crash during kdump boot.
Iterating over mapped usable or memblock ranges in vmem_map_init() would
avoid aborting on holes.

[ ... ]

> @@ -287,7 +306,9 @@ static void setup_ident_map_size(unsigned long max_ph=
ysmem_end)
>  #ifdef CONFIG_CRASH_DUMP
>  	if (oldmem_data.start) {
>  		__kaslr_enabled =3D 0;
> -		ident_map_size =3D min(ident_map_size, oldmem_data.size);
> +		/* no CMA ranges handed over to the crashkernel */
> +		if (!oldmem_data.crashk_cma[0].size)
> +			ident_map_size =3D min(ident_map_size, oldmem_data.size);
>  		boot_debug("kdump memory limit:  0x%016lx\n", oldmem_data.size);

[Severity: Medium]
Can leaving ident_map_size uncapped while disabling KASLR silently clip or
drop high crashkernel CMA ranges on large-memory systems?

With default CONFIG_KERNEL_IMAGE_BASE and !CONFIG_KASAN,
setup_kernel_memory_layout() only enables 4-level paging for
vsize > _REGION2_SIZE when kaslr_enabled() is true. Forcing
__kaslr_enabled to 0 traps the kdump kernel in 3-level paging (4TB limit).

Meanwhile, setup_vmalloc_size() scales vmalloc_size from the uncapped
ident_map_size (up to ~2TB on >=3D16TB hosts), pushing vmemmap_start down to
~1.96TB-3.44TB and clamping ident_map_size there. physmem_add_usable_range()
then clips or drops higher CMA ranges (e.g. reused hugetlb_cma), risking OO=
M.

Capping ident_map_size to the highest usable range end avoids inflating
vmalloc_size and vmemmap, and allowing 4-level paging when
vsize > _REGION2_SIZE without KASLR would let kdump map high CMA ranges.

[Severity: Low]
Will leaving ident_map_size above the last usable CMA range leave a KASAN
zero-shadow hole on z/VM?

In arch/s390/boot/vmem.c:kasan_populate_shadow(), the
for_each_physmem_usable_range() loop only populates zero shadow for gaps
between consecutive usable ranges on MEM_DETECT_DIAG260, and the trailing
zero-shadow call after the loop starts at __identity_va(ident_map_size).

The span between the last usable CMA range and ident_map_size therefore
gets no KASAN shadow. On a CONFIG_KASAN=3Dy kdump kernel under z/VM, mapping
a DCSS segment into a storage hole in that span via vmem_add_mapping()
will fault on unmapped KASAN shadow memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D6
