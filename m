Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487738;
	b=COKyZBNMGgRw1qV4bwNejfu9xJk3hBE7t/7ysnIB9XC/ipyOBd/VlKH8EFfC1NtB1uwd
	 qCOAJ1k5yOlsOamBHxWTvFW38TkUbVa+COqLACJWhmZW2JYoRRfJyJhlskrxnH+fzHwfo
	 ykdevOECjQIKNLTqRwLLSiHLteAY3MG95G+qUgln/uwKi5SntXSTqdhaO2zW8nKrv3MN0
	 nRyNYrig4hfSoXNuBlmA/jnP0FFQXez00zYeVPIcJWG4/+9wF++EvBxfZucgrIXqizKev
	 L9JG3Ood+RpCiySQimsQvkyXrQpyCs1DuaSJDkfROAU/w1RVXI1/f4hbvD+t/6ucB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fsgI4F4iG5M+KvbErIU6cXkC9K+heS3A4Tm7YGeh3fI=;
	b=mBw3lqiqpURMXVUQIKjA9RG5NFEJQq/5PVNj4iQEmeweMPxfrNMDXMBCovEWXuOqa5sn
	 dq7Q54O5nS2CEj6LfaIx4ahe6bPy5zExe3aWq10bVCvtLK0yyArvj10eODTWkJZ/zNBrL
	 QQoCafL9/CX1p6dzm/jQWzkjs7GFBxbkm+vsaVeQUx0ZvoFu/KWSf9cEb6qpZ0VQcUNq7
	 p8xi/OBVqVR4aYZ6RTv3ap8d9uCeWGSntsLUTB8EHukssRIpgMOl3OsNuXYAZpZb6G4sy
	 +tRW5SnQgc17nY8O874qzRjqLeCsKQnsUSNYIcy4FRhUGfhPWkCQyFI4o5Fsqqna2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpGkf6LE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDC606A31D;
	Thu, 17 Dec 2026 06:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpGkf6LE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D805A1F01564;
	Thu, 17 Dec 2026 06:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487738;
	bh=fsgI4F4iG5M+KvbErIU6cXkC9K+heS3A4Tm7YGeh3fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gpGkf6LEqeiKM0obhptDCQZjYCSK34bMq6Vs2ExYwprUzM0EktP22HDKX2ey3ZXoZ
	 2xpsgFb3sZC3p8tnnXFFD8+bgtAOVEmtfHHAshKZzy21hFwPKc4gcUlmsfGaOTNJck
	 OwQCfm0NgF3SQGvqfS86cxeibHIBDwhIzmr7L/qG75umgVsGoOGsAIvNkqSbtg6nYa
	 PFmQHoJ9FX+HY8gzgDKnzWK0qEHw1aQ0uDb0Dxb50ttfcuUyKge7bGB1atBmBMOW/j
	 +oAlu+lx7MqQxWk8IqcOIpw3xx+uPGaZeE1lISG7CXWec3WTpXlqB02fARyDNm6qMt
	 bEK4fLgIT3Q4Q==
Message-ID: <sashiko-outbox-274598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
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
Date: Thu, 17 Dec 2026 06:08:57 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 2, 5-10, and 14: no issues found.
- Patch 3 ("unwind_user: Support Minimal DWARF CFI user-space un..."): 2
  potential issues (2 Low)
- Patch 4 ("unwind_user: Support register rule for SP, FP and RA"): 1
  potential issue (1 Medium)
- Patch 11 ("s390: unwind_user: Support Minimal DWARF CFI user un..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 12 ("s390: unwind_user: Add lazy FPU save and Spectre v1..."): 1
  potential issue (1 Low)
- Patch 13 ("selftests/perf_events: Add Minimal DWARF CFI deferre..."):
  3 potential issues (3 Low)
- Patch 15: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 3, 4, and
11-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com
