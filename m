Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874199;
	b=IwmTQGye0k/NCo4t6JcrDtWhJKvaOjfyjg+Wcx4cqhJMrpgVFbYZen3vawqTxvRyYbp5
	 l2PD2YpRudgT2nTX/y0vsTT/U3RbPSv49Ca6DlpEKtzXnqSyku13nOq5dbusYh5L44b/R
	 ESkAjoprPclY0VbBx545w7kCkJaG5JPKKk/e6UXfb4wby2kUNFqpCCDCFjpT9ugCy3bRl
	 WJaE53FAKKM5fa3Ihwb0aXduCOWP16iTFCYXJACE5zpJgjxCWwOyeP09vRyCqde7pSzIr
	 xq4qAYDR+EPzhv1XK1JLjFkW6hFLj7OG2/urREzrW3ku2euSf+tDlaor0G38AZny3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8sKR6mTka5cNNvc57f29P5j/Lzo0F8e2YmWdtVvN4H8=;
	b=yJocX/0/qbEgC5b05IGKhOChynDO2fYHqxqSPgmnXynILtZE012UN2Oay5tUGPIcVVkz
	 onVKKNpYOJOBuSOklG/Dgdyuwmwj7v445PUzPeG/d+opjR5sxaUFSWzIb6GQlR2Zrt4X6
	 /RqD6yGKWhGRp+c0zzj6cNpevatU1kq5MHTVv3iOEFokPVh2podaHynNW/Ggz/5QewIIq
	 cjnwD41bI+XaCuKCfhM0ZpxmVTroQK+yXlfsFathJk8XijBDQNArUkTT13RwdtD46qT+q
	 jdnA38jKE4VcRVzkv5NnGUFQBQxvFsYDs/gDButCaUdWWaamopXMW7q+sTeu4fIxSFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ug5oA9UL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF9960F4422;
	Mon, 21 Dec 2026 17:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ug5oA9UL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09FF1F000D9;
	Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874199;
	bh=8sKR6mTka5cNNvc57f29P5j/Lzo0F8e2YmWdtVvN4H8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ug5oA9ULnVV/KmTydRBC9DvlI/ckojljO5zCwdWMM5Kn41f9ld+kcEGktkiYnY5hQ
	 dR6CHM8bogR/dtIp9Vyph2ChfaXkPxjm7J6/rHM3MkNRSiz91iniajhCWuGOg5Jyh5
	 +yuuk7jhnr3y4vIugWZABhO+Qzr5pjgB49qxXqZo+EUAGdu4i/P90lxLz0Gm4V/nB6
	 k4q9XVnPzeSaSYf1wEpRATjc3E87FupObm9BKUbm5XvIlLfuReUlaOzFzvkvzbet11
	 3ywLwlo19rxFiyOAEBL2EJSjVZqXbP4XCNxPX3Y2sY5n7JKL5wGnz3I55onSOMjWV7
	 W2qBhvBqp34Bw==
Message-ID: <sashiko-outbox-282076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at
 boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-security-module@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
Date: Mon, 21 Dec 2026 17:29:58 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("mm/mseal: seal system mappings in __install_special_..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797787473.gi=
t.chris@chrisdown.name
