Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397744;
	b=Az4ddfKZ3j2XGXlmilDFfIdXCfXyZRclhraT/GtpKN5TOPfSIXnMLLLqGGureOo+5vfP
	 s4LDhmTIAubRnrPhNyxdwOL1NI8KW3qYYtfqvDqf+i5YXpTF2NQBvZPID06+0IGdSygi4
	 OpXYZEqQ9Q4pe1XmMNhnIVGODAaSEbn17xfWEBfSy9M8danuXhyFnqDBObCY3nh9upwU4
	 F1FzKaN0MW+Ooccc2/NYYskRBvDdAhsqdabV2/i6TWnaKZrEfruaOklN75PRyuNHbm+88
	 S+0pyl36I+4jIeJO3MAQQ8BFTkLrsl+6qwp8pzxX2jK/ZMsds4bclw/eyeoOV5YJ+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XrkOrGvmGp41S85b/f/7QFDtJG3JYVU8H15KBSaGgMc=;
	b=yGOJ+bc1qls8Ljx3yIXGQGmM5/Fvo4oZZQLw+6cJv/Tna3NhgfIQp3rXKmIXPj6+IA/7
	 PHMObH7kYJ1sqlJ1KhkwOc+RKINA26WVojVMLBaTaMu4ZMuCQ66sr0iK1DphIlq4C+QYF
	 O/W4m7U1y2HEW7zt12eBNHuXzoOsYib6oyO9v71ATeXavHEGs4OWoeAgXUjibcSFTjfWI
	 +QH/KuOuQxE4zMJrcviud2JGfmtuKGABXgxegy04pPYBncHgB5aSBTscXDSETY4FxiA+t
	 1d/RnckeKPSUCzFFj77Smy9ZrB5J1bSt6uWKtwlzn7PQo9slhbgQsYRjZuSk9T8QHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HMcp/R7p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A0A606A322
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 15:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMcp/R7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3B21F000C2;
	Fri,  4 Dec 2026 15:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397744;
	bh=XrkOrGvmGp41S85b/f/7QFDtJG3JYVU8H15KBSaGgMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HMcp/R7p67lR1v2l8FjfftmZXrayeAV8jvQSbKUMiTXwAEvTgVHD4L1E1ek2TicM9
	 C2gy2Ae/xJ21Yx1oiOZSy2HMTKoKuDnRBjUhuzlyrLuQmZBeJiLGOUOFVFCG4vZBIG
	 j9eNIm1IiDNKHOURdJYUMKBE6DOhVR5tjLTp1vfxy8e1qFkbU4o6ul7S/q94XK6OXw
	 eTxbgaKVfgJBhbHrD9pRR4ZzoR6CKuGKm/t3KSP2repC9TplQcSlFkdvCtNLSzL7/j
	 zj5aSe9l+uzIi9NqIp+L/5+deObK2LYY/f0LlSAfHtFbE6oTOL/J9IrHgi3zZCHJMo
	 U/nxj15/5GzYw==
Message-ID: <sashiko-outbox-250086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: firmware: platform-accel: add yaml
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204144529.960326-3-svens@linux.ibm.com>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-3-svens@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:22:24 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: firmware: platform-accel.yaml omits ibm, vendor
  prefix
- [Low] dt-bindings: firmware: redundant subject wording and sparse
  commit message
--

commit 96caa6c7ae9ea1cedd3eb34736d8972af96b5d88
Author: Sven Schnelle <svens@linux.ibm.com>

> dt-bindings: firmware: platform-accel: add yaml documentation
>
> Add the yaml file describing platform-accel. Also add the file to
> MAINTAINERS.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

[Severity: Low]
Can the subject and commit message be expanded to follow dt-bindings
conventions and match the diff?

Documentation/devicetree/bindings/submitting-patches.rst recommends omitting
words like "yaml" and "documentation" from dt-bindings subjects since the
prefix already implies them, e.g. "dt-bindings: firmware: Add IBM platform
acceleration for ARM guests".

The body only states which files are touched without explaining the s390 ARM
guest acceleration mechanism, what cpacf and dfltcc represent, or why two
compatibles with identical properties are defined without a fallback.

It also says "add the file to MAINTAINERS", whereas the diff adds a new
section listing both the binding and drivers/firmware/platform-accel.c.

> diff --git a/Documentation/devicetree/bindings/firmware/platform-accel.ya=
ml b/Documentation/devicetree/bindings/firmware/platform-accel.yaml
> new file mode 100644
> index 0000000000000..056a62b05a7cb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/firmware/platform-accel.yaml
> @@ -0,0 +1,37 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/firmware/platform-accel.yaml#

[Severity: Low]
Should this binding file and its $id carry the ibm, vendor prefix?

Documentation/devicetree/bindings/writing-bindings.rst calls for naming
schemas like compatible strings (vendor,device.yaml), matching all other
files under Documentation/devicetree/bindings/firmware/.

Since this schema only describes IBM-specific compatibles
(ibm,platform-accel-v1.0-cpacf and ibm,platform-accel-v1.0-dfltcc),
consider renaming it to ibm,platform-accel.yaml and updating $id and the
MAINTAINERS F: entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204144529.9603=
26-1-svens@linux.ibm.com?part=3D2
