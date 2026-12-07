Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669603;
	b=rTKtiiJ93vPzZTkDJk7y4wGjWjLNamH80BTvuWUMdpS02eyD0bswiiScRQVDUj03cPh8
	 qv/oUqOVIxZNN33GXI/ysYo7vnyxVZFx02xoTxYjA0bZXOsafhujW9b41X1f3PE5EvrPL
	 GS2SyODmaDS8BTYEzc6XcqdiD9MzKjtzj0mld7b53Yc1QP1ryue5pfjKZktJL92qVOze6
	 ymezbQpWx3KXhAVMVyhkSNUV3OBPJERLI9TRkIU4YSIyGxWm24AUTD+70yU38aeegewvV
	 J+OGJTVaQpQUw6mmfZhAtJq8OKOdkD91kIYDqXLeAlMroLXkmp1Qq80SJe0D0vg2i0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TzvEsBbxUcfDfNG21idyPmAE96fBiHYSNh5iXSmqiBE=;
	b=NHdpEjNrbQmpUSHmR74AIots18h///ZEN6704I3IwgLdS6UGyiHVHZtEOcWen7lFQmNh
	 aMNgpXVqReddbzQCVsFhXTmipVxveRReSM0lfs4KqW6vkKrh7RPsuCv6rVTJPuB3tTASN
	 cFR5BvxCygpOqXSK2PrhLr+TAUT9xACkehvo1m7mBoxDUOE7vy18dzBfe5dAVEeV11Y37
	 ZVVnZIfLUwznftR6MQ4LHYSsCN0fMM+nwh3Os1w2fujHFCub71X6B046BAQAJKjJoiNm1
	 e8I6naRHxLJCI/QyX4ozqCB11poX1/M0IOb/bJmiDs1NZs+nZ7iVPuxgJftF8YmSnpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4SlqIKg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D878E606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4SlqIKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3401F00936;
	Mon,  7 Dec 2026 18:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669603;
	bh=TzvEsBbxUcfDfNG21idyPmAE96fBiHYSNh5iXSmqiBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U4SlqIKgoaEWGicAmUUwjHfrCT/B9bjJUd3YWqoheTz775LQxjGnPzyFEHkSKoVqc
	 m/Mw3JyWxVjvun+f3iUZhSCiaIX0jQgRC/fKkyDW6zDECHJdb7fUf1qxnMcXyYf26R
	 nnPHDpClYAMgLFj9o1RgFNi2gvO79eZ2gL76ioLIRdnQ0uuZtkWyet3MhBT/vc3FIU
	 AZ8byjzWMl0c8WdP71/9YUWwY4OWWX+yBGhIZctW0SBB1Z9sGSajlee3Eq/T+aznmX
	 HERU/ut3NaV8s2v+P5uHER2h4xhYXGDIUFCNnrOy/JUbcPl7pVozO51h1n+m6NeLY/
	 /NzSw7Z2P7wvA==
Message-ID: <sashiko-outbox-254794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] s390/kdump: Enable crashkernel CMA
 infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-2-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-2-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:53:22 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] s390/kdump: generic crashkernel Kconfig selected solely for CMA
  helpers
- [Low] s390/kdump: unnecessary CRASH_* macros and inaccurate commit
  message
--

commit 5c2d2ecac9fc3f43ffad5b6467d7975b16ed411a
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kdump: Enable crashkernel CMA infrastructure

This commit selects ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION on s390 and
adds arch/s390/include/asm/crash_reserve.h so the generic crashkernel CMA
helpers are built.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 3a4ad71b8364d..2594d53c25e9c 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -100,6 +100,7 @@ config S390
>  	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
>  	select ARCH_HAS_FORTIFY_SOURCE
>  	select ARCH_HAS_GCOV_PROFILE_ALL
> +	select ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION if CRASH_RESERVE
>  	select ARCH_HAS_GIGANTIC_PAGE
>  	select ARCH_HAS_KCOV
>  	select ARCH_HAS_MEMBARRIER_SYNC_CORE

[Severity: Low]
Should s390 select ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION when it keeps
its own reserve_crashkernel() and never calls reserve_crashkernel_generic()?

Selecting it compiles reserve_crashkernel_generic() and
reserve_crashkernel_low() as dead __init code, forces a stub
arch_add_crash_res_to_iomem() to suppress insert_crashkernel_resources(),
and weakens what the Kconfig symbol means for generic kdump code.

The crashkernel CMA helpers in kernel/crash_reserve.c do not depend on
reserve_crashkernel_generic() or insert_crashkernel_resources().
Decoupling CRASHKERNEL_CMA from ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION
(for example with its own Kconfig symbol) would avoid this dead code.

> diff --git a/arch/s390/include/asm/crash_reserve.h b/arch/s390/include/as=
m/crash_reserve.h
> new file mode 100644
> index 0000000000000..7e04db630bc62
> --- /dev/null
> +++ b/arch/s390/include/asm/crash_reserve.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_S390_CRASH_RESERVE_H
> +#define _ASM_S390_CRASH_RESERVE_H
> +/*
> + * s390 crashkernel alignment and address limits.
> + */
> +
> +#define CRASH_ALIGN		HPAGE_SIZE	/* matches KEXEC_CRASH_MEM_ALIGN */
> +
> +#define CRASH_ADDR_LOW_MAX	(4UL << 30)	/* 4 GB */
> +#define CRASH_ADDR_HIGH_MAX	ULONG_MAX

[Severity: Low]
Are these CRASH_* macros needed to satisfy the generic header, as the
commit message states?

include/linux/crash_reserve.h already provides #ifndef defaults for all
three macros.  None of them are used by s390's reserve_crashkernel(), and
defining CRASH_ADDR_LOW_MAX as 4 GB is misleading when s390 has no 4 GB
low/high split here and ZONE_DMA is 2 GB.

Even if ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION is kept, these three
definitions can be dropped and the commit message updated accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D1
