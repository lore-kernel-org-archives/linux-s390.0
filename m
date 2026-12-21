Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853833;
	b=yaDIPqAQgNcIw0UCObwmSRiB+J7w0AXJnNNnfYN2c3ux7usq+fZ5ExgIrFaqtbpQEr2l
	 G8yIA31cz4N07aZkcGGslqasqKBjvb6HBV+wikRmUaPstMjMju+3jz7g7z86H5XNjgtGC
	 osRnVhsofDNCNfxnuBtsWvrM3nkO3KuToabmbCeV9F4pSdjN6G9p9Jx/Ii8LxwZb9zBpv
	 SBcrF96UG2zsygPZCBUyglICLlOx/DucZTiZYtR97F+SozL2pmkkbmnE3/rWkoVRXJCFc
	 a5kqoQsgkT7Xp9Nk9qA2iXCcOBnCLVIQxrWou/r0cL1/ODQ5vtXmAUmunwKIV7OG5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cI0pmstZZixoPhrWIKKDtwR4dCUfKG7uNMGb61tUMxM=;
	b=RLP7SHA5m6+PlRc4bQDuIaGO9Bvr/VCrTKRAfP1hYTDyg/ffLLE8Y0PUdfDVFuKboS77
	 rDKrDgLbj7han/uvVnFYezYnU14GS5wLje2WM02io6YcDyYEEAOag3YZBipjHCwfsdmPS
	 YDBPb7HjaAKgj2kHFe9NospQ8TUpai6C2wkQa2yHhBVd9isuOHvwUvE51IIas5oOGit7H
	 OcMuccmRiZt/0ka9QMTE8LeMHX359v+jYMdTojLuS71IQ69m+2PAcurG423xGvqzyJ4Jj
	 5CkFoVZRq1e711xRxud4a9gbhsMxjWtum6FvWPVgJ4taqNwoQ5g0l+OTnMN/V3QupMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ln7I6dso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB122606A696
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ln7I6dso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D6A1F000D9;
	Mon, 21 Dec 2026 11:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853833;
	bh=cI0pmstZZixoPhrWIKKDtwR4dCUfKG7uNMGb61tUMxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ln7I6dso2+3V5NN/7jDVmL8FixpRR0chwFtjB/OvY4aF3oEB3M9UWdvDPv6lHvFvP
	 lFr7VHQEq255unGx4bv3gnsaFOn5IhBvncYsIB6WmV3/uUJTBpEA9NfgFo9uqE6nSc
	 WpXIv9o4fcWPr2LM9oFU0QZsN7nUE8ns3aU8SdwFUs9oFCVfDdOMGfXgJx7fVYZWiY
	 yhbBIfRyTBghDcb7MtqOv/NgSc54EdE8jCO2YVM4qha9IsU4wra2iXDVDMW9veuZ8k
	 dNlSCjLdElPhSK7yOWBYKeXIq/O0SPkYMwPcQwBYAf8WBGIHpvnp182nttxVFhkzVO
	 egjyC9M4wKQMQ==
Message-ID: <sashiko-outbox-281577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390: Get rid of Makefile.postlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221114332.1628735-2-jremus@linux.ibm.com>
References: <20261221114332.1628735-2-jremus@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 11:50:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390: commit message names generated relocation file vmlinux.S
  instead of relocs.S
--

commit 94554f7940c8ab11bb8575a0f85e0b03b88446d1
Author: Jens Remus <jremus@linux.ibm.com>

s390: Get rid of Makefile.postlink

This commit removes arch/s390/Makefile.postlink and moves the generation
of arch/s390/boot/relocs.S into arch/s390/boot/Makefile using
vmlinux.unstripped.

> Instead of generating the vmlinux.S file (needed by the decompressor
> build to construct the KASLR relocation tables) as a vmlinux postlink

[Severity: Low]
Should this say relocs.S instead of vmlinux.S?  Both the removed
arch/s390/Makefile.postlink and the new rule in arch/s390/boot/Makefile
generate arch/s390/boot/relocs.S.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221114332.1628=
735-2-jremus@linux.ibm.com?part=3D1
