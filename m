Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995059;
	b=yyFaJNQ+bIwHjor/9KAci9iRnCXeDXbEpwl5IrulZm3sbrZTFbRP1Ea1nFxxSqV20ANW
	 4Xf2k4sMHtHrjtj80C0nGcj5Vd8valiUVPaGaBHVV2bg43BknQ8zOu2xBnpDHF5ZyR6/S
	 wJF62qBz9bQRGwx+FRC6xcbX5NYwQbR4S2A+LihjEifz62NoyqIHHcO48bDEW8h9CCtIN
	 OgfrHGymaHZoH7eDPHjOPURCKG5tXW02wnxZPx8E0EHzbExspMdn2JM7UxyFd2E0PEEEe
	 o1leutiMiSGrTMWpcujFZ9pTZSZs8Xk2Lg8zaLteENpRi+Z1OFbmrMXaOvIUt+9kJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/jaIOo7xB5Y6ITaf5fuvZJJNzusYSWsOcAiYNvGEKpI=;
	b=KwCzH04uQTExE8YEbACPj3eDgTLNl8l/ND0HSByvVKrUaTjEsnzPZUyXdMhP1xvrhgi4
	 xLu2Byaa+vOLm9SQlSDCiEH9FfFczpZdWECHlEznAirLZ4scEH5/Ap9oOamULOVk+ETFp
	 EGG2uTJmomJgJFqj+76DB8263AlLjcdcggRfW0vFt/g7+YVnvWqfASPSihcZVonOS7bPp
	 yN0GZSFhB0coIJSC1Vdj4HCezsL2sSf5UusSO9xu0DvS50K2huJiuGZ7DeJz5KlHcZLMe
	 as/ygHK5zVJOFm5tasS9A/a0Un4Xo6CEo1b/ULJKigY2jstXqRfe0ZU9NiHTpgv0mrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWRmmxwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C693606A31A
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 03:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWRmmxwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91E01F000D9;
	Wed, 23 Dec 2026 03:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797995059;
	bh=/jaIOo7xB5Y6ITaf5fuvZJJNzusYSWsOcAiYNvGEKpI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NWRmmxwb9MPp0NZfrzOh+02VbPANq0p85bkYMj8Ps8p1aB8XUnyrSclHpZhubLF9/
	 eAqOmqxX2Ijw4858ef3NlFIO4joC/yAR/zVQRgiT9Wy2AH+H1zex9w8/hHG5n7HM+L
	 lK1w8B/RnsvdtF1XpC3Dcul3M49Ggrr+A+dBrJ6S1Lz31l0yz/L0Dlu69GcoMigeXh
	 bHcfwltcTt0BCgVbueCtCFDgZZ47fZVsNsdkMkQMXBZJN9VtdpJ20ByPw/SIdRIRz2
	 9ysEW+8NkzmIQFPdUEMsHXtmRp4YS1gZUGOszPQvAuRdyeur6Vpjj3YGMlV/kEHgb+
	 /CN8ewEHXiWNA==
Message-ID: <sashiko-outbox-285317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/testing/crypto: Remove unused chacha20-s390 test
 module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223030037.45272-1-ebiggers@kernel.org>
References: <20261223030037.45272-1-ebiggers@kernel.org>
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
Date: Wed, 23 Dec 2026 03:04:18 +0000

> When the s390 implementation of the ChaCha library was added in v5.19, a
> standalone test module was added to test and benchmark it.
>=20
> Now that the ChaCha KUnit test suite serves that purpose, this
> architecture-specific test module is redundant.
>=20
> Also, it's been broken since at least v6.18, since it hardcodes skcipher
> driver names that were changed in v6.18.  Indeed, this test module isn't
> wired up to anything; it most likely has never been run after its
> initial contribution in v5.19.
>=20
> Remove it.
>=20
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223030037.4527=
2-1-ebiggers@kernel.org?part=3D1
