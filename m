Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669698;
	b=CB/G4TR6AA14Op+zt6P9QiSh0gDpBwYOtF4fvXVbusfQVwua55F5XkpB+oowthv3fOjb
	 BmQrPUWGX03u8U4K35kUPDWitu4pJbjyDn2oDvy4qut7e0C66pv2EkwNHWMaAATz1uMLP
	 J2oZcnd9XSwwy+hJDjU2qXNiEpKjQwm4FE6Ko8g9ghbrUFwxBF1N1kW2a9dBmmT8va925
	 N2gqsvB2XDBtNiYmVf7VYtkHTebM2XdGi6W7dz2CGB/t1YJypfZN5EjThc5GFjSv304Dz
	 1xMiseKQN4ivCCbMGf+gMbiqL3j8NZ/c/4C9XkpFRqaK5QKBb1MD1sOkVm8jmME+bEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qOYOWwzi7TTm1VwSApNWEGV1zHYWnoYa88DW4EHO4dk=;
	b=0jmi/0mHPjVlN5uNVEl0hpfr/KlFqC4URcVvIiKKokTBg/4772gOp66gMpNhFuh4teH0
	 Ii5M42q7bkTkHo1bdtaSOcH/WMjBYtHp1C7H8xr0CzrlTP6AcdgUios7z2kwJlvjF4HFs
	 k2ksCVjHv/BhipmWXp4icMnFRpdn8JiwB6OxwgR4CWRUnHf+dLUTHAszKHRP2JeJHlkMA
	 pCVN3HaSW3xbswq3v7cCvq0BNv+jYRApBPdvQ4XR4XAjojfdeKith+gMfN/kXZJXYNESI
	 fXQTZrP7ckv/uv86dRpJu6a5QQyuo6NwH+JwE+zcS3CS2SFdxP45gvSpRgouxJYYxkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fDcITbx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C10606A32D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 18:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDcITbx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC871F00936;
	Mon,  7 Dec 2026 18:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669698;
	bh=qOYOWwzi7TTm1VwSApNWEGV1zHYWnoYa88DW4EHO4dk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDcITbx/sXWVQUsus+mpuDsf7IprH6vTbXgjzZ/4GaKQ0LQ46CLg1mQqgyYbDKVNZ
	 YWHq7KcAOyeTzGxhsdH1c3hQIPCc4z2KCIBWfhQ1vEYDCmvB8yvSrpNfK+0ZudMvac
	 CTdnho9iysws1m7k/94rUT5aZlepWg4S8JdjJvelEi8UWijnO4/Hinbp/qqKxH2kLX
	 uE4EgnLf5CGkINK0YbJ8j618XEJ0vQ0pn37S7MMjlOy76DAj/nSCsohqYM3sp8INor
	 344CU8zDhJHbIK1PhLvh6z2C2iwJTChVBX/kdgyoVpT5QmnJjHbMk8imEatFBt9N5Q
	 8Kl+bcamF01LQ==
Message-ID: <sashiko-outbox-254797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/19] s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-10-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-10-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:54:57 +0000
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

commit 1a4537c7267094639770cddbc2cfe41cdac2b929
Author: Heiko Carstens <hca@linux.ibm.com>

s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC

This commit selects HAVE_ARCH_HUGE_VMALLOC on s390 so vmalloc callers
passing VM_ALLOW_HUGE_VMAP can use 1MB mappings when EDAT1 is available.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 7f51a95e4d718..04b401e9b6803 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -192,6 +192,7 @@ config S390
>  	select HAVE_ALIGNED_STRUCT_PAGE
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_GET_SECUREBOOT
> +	select HAVE_ARCH_HUGE_VMALLOC

[Severity: Medium]
Can selecting HAVE_ARCH_HUGE_VMALLOC alongside HAVE_ARCH_KMSAN cause
kmsan_vmap_pages_range_noflush() to map non-contiguous shadow or origin
pages with a 1MB leaf PMD?

Before this change, __vmap_pages_range_noflush() clamped page_shift to
PAGE_SHIFT on s390.  With HAVE_ARCH_HUGE_VMALLOC enabled, a huge vmalloc
allocation (such as vmalloc_huge() with EDAT1) passes PMD_SHIFT through
vmap_pages_range_noflush() into kmsan_vmap_pages_range_noflush().

kmsan_vmap_pages_range_noflush() passes that PMD_SHIFT on for s_pages[]
and o_pages[], where vmap_pages_pmd_range() only checks that the first
metadata page is PMD_SIZE-aligned and skips the next 255 entries without
checking physical contiguity.

This happens when boot-reserved memory with a non-1MB-aligned boundary
(such as initrd freed via free_initrd_mem()) coalesces in
__free_one_page() with adjacent lower-order memblock-freed chunks, since
page_is_buddy() does not check KMSAN metadata contiguity.

If the first metadata page of that order-8 block is 1MB-aligned, the leaf
PMD aliases and corrupts unrelated physical memory on every KMSAN access
to the vmalloc range.

Passing PAGE_SHIFT in kmsan_vmap_pages_range_noflush() (as
vmap_pages_range_batched() already does), or verifying physical contiguity
across each PMD chunk before using PMD_SHIFT, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D9
