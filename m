Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439479;
	b=Vr2SsSAf2k4SkOD9W/PRcAXvzywF1NNCABjDSP4sJ0oTfMs5iT4rgzPd+fm5A+wUHcEd
	 v7oBVZ1MEB38a83uHNUvTspAxD/SKnr9retOZWVgiHOupvx66Anj3mBZdS9biqyRKTA3J
	 zB6qrSU5nLXxCq2e8OrBaAtreIXrJgi2Myxr53kPVvQR4coB9glpglEdV5Zb/hWDFLugX
	 Fv8nMZLlcd+wy3z12z+qCz1TY1sdzP8MXnb2LtnfxcWHIiS9F8qurkb+c0EFJ6U2+VEo8
	 ya3BClu9phrHal0vhuvvJDodJ00d1mKph2zv9ztSY0mylDON5OHF6AsOMLlY22TsN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Jrej9NFLUeSDpXBUMOUL1lkMkjx3u6nUeEviwg9gIQ=;
	b=E6EpBwNekxeDw9SO99tAE69oZ1XSGMD/3ctSU/MxE7ptm+DSXkZ6klPSQseaGeNYXjo1
	 6t+w9uV/YwEFc4mHMjs1uRSbCX6SxoIEM/T1SOGCzGGHUfqws0IJiU0Nba/XrSibz0CPQ
	 Wpua5EaZfkfVAv+hQFhv4JQA7lCp1ZfIh55IMVFXcOcALksNaBvuMLbInSGXZx+ITy6t2
	 kbLjMfEOdh+Kn3SkMM55CNlWXzYDW4nSFUKb/B8Y952jWEfxxqpXLJNMvhl5bwUEAu/2c
	 0n3eNLFoaqgsXFzm3XH6bVMQXAavHf8+jryZCGbzo/itJRRz9/5AlUW31Q8GOYegD6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HpW6V2/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66071606A31D
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpW6V2/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66BF1F01566;
	Wed, 16 Dec 2026 16:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439479;
	bh=3Jrej9NFLUeSDpXBUMOUL1lkMkjx3u6nUeEviwg9gIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HpW6V2/oo+A2D/M4BCq/OQfhKhFpde+wtd7Mq8KZjRoLX/TV7ysD+Z/yoG1VJFQgz
	 g9Pqtg0qbfoSNYmM9WiPXsfSB/BZyvP5wtW2gzWCj+5gO043A8akPbgN1msLX4JtXP
	 JusmyEros/KSQ7Vek0CKpZh2I0zzDJQzfSwpubjIQU5TnsC3tyEofALasNVAdNCFam
	 86HYM6wPLIMix7QFjHikdJZ1Loag59PwqDURTnv6iO6+WE/9Qg/UHOffVUsFpfWXe3
	 ak6itGCbcFW8/ry4fCAIVaP525ZH82oMkUQMwtjIVZ2asdyTJ2ai4NF9XCXh9oF+IG
	 yg61187w0wNFw==
Message-ID: <sashiko-outbox-273513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] s390/dasd: FBA cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Haberland" <sth@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-1-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 16:44:38 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 2, 6, and 7: no issues found.
- Patch 1 ("s390/dasd: fix coding style issues in dasd_fba.c"): 1
  potential issue (1 Low)
- Patch 3 ("s390/dasd: Restrict discard support to virtual DASD..."): 1
  potential issue (1 Low)
- Patch 4 ("s390/dasd: Make FBA discard support conditional per..."): 1
  potential issue (1 Low)
- Patch 5 ("s390/dasd: Fix memory leak in FBA driver initialization"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and
3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163444.1812=
752-1-sth@linux.ibm.com
