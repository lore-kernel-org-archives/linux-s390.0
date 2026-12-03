Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321890;
	b=zuxmnoD48DG/bLDwp2wX5A7SHwW8vmQyBOfULoICWe1LxE+pzPgwJ8Sf+nAZnbVU1w4T
	 4igE5UIXcrOg2olD7SeilAaUe/8WDnFrOXsFYBqqLMBnY/EVKdjfkouE9rLJKDNMNz9pO
	 S8bHyn8cLxETYRNJqSs5INitB0WpM6lmvFxMWbGPvpS1LI5ajbko+g8e8+dDZuFEUlrYz
	 NyUMhF5s1y+KIbvOhory7PfQumLLUFxkahPkpzST9EvL679zZkRzXvutFmkQFahnQ983c
	 QZQZ1caTIH7wdYRtn8G3YboUfB+9DoHiCY+bScy+LkvvfMA+RCHzMe4/1eTgWNljoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zoEGIU/eLYrZyZh4kO7KLdj3c4NaSKmtIcb2lKoz1iM=;
	b=sN4vz1pAJq/PYj5k3Dhn3WQCjfxjW0iCbqU5gR7r1D0PHN2+N5QwpOeRbmadLWoB3jYj
	 uKOWfaO2m9C/IVrssWklCu3LwHx2XyX7R6qMZZmiWbi98/MbrrVVImVD/Icsu0mpki7ns
	 q0iSWyBi5yi3C0jf+Fm4J4p9DwEDFrpqmLmCiZQqbGTyizN8Cblju57zrHeZqoUl32tnE
	 +hvGT84n2PoXzP3WgxU0j80TMVXuyR1ZzzwAEbqXjSIGm2p03qHpKwoYqbS6tFn7FONAZ
	 SaTF0pVsI88zsTToabr58uEeK/RGg8BiSzyI4ywwaGVOAJjVRThT1HOgV8or8bKp6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQlaHJ7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1529E606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 18:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQlaHJ7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CA621F0089B;
	Thu,  3 Dec 2026 18:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321889;
	bh=zoEGIU/eLYrZyZh4kO7KLdj3c4NaSKmtIcb2lKoz1iM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VQlaHJ7WV3GWh3cd29QPfRYndbAHBBkwhmGvaKv5j6KjPGMZ7MswB/f6wJ5yzkgfg
	 XvHJhyRCgYM/ITrkSvJL4K1f5Wo0kmjoAPKYCYZBDbDRB8Oi+Aa7/HmxYnklcUJ6G4
	 1K2051CLLmNlb53nR/dWpOyDSsVYryudOk2GBmvYQcivlXZBYgYdzNARH3SOGAOcrN
	 sq6xFU8IIWSwr5ksL4jF1ArjR8WW7VMgZc3VcgaZToTsL7am0RBOiCMbvdOqi4Mm4r
	 jBVBU5janz2aXfpnXmcGZ5sE8Orfo0WOflBsInb66amMYqpm9Gq4PNmjGWQHVsmuc1
	 rwc/VJR8uuCQQ==
Message-ID: <sashiko-outbox-248364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/12] KVM: s390: More fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:18:08 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 4-7, and 9-12: no issues found.
- Patch 2 ("KVM: s390: Fix potential leak in kvm_s390_get_io_int()"): 1
  potential issue (1 Medium)
- Patch 3 ("KVM: s390: Small miscellaneous CMMA fixes"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 8 ("KVM: s390: Fix *_test_and_clear_softdirty() functions"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203161527.1882=
35-1-imbrenda@linux.ibm.com
