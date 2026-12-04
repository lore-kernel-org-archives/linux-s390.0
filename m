Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369794;
	b=AWOnfEvMrmok+TeB26CTrGlV2z30y1ZHMwidbY+jAWTYxYMsIKsRfIOyQlCmeLHuAjgj
	 +y4/tULs2rq2kTPwLHZvLd2OtbOYGRkft8DRZXpWCF9hIowzCdDWupIeqpifiQJMmOedK
	 OVwF5PEiBnnr8CCvBrc3gtEvkVUJV4rHSSEw7Ekfb8FmPtIVK5h48H8w4cgiFa/+m0zWE
	 Gxe+8ZTQb7/czPj2nan74dJaSosesAG1Fi2XuJzex14VvbuB+72MFqRoqz3yjgwupR4I7
	 nlNXXcLBwDFucmn352IXk9bf8VCToTNfKkA1BPJJmzwHSO7PiE68CCozczm4N3Od1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9oMq3gfzV47TfT7CM9uRbSRycRyEppItJxOv6zCB7uc=;
	b=JrxcITrkGmmRYahfjMJJSlOTVjOiRoN1ZhZmZ+OWJagvCzjXoZ3+Zx8ozP39anIiA41Y
	 70SGZE4ILrcIOZKsqM3+cYjcOgePCFngmBjw+2KZpK1zIXla6TBUKPyZS4e18p+iyjNGh
	 5+YzyU5TFw34m55KclBLXEBrq2i1E8p9CfdRJLHtRV2elZZzJoKzGTF+UR3F3tMmC9ugY
	 HbPWjl4lj4xdmjQE+ezdbIURq/0+/I8yeXBjlMuKR/nTEK2hMtxEcsz23rVp0AW+fzbF/
	 YZk85ZFslTRLuWCujq8sRAnkwxfbqfARXjyDMulFNUVAfquTtN1PRp8PaCmr9QMvKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL6KrbCg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0AF606A322
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 07:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL6KrbCg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91E31F000C2;
	Fri,  4 Dec 2026 07:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369794;
	bh=9oMq3gfzV47TfT7CM9uRbSRycRyEppItJxOv6zCB7uc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cL6KrbCgZmlxMKTxRP82WQJX5XtjBRaWfyLMHMmKzoOneiA6zDM2MHynhZNabZNSN
	 tYHbt2csWlrAVBMPtXljj66Zk7YeJ9JJMJ8RZzdbtWHpqPlK60ZLDhcnScjV4bMW0b
	 m441bm4lkl1LVuFmNY2KkTViKdkzQdfsSOE003gsC5rwrav8o+UBupRuxtJJMxkxQD
	 ewkqroOaeM2ZpRX+bXG5tmP0CSkwm2Q71+0vYotW0Balyk1oG8z1BO6QhUSDCdz3aJ
	 DtESel8fFUk/yUrh7ebI60MCcuuuQiahro9uFpPzZrb5hG/QHO2yXbfJy+xgw9eCVq
	 VwpHNSWhKDLxg==
Message-ID: <sashiko-outbox-249327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] clocksource: Drop the inclusion of
 asm/clocksource.h
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:36:33 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("clocksource: Drop the inclusion of asm/clocksource.h"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-vdso-asm-c=
locksource-v1-0-6fae836f286b@linutronix.de
