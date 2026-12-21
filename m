Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842378;
	b=Sx1h+x9ay/LlQvMQxxwHCRyBs100rijHaQ00EonPiGE22zR8QPV+0yhtZal24PkTjcuI
	 s75isu9qYN+jj1kUDoVrlIXA1Nj2Zqf2x/osKE6Gkc5Afqo9teo4sV9hRUggksl+5XWYW
	 Wkg50gUN3pev5MjIj948Uqk3ywfY+PT8I82rD7j7exd6SyLEOBrdtqKRePG/znqAeHXaU
	 6YUh8Aa+1kZzOC39ZBuc5SJUg4Eelg0M4fE4SnaVz9mccZ0g2WA/RO5oaFEk02rqiBsBp
	 OCdxRubmqm4sCukAlIh/8i8UxtP0ZaTtFTLpZUaG8V5FK/PKqeHFoUd2s/YZNZcaFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6wIMzgiPfH5vuu3gh/5RsrTT5vlZ10wTlaEICpbjrtM=;
	b=rURrPn5bydLW853YlSqHBNEJGczed0XI32SUULrtVpT6+UaldIKDXOZUDr04Ia3bCotN
	 qhbYAIecd47843SWAW4wv7YppIW4f721xjzgQj504f50V5c8xTVGa0qfVOyu0yRHtv6Yh
	 VS5IlinkTuCZwGdb+A8AnoA3wPSscCGoI8couGIyR9bMIwT0h0tHKhU3puppcNC859aRG
	 K8o5e1yFvj6beMygOQwqZi3KOIY/s1plNa+y0wwM4h+MJIT+v0hmdhn0hZcIOt1S1+LN6
	 RWxaXFowVPiZUlY3ybzvyAGt2ZRW9Qflt+g5JvvFytormPWJcyIgll0GENsnUmiSVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bot+DaWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B541606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bot+DaWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E991F000DA;
	Mon, 21 Dec 2026 08:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842378;
	bh=6wIMzgiPfH5vuu3gh/5RsrTT5vlZ10wTlaEICpbjrtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bot+DaWtjvvBXndG41iPnurFFqxulmvpvO87A4UyNvdjhkUonjzhLtQQKt3eIJFY8
	 ZhYz6XxIB5/DuVFIGgCiJnNU/Ux6BWrMne2n+XSX/hXl6ujHWKHdfXSA0fdXVczOTN
	 49NQ3bv/5R7bthJkO/HLmQEGcVIW4NvEMsMxuakSGgZhiPBjywf7fxx5PTrfIz2bcV
	 gbpio4LYQJDdGTLV0rd1n4jrCla3CfQC9Sd+PqFTGUEwfvRBn+ykie1fU+eIEmD2QH
	 I0588w8XtX5pFmJYOycspr3i4HAKbsZLQ3L84+671fTgsf57I4XhZBEAUFbktfm2rC
	 QG0DhtghRYuYg==
Message-ID: <sashiko-outbox-281242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 00/10] net/iucv: serialize the HiperSockets
 receive path with the socket lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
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
Date: Mon, 21 Dec 2026 08:39:37 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 2, and 5: no issues found.
- Patch 3 ("net/iucv: fail sendmsg() with EPIPE once sending is..."): 1
  potential issue (1 Low)
- Patch 4 ("net/iucv: run recvmsg() under the socket lock"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 6 ("net/iucv: serialize HiperSockets receive with the so..."): 1
  potential issue (1 Medium)
- Patch 7 ("net/iucv: set RCV_SHUTDOWN under the socket spinlock"): 1
  potential issue (1 Medium)
- Patch 8 ("net/iucv: return EOF to a reader parked when the pee..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 9 ("net/iucv: decrement pendings when a pending frame's..."): 1
  potential issue (1 High)
- Patch 10 ("net/iucv: forget a SYN that the device reports unrea..."):
  6 potential issues (4 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, and
6-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me
