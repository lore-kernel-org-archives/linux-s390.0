Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369903;
	b=ELAkZmxgC+X52iWhwSjbTQIrzrOxn7/aHXfEDJaSXQNAbtQbaruOXhLTO4eU+XdRnZ0N
	 oACIbANccqpRV1kp+jICQu5nkbeIzBx4w2hV9HFn2Bp1CiIVUo+V3VLauQ4yCOLCLTdQL
	 kHeChUgbrSGGCgcLI+ZpsJstWtlzlGCSJ4fNKZTiaZrImqUF6zGM9wwHY1VAKJ6KjCRmq
	 af5CkG3i6Ao3ZkwXqC3Hy0LecVTKHpO8XKBP5DUJ5ciWd5aVl2H+q5JzwXkocbUpsnum/
	 ukV519hPSSlxXvHBPO9L2UfyipRcyOL8sazgM8lbjArbKRY4SMiDyV57+/hu5amSakQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=skFtBnKCVtEOgqxDMibHGO6PNt711aS6fsaBCSNEsrs=;
	b=KzQTosUns8aPuBLbzv0/zhPgJXSLgSV9PU+OlsVKzNax6Z2iA73WQoJUWLlFCYpJFhNX
	 w4Yd0iXWUJBc62b6MQlQ1LaN3dg8yCQ2kpZFSYkjN2UI/m0a2/ALNKg7teCbNjpCOH81x
	 cUYPVmRQNW4YxyZd0dMI/bUUncGKs7e4UdZIc9TnoxhgaiXWZFehRFmnqhA51MfiiAaBa
	 RM8AzXO4rj3ar+Do065EtfRVa3NHndxg0P9PiR5l9DDg63uj8SR5jsrVxRkVu9kyJ02BF
	 COilhcsSUr6f07tLb1N2fLkFFHj9W1TX5H35LxHrQBB69dOnRuSBdpT5d434acYTqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7evzjPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3BC606A322
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 07:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7evzjPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0BA1F000C2;
	Fri,  4 Dec 2026 07:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369903;
	bh=skFtBnKCVtEOgqxDMibHGO6PNt711aS6fsaBCSNEsrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N7evzjPj3c61rddnq7U1EVMV3L/AAdMeR7zyYeyCsEFCBgFyntsuqCT7xRc/BBUGV
	 jKv70xpqENZJ36EL2WmW6bxgcMWmkVrh8NGwM7BiuTGxCciU6K6pmapRMFWjQnN3ak
	 2GJ89Ijt0uneA85WxSUsz3y7o+J0M5EpY+dh/PbmBw/mMI2K37wuS/XBcX3BIJ9XW9
	 EFt5d8CSOEFbr72SUnBR6QCLoJ/g43qvfj/rYZo9wFb3Clxxv60+QlvHbOznWV9nXu
	 b8Nb63KiAtfXFUVdU0+Z1dLhSuX2jEUoGmzSkDazf4aCfJDDH9KfGKg4DbWajCX0Kp
	 hlpmLZdwJnw/g==
Message-ID: <sashiko-outbox-249330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] arm64/vdso: Directly include the generic vDSO
 implementations
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
 <20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:38:22 +0000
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
- [Low] arm64/vdso: dangling VDSO_CFLAGS_gettimeofday_o and dead vdso32
  rule
--

commit 7c017d5e800bf0df985cc1885c862ee263cbf241
Author: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>

arm64/vdso: Directly include the generic vDSO implementations

This commit replaces the compiler -include flags in the arm64 vDSO and
compat vDSO Makefiles with direct #include directives for
lib/vdso/gettimeofday.c and lib/vdso/getrandom.c.

> diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32=
/Makefile
> index 00efdc5d23543..f521d5e4b5cdf 100644
> --- a/arch/arm64/kernel/vdso32/Makefile
> +++ b/arch/arm64/kernel/vdso32/Makefile
> @@ -95,10 +95,6 @@ hostprogs :=3D $(munge)
>  c-obj-vdso :=3D note.o
>  c-obj-vdso-gettimeofday :=3D vgettimeofday.o
> =20
> -ifneq ($(c-gettimeofday-y),)
> -VDSO_CFLAGS_gettimeofday_o +=3D -include $(c-gettimeofday-y)
> -endif
> -
>  VDSO_CFLAGS_REMOVE_vgettimeofday.o =3D $(CC_FLAGS_FTRACE) -Os
> =20
>  # Build rules

[Severity: Low]
Now that the only assignment to VDSO_CFLAGS_gettimeofday_o is removed,
cmd_vdsocc_gettimeofday references an undefined variable and becomes
identical to cmd_vdsocc.  Could vgettimeofday.o be folded into c-obj-vdso
and the separate c-obj-vdso-gettimeofday list, pattern rule, and
cmd_vdsocc_gettimeofday definitions be dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-vdso-gener=
ic-include-v1-0-8f4ed31bfbbd@linutronix.de?part=3D2
