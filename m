Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925105;
	b=kO/VtEXu5WGYIpWI2mGVgjxadtVaUtGoRl02O+IeQqGFaviVQdM0NthjdoYyV6aWTd+L
	 LikfqzGweCvAYuoH/EUEWE9sLvgV5c6XvbX6B9yHG2bjvsDQEPIhnnmq1qhn42FMpK0Nt
	 5PSLl8A+fJwI+gjHiawTgTK1AdcmBij661MvWDsx3bJvCrxYGlLDuJGJ/pF0kQ3dcBcI1
	 iExjGs1ZKjxdnSdqYLDkqKnyaxMyitXwS7bZfEhk+/xobd6z5YrgXhRge3ywzQmyMQ+UW
	 gj3L6/qpJ/tFz6PQHYs/GF/nnfkZtE0DbCtlqKYKNomJpKuW24i81pCcvW9gxSIjYrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRh9rMbxhwT5yOvxchwEtJOtZgzrjJ7gg24zjJxaOT0=;
	b=GamHiTVETyoZh7DiqCtM9/L/E5PqcajDpT1gjWAKwg7+tBVrBx4RXsKELhS2x1UpMhbU
	 Q9hY8XfyQ0vQyPyhcmuWaMzgNo/sa2GSvlr1lURyBowN21P4R64n1cMVxNh+S3lcLgzod
	 x5LGGHPjy2HZTL0twMJPyEW7JyjLohXSYNNFxZ65ZcGeOA2bOMmaeji8DWjBjd/p/GGmQ
	 irt9pHBVid2Yp1Wfxng9oY/hyM/undxMuY4/ieCOtRjSJ1pUKeJsYs48wPf7zhkM8dM9a
	 fBySQYTpAQ+mdOrA+ODaVzjTmyeTpoCz/OvsI1Pv4RDLxJ6gwsgEva92whapbKpAhAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW3JFHPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31483606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW3JFHPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27461F00A11;
	Thu, 10 Dec 2026 17:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925105;
	bh=zRh9rMbxhwT5yOvxchwEtJOtZgzrjJ7gg24zjJxaOT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nW3JFHPD5EPrmND8BG3fcn09SchdKoIA8+yr4O2Mj5L7I1+mEj5FoGwel2QStHeyz
	 TRjbOubu57nOxowgh6SQXrPCi4ieW9E9wDgdN7+SDncAPCaPFZbCfr1lAun6yHP7bI
	 3M/uz1zajDRXPfePBptWSG2CZL142UsFd/0JIi+sd93MNdjIKbqLU/ywOuxBdWVnQz
	 Nu/kxLj4JCTgUrSeXJiBXH0Yh1Fi9uQWkdKB667nFDvct07MUGkJuQjzS4FDUVX97H
	 qNsQJun1VJPTf9/rtMspRcHFvwZe4wDZcbfFPD7nnc9JdD0q6ban9kRbLx8EuJOQHW
	 dHLT3HkqbAKNg==
Message-ID: <sashiko-outbox-261788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] s390: Use static call trampolines
 unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210172735.355391-1-hca@linux.ibm.com>
References: <20261210172735.355391-1-hca@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 17:51:44 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("s390: Use static call trampolines unconditionally"): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210172735.3553=
91-1-hca@linux.ibm.com
