Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497800;
	b=bwH6zCUS+rreStQWN5nHSh0kYOe+aTpuSDu/M6WTj9l0JZl23FZqPiNRRPXDCC5fJN/G
	 mJBitMBshddyNjTYn79+kYkn2sUewFekIZteaB/uCk+AXI6V7mvfo3ze6NZg5ak95xNYm
	 25D8uqRD3C2jc04vsw2fHP470Y5yM89sl8pE9ZOnYi+PcSZD14l9cvSRdbuxpKbQ0kZY8
	 Loq0NZGH3BMGsvVRzQusbKUDSGr93/k2ahg+RX091vUo9VKi6XzAYnVbNapgK6zaoxxoH
	 U79G3ISTGq1yHw55AF2nietnMUBv/Z37ykTNKDnCFamyjbUZLgXDsyKfuBJiGJBx9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0WQXIbeHCXkV8y0eVRS48+jK0hmMIVshz3uSMPwm7+E=;
	b=J2oTXJUM8qo5jIAsGjXkLMG2iWOzOwVM+PLjAvofi1cryn9tUhGpclNvToQZ1IVJ4BUA
	 gfURyWClLQxUJsha8Cfv4bFUJN0kobccjr49imaDmmVCq3u/SFr0CQxp/p1zyZx1cz2Pc
	 m3tmL5WarKqoSCA0sQc+fjVXPZ/WGDgr9Rinn7ZlB4ESawHqC6Qgp60CtGqeuTtPl44Yh
	 EwjypyRDApTIGPxRcChw+PIXf8Qfo0r6vxxtGx3ycR+LXEonp/WyvG04ToqvGPQRUWhZx
	 Th64xg8maxB05mch9lviCHCMgabq1zRi15G17G9CwJfu0YzjRs4Et3aCZlip8YqhGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LElava8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A18606A686
	for <linux-s390@vger.kernel.org>; Mon, 28 Dec 2026 22:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LElava8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32B61F000D9;
	Mon, 28 Dec 2026 22:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497800;
	bh=0WQXIbeHCXkV8y0eVRS48+jK0hmMIVshz3uSMPwm7+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LElava8BqHgBDv1CmD+3neIAIzu5TeoRlI9rMcEWulF2yjp3AqWE910kq93qNIt31
	 uCPb9QhsNDWss3V5ycuIzXwYN4mJxoJFRmYOnRJxEHiFfodfo9pdORmAGXIGge++II
	 o71coZoNyFm2k/vxF3FvDzNHOKwskyV+XJwBVSL5zRxL9mjTFU3jUGgIodfAl6zkds
	 4cddCEVNVdJZJiHQBsVdDBA9T9pGSsM53APqeln4dI+xzsrW6INrK5Rj/988r2cVj7
	 AAM+qjOtOzfLNTXqRstbRw9ca3cPLUUp0ZDqJAn6cmDPyYg+4VJo3VKaS4J5ULqLkc
	 qmL0iivEL5TwQ==
Message-ID: <sashiko-outbox-290954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:43:19 +0000

Sashiko has finished reviewing this 40-patch series:

- Patches 2-7, 10-12, 14, 17-20, 27-32, and 36-39: no issues found.
- Patch 1 ("crypto: aes - Prioritize library modes over template..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("crypto: arm64/aes-neonbs - Use 32-bit registers for..."): 1
  potential issue (1 Low)
- Patch 9 ("crypto: arm64/ghash-ce - Use 32-bit register for 'in..."): 1
  potential issue (1 Low)
- Patch 13 ("lib/crypto: arm64/aes-cbc: Migrate optimized code in..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 15 ("lib/crypto: arm64/aes-xts: Migrate optimized code in..."):
  1 potential issue (1 Medium)
- Patch 16 ("lib/crypto: arm64/aes-ccm: Migrate optimized code in..."):
  1 potential issue (1 Medium)
- Patch 21 ("lib/crypto: arm/aes-ecb: Migrate optimized code into..."):
  1 potential issue (1 Medium)
- Patch 22 ("lib/crypto: arm/aes-cbc: Migrate optimized code into..."):
  1 potential issue (1 Medium)
- Patch 23 ("lib/crypto: arm/aes-ctr: Migrate optimized code into..."):
  1 potential issue (1 Medium)
- Patch 24 ("lib/crypto: arm/aes-xts: Migrate optimized code into..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 25 ("lib/crypto: arm/gf128hash: Add 64-bit PMULL accelera..."):
  1 potential issue (1 Low)
- Patch 26 ("lib/crypto: arm/aes-gcm: Migrate optimized code into..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 33 ("lib/crypto: powerpc/aes-ecb: Migrate optimized code..."): 1
  potential issue (1 Medium)
- Patch 34 ("lib/crypto: powerpc/aes-cbc: Migrate optimized code..."): 3
  potential issues (1 High, 2 Medium)
- Patch 35 ("lib/crypto: powerpc/aes-ctr: Migrate optimized code..."): 1
  potential issue (1 Medium)
- Patch 40 ("crypto: aes - Drop obsolete per-architecture priorit..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 8, 9,
13, 15, 16, 21-26, 33-35, and 40.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org
