Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923822;
	b=xcMcjPDS6r5xMS1yqaD6BabB9v1CXfQD+GQ+sOuwcWmohcOgc8/BOLYHKu11lCGuzG/J
	 VRbYRoG4xN5SAe121qc5XkcZD/Hqu2KAz8YQ0hrkFXNL363mb6lkDDpgm6BnreUqqR5zO
	 GH9A16FWsjp9/VhWI3YmJ/GZlptD43jiBTk4p3pLuU/pZluzEpj6jUQA2xDKoNjQL2INL
	 O7RIKcND+ukBA+2QnZ3jzxo8K6QlpyEBBvwNbJOkrQ2zLaS9c+iSB8cksrdUuS/6ElUaQ
	 mk/Y/Jgb8Z62c+b2e88uZzF1QTEFJ9RLOfGBnrZIolL9G4V2sCojzrriXln9cS/QgVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5jq4bpyJLAK3TZlJSfItQXTcrePqH9QlChXFBcGVzs8=;
	b=i/PXRkBDVrf6v7EzE5qIkwsxG8YJigzHwetBYREEUoycc10q78467nOxWpQ6yY0an3kN
	 83y6cOlKjJV9Sb37fWwdsMyc8vcHOeEo1b+VDzul48xa6MnWEQurzHp5jcIApWa3PaRPT
	 lp+ROnUSZ1RebvhmGlnldgh4pb36JamD/kvc5YcDg68X1rYHH2W0AAKohoioiqMq+laQq
	 sfac4pX66FMx/McYIbXlDypDr3Hc/9PObfNnganXnmYWvdCZmVytvjA1+V7kRt6sQ9eJA
	 UWWa2wXv0yS0nPSXQgog4dTuIVuHpshtjOb6b9qtsLv0DW74IFbfGy0gR3aUVHYrjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8485Jvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB12606A32D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8485Jvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD321F0092B;
	Thu, 10 Dec 2026 17:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923821;
	bh=5jq4bpyJLAK3TZlJSfItQXTcrePqH9QlChXFBcGVzs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8485JvmWZ1cESpYALxa3mT5u5AwqlfQuJM7jT7ppJTmyOSkbfFuF3jfGGTAx69s9
	 MBGRoixX1EoLujhNji4jiegjAtZmRxfaoe53WkxlkgAxCwC/YWxhmo/SLIBoW4JFyA
	 SSUvKDqFwD8SHJRmrI/MCnL71y6xxGZNg60qDaaqRR41oNxlp0v4zn0RU8IJFkWnD4
	 d43vWCYPXqJxqBE6k8kNl0ToWre3etVrEaA4OYg/yQB87TR4GnoFHT0DElIi70Z06h
	 8Y1GX1eQnkB+BQfYyMhp+cz582Xs5xjE3DTuk4+8d/pDHix3ouNghqUgZybh5ks5sf
	 1AZoPugXZkPYg==
Message-ID: <sashiko-outbox-261752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/7] KVM: s390: Last fix series for 7.4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210165233.277957-1-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 17:30:21 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, and 7: no issues found.
- Patch 2 ("KVM: s390: Prevent removing memslots containing pref..."): 2
  potential issues (2 Medium)
- Patch 4 ("KVM: s390: Properly unmap prefixes when moving or de..."): 1
  potential issue (1 High)
- Patch 5 ("KVM: s390: Fix NULL ptr dereferences in case of gisa..."): 1
  potential issue (1 Low)
- Patch 6 ("KVM: s390: Prevent leak in dat_set_asce_limit()"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and
4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210165233.2779=
57-1-imbrenda@linux.ibm.com
