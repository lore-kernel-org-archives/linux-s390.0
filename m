Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888685;
	b=Nd+WcW9QheFp0XpNwJpRJfa0au0jqDEclM3+H+sjxDdW0Ak6noMroihIbKCj1kS9Ycs9
	 3urntUqzkdDsOT3RU9PZSYut+2qsVEEgfgsNtgoM+Ts0gho7GyxMqZwxyBQwGXWJ9h4Xg
	 w9ikMDVEr23qorEhSzxzP+NsaG3hPExf16rmETDEFwQ0iTvtzf/SxJut0w5qnaT1c3SkB
	 VDcO930zTDao7BvJoLn3+lzdvjOuFNpE6H4JGRH+Rn4jm9E71HmHsRA2qi+zf2tBaeCGl
	 psCETKjH0dFN8SzQKlttH4LHakXlwv1ZaFqhuML/HASZ86Ot7cV2SO1KlI49QoUmGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jmTLXHieI6kvdHHsmQ3vCIR2YV+Xt3C5jjwrQMk1zq0=;
	b=bEqav0wUwftFnxEULyhtx/CW/i/zqRUKAP2FoZ/vFgMbF0Gl/haTlvQhbEzCyx7JWH0Z
	 fVcdXsWOZafS1hxsZCjDcR6TCWTVMpSnKj4HeCKc+N9WTWX9mlcEqkSljQgfco/uDOAYq
	 S+425j2KEJ9vWpZItwoMFAjLY9TlfVUq9r3kzNhgtpxmv+NBz+y+lknpV54aiMwzWV40r
	 x2HcWCi4Sh4X3EP0bT/faz0QA2bqsEYr3sDqEIAcddA0If+Rr4lwWXZ6JHVSfVsNPESQP
	 U5WDqm1tWD4OBWVTSGgMEkE095Rq7U+RfSEQ51NVYn/y0LwGzFbPN3/7XJ20NJ8KxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZP3G9nF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA901606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 21:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZP3G9nF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CF21F000D9;
	Mon, 21 Dec 2026 21:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888685;
	bh=jmTLXHieI6kvdHHsmQ3vCIR2YV+Xt3C5jjwrQMk1zq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZP3G9nF9OIIhEFdvFKYL/sS/h3S2kLcpC1EjYjXPXTtevxTfzrWceFcjcbmeiHYx
	 GJ4IWHvcaM9B5VBlNBcZ9oaqNpqr3VXJkXCn2r9CtaSbQRilIVpZYOv/0Kkw62xoFD
	 AmzlaxRuPSR2tdhyFV76vHJmk6l+3Pp6J3DEzxjKSzKF++R1M+iQ3w/yVJ2hb3BBwu
	 TzC6MLBagVDeLc4Ud8lwIEMgnxfPPLXj4X9nHnVN7nh8mPG80NmUHakpF/Qm+PjIrc
	 wBd1P0VUjaNVQQ+U8IDBXmGD7By3hRVJtB05LbaDUIZUWmrbZvZ0aZST9INLCRLqLW
	 hmGcoVfXj53gg==
Message-ID: <sashiko-outbox-283347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221195330.160808-1-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 21:31:12 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 5-7: no issues found.
- Patch 2 ("s390/vfio-ap: Re-filter the shadow APCB when a guest..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("s390/vfio-ap: bound the wait for queue reset verific..."): 1
  potential issue (1 High)
- Patch 4 ("s390/vfio-ap: Hold a private NIB page reference when..."): 5
  potential issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221195330.1608=
08-1-jjherne@linux.ibm.com
