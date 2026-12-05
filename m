Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439752;
	b=LDtlYz0VSWaowLjnL0UhobXe5+BSA3niN8d9XkogsOQuWOwGW22PaPkk2vRojDi2Yy97
	 3WA+pPJEWbllzT5KyDJMBw9nX+MLRc70/8Sbt5eQNYYlb0QX17bVVgGEStmu2FPnVsroM
	 Vv/bMAlEIYzsMigZpnnUEVwAdSbwBVovaa6UV5E6lCn/Xiqz/PJq64cn3gd0xhqNidsIf
	 iDJ8+Tmer/lOnO2JDnd5lg1xbcM6as6qv6TB67BDHbII6tLcrqqnSjllVGer8yRRm9fWW
	 ZoCk/aVbU/Fr59yJHe0+N0cYBrkPMMpFIF08fCmDZw7Td/6JbHggvz2WXpEN/HAI7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Os5Cm9/3t34JDpkP3vglV2OPGX4hRid7Aw/6KXpDqT0=;
	b=aaUOeE3e+Gza1XoqEB11KWq1KDgl1Vhl4PAWpTvQe7C+5CnWZ8ariEDAS+Buo8WCIUoh
	 1j1CJpP4tRulXVzsiez4Te0pg482v1KdIzrqRw5bKLna6GUiXfBN14zqzOgsyyC39XPLp
	 VGMzsYMqGzNTjiQAL/Oxy1VpYtqr5FCQ0EwkfGArCAaDn+ZI812OT5bLwNbPnnbgOuXqj
	 da70xe4BP2G01QjtDgyPZHR03SK1DyUqCQLDYxGkEQtZ4yB3sjZHudrESa6cZPR75kiMx
	 gFqhCmqJuItLmiAdGcm/IPkj22ne2vLnTAAY5cY8iTXmt02XLfvr1JEqgmEkbiRSv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMLtpxng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48101606A322
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 03:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMLtpxng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11AE1F00936;
	Sat,  5 Dec 2026 03:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439751;
	bh=Os5Cm9/3t34JDpkP3vglV2OPGX4hRid7Aw/6KXpDqT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MMLtpxngP/Cbvef9vYjlT3xC2sr8ZtuVOxYdS9cTMmd8VEXCEX+qtCJqstKqJctqn
	 ivrZ9fwxBORmJTBast/XoSdBfPGybTzm0ONyxIea/VtfvBYLUF3m7a8s9LNVxdZ/ii
	 KPp/BHWDKr2man9C/3STV1gaKLzdIkmyTvnEol5cS4SWshuuJpIrtXlIp63OylJuhp
	 j8qa02peeWT+ZteXN+mP8WhBhQGz5OoNs+6WOKMNhIQ7V+uhzqnRk1OiFBBXLve/3I
	 2gI7T9BKUziHEnAuQmQmdX40gPWSzOhapwQWx+SwbXjvuaJak9JTmaozd5R6Gd0Nhy
	 nGeiiXT93svOg==
Message-ID: <sashiko-outbox-250972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets
 receive path with the socket lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:02:31 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 2, and 5: no issues found.
- Patch 3 ("net/iucv: fail sendmsg() with EPIPE once sending is..."): 1
  potential issue (1 Low)
- Patch 4 ("net/iucv: run recvmsg() under the socket lock"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 6 ("net/iucv: serialize HiperSockets receive with the so..."): 3
  potential issues (3 Medium)
- Patch 7 ("net/iucv: set RCV_SHUTDOWN under the socket spinlock"): 1
  potential issue (1 Medium)
- Patch 8 ("net/iucv: return EOF to a reader parked when the pee..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 9 ("net/iucv: decrement pendings when a pending frame's..."): 1
  potential issue (1 Medium)
- Patch 10 ("net/iucv: forget a SYN that the device reports unrea..."):
  4 potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, and
6-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-disp-80=
29c32d-v5-0-0bce531e20d0@proton.me
