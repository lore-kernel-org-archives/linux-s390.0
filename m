Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936277;
	b=iZ7pPh3Y16Rz5WorIZPPaYLveLc+eG11nNtjXzd/szAeuUXDxoJxIVLTrv6kg0ODQNp2
	 bNh+r98M36RjDCE2cOIZRWZdBDTdA+cV6CkQiRJ/JgJbUgm8EMQbuKS0f2nA//DV7bTVg
	 bkEnZbv6E+dGVqs9FkzvN+Vdt9r2OaNyho8JiKrU8UhtwbPRGB26Y7uqAeNvvPq4Jl4vR
	 iaCu5QONuCrnM6JPDaHzlas65eQ78UA9NIV2BFxBWYLOjTb5JWWw3fjNPW2FTPhyARodh
	 +KmK7r3FluPn50QfF9uXWbDzE8pWlN4h9atz3EJiinfyG3S9W98JpDJRdHPHKmaBPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N5w9uRPiJpRrtgjmvCitOEpEfKZE/YNnUE1rr4Apqbk=;
	b=Gu2dHILsRaMwOyb1IwrGaSQ1Enbg2iVDalmD260gzo9upqTjlu6jMTcKQwgBwXTl1UZ4
	 NHWYuEBllkZ7sZe0TUsmHmuV0MzhCDPFvFsNiuENJkL+5jh4mPWZafUk+LkiaFDBFPi7G
	 nYxIUza3cSto+l9Smogq92Jo+QRalJzwu4PXk/GLErM/tLogMFCuBR9jSud6Kghdwc0BN
	 O20sWfvTaQccVAqkb01gioYfOXLUb4LLaLDY4U1ux2RE2uZC7HkUptSzzUJFNPKxD2xNP
	 IDs1aDLgCVFzPd3D1IluxQ+u3wTfk+tEhz1G4SiJ8nEBWlEkZgPoNHu0mo2x7hbdAgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRBTDr89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E6B606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 10:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRBTDr89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B205C1F000D9;
	Tue, 22 Dec 2026 10:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936277;
	bh=N5w9uRPiJpRrtgjmvCitOEpEfKZE/YNnUE1rr4Apqbk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MRBTDr894cZ7C4INRItKKmtRPv2aAOYE0HEutJQ9q+ogSS32ETxaOLJsZzosEYJ1q
	 cceFyjRB4AbP33aRgF58i6/EWRsJslP86iVdqbwbqSuCsrX0VXDfyuuudC95baMM+j
	 FUZ+XTfXSqzL1+arzROLO72+T6sAMCfSlyQsGu8ULiRP6NjkTaQk3QvmxB+JniIrzZ
	 k9fKOxUODYHd1rkTm50+aKJh0zxWFgPpbetSepa6iCjOOniT4wgz4Kzwjwyucg8SE/
	 uoH9En6rxich5oKraTyvOnBKTj9W9QuVSqLr3O+LYDWvyK8dT1CejwkiHV2MqMlwgw
	 ayfuto3W4QJSg==
Message-ID: <sashiko-outbox-284168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] mm/gup, x86, riscv: Fix PROT_NONE and
 userfaultfd-wp handling on huge PUDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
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
Date: Tue, 22 Dec 2026 10:44:36 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("x86/mm: treat PROT_NONE PUD entries as present in pu..."): 1
  potential issue (1 High)
- Patch 4 ("riscv: mm: treat PROT_NONE PUD entries as present in..."): 1
  potential issue (1 High)
- Patch 5 ("mm/debug_vm_pgtable: add pud_protnone_tests()"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com
