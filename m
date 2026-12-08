Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765981;
	b=thTL4eT8Q08xXpNV+a0Ot/gwfppjl5/S5t97x20gWFtM2RhNY5d1is2gzbBASum/Bo9K
	 2qvpcjpr5TkVa56/95IhB/RBrAVafhjSlwKFNPs8s301DsFzJCIQD6kdipRs+3Fwpa6nv
	 TzaUaGAHrJlAR83Vab/E0R+aGByN6azURX8rucDDPVo+UnUNYSt70Jn0ny552RC+eN3ty
	 Y/3HCa0ifuRCxrMYz2C9ChmP09fV4IzRsKooN7niBwMsxnslf/AEzUd3aXTRLktF3PGzK
	 91/eo72qr3xGGLXFuy0mXI7UK85aUBOI91R9gfxyVTnLrAdO6KlIwxiG0iR4HUFwavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BJXggClwasWNPFhMbmDuk/o6Yb/p2a0W9awQp1PixuI=;
	b=eHgdSg0nZxWdOESTlPBs6pBQGgfDjbRYUnKCEV2yRZ5AtahJPbdDwT2Y7WUxq/NQqJlL
	 cZiWP2/YosGry5MyCeLtG9T0qT3wA4RApA5uBh2SVL7wkggw2fRKRRTarCtmqQCZrpRy2
	 n2AboEkExie44Vf4iWEsbbkZbuCHsoTVZaR5pXdZrgxrjx5cAKqh0xfdlLmhL/bAmKFnd
	 IGUNfnD/JMymvg/5kxV57hr8E71HIfCOdJIxO2BQSPhpMK2oI2bfSzyD5qt5TEfewrRds
	 y7GnKwgKiNrvOCUfx/pcqN/aV6TYmTOL7xL5upyKj2xlekbtGFojW4Z274jDYxtxnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQByfB4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C471606A32D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 21:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQByfB4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190F31F0092B;
	Tue,  8 Dec 2026 21:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765981;
	bh=BJXggClwasWNPFhMbmDuk/o6Yb/p2a0W9awQp1PixuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PQByfB4R0URJyry20dYK1QKsLKi8TjF9D0UmD2eXbO2j26HqdvZ6drbgcAj8sUOGI
	 O3C3MTFe9el1w4Z42UhR4//gj1+AaXIJQv9hM8zxSnCLrtYq8BKy1N6o1JSqSx6DRM
	 8qlMnuXNtZXgmvnwC2M3EuJ1KlxUs12l8GC1jY80MMVyeDAsPnlkOsEXyqtRv5/Geu
	 VGk21PGAowwUKyhlCXFIxYHNh2npA2VTwm3IS/ahIj8dJqXCD+eSnQB/4CtyCWLE+C
	 O9ta8nYhtR2IQprQT4Y5b9VTbV7XK/fw4oKj81GiTZFGXk+zCJYqzgNh+oKn+AArCK
	 3LNkX05hsBQYg==
Message-ID: <sashiko-outbox-257537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/10] Re-enable discarding lazyfree PMD THPs and
 transient none PMD fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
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
Date: Tue, 08 Dec 2026 21:39:40 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-8: no issues found.
- Patch 9 ("userfaultfd: avoid transient none PMDs during UFFDIO..."): 3
  potential issues (1 High, 2 Medium)
- Patch 10 ("mm/huge_memory: add a helper to invalidate a PMD and..."):
  1 potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 9 and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-anon_vma_u=
af_fix-v3-0-1f2bc85c5583@nvidia.com
