Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400245;
	b=Z9d2T/ZR5A1l9tB0RSjqLpWxGWJ+Iamt3ANVuyoJdN08IuTHA/hj0hTdq62ZLbge2Lt7
	 uv1dlwBvsX7qoaN7QKihzH6bLf7s2YcEAQonUkS3w1b0YAogIIhQNeTanbfC49nPSWjbn
	 mPPYhJATdAH3EBloz5sYrrNRD+nCJY83yvcvybuMat4IV1HYMrXcBdsU1xGufNS0RoMwW
	 /PxI6kILWiEhCG6035iFruPJTt2HadBS36bvZC/fbEiWqSygj7ZuqHSDG5y5vOTnkOPzK
	 0bk79pcrf8s/ZNeUd1F0Q2cg+hDEslr8CrmFAf4Bpc4mhvjcIlsQunHD6QhwzS3pEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VUFDH8bWki8RU09V0XbB4WVkn1QnENU3H0K/Baoemmc=;
	b=FMyS+GaTBXT0LfctPBi0SiAuf/rbp+jCgJl2ZNBeIX4ZKvifW5unvTiF6zX28Qs37cOK
	 MgK1yCK93hm90SHz1LHmmDv9JAl+xx8bh01HMPOLc2HQ4tTPw6gP3E4fFO4dKeaLqNQRw
	 /refBMV1VRz82n356K04IQG1IJah+VpJ95bl4kXtwqOrec3vXsxzSuDTFESL8vSxSxQBi
	 y/bN1EwHhEyWDU2QSWH0QF9w2bGbKJWK3JUzPpelkIWp295OKxEoVd+CesRuKia6px4sL
	 UJEz6CV6PRACTbMM8rSbCgeba0nwTpkPZbU3fVkmChlA01UpmygPq1GlsWDZ/GR59PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuVUhGFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E561E606A322;
	Wed, 16 Dec 2026 05:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuVUhGFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB281F00936;
	Wed, 16 Dec 2026 05:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400244;
	bh=VUFDH8bWki8RU09V0XbB4WVkn1QnENU3H0K/Baoemmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuVUhGFPEpCLhSSVZcW3xa8OY8fonrUbzQ448E2WNhx+sLCG+hMrkcLXqEAMbyuGO
	 9r1IJ5MHV7y3afnzyjxlQKaBvDrLKGSq46mXer7AWsnMPIlMl1c27hAhNzzFxv7DK3
	 TwUsUD8SY5+lZQHTgT3UqTPIGYs2tW/8gCaScFw5KIgeJ8+CeBO0uDUvJn9yLW3ml4
	 Ryfaq+PZEWz3Qr3G6O54cTM4RrFuMaCkdgFPSu6A6k7SHuUspXwFdAdymdHilhSByT
	 nb1uMNXZUnceQ0tmP+W3PsdxAOIambK2LSUC8Y1j3b6jzGMgkbXhzGnqZDnxkFSyQv
	 xx7nxDAoqECEA==
Message-ID: <sashiko-outbox-272214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space
 unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:50:43 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 2, 5, 6, 8-10, 14, and 15: no issues found.
- Patch 1 ("unwind: Add Minimal DWARF CFI bytecode interpreter"): 1
  potential issue (1 Low)
- Patch 3 ("unwind_user: Support Minimal DWARF CFI user-space un..."): 3
  potential issues (3 Low)
- Patch 4 ("unwind_user: Support register rule for SP, FP and RA"): 1
  potential issue (1 Medium)
- Patch 7 ("arm64: unwind_user: Support Minimal DWARF CFI and FP..."): 1
  potential issue (1 Medium)
- Patch 11 ("s390: unwind_user: Support Minimal DWARF CFI user un..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 12 ("s390: unwind_user: Add lazy FPU save, Spectre v1 gua..."):
  1 potential issue (1 Low)
- Patch 13 ("selftests/perf_events: Add Minimal DWARF CFI deferre..."):
  1 potential issue (1 Low)
- Patch 16: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 1, 3, 4,
7, and 11-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com
