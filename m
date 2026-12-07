Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665232;
	b=DCQxnBB0QU2kn8bLDexOcwQM4p1WQOwYXB0viqNZg6anFZadNW4yIj4ih1yZxCSY6Jg2
	 M5NQcmv6c4mNjBftFDFIGrjFR6wt2cpc14Eux8QdpsDNgWPDLE+mhmIrjCkHqi6yJOBHu
	 FjS2CJKqGHCJl/99UYd3IE7GHe3+wUSwimnAhU8G6TyOMyBGUa1aB1RsiNmr/sXYNHZ6L
	 F1sTWJHj3RH6z7vl2ISsXhrN5e+EWjqSBk/8MgoFODJmL8wcACe06GGTDE5+cx2tcmq5d
	 8crcvN9N11B0XvrJAqMGjjN+wg8LwJHIHWAEMUqfppNttGfJObWddNWKwisAc49585Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=t9YYMyIoVMpvewQVFoNNSxqzjoOi53N7xxR04F4BzY8=;
	b=bNM6j2IcVZYTtZJohd66lRx8FwhE6PFfN4XQHCYr30GrX5Pw18vDGhrHpjX7WhKFxVtU
	 cfQBHSTnh3LS3Ybomp5WhgBcKxIexrJuCEX/7vG/qD2HaAH2c6FlxRqyowVMQC7+Ifs2c
	 xmrm1nynQ3/ex9n24TrFZx2LkcLWVIKp9QYgLTRgmEXSXCapJCCwgFud3vYgGCSqvon8w
	 5VB8MMuYhsK0UgqCZ1uNc6eqgUFSTn1MFulyo+f4M4dZsPXW3U4NOEjWbP85W88N17FTu
	 3u/W5o0zsMStClbJLplWBrjsRXv0O9nfjnX01SyqpA6itnKFJDoqGGaAjVCbAvNBzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+a51UzF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56251606A32D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 17:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+a51UzF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9921F00936;
	Mon,  7 Dec 2026 17:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665232;
	bh=t9YYMyIoVMpvewQVFoNNSxqzjoOi53N7xxR04F4BzY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c+a51UzFhP2QN52EyBqm9Meg5tlbITcnADzVYylt8W6EpWvEtK3njgp7U/XkqCRa8
	 8n+7E4WtE7xFwLqvtyl3MbvFI4xi2ca61GlnVRecHU3+UXG20e8i1Jtt4yIweYuXfx
	 DLgmiwDn55PZznvMX9gFz0VZwZUk4a3qix9zraev9MTT9INA6jQJEU6jWKIadakb3n
	 5KBIUZgxuzlcc3QncRLUMaW/PtvUMDzOIog4CAPB58UeoYhhS4pVPcODiYOJE76G8c
	 V37Pz0PlMIrkyxlBtKou85fwhAfOU93k1HymipS/Ka92HhpnODgnp+8d9YkX30H1mp
	 ZL/1ls0DMXVhw==
Message-ID: <sashiko-outbox-254635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/19] s390/mm: Serialize kernel page table changes
 with init_mm mmap lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-7-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-7-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:40:31 +0000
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
- [Low] s390/mm: missing Fixes trailer for concurrent direct mapping bug
--

commit 62051a0d40673328e7a4630010d5cd556ce558ee
Author: Heiko Carstens <hca@linux.ibm.com>

> s390/mm: Serialize kernel page table changes with init_mm mmap lock
>
> s390 serializes kernel mapping changes with two unrelated mutexes:
> cpa_mutex for pageattr and vmem_mutex for memory hotplug.
>
> Both modify the kernel direct mapping, and can split e.g. the same
> 2GB region-third table concurrently, which can lead to an inconsistent
> mapping.
>
> Use mmap_write_lock(&init_mm) everywhere, and drop the old locks.
>
> This also matches riscv, loongarch and what the generic page table
> walkers and ptdump expect.
>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

[Severity: Low]
This looks like a bug fix for concurrent kernel direct mapping changes
between pageattr (cpa_mutex) and memory hotplug (vmem_mutex), which
started when cpa_mutex and kernel page table splitting were added
alongside the existing vmem_mutex.  Should this include:

  Fixes: e8a97e42dc98 ("s390/pageattr: allow kernel page table splitting")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D6
