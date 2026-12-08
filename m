Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719842;
	b=km+2nT+oWwzkdTwqy3ZOKJ3PDODHpl/Fi35pUJZNoalq2f5EiNioDOCac/a/oQJ+GK+m
	 3sSqIa4UjhtJKEWGGsr9t4tBUVWMn9Wm0uxPomdgx0HL9yF7ax7mTVUjr0xJ3O04ThwDL
	 mae+2UT3sF29qBaIDvBkLl3PxGB1dJolKfOtWPQGjEjEUKSxyufLwoZ0rDReAMiVXS3c8
	 cUTig1ntwhkp2MtJjUWwbwgdGAxIjkV9nJAtbqp9+6yJkjpUF0k1VlVqEEiBCJ+qYMESF
	 TrJH5iJReOWxCFy9D6TDoIEiMh/3BUg6mp9Atf2qD/qiYEqPohi1Rw0TlLMWteIpHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=StY2IHKslCACHwcCTA8QKtHEWTZ7rfnkq8D2Tl3AP3g=;
	b=GMa3joRPuv2MCKJCchzfY407nmYwNtNWf9p6ha2DMsck4MhMC6goKb4uJMqdNFn3MQmm
	 H9bp5cgPhp8f3uh2jxmmJwDhvQWK4FypNyUjyrMxhUA0qrWj0c3H5gVS5sWdDhzB4DQJ3
	 oBOSLAQSDmrnVPuyJcDhQwW0QdsxagQrNDesPFcZJISx0qor2159EzX+oWBxmc1Lspsu+
	 l9GzNC+UZNvXY5Y39yqt66VT++V3utxBN+/Tur4jGPJfWUZ/TbnqdwjRnhps4Xgrzn71B
	 ebQN19fq5JaLAZhfHybKoje9Tjco3GCSdf34FcYCU2sd8XYc0wqwvX3uyIzrE/fN8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8lI7Olg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB59606A32D;
	Tue,  8 Dec 2026 08:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8lI7Olg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEEA91F00936;
	Tue,  8 Dec 2026 08:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719842;
	bh=StY2IHKslCACHwcCTA8QKtHEWTZ7rfnkq8D2Tl3AP3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8lI7Olgr158SK+kd1PyAHuG4/OBVMna9xydfnuKWEXBHzuRk5lONQPnQ56eg/pjc
	 Cim8DDDzgbuPFiY4w8pV8gK0nv6MZUA35c+Z5Tbnq8LPXDfqiITorM+34tLj2fyHUB
	 /2e3O4P+Vy10F+5zGvhMd9T50p8tr6YE/HSUi4IxRUsH33a3/mdD1aP84vzqyYJw9M
	 EAMg9Q9Q+m9wEsz8XhE+U6aPsAQQZu1nLoNiJi9lEb8mgml/y+VBcw+TQrOQBwrCAU
	 nYL8+CoTSPLJ0csFD9nh0zGTIIbdl6xXb/pwcK3nOfzAaflUYnR3DmHq7f2wqrOdVM
	 BqO79299IOhaQ==
Message-ID: <sashiko-outbox-256020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/15] treewide, cpu/hotplug: Align state and
 callback names with their sections
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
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
Date: Tue, 08 Dec 2026 08:50:41 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 2, 4-8, and 11-15: no issues found.
- Patch 3 ("riscv, cpu/hotplug: Update name & callbacks to match..."): 1
  potential issue (1 Low)
- Patch 9 ("irqchip/riscv-aplic, hotplug: Update name & callback..."): 1
  potential issue (1 High)
- Patch 10 ("leds/trigger/cpu, hotplug: Update name & callbacks t..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 9, and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-cpuhp-=
state-names-v2-0-c358f263e6de@csail.mit.edu
