Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809249;
	b=2wWfbHNSo/7nOjzErafAM2ASicnw0s7X9xVreQxGjCZj7yp2awnRHNLFtV3mV1ptwrxR
	 qtRLglsLjIRxprEWXJk2KYftBJqDFQ4QzeNH39LEbKPC8UJM1DQaBOi3VNQWskw8seD0G
	 AdENqiXA6psfVBnI8lYw+I3iBN29IVpPQ9EZJw0HT6MfY9LY3IsuMIue1GzDjp3MbuvMz
	 d1C3PzoQ9XsD0l57uHMWa2HpZN5qqizJwSgfs3lCUzBAx82EVNtu8HTCljA9qz4ySqOEa
	 +F/pAadT+NJLyvWhCRxK/F/HrqoYO8wRlbB9uUYAj+Zy+/1uGkowJq5DEd0ouILNOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2fWjloj6MHuG20h7BGdNNUmiAGmHZboUGdB1X4EmcIo=;
	b=Xeepqb1jS1Yg3dPTXgshsLKws0tBlvArNy7V6irYRHphexvMCSLBEOy8bDnbOqJxkrzL
	 vcWIP5yGfwtVWA+p8HEUuyrc93SQmK9JDhXmLg/fBUjKclwuyt/4UjePb3gr7692DJ7iG
	 wjmmUssfEYgrkFJNPzXje4uhYzmk7dFDS8TanHWxNMfc5+x0hYW2MMjKgonurRm3Ytzv0
	 48js33KtqfaympqEX+Gcza4xUlfnaTq0vxohewznhiwogIQRRcl/gvJkq0G1Fd5GHsvKn
	 Nhs2LR4yn0lk1qfMTq2zRCt9uSBhbLzs8DE7otrCzy7TqUrUMDOEw/9l7GvhjYfrH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6uRtxZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9337F606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 09:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6uRtxZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379801F00A06;
	Wed,  9 Dec 2026 09:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809249;
	bh=2fWjloj6MHuG20h7BGdNNUmiAGmHZboUGdB1X4EmcIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6uRtxZCAbZHJNZRA/MW5w6wHJo9Lnr1AjEIojXGHRggFx5oj2giQB4NxFijIx8JX
	 kwkPxyR1V4AKJF5uTEooIrKLGpoWRPoY8wDHe30Gy3zBTY3n4rh/tHyePlYnGC49hS
	 okuhGkxDEMIFITKxa0mtedwgCQhPUV9o5iRMCu7tmObEBl8uP9mltaPworsLiiKyok
	 7U4qC304KdMQ/acIJqlSmIh74eq0+cBBX7PnYaxDp+PkbY1/U2Emlej4fpqsXR0Lt2
	 hv82xxfFQDmJEgNnuO8FYukk+UtqnM7N7bt7QgQa8/ERpNEOTzHUVDtwqXeL34L36V
	 b87gQQpqUEmGw==
Message-ID: <sashiko-outbox-258418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] s390/dis: Mark insn_length() __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209080247.2906800-5-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
 <20261209080247.2906800-5-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 09:40:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/dis: missing Fixes trailer for insn_length() kprobes
  recursion fix
--

commit 12afe086ad4aee8240a0af4d14e30ec335b92503
Author: Sven Schnelle <svens@linux.ibm.com>

> s390/dis: Mark insn_length() __always_inline
>
> insn_length() is used during kprobes single stepping. To avoid
> recursion, mark it __always_inline.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

[Severity: Low]
This looks like a bug fix for kprobes single stepping.  resume_execution()
started calling the static inline insn_length() helper in a882b3b0676f
("s390/kprobes: use insn_length helper function"), so should this include:

  Fixes: a882b3b0676f ("s390/kprobes: use insn_length helper function")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080247.2906=
800-1-svens@linux.ibm.com?part=3D4
