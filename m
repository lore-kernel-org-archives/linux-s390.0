Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584223;
	b=wERN4dAqNA4zJLhE4S72KkvvnBq9aaVsMIUfo1x+sBEPUx5v2fwSUt2T8qDl7nptOoLQ
	 FcYMhWn8nCgMsy40mCquLW/6gwKSDchiGB2RJpO/S1532MeYzkVxQsHDM0Yk9eFw2ht1q
	 qu1sXQ2Oo2vl16MKQZ66fz42hgpMR0VEu5Q5PBvtMvb4LLg4AQ6IrZ3G/WZOWCwBNcIvG
	 6img5BPFfQZBubZM335UUKlZLGVT3DhEw0iPugyyz9DH3ep0fZRPmqV8BY6svmYUuTYeq
	 SOAmQd8PxOCGZOU4krMNMT/u6pQZNfPI0kaixmjGAYiu7oOR6po9IsChhcwLbQIqz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Fw84M0/vIzkqOG5p4XvV0Bu3Cms85IT0oIhuflnY16U=;
	b=Ngh6Qb3zg4WMxU5kGfklA8HRUr2MlCKPqAr9CfoVOvzW0Qs6PQw75MZVhJMMCFQJpCmm
	 Wtpl2TIWLML6oZ77QvYnrYkL+Q1JkXl7WMh0PSmvfL1PWoItg6J6GmJFzneK0sfmtKNVO
	 c9fQtWerDF2SaUsXTmH9sABXGl9rSt0U2ZwWw6V0BfZpGPQ5lcG6vIiSF8THelQdE/E15
	 J8CLdRFu95Vn2iMbneablnHweDr5anzleXcI0YdB420tUhWRaezbLXIq7SQH0U9MxgvZU
	 P70S+TpXksn8Q2WBiS/NMjto0bY9nQ2MybL/SGQGmZ6F+DVTkU+LB40YlEc3EyovUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Va/49pMF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370C5606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 19:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Va/49pMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40DA1F0092B;
	Sun,  6 Dec 2026 19:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584223;
	bh=Fw84M0/vIzkqOG5p4XvV0Bu3Cms85IT0oIhuflnY16U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Va/49pMF9vP50k+u1+iypA3FSGLorzvv+HG8UcgNPXTQdPYK+7FwTlwupo9QYbHHR
	 9F37/eLgYrZcw/24mziDC7tWKvucy0RtTrMJnlSVTsgmRsW2MJ0xyLQXwxm/pByZap
	 +hq9G4EGWdzm0vhnP4qGCGrgGCjKqX6DdsfqmnJ4cxig3DCq8dBYZ5WS+cIKTxylzB
	 Rbul9K5TgDltrIDS5opRzvCURM1OjOr0NWavMhtCH91E3JxmIV3ksyZoirPDdBbYJs
	 p/4wRQDmuNAUE0iqzc8zUcleudyvGJc0tZwQSYd72nJ+moU8HT2Ahs6j06skKL5U4B
	 4uYEWDuDKYkeg==
Message-ID: <sashiko-outbox-252757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/20] s390/mm: Large kernel mappings for vmalloc and
 execmem ROX cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:10:22 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 20-patch series:

- Patches 3-6, 9, 11-15, and 17-19: no issues found.
- Patch 1 ("s390/module: Skip ftrace trampolines allocation for..."): 1
  potential issue (1 Low)
- Patch 2 ("s390/vmem: Check return value of split_pud_page() in..."): 2
  potential issues (2 Medium)
- Patch 7 ("s390/mm: Serialize kernel page table changes with in..."): 3
  potential issues (3 Low)
- Patch 8 ("s390/vmem: Use generic page table allocators for vme..."): 1
  potential issue (1 Low)
- Patch 10 ("s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC"): 1 potential
  issue (1 Medium)
- Patch 16 ("s390/pageattr: Collapse kernel mappings after changi..."):
  1 potential issue (1 Medium)
- Patch 20 ("s390/execmem: Select ARCH_HAS_EXECMEM_ROX"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 7,
8, 10, 16, and 20.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com
