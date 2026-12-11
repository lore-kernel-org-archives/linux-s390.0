Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962166;
	b=wLxtzQ5Ol9W0D5BMo9zbjfQBTL+g/3z6ixO/vmNDCFmmFhf+3zMenNJecdbb0zRo16mK
	 4KYKLJVnWP4ttyiCrDFRlUFZAhgmNAIdHck7kii8z/bgZ5UfFozmnSSvhiRkfCUgfKwmR
	 puRPvzcY8wTvxT9VvLScUESD4cwVeBEd/3I0jCm3bTHtjEWUrHRXLA5AA2cgxfwyszC8f
	 LcT2jjLnQuQILOsP9AhYxMJP4ZMozfOCz+kXcpqte7aJtQ0xLzaEO8CG0a3eyvBPiK9JM
	 TRH76qFuddqfu+6m2tAqVi5dDG4+DKjfcfpjrGhLOQMqOsG2nw2kTdjqodnIGaOASig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FZgsrabP9Ks47Rsr7szfYPsEIt0O9Q1Fnf8r6+PWR0o=;
	b=ZMiK61qYkHGaQcB003fFmxNlwuvFQIBDvn+sdY2FVU9KPyS7R64xycAlcgdEoe8zYpyN
	 HQf2C+nezA0coBOp1cIp1P1IJkT1YA+6sfsSbOpg4KXuJ6e9Q7ENjjtCtwTsxsu8S3lEu
	 kRXcG/p8WCnFdXizjtylY05/3pmdfiayr6/U9jJude1Y4Fb0R7yi4xLTK7oC5Qo/o9B82
	 JauLCZSJUz6ljVu+Z7+674DKvp2XFA7b6V4IqG6SAge+/N+DqwbLPLKEfQBx6fKGBeZWS
	 BqeruQlSqdmJvIbRIqBxibUU40hDUEBZSMuAIx5nK0yAIjnshND0KJd1XurdVm51pSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCNIbFEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8AF606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 04:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCNIbFEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544DF1F00A04;
	Fri, 11 Dec 2026 04:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962165;
	bh=FZgsrabP9Ks47Rsr7szfYPsEIt0O9Q1Fnf8r6+PWR0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TCNIbFEuTobf9B9zo91/ne0vf5LkMP7mXimToqDxXZF3pRuMPM9tDfDiLz4FxfuW/
	 RO5gC0nHvZnYliCj17C85oaauV7clq14KE+CiC+EVUNq6wxtj6orAt0jmPnnlKzsbH
	 b0dkJP+fbH7U3cQJN5jWyWvevyRwC9SoUptFqRiISEI6qMxdnmp4H47+ppT0fAVgcy
	 7tkX6sL9jY4L7qVAeRuD+jWoRGjFX+JrqR7khnsfTiPJnzcG3TRIqt+kmW4yj0AQYC
	 ZWQPNnKfjk+XqzcMu1yYlKn6rgm/PRw5tOKFfOGIbZti6vmpIPx89zg913gN1qs2Fc
	 D8ftsJwmeuGKw==
Message-ID: <sashiko-outbox-262551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] ppp: retire BSD-Compress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qingfang Deng" <qingfang.deng@linux.dev>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211040148.10675-1-qingfang.deng@linux.dev>
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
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
Date: Fri, 11 Dec 2026 04:09:24 +0000

> On an x86-64 PPP-over-PTY test link, bsd_decompress() rejects the first
> compressed packet with DECOMP_FATALERROR. pppd logs
> "Lost compression sync: disabling compression" and the link continues
> uncompressed.
>=20
> The decoder extracts each LZW code with accm >> (32 - n_bits), then
> shifts accm left by n_bits to discard it. On 64-bit kernels the
> unsigned long accumulator retains the consumed bits above bit 31 and
> the next extraction reads them back. With a fresh dictionary, the 9-bit
> literals 0x21 and 0x45 yield 0x4245 for the second code, outside the
> valid range.
>=20
> bsd_compress() stores and compares the full BSD_KEY() value in f.fcode,
> an unsigned long with the prefix and suffix in its low 24 bits. On
> big-endian 64-bit kernels the four-byte f.hs member of the same union
> [ ... ]
>=20
> OpenAI Codex assisted with the commit message, cleanup, and reproduction.
>=20
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp=
.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211040148.1067=
5-1-qingfang.deng@linux.dev?part=3D1
