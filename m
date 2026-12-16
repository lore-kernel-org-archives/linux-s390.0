Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439312;
	b=OE5qzrweQwVkBjnOrd/jT7t6ku8qSA7gZUe8rurtwEvXJTDiAgKFEl/oE1+iwsXjFeKi
	 lMqSLADHSObJx93MiMQ6xruTzCnj97PhQtJv1PnQeQMb/pw/GeDhEj/gVa0OjUlrx6g+q
	 kDVR6VoFlZMplN97NgoKqSTHI3ZjDkAprYU193hLNV9ODjLX+YcJ+zzqsKxNHGH9ZGyFF
	 bkU6GZwuw202XzU2d4nyGt/eoNqPPf8w4NwSJHAY6nvMVZ9VvSWMsrs5U1HdjoHTTxJDQ
	 NxDNFM04JZI2tvfgD//gIjuxgtNr10PKemV/1tk8jY9l5zqHPr58Rj2uXA2kRD/UGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y5UD0r1HEHxmkh2YW97IHxSJIAi1mEivYJ3RrB/K2BE=;
	b=g8HyqgmEUVDCQ4TBh/ivDeHMBNYLdpyvFenjVwf90TqWfXWrVo7Mub8bigy5sidqovfJ
	 UBjgNtR9xAL3nKJJcny+RijRZi2GoMw3JnkAGaJPfbOzabMDgo8dc579w93/vP7lIsDF2
	 BVtbGpZLbA+h2hq1F/qMsuDBNCGWcdsa50UXeNmTfgLGUaFExbLPiXVyTLIrFy3V8eZeb
	 5U3YRvO9xhhYmGr6amt+L/PcbwkF3OGZNlwXmNC7StA0xFH2G1abxGry8rGH495Gs49TV
	 1ig5fsZKwNNtjh+q8A1O+XNiKai0ahGveW6EAmzT/17ty8+eRsDuCj6gUfzKCGrptEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5vXS1KF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712C3606A324
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5vXS1KF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF571F01565;
	Wed, 16 Dec 2026 16:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439312;
	bh=y5UD0r1HEHxmkh2YW97IHxSJIAi1mEivYJ3RrB/K2BE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5vXS1KFI8RSpYFL1TeHA1ofCpalJplqblGsxzJZ/zanzd2nFhgyzUp9QzaC9Vp4p
	 Sh1SfMmPI/TuY3CrTn9hr04XiMUj/ECCxjtRT7O6seZUWfTqv7Mt7qrRoSrmI4XGpp
	 lOVSM5mGPHm5j1O3WhXTw0dF2SIBgW5/SzD3/foS0JXCwrTEvVYmVoiseZ6JfgrZPw
	 uNYbm/Y6+7ex/Qjwy/NuJKIEGIqo34TVgvas9kJX/wZYtfR/kDxFV+aCjF6oYbJxrs
	 p6EOqTNCWtDmwjSK3O4vCeHr6k6zlomzqc6Y5jzpm6lWjETzicjbq/zDaRhFEG/YFD
	 P8J+jpcOjvl3w==
Message-ID: <sashiko-outbox-273502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] s390/dasd: fix coding style issues in dasd_fba.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Haberland" <sth@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-2-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
 <20261216163444.1812752-2-sth@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 16:41:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/dasd: commit message falsely claims %px fixes in
  dasd_fba_dump_sense()
--

commit a68c29b0d2667a18f91dcdab682a1166adce79f6
Author: Ellen McIntyre <ellen@linux.ibm.com>

s390/dasd: fix coding style issues in dasd_fba.c

This commit cleans up various coding style issues in
drivers/s390/block/dasd_fba.c, including spacing, string formatting,
redundant braces, and an unnecessary out-of-memory warning.

> - uses of %px in diagnostic output

[Severity: Low]
Does the patch actually change any %px format specifiers?

All six %px specifiers in dasd_fba_dump_sense() remain untouched.  If %px
is intentionally kept for serviceability per commit 0b3644b475e2
("s390/dasd: Use dev_err() over printk()"), this bullet should be dropped
from the commit message; otherwise those %px uses need to be updated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163444.1812=
752-1-sth@linux.ibm.com?part=3D1
