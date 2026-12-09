Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787995;
	b=Flgm2oRWgT+bbGO+1EJC6FwnZZ+TIY6cwJ8YnLC6QHw2VnlW770NRLn97/SmJvF2V8Lh
	 vvRGv37B/FoFSDm5j0SaL7sapK+BiHFTFKkIv8xdJG5CIJfvkR3KvgPh8ElM8NMSj/tvK
	 jP9hMEa83nwVUDrEmQjjFt7On/rb5/uCLB2NUhYVNJW6AsrVadRuOK8DXHiUhhu2/Y/tX
	 3zHp02S+RFB1RFg/weioTlRW2RcRupXS/Ys3N79KMUEryqTTDsBanocJxO5ZFfi6T56nl
	 j5LA7nQY/QZvsbNmmdK93hm2EmqbYCGJKDEqugSXZhlAaDgAwNfgggbYaCceBXhv/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=om3oCjbTq7zOPnn7TKEw5dl3Lc3/km3AoNPPcTqUSno=;
	b=WzKSiOPimgzrS7lTbX5Vp5eFzYJExcx1ga2zqVQ+IzIuRnXtIC3wRsOLsngiddJGyJLF
	 j1Nkh6zo8vuUgAwESFkZ7mQeeGGCZ/+naB59N4lx7enPPLksWX1kFpqbqzV8GjXSIzC06
	 JO2pAb/p+WwY4Zbq3GSeDPZ/iEBGZ7DIo3nYm8TsE+Eu4+X6nKHlHy/Of/1Tae3dSRl6F
	 JTaY2XxKFWKv/amt7nOpZ6/ODOyVbtcaV7VnqDRhbEvkZE4OKk8jRkHJumXRswrMbIqvX
	 vaKwT8tt+qeHmt9nDQxDCQHR/VOT1eHS19alr5HoT422xVQY024IzJj0DEA/X97BH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuc4puiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753E1606A335;
	Wed,  9 Dec 2026 03:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuc4puiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F431F0092B;
	Wed,  9 Dec 2026 03:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787995;
	bh=om3oCjbTq7zOPnn7TKEw5dl3Lc3/km3AoNPPcTqUSno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuc4puivstt/98vBz/YnLldGPNRXVBwNVtKKttzIfyIQ2KxLbe6M0p9C0j+fj/BQv
	 qpmpyKGFOJjJwcXjBbfbNHgBymIufZz5z+fQmYqrqU8ijckdgSk9xJpvcb3uzNFHGs
	 V3PQLNaJljrGQX827eIL4wFp0DRKzJHZtlRLxrl/YbrM2PlTc6R0dK69uOusZWyXUx
	 sKYdo2Bl+mRqE7K6CGAu+wdo2tqoXfKveBqn/yXOgMskIKZSIZVdl81vtNsovPn/t9
	 FgZCkAMtgxRIHzVIVeV29HBKkGtNbFzm2mnxnVj6x79OmdC5151YiTobVaXGZ7wCH8
	 CWwFM12uTzWAg==
Message-ID: <sashiko-outbox-257993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-security-module@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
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
Date: Wed, 09 Dec 2026 03:46:34 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("mm/mseal: seal system mappings in __install_special_..."): 1
  potential issue (1 Low)
- Patch 4 ("mm/mseal: add no_mseal_sys_mappings boot parameter"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796692823.gi=
t.chris@chrisdown.name
