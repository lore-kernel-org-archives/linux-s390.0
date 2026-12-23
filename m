Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020585;
	b=4Q09W1xr1Qyy814G+IndjmKbVmQkZDO374IJ8TvtCRZjseyrkdaoZgTtY2rSDHhjjEHW
	 NZjpzb5r5JSgZDxyfj+Td0wC1gDgsC+aeewE5oHJ+lGPiPCf/O80GM7rIUJ3NhizWHQlt
	 tP9VQxubKQNtcz3gIWx55lV2Pk5thTc8tvkyM41l9FWUyenqn+lgEN2GfPLlTT81Nx926
	 MhSdBWjC1ubCXnr1WK2k7TntycIv88RFmcLW4iBKduOg91nIeE3ii8h2yW7LW/X/Pnl9t
	 g7rBQpgYUc5sJWGObx27nfQI2EAXwRUeJaJg6npHEhx8kMYYC+mWnwmKvrn53GB1MFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020585;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=7yC+tYYixdAhT7L1t15xR6apCa6XOaoDCg1p/1/yjyY=;
	b=5F4TgObv85Ov5fmexrXlK5HxbmrsCWQYouDv0IiCUjBoLDNsnZFbOiv+aM1rPW+9gEMx
	 IbT2k/ydNi68wuC8Q9i53cfquaHL6w69H4z89zc8Whe5baXEp/8NPzV/5aljn9YJ79fY+
	 YRedWI5kDtotmQWeZcM2EYrXD0t7SuTNs23jt1pCq+4YpkVHMdukcurethXVOnVSjVG87
	 QubbEjh4LE9jOfCuzsAJAZDGFqNt5WMpcCwsvJp3rnkBiYj/p/yCJl3JZ0+EWHX9SGtTt
	 6/tw36uREQAu/ewkgsVdFzAVpAHwH5t+f5ogII586d3kiOqusQS0WyO2++RY9FsV5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqvf5kc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48F7606A31A
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 10:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqvf5kc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075DB1F000DE
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 10:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020585;
	bh=7yC+tYYixdAhT7L1t15xR6apCa6XOaoDCg1p/1/yjyY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Tqvf5kc9M8rniJLuhSbqJLVX/DphFAM2zV1a9f6iEGZI2UtYADIis4r1Qn70Pnlz8
	 TBT9Jw9kkfa+G8Lc0PD4ZsUyUHR+kIP5fE1hbcdlo2doH2r8jT6089AbpzrjcVBLCH
	 uKw0al8/oHfAxq4dmTCuoHLhkFqr8n2Za/c/WomVm5Dc5iGILa1Hw/CVrmMX4ivRWX
	 GMQhy1zGQd5k7LBxden+Ju4TwdwuxFpRNvQsb2SkcPZ12QiyCrqXqoZGKU5JZ/eJ1B
	 ja1Bp0WrZ0CW12sOIeFF7aTIcW7quxS3q5C7FbT+aqT4m8sMHwDjCY1WDDY4B6KjWe
	 PdIm/VmF8V+KQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 698E4198003A;
	Wed, 23 Dec 2026 05:09:43 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 23 Dec 2026 05:09:43 -0500
X-ME-Sender: <xms:5p0ra9gyalOIZwQFPKZGluJGGz_WncVQTGX6aGVqwY0gcwjo1AeUdw>
    <xme:5p0ra82JlPiPdx5viv4r36lXHNMrnxe1SF1o03aH3UfuYxd7jAzzPBRLcBwTylBVX
    vxF38kkWun6yqx83fwfI7eQ5nqaaPuFokiUFLmmncrdB7ylKSdFpBMa>
X-ME-Proxy-Cause: dmFkZTGQ+uwi+nraY/9lO3TmEGPj6F1WX8JjgbqIXiRpE6noDJ0eWtCGsPFk2dTX4BXZO5
    SU7cgNSImWuVzKEDlAqL9ASq8rVWhXtJtGenJU3nHfx+7AYmpxNKWxUARkSqHlApfMKIbf
    iCwV3hursHgCMWwW0RN0WvbvJqA6KKx6sTR6lovE19MGql9tDZeIzEmfvHqe+0whUkaivb
    P4SGik1DS9yEDA73TONC84xmNqbNFL8SIYOrD9S98BEsYNLFaoHr/0hKTWqn5mQh0tjLvD
    FMxGRUjacOekzF45CMK6AXH5QODGnpiirqTNOix5FgbCaDra05KwLPNALt6j83n+EICoOB
    qyTf6Q1N7+bPXchPPgxN3/66qmM3HHi5YBz5nEYMMEEKfs7OQ01CZ/ermgORrS7aAmtN3N
    OOR76yoOtSBi0aBVgFSrhUIZtwsRoJq1mvo5AgkR6ykbbpiPvlDHVi0dHFwJ7dRTehKRul
    gFU/3ls+cLHVW4XFn2hpV+P7fFBMDjosF/RnJ7SHvSVr2Oraal+f6O6JO3tKTYYtEUN6/s
    ar/4RURRoGOd9euI4BcPKpxT9a9Vo/BIS3g5OdbQGie9Vw2j4VfVsmQobqQbP1NwuBev4G
    DosarXK7D7TN8NVDr0QQ392HLfGaXqSg3wmcD0wtUMnHay+bws6J4IBNWxoA
X-ME-Proxy: <xmx:550ra5MmIK2AQzaVSQnbTx3pX52rZu-RXtvaWOuId7BDxSX7V1demg>
    <xmx:550ra1TuyYYJFfCHSIQ8WGTFFTdrR4YEHbP4LYgMc81yaHLNUN8rJQ>
    <xmx:550ra_jA_8Muqf8VpwzyQpTpRzln7S04RC7DJIUQW14hDF6MHTMTvg>
    <xmx:550ra28YFL_5-8ABP1I6cC-zv-0z7czEV3M2Mvv8a_4P9GfmLAhcFA>
    <xmx:550ra-GX3j9QDOetRdRRlNMgz7i1tdj42gORC7RDoquGj0KZaQ9flWNF>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 963F5F8009D; Wed, 23 Dec 2026 05:09:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:09:22 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org
Message-Id: <1a85b45a-6ef8-4425-90be-b718f46d4dd1@app.fastmail.com>
In-Reply-To: <20261223030037.45272-1-ebiggers@kernel.org>
References: <20261223030037.45272-1-ebiggers@kernel.org>
Subject: Re: [PATCH] tools/testing/crypto: Remove unused chacha20-s390 test module
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, 23 Dec 2026, at 04:00, Eric Biggers wrote:
> When the s390 implementation of the ChaCha library was added in v5.19, a
> standalone test module was added to test and benchmark it.
>
> Now that the ChaCha KUnit test suite serves that purpose, this
> architecture-specific test module is redundant.
>
> Also, it's been broken since at least v6.18, since it hardcodes skcipher
> driver names that were changed in v6.18.  Indeed, this test module isn't
> wired up to anything; it most likely has never been run after its
> initial contribution in v5.19.
>
> Remove it.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>
> This patch is targeting libcrypto-fixes.
>
>  tools/testing/crypto/chacha20-s390/Makefile   |  12 -
>  .../testing/crypto/chacha20-s390/run-tests.sh |  34 --
>  .../crypto/chacha20-s390/test-cipher.c        | 368 ------------------
>  3 files changed, 414 deletions(-)
>  delete mode 100644 tools/testing/crypto/chacha20-s390/Makefile
>  delete mode 100644 tools/testing/crypto/chacha20-s390/run-tests.sh
>  delete mode 100644 tools/testing/crypto/chacha20-s390/test-cipher.c
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>
