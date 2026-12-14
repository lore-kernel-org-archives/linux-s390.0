Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281283;
	b=cqgJhtcqpBjCYb/OQoBjwYUVhlNsbNRTARcK3d/kNZUGipsCOAxBMH9bXkiVVUI3m1rN
	 oZpvqMlKoDWNQwh29ERg8ldwrQLIc0k4c6wJH6RNO4uDBZwZoJm2LtdIV9jq7Rsain6xQ
	 VGKFb4RCY4ki8YeYYk5b06VwoTspebbyNN6Taer8l3uDuDG9mG/TYr3503rebopCMdiPM
	 1ZyEgD19Ue53F2tOZiVptiNWtdo3LXQTl4Lym/bS28rbVMVjzr2BDhoGE2p/JDxzmye8/
	 6rNcGoYtxJoHiDXpx3wusvbqgi6C1p/gm1Y9RWOWFQQ65XDC0LYN4cPTNsPX+ANlIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oeHVzdskz/+WDIVvc9XJsOQhilGhZHZDu92g11jqMYs=;
	b=j5caGTYMJqgbulQgR2tVQcf7BdmUJt8MYw/kZvVf4hlmnNB3taSCXcLxQIYg3Ofp71tI
	 So6uwPbHNgd8thqxd+alGiGnWf2vsW1Hv7pBY1wf8GsbyuXX1oALCtwM9d70sR+rCTMoU
	 Nw3hWA7+AurSbFDYvjZ5oj04Dt3m85uNm0gq67DcHhbXA/21MC0XuXe45/Qdlft32lHan
	 GZpbuDCu3p0gDtfIgKduj25SlLjTv79q5pZr3IVNB3qWGhZ5fu7BTst3qK0ep5XlAs7uS
	 0JHrVjanoSr6Px+SPWRzwLvnf/0XNiYVBKKyCAWw6BXGTU/yXBuYLhquZ0oF2HJxDbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E28qQnwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC4C606A68C;
	Mon, 14 Dec 2026 20:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E28qQnwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2F91F01564;
	Mon, 14 Dec 2026 20:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281283;
	bh=oeHVzdskz/+WDIVvc9XJsOQhilGhZHZDu92g11jqMYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E28qQnwqvrokaJYtAP5CMZ6Cd2NlqJtV9FPuDrlL5dTMYDm7XxNz3UVo/Mfm7YJKq
	 BjdDg8uvMjBjc2fzwx9wknxbluuIhthoWsHSJzLeBaJR1tK6QqGo5+EEmFnkzBPGv1
	 mRPUo+vnutPSPl/KP0x88+kcDVqD1NPW/4AehPwaGqBbvt4vdnSpUfEsNfx6JFTroG
	 1Ag2e/4nqHdNY88tX0XMm8OYmlyBJ5e1oBAwfcA1qfqh5X/flhvxxgJa840rAo+owg
	 2aW+w4g9W6hgoRq4DWVBqc2zTd5tgvCs49sYffhYArUkDGGnLjQAuwmQCiGI/gOa2Z
	 HYBgLZARL/8/Q==
Message-ID: <sashiko-outbox-269457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: firmware: ibm,sfa: add yaml
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214204250.1165227-3-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
 <20261214204250.1165227-3-svens@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 20:48:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: commit subject uses redundant words yaml and
  documentation
--

commit 1fe2caef1abb2c64f15522b1ab4ca2ddf983e372
Author: Sven Schnelle <svens@linux.ibm.com>

dt-bindings: firmware: ibm,sfa: add yaml documentation

This commit adds the devicetree binding schema for the ibm,sfa memory
region used for cryptographic and compression acceleration in ARM guests
on s390, and adds an entry for it in MAINTAINERS.

> dt-bindings: firmware: ibm,sfa: add yaml documentation

[Severity: Low]
Could "yaml" and "documentation" be dropped from the subject?
Documentation/devicetree/bindings/submitting-patches.rst recommends
omitting "Documentation", "doc", and "YAML" since the dt-bindings prefix
already implies them, e.g. "dt-bindings: firmware: Add IBM SFA".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214204250.1165=
227-1-svens@linux.ibm.com?part=3D2
