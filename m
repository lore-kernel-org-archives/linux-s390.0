Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719189;
	b=n04BFdxub1pyl7tEQ2IUvDd7gNinAn30O5n0wOSQvTacPoveN1aUQ9CO+vviU68zl2GI
	 K7A37EOicDpn5yLH+78+6waN9gcdV30o1ZhSrQFcf6P9BEGYdjfLqUKf2rFvJIWAlRZVa
	 A2UIqbN8wVmVNZI7i5cLitJH31hFgqa13fT4BSWLmReBgaHuynBDL0nPwe7QU1vpuJE65
	 3BkAlfhMdk/JyE3YHaqHhyIMhH9oJ0V3v35Sub81hFhEZJ3zCcDbwC8xw7WmLychVFPjF
	 S4oFmPQmb1FTozFTR9XXhGxpDY5ROxGszNqv1c6W6ubXTI6FfOaOC1686bO7yoV4CrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IU7nvORA7kaGvDcnLdATE3abAvT1u4GB7il/J84HFGM=;
	b=PQr5eWWcYtw1h82Zkrebz9JXysMt49Mpp4j0C2DVjBazcPRLNjc9M6oaEZcv3jcYBcN3
	 QAaGYgu+xKt2rnw+NBziONMB77yv/AgOBSbcSn2Q1h6dmoUTRgqctErV2Vho2impcYREQ
	 Ig/qGl5z1mK97dGL3LbUS0lLUIyznbyITK2DWOCYntCoR/kTWSF53zV/EZ+y76pWF2fY3
	 V+V61p5gOa6KBmeuqn+fWeUoHzIgWSOOydW5g1USGFV7+W/mJ8ibP2EPMWT7zzdA0bkp3
	 tRSx+pdvlWZEdncKG7x06VNw3f3URDPfxGMgWKd/U0/+CpE8JTVSKd5mcdnmigP0Obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/SAJxUi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FA3606A68C;
	Tue,  8 Dec 2026 08:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/SAJxUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E59D1F00A04;
	Tue,  8 Dec 2026 08:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719188;
	bh=IU7nvORA7kaGvDcnLdATE3abAvT1u4GB7il/J84HFGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/SAJxUiy9pHrxIOm79hKQ/VvgH+SmF3tYZR3+Ua6XB0ks257eW4FJ0ZeLxfnXhNt
	 z4BbxXPt95qi9EXaXS2gPlYios2lKSB2bYEql+HmwtWUd78kMubVBamk1m5jon6hwr
	 GksJUI2htRVOyahvsO6s5Ss7yKeRdx2Oy/6hCDIPnAJ9oOSXijfA9h8z80Hos972Mv
	 bPPpKgFhdiGGhSGREaeug7dVMMKjHacIeLwZiOeKJlGM+141JRrcRwxuuBddFw7Esb
	 1YWm7V5h8bX/wVya1QapjcYYSA+Kbgr8Ss4AsncMdlpD0yVSPx8XZoU/DiIAF89eM5
	 H1rXE0iAOaGsw==
Message-ID: <sashiko-outbox-255990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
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
Date: Tue, 08 Dec 2026 08:39:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: commit message falsely claims teardown callback rename
--

commit ccef3973b878f1e200f1b27cc068bfc53d5ce6ee
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

riscv, cpu/hotplug: Update name & callbacks to match their hotplug states

This commit renames the RISC-V cpuinfo hotplug state name from
"riscv/cpuinfo:starting" to "riscv/cpuinfo:online" and renames its
startup callback from riscv_cpuinfo_starting() to
riscv_cpuinfo_cpu_online().

> riscv, cpu/hotplug: Update name & callbacks to match their hotplug states

[ ... ]

> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.

[Severity: Low]
Is this description accurate?  riscv_cpuinfo_init() registers a single
hotplug state and passes NULL for the teardown callback, so this patch
only renames the single startup callback riscv_cpuinfo_starting() to
riscv_cpuinfo_cpu_online().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-cpuhp-=
state-names-v2-0-c358f263e6de@csail.mit.edu?part=3D3
