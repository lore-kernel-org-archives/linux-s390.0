Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909169;
	b=qlpzpteQmNJ9SfsUipf+JvLCNerm5G1SDpy2U/mtSkt4yPY1QRrWVmaW2xRC0rzPhyWe
	 dEdXQ8yMmAl1uhx3x0eH1YSUCkjg1NIUCOhF8tDoymRQaLDLfJ0mNWhHB0VeH9vopfZQD
	 opquBbguXp73vomxqWzqJpnMsKCzwzF+1q+xYA7ljl+UV+IfJuGZdnhD1w0HA5EC8pNaK
	 OMsLYDBO2fgT7eEXDENOtytw3uQl9RQN5Mr2ewoLIFV+EWuONvp/nWS1GqB+WjQ00/PJ7
	 9EmgyBv7Ee6P62EoFFgCqQNrvqLzEs1gFfV9FD4Ui+wLXp51xxwridR92VC6vz4BdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FRYEoLpgYvxNz61sd7L29mOm7sB6gxhxVfb1L5QEG/E=;
	b=cz0dHK7JhfY1f/Uu5ZXLsWWME5zqbYGqx3mrAgm3e07KQXbrTWwJwd3EkFy7Zhqy+6MJ
	 wGHfOL4JQKHOYcS6aH5O5v3fBL6UtctvGLtGKW9QSxil+h/egd0V2+DADRBEknBreuDbw
	 UqKJ3Vkg6JaWuOzgEKBDbaCCsNHJW480GjUtcT0SlTovU/zp0tYdpW0XnnRjlryQD1sXD
	 6AuAf7k+8e+xsgWjhNo9G8Z7cuqIIJWXR26+PS23szV88f3RfG45l/3teHK5SJHk4slcP
	 VQa0QD/uSqhfpLQ+zu1XEBnT3KoItlLSzEsG57EBhhYMdG/Tx6dZQQBYQUEvY19i7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etgeHkFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B19B606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 13:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etgeHkFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDE81F0092B;
	Thu, 10 Dec 2026 13:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909169;
	bh=FRYEoLpgYvxNz61sd7L29mOm7sB6gxhxVfb1L5QEG/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=etgeHkFZZ/WxHUZ3+h8J8U4M5S5Lm+qUTjOuwMBKn43czAwM5yp4MrDF2hmSFmczz
	 MWDlwNI0CZA74lKbOXhHMJD+P+ZzOd4L1oyQYgFroRHOSF7g4Tt+klmU5l1dWU8qRP
	 6Fp1Pe8Zle+g1CbMW2f2dGbyQ7YcRtomLG4AXKC5sKU8U3Rrvsn+UJffo8coicJtrQ
	 P0KsaFK4J7Me4PlWXNTuzGhWTp7jgZz8tYUfMtxmh0si1YRhEgCEnHsvw5IDcV896S
	 4qpIMq1ceIXt5cwkELBIw0hMOM58zRYxPvm49DHsMVt85BBUnkwFa92kCJGAGGTMGf
	 VZWKMh+u+NxaQ==
Message-ID: <sashiko-outbox-261150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] KVM: s390: Fix stale comments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210131129.179894-1-imbrenda@linux.ibm.com>
References: <20261210131129.179894-1-imbrenda@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 13:26:08 +0000

> Fix some stale comments related to the CMM flag.
>=20
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210131129.1798=
94-1-imbrenda@linux.ibm.com?part=3D1
