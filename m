Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326051;
	b=g6Wvgdu1kpph/asm6mWDdlLcm/7uMpw+UO0Rd00iLJ3f5tP+d4H7i0A9qaps3l3Mqjfq
	 syRPSKE90Gxx2V+YTrnSFto2OYlgGU3zOIESfWCibPXwL5C3Cxksi/IPwOoFC6vHrl/wL
	 WovhuW6WdA4YgbkDoEGAdGwU18cYTOsLkVylljjjqHDnYEZRYWXeWurZT0A2I3SHcYaLW
	 M/VrzwFFGVYZ5BvDG8s1dDsIbWU+Q3Vq2SGfvv/FJ8Z/wUU2mciry+3XCXNyFx4IBcKqO
	 3pDUulRuqny/TrtZ4nveFgvcW9VSCn5LbYOU5TPCBv7NKn+plC0Qyn2yQJp4KmJA0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y1JJ1sabZ/sU8mtxXYCDn7Fm97uEPfPknmMEhkKp/6Y=;
	b=ylyQ6ALk89BkrSt4lNNSJFuGzs5xaf7c1eWHBNeuz1LnGxMgNaphxt1cFCrXpRdfjQOW
	 dFhwZsXJ2QFIYpq4+ONs6QJQG0Lgo/hlin0Kflb5VDbihceVZn7BiObrJULdiFAW43vEL
	 JPKxcQ5YySM925kZMEQJ3zY9m5/4X0xARgPRvnkjw0X4MVPm8TXAXZuBmibOp0Ftx/nr1
	 d7XdTUuaRFh9cUtC2Jn5cyHj2r8PZPTY2Zlx+Mm9ViWcQE73qGj7w2rOohmTxabHWj1vo
	 x5n/9KMeh343x1ddvlJJeNQuvzB0GQVT1uZ05fdIyznZAM2cExFDF2UdngSszLa1jjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhwbG2Hj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D8606A695;
	Thu,  3 Dec 2026 19:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhwbG2Hj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84AA31F0092C;
	Thu,  3 Dec 2026 19:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326050;
	bh=Y1JJ1sabZ/sU8mtxXYCDn7Fm97uEPfPknmMEhkKp/6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhwbG2Hj99QU7cuqjVmWzkW+xHNiTqbRTajUFu6IDCrxH+WaYGGBpJPCvP9IZJbgU
	 OPSr9Fw2sX8OwsrriDHgtXx7hbjx7C8IQKO/rWrcyPni9lAgAtkGN+bVk1IHLFZHco
	 NKWj+hSE4c3Tj8X6vNMBoeSFMwIN4FdLpduUbMzVQaA/D5jkmkyv6RLdRFuMjQ2pLM
	 G2QJODsUtN4auSQ4qXSKZ5sweIqYQtkmHeDUJo4xUBHTP6WFO4WutnmqzIXQYiDGKN
	 fpfngJq1T7HgF1KpmNafj8dzexxOA8z4Z0RVZmKcDnwyt5x3SY2F88uUKjDuPU6Jkj
	 5VFtWxWQr/JxQ==
Message-ID: <sashiko-outbox-248500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/14] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-3-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-3-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:27:30 +0000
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
- [Low] riscv: commit message misstates renamed states and teardown
  callback
--

commit c376107876d2c44cf7593c0dce47478cef621aa0
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

> riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 3baca1a4d490 ("RISC-V: Add mvendorid, marchid, and mimpid to /proc=
/cpuinfo output")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

[Severity: Low]
The subject refers to callbacks and hotplug states in the plural, and the
body mentions renaming startup and teardown callbacks.  riscv_cpuinfo_init()
only registers one state (CPUHP_AP_ONLINE_DYN) with a single startup
callback (riscv_cpuinfo_cpu_online()) and NULL for teardown.

Should the subject and commit message use singular wording and drop the
reference to a teardown callback?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fix-cpuhp-=
state-names-v1-0-32e62361ce1d@csail.mit.edu?part=3D3
