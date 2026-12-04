Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370085;
	b=PJnQYoa4jJR2xBF2a9ql20S644gTaevPoCmIPNID+AFhDXLtaJil4MJIJF7Lb08g4ags
	 GrwDuC0m5xTg9XcO/ORXhIBmg36J9e+k7WDcmCEpnBlpbQQDSesva34kZ+iRN/Z9gM1NH
	 bS8h2y7NT6K/EpczlVnJZOh17220xY4Pvh08sqwSmZp8w/aR28uc1yWF6Hwv8FrewoChp
	 BHcJfBgmcRATPvFv6Co38KBNQQzLcsV8us5MMT/aO1Nsk1SnFZo7sXb3sTamIOyr3c35U
	 XDuUxLGqIh4lMMdVpC22MSKEPkRMwMNu9yXcIs6O+pmuAUJJUJh6TZSX+3OtPrhBL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/oDdFG3Qt7RioL5x9+5uE83phALI2wYWZlyzD6+uo6E=;
	b=NFhk0bSrKM+jnpOLiwxRSrvGqHbKnGcD5D17Wghno6SNCq49UKheCy93TImee73rXhte
	 k/du5geA9gsgzyEODfPQvqpk5MyLt7FEC1UnQCNNsaaWAZqpJbinVOVZtSas5BDf4uT2x
	 HaOgDstl+AGLYJ8VcLmvzA27X0VZ+YwHvQquObGVe+CfX14+WBep/9ReV9JCSpYqQqYi9
	 YsLMQhkg7q+1fHcoRo3nrSjIn6iKiJDvI3R0oXju0sjrbm1+jDwD0jeh5EtxjoTuqh+9L
	 LmLBJQ6MO/dfTzyFnmgSugT3CUr7eySLMB1U3tX0d4A9u4BrzEneKf9F6Itk8f2v0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N8wlGPa/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B004F606A322
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 07:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8wlGPa/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5256F1F000C2;
	Fri,  4 Dec 2026 07:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370085;
	bh=/oDdFG3Qt7RioL5x9+5uE83phALI2wYWZlyzD6+uo6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8wlGPa/8kRth2cx2qp+wHtpwyqLCe7x/hkv7MMUgbg3RYXnDs4sypX2eczrn7cu0
	 C/5NIIfPgKCYGXuJsMwuDQCrZOWrKOzJW3skaISXw2FcJ4+kWh53MgVIV2EfN6rZ2k
	 ngWaHFRzwgAVrMywU4R/r62FpM91MvFUVcJvO2fOPAblgoqL/0pqxqrxZCNhDygCb3
	 wCGk+4WmWLSgyTc2jfxFr/w4X54eiH8OeRtEnhh8BFHkysmp9FtZok/SyCjHkHVJvp
	 UN+8WK0jne8oH5mIspzZd9iY5w/RB1orQlGi292/5SKl17EdB6eJu+F+CToFCzvPAR
	 ZWLkZXRD65FhA==
Message-ID: <sashiko-outbox-249337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] vdso: Directly include the generic vDSO
 implementations
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:41:24 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1 and 3-9: no issues found.
- Patch 2 ("arm64/vdso: Directly include the generic vDSO implem..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-vdso-gener=
ic-include-v1-0-8f4ed31bfbbd@linutronix.de
