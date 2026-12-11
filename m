Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023655;
	b=FrYAcXeVJA5dFZ7PuJq+GDQ3QptD0eIxAxhF21a5p+kqous4MkI/u9u3E0VAv3jy8odq
	 8ytlVX59e4ohuWZ1bXV3XVWFJ/NpIrNTajqK9TtmLymAwqtf7RSgp2BhQBQR4P5PqKeMw
	 +ASm2RLQzg3ElQ2hBU90wd/O3jC0P+sNonjm4w8dzbfuiy45tup40pCuA7nwPXRE5CQnr
	 6XLT6ehkGzXCAlqvx7fSGU9GUNhnqmxFtvmNbNRfILaHG799cYfVjFpEcqUGvoedlA20F
	 bKgdCjyyrngT+DMpqEnajGO2oGW5uLqK71lT1lybAVpvfBe9FEkalThum0Jtqf5cRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JPIdoS9/1ps0GCgiGuvh1Agg16nqJq4R+cMqhMF3HJs=;
	b=f+FiY7ESY/jf4l46p9UBAAi8tCnH1T356BcNepMLa2ReOUjHbqmMU3oNpHWyA1uo4Skt
	 qp9viQH1wALOdiyFENUVfKHn/fklquxQfYz+QB1VohQrinJJasR/Q+tpr6odgxg+rDE7X
	 Z3blwUyVZSoa+SWZ3t79twNp660j5FJVkkuyWXuZShLQ4d/A7Pbg9bdTjVga6d6YH1ubQ
	 ZQD6jUvmc2cvHZMmuTu9n9ti3NkMUYBfpDgmzMaqmB+vtIXuYC/40qo+bf3FXfyQbvaXc
	 S2QAT4uPn2P7Yc/mt8yOSKKoxDK2PSCOjz4vmNHaHItLu1VXNdaacSTZ5Q7qNaMVaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDeBFD+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384CC606A325
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 21:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDeBFD+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49E81F01563;
	Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023655;
	bh=JPIdoS9/1ps0GCgiGuvh1Agg16nqJq4R+cMqhMF3HJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VDeBFD+WSElMfYkDMxlC0i/ydJ3/5SnP94j0AAZOzzJtQblA5art63cqjgOovcaLq
	 MaEtwAcDiXTN9Jxs6lvUA5gWKmqDAkezuNI8527Po9kp8gQiyQxrwtBuoVOSFfqTjN
	 0rhbYYpY6Lfio4dUCyABE3AIMd307nTGlpM4KTMCAbjVIj+B2LZ0J7tX3iBJBuxRXd
	 C2gTgYZyKsOFS6EDkFmOndHpkbvL0A3njtxE8fxW4RD8FZt/sfh0bs7/PqkrEqgrh1
	 SYyxmgtCPhDRoRW7OuStFXVHbMkjQ0yvsdp8avV/L/yx+bbQSSqWAddkxwwixOtYw0
	 2TYSPtXWqtvuQ==
Message-ID: <sashiko-outbox-264615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
References: <CGME20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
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
Date: Fri, 11 Dec 2026 21:14:14 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 1-5, 7-12, and 14-16: no issues found.
- Patch 6 ("lib/lz4: import upstream LZ4 sources verbatim"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 13 ("lib/lz4: switch the compressor to the vendored sources"): 1
  potential issue (1 Medium)
- Patch 17 ("lib/lz4: add KUnit tests for compression and decompr..."):
  4 potential issues (1 Medium, 3 Low)
- Patch 18: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 6, 13,
and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com
