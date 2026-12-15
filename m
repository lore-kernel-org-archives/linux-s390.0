Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345367;
	b=Bw1rS6+QRj6JW8q86NaQ+a9aZORJwXPD4raZI6YyNHeT9wGzfbpS27Eu7Djkjk0llo3O
	 Xe8g/qApTmorKbkHhLKhLu9XRxd+bW3zEm3FWCg11onRlgPd2fOHdVR/9EMcVeioXhWuG
	 TqVAdNIYL790H9ZBKT4ABBd/16OYLLLi4D7MoTI3f3usefVJIHUt1cbHF+Oj7J3weUK1d
	 tyFpN60dsJp2dCuOA0TtYAt23bFk6CM+UB+Ivw5uFIVXjZFA/dTShx6o6oHVW3oQwPBTG
	 hC34WCg29lBXDvKNsn8ogIzlrdDy0VmB4sivZEsFR3vVnG3oT1Xjt7Onlu6qpiznX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MEQMUtYOeYy8H88himHV6VgciovCMKYi+g9ZRoTzix4=;
	b=uc0VBg6Kb3xzmsfLKOdgu/UqPzRl8LRhWFTCuFa0FohnxQwjYrRTf2L5nxoU5kv4N7Nh
	 VvJQHBYXsrNndUGQCXb2sgP0przhwbFVhBbqaE5omztUCr7zrTAfUCDaKqjBhlmjm25ix
	 zqW5v+MJmenc5VTFkcS9Stv6u+qp1DvoS6XuKU9lCHhTNoeKnAi5MyDhXKJo+6FmqWnaW
	 z1DaiLZtU8SaMHoPjoj6685nRuwXZw98hTYka+ra7TjC32AyPH4kEfvS4f+8HMLsDLLSS
	 ykhEeGZV4tEGrLF6rUSgp/I4mj5btfFwLn3A7ukLGe3xvUuByndSOyLgfcJce77w8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgQRFisr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC05606A336
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgQRFisr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F302B1F01564;
	Tue, 15 Dec 2026 14:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345367;
	bh=MEQMUtYOeYy8H88himHV6VgciovCMKYi+g9ZRoTzix4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgQRFisrofLrkyXMJ9tVHBj/pkoT3wRfhczZDs5wjEKXbEjrq+rFuEQ7UhGYCxJfo
	 xF+pVSLjjO2myyPmN4xiwC3SV1aMBQiaQMzHH7koUCHjjJpjzicBvgdJJo46UNGPH4
	 oF09426Kcq9zgU25f0Z5HH6D86FoVsDjCzucfKJk2UhGqtuGzl4F651bbEvAFCaGGr
	 9Dd8Qajio1muDf6jy5zDZePOaCcg7u3J0xiIjln55YPxzNKz7zO5t8i+mREP/26v5o
	 hvuF2oxF9LcqmSWO2xEUSW8sTo5jv6heFdedyTconGAyZWViADE0LfW0HAsxrP5SBD
	 zWgU5N22zHL+A==
Message-ID: <sashiko-outbox-270834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Polensky" <japo@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215142320.104843-1-japo@linux.ibm.com>
References: <20261215142320.104843-1-japo@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 14:36:06 +0000

> Newer rustc releases stabilized backchain support on s390x and reject
> -Ctarget-feature=3D+backchain with
>=20
>   error: target feature `backchain` cannot be enabled with
>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>=20
> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
> attribute instead of the generic "frame-pointer" attribute. Older rustc
> releases do not do that and still need -Ctarget-feature=3D+backchain.
>=20
> Probe for -Ctarget-feature=3D+backchain and fall back to
> -Cforce-frame-pointers=3Dy if rustc rejects it. The target stays
> s390x-unknown-none-softfloat, which is required to combine backchain with
> -Zpacked-stack.
>=20
> Signed-off-by: Jan Polensky <japo@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215142320.1048=
43-1-japo@linux.ibm.com?part=3D1
