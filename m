Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230031;
	b=K/dLZF83dGMabVIWsZ9/BVEoA4VcBfkE/y91D0pl9g4ECmkZTYFxLWmEsiuORIMue87A
	 qB34KPhiGM6f1vcLy8hzII2jC+PBkRbBQ5W4LN5mZvhiJuL8HaZrsJuuLP82mzx+8hIe6
	 A8SFnlN1o2dk8HsGoHxAdnw8RJ41NsozfMGZspyemanybtgLUC3Uhs3l6pUdnNh5yx2oX
	 d2OwLLMw44jKtiGw5mTXpBMMXLUdE/+8ecHVAAOWLXjiDAOC7Qvz2SqTexcsrDFGau2wL
	 Dao77vJ2Tw5MSFhJz7oObiJEPaqZ4otUvd0urDTpa8PGXlbAcBM8pwxnzCOJXNTH+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=U21w83UISAd/qf5gpaHfu6VJNUQbEPSVSL7RE0Kjm3k=;
	b=IXyFgzfHd7X/Ki3iVlSCoOiGm/1B/0nymErgvz4TJ3PmN9LetsSinwRpW96+/AeNNejw
	 30DnizE94rnPDNzh1jZaT3porWOTv8EAPra4d5Psj5BKs7xtnEjnc8OT9np+9YNl/1bOI
	 D3Eman2IJPwbdgNkAPxARmzyN9DKVsTgW2PLrD5yVVHHTTrg43FVgYXmdCSkemJKxdTb3
	 wsATxwBlh8wCwVTrfqi9ThfHuNXyOY0t/PU+MepBVKW1ljotNxB9GhT3FsCXW31cQqGY2
	 RHyL6DbpjaZ+6dqjNPPHTNkQbanJnP+M5FgLVs8uW88vbulgh4W5Mt+fcnDDXqaIXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE67kn3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6254606A322
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 16:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE67kn3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414A41F00896;
	Wed,  2 Dec 2026 16:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230031;
	bh=U21w83UISAd/qf5gpaHfu6VJNUQbEPSVSL7RE0Kjm3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iE67kn3J/5CgoICT/fAaR0SiecQw5anOy1xTPjFxOqCtcK+2dj2om52sfiWvvPijD
	 w3iPjnSXewTnw+WmYssSFIaptGVgNE0p7QyPDuaPIrtRClOztX1bMcj4QnQo5erIpw
	 v72TqYK7H0UfVA1xPblnhUGGEjCVZw8tecikSlguXrIbS3JJ9LPZtN9V+QZ2XAb4X5
	 /vW+JZ9lQw3rmCWDBqNTK4+5fBdkzyYgtxWn4y0yj4Gg717L3yIrFQHxtrvuTz2LTd
	 SsvGfsavfhvbR7TO5r5XopHP+h2uG4KPL1Jn3qAw7P44ClathKNDrgBIxzSXCc/2ja
	 XAzNS3MDIbsqQ==
Message-ID: <sashiko-outbox-246250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Polensky" <japo@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261202163721.2587240-1-japo@linux.ibm.com>
References: <20261202163721.2587240-1-japo@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:47:10 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/rust: missing Fixes trailer for commit 3f70ebe63858 in
  commit message
--

commit 9bb7f05b63052cacfd3fd0c009198517ed028f0a
Author: Jan Polensky <japo@linux.ibm.com>

> s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=3D+back=
chain
>
> Newer rustc releases reject -Ctarget-feature=3D+backchain on s390x with
>
>   error: target feature `backchain` cannot be enabled with
>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>
> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
> attribute instead of the generic "frame-pointer" attribute.
>
> Switch the Rust flags to -Cforce-frame-pointers=3Dy. The target stays
> s390x-unknown-none-softfloat, which is required to combine backchain with
> -Zpacked-stack.
>
> Signed-off-by: Jan Polensky <japo@linux.ibm.com>

[Severity: Low]
Since this fixes a build error with the flag introduced in 3f70ebe63858
("s390: Enable Rust support"), should the commit message include:

  Fixes: 3f70ebe63858 ("s390: Enable Rust support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202163721.2587=
240-1-japo@linux.ibm.com?part=3D1
