Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634387;
	b=2PA0G7OQ9awOSmb+jR6U5TXEiaDu8ZyHZQak6A3xbpaeMffniBeoqiCiSK/ilrwH9j98
	 gGsyCTrrLGvBJZFRpy2+yXDfIATEqmCEXI974s8+sXZHnks0EJqeK2O1GyD1cdrq7Fa9O
	 2T2HkbFqgYohy+4ETE6c/vdifQBZwNaLeTd6l/pLUH4PePNIgUXwnRNY7yhmCkbdPx2Yt
	 dab3ZjvmepwDeXq1yE3YHwtqYV91FB7/FBepxAaqCu4cr/UNvGJpYPxPYMCbeMgZfE9yK
	 lQ+OxFVaAROFlNN4B4pgaowzj7sQBEGVTWElXJQu6U7YL5Fdz+gmyzykQ7uD1kkFVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MAnRK4HWnZoZwqd4DXGG8wEaNjsRm7BKrCppDM/mEvU=;
	b=cGgBO4stLs47UKIGV645/ICpGT2a1z3MkRpfTfg3H1YAL5Eeiku1rblY9+X1/I8fG237
	 q8YD3LH8Q+MKVsj8Hz6leOMUAvAe1kC3hVblva+zQma9P+GglKMm8Tt2n65XUgpRfusYX
	 50MbPDCBQG2LjOQ9DU2d9UWRqKclvfFC08R0p23wjAeYbBocCH4PCo3/g6G6D6RcC/+mZ
	 Dgh+VVD96S4S18OUF2b0TAWLukYaq08k3CREYa1bvgDbepXrWDgDU3kCVzoO0gdBPJgY5
	 lOrVWTaPT/i82CvnWAxZK/Hhjn+X/OFeKmqo2AWPoBEJkvWTWbfVz66kDQjeXlW9i+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3ZOkq02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D4D606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 09:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3ZOkq02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0320F1F00936;
	Mon,  7 Dec 2026 09:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634387;
	bh=MAnRK4HWnZoZwqd4DXGG8wEaNjsRm7BKrCppDM/mEvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3ZOkq025BNowdY+Xi2d0AlV+Z1f0F6esNXHQVLZsIvCW15jS5rj8BNH2i5q0AMY0
	 6WbH2E1f8BHd8Ab3hzUcubHarQKL0tn5XWJBBWQA8JJljbXtPny62TvFHqC1iKVCIQ
	 sK09X0PBNwCpUIJ4c6t29r63WkPhH0I67orAoDLNdoqEXlLGS0R//oE+lyLjXwFBUG
	 /HehhHZMcg8RvCUrLjjPcAg8yjIPnfwcd6fpTXw+rN+KMqOtge6SWtZkXy/x9LzZxg
	 HrzF9/UK1/1y63UBs1kl8lFzeaBDrcPd1EP7xqS9ZPv6HTux/4dmMWKrfn3FD9ZSuS
	 9tfIYnBt4KrzQ==
Message-ID: <sashiko-outbox-253654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] clocksource: Drop the inclusion of
 asm/clocksource.h
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:06:26 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-vdso-asm-c=
locksource-v2-0-b18f58d1758b@linutronix.de
