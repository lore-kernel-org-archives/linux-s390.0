Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678897;
	b=XNiUZoZWqriLjCvV8xDQTLsysGQy3pw/mBVEkuWTEta1OoAlm6UUfwtI5MLM7hLM69Uc
	 yxcY8B0ovFVPgwoLSGnZjpnNz0DevVCqtdRGPV4k21YjKO6paN2O1QLqdlohUDELctv5T
	 xFWkV4WT3zSrx3UflWeyRWMkqSHqnwo+lyFNjvxuZ6oqhZhYnKfv84FNgmcFwijnHQ7s1
	 J8iL81k2hB/9ck/mL3pSU35xvtsPSmiNtuLxEinkBWTrwU6Nzn9AUPM+TjdkLBzgcRToZ
	 sz1phsWp6vVfvNdlHnzNRPIpF6wujYoDu+TgEuGnVqzA74wSQ+x79lLNdGOO+DiTxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VQj7a0PTz0JweAXOdWRG93cHgS3nriTPXwP9CjEeNgM=;
	b=piGXUu1Tuu7+s3n3FSOy4v8mVzp439l0ed93UjuzNAJifaZKR1hiWk/QDDqPuk+0RSHG
	 Rau7b0vXs0boMnCbyOTq1J+fmAt87WFXp6zwdNnXIJ10z//pQD7wzd/5vvLv7E0mcVDBe
	 CYbl4mvNqhRXgd6krEqNpcGE+i7L/TwOzfz2SkLhfnbea5PX6/qYp8gDDiQd8Q7reYsMC
	 rTZN5IMVq+R0/tCxavKEtfKVls9sxkO2qhkcQjGn80pQHAlaRc0LYx1eCfjFF4MvxYwlh
	 wawsahqGiCaiaa6H+M162WMT2RnB6f9SGtw5N05xYzcgohkP9q90/xyeaMjtg+kLKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixDKhDbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF076606A31C
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 21:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixDKhDbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6261F00936;
	Mon,  7 Dec 2026 21:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678897;
	bh=VQj7a0PTz0JweAXOdWRG93cHgS3nriTPXwP9CjEeNgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixDKhDbsiK5kmn+3deRztRuUyfFUmigRVeY3oKr8wsS/1rr49iN7bMibzYqNgxhAe
	 oIoruK+AV92IRa4vgBsMxNNZf8IDlQ5xB8CxBi5lf6VPkIzWcQm3pNBoevwseGLlKc
	 +jYvWFayW/aNMhLVvvyiFKFlexcH1wKuOVfNU9D2gDW2lL7WWA9ap4dIN3mhd41UyG
	 fVzQPZO4heMhgytBeFQWO+6IzVG2aN4sx969jFYrf/Tg2ycgYBbZU5iqynksIPdfhB
	 WtLr4uFHiYmujmVjpjfVgN/O/G7w52DZ9QRKQW6OarP/2R11X6b64bh8F8UWxD/I9w
	 Tq8h3ZCC2t9xA==
Message-ID: <sashiko-outbox-255163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/19] s390/mm: Large kernel mappings for vmalloc and
 execmem ROX cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:28:17 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 1, 3-5, 8, 10-14, and 16-18: no issues found.
- Patch 2 ("s390/mm: Avoid __va() and __pa() round-trip in pmd_p..."): 1
  potential issue (1 Low)
- Patch 6 ("s390/mm: Serialize kernel page table changes with in..."): 1
  potential issue (1 Low)
- Patch 7 ("s390/vmem: Use generic page table allocators for vme..."): 1
  potential issue (1 Low)
- Patch 9 ("s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC"): 1 potential
  issue (1 Medium)
- Patch 15 ("s390/pageattr: Collapse kernel mappings after changi..."):
  2 potential issues (2 Medium)
- Patch 19 ("s390/execmem: Select ARCH_HAS_EXECMEM_ROX"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 6, 7,
9, 15, and 19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150127.1701=
117-1-hca@linux.ibm.com
