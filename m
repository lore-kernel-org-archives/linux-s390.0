Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660517;
	b=RurEnYWuAREGuWGrFUaNb2uXcVd78i+iRc6pqTV47GoPfbDacUF65vdNrymnD/zpi+3M
	 MR6H9AevcHIzlww0VjBauy2KNq1bYE3P1L5KlBVZ90w64THkMW7kwGyA4BSGP6Qmpghi/
	 TljH7dX23+dekcBNhBX0PStsTNJaSQju3oKBnBSO4EAHGOJOvz6/9hUWmpNBIItgtrmZt
	 dqb2QBuO3aVjqmGcri9ecxWDX/oDrQjedcrQbY4dc9xck/uw8N9ml1R4o245XsHnQntX1
	 9bQawoQDwyzaY+0EeQ/HRgtJgLEja/29Fvo78QYahbgpsBjsJ9GNEz+4VVJIcx9zTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CKp+bd1Bw3ItenZFegbCw/2YVAkdyFuYfgjeSGYfT3w=;
	b=ZjZz+MSRGVkkAtXfuoImZrg6KwrN8pFwN1lwhYK4y97Lw0hTIGWCCCvk240jInjhQtS7
	 afvPU34TfRtAmZBNbjOfYuLTtjeJoqPU6JDGUaY1urFAUBxmi8mMr4/5LPL3+bzT14OG6
	 p1HaJTVlOqLETcHfXg0aEDH8rJb6wsPdvs+ktIScwYYXzSQDhVKX1zlhb/GUo8pMbGPk4
	 Cs6mYrfFoGpSnrY6hH9oNiHMk5BFioU4GGjybimm2BEqtDS7yzpjPcCZ/3uHT7UEToFfV
	 xNJc7csGkWEiw2cmn/yC5A9+2zE4CTVtt1Bq0LfSEoe3Kcfdf5xqFRj2Ze+EJHvYRVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbb+stGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F001606A32D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 16:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbb+stGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9DE1F00A10;
	Mon,  7 Dec 2026 16:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660517;
	bh=CKp+bd1Bw3ItenZFegbCw/2YVAkdyFuYfgjeSGYfT3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kbb+stGwUhY3UQIzH+7bxcyNSREro4GMbz40oOgO4LLP9aHWRp/DWj0iE5f+UPayV
	 RRI+Q1zQteQPVLe+tshRgst7cfHCYHoc2x1ePdH7zTq17Yv8NKTRgOzYPGhfxYugAk
	 Bdiok8dEp+V6I1hfXF6qXq/MAudiXqAvWplt1lNFT5+qvufZo3cZicjfZPmBqayMTU
	 SoB570KxLVlQWGMxf4bDOx6d4UxT4WKvRml+9oWLchuZB7x2Ko0YVv0QcefAI9NZO9
	 vKqGlImCPbF+lCxDTYH9fE53MB8XsZSa3esHPznBMcTc/z4f0f4mMe9+LUf7c45HcU
	 qrfgmrX/yg53w==
Message-ID: <sashiko-outbox-254457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/19] s390/mm: Avoid __va() and __pa() round-trip in
 pmd_pfn() and pud_pfn()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-3-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-3-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:21:56 +0000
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
- [Low] s390/mm: missing Fixes trailer for pmd_pfn() and pud_pfn() bug
  fix
--

commit 7e3b752c768388802dd1d8601106868a4980c20a
Author: Heiko Carstens <hca@linux.ibm.com>

> s390/mm: Avoid __va() and __pa() round-trip in pmd_pfn() and pud_pfn()
>
> pmd_pfn() and pud_pfn() convert the physical address from the table entry
> into a kernel virtual address via __va(), and then back to physical via
> __pa().
>
> For non-RAM physical addresses (such as PCI MIO addresses), __pa() treats
> the address as belonging to the kernel image and computes a corrupted
> physical address.
>
> Align pmd_pfn() and pud_pfn() with pgd_pfn(), p4d_pfn(), and pte_pfn() by
> masking the origin bits and shifting directly.
>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

[Severity: Low]
This looks like a bug fix for the __va()/__pa() round-trip in pmd_pfn()
and pud_pfn().  Should this include:

  Fixes: 86c827b39ebb ("s390/mm: make pXd_deref() macros return a pointer")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com?part=3D2
