Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326819;
	b=zrfcorqhM0ZfMkuCNikjmaSZpuwU8Le96vPyuAIN9XnhYvcl1F8MtZIeaXs6Tfid2qxl
	 TNHvk+zpRpenIeV0dFM2ED4jhojc2dRKVR0MbVgpySllSxilUG+hlrZRi80jvglnWN7oG
	 p2RDRQH8RPpg7J3k96NsK9Ji9HXUFgsZjQY+gU8bcGj+4ZRcoHWx+rQJsbLBFj+v4ASni
	 CK3qbuLUdEz4xABte3nyVBG35iPP1xM790Ht5zUC3SKyy5uWoAc89/ET/yn5Jpw1ubpDB
	 P1xMD3u7nyl98An8OgSH6L+FNa3ZT8ChAT4NRrJZch1TeNmqyL2l/wW3G7D9Kho4pjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lEGWu3oWLekdyNv8IqIwhUfsCiB82i8ZbWGf/zHLChU=;
	b=Ri4E65HPvHwg1WuLS2W48tNQET+G5lOAcDfeW0ciY1cog64UcHnpHUDLkTLszekrEZtJ
	 FMyJr8ZSWPNo5Zo9YVFf3aoGcSVEZpKy/bhSD6AbXkdirlqK6Pu6bpM2YGueeghodrQsm
	 4WHwZAptto7vOFx1lGVDIsD8PcT5/OVCmY8hLF/WAo7Fk7kR8UktV/ta79DjFZD23GyaQ
	 7WbE7M3r96Kby+P38tbIBTu1ClQ2KKS7u9orj5IaCsdZMSqjLbBeGQ4mS30otD3drEV8d
	 7Ez7feSYNug4CS+mWlmPgW1pJdt9u1naufOIoZUyaQxbX8T/QsiZ5JgluiBo4nCewTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e60J1FoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C78360A3808;
	Thu,  3 Dec 2026 19:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e60J1FoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050E41F000C2;
	Thu,  3 Dec 2026 19:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326819;
	bh=lEGWu3oWLekdyNv8IqIwhUfsCiB82i8ZbWGf/zHLChU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e60J1FoLSZkv7i9UC53P7YJjoWwaJ+Gdel0+WZwYKuXo453q0Ikp+51fsatj6VkpI
	 UaSsXyAv8riUGah40BDaOZf5NBhoEGxnJmQhqXJitLNxyY/xi4F7Gbx0uHRkCSth0a
	 2A/hnzkCWfwnrkcAA/LOwX2Xd9WTIhC/bGpuwdlYqqrYjKPO9f6g5ZiSKU7WHtkcIu
	 d8kAc4tRKgWJMZ9+HOTZ6CW/QrVJ3BR8L0e43S1zqWHM7MC1uFxlRLSveIab4ipsSY
	 dHM650sDvNoh9GyUlouksEmvrSzjKHXA1dvmUUhnIdn6YgvqN6KX35dt9+lwGafMCz
	 XWVBYr8bZuFEA==
Message-ID: <sashiko-outbox-248532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/14] clocksource/drivers, hotplug: Update name &
 callbacks to match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:40:18 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] clocksource/timer-econet-en751221: ignored cpuhp result in
  cevt_init() [1]
--

commit 18ae82e54708e9062467e26a7f153381b8d80f67
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

clocksource/drivers, hotplug: Update name & callbacks to match their hotplu=
g states

This commit updates CPU hotplug state names and callback function names
across five clocksource drivers so they match the hotplug sections they
register in.

> diff --git a/drivers/clocksource/timer-econet-en751221.c b/drivers/clocks=
ource/timer-econet-en751221.c
> index 1859335345b59..9faa54becba2c 100644
> --- a/drivers/clocksource/timer-econet-en751221.c
> +++ b/drivers/clocksource/timer-econet-en751221.c

[ ... ]

> @@ -159,8 +159,8 @@ static int __init cevt_init(struct device_node *np)
>  	}
> =20
>  	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -			  "clockevents/econet/timer:starting",
> -			  cevt_init_cpu, NULL);
> +			  "clockevents/econet/timer:online",
> +			  cevt_cpu_online, NULL);
>  	return 0;
> =20
>  err_unmap_irq:

[Severity: High]
This problem wasn't introduced by this patch, but shouldn't cevt_init()
check the return value of cpuhp_setup_state() [1] instead of
unconditionally returning 0?

If dynamic hotplug state allocation fails (for example with -ENOSPC),
timer_init() treats setup as successful while the per-CPU clock event
devices remain unregistered, leaving the system without timer interrupts.

[1] https://sashiko.dev/#/bug/linux-177c0c89-c176-4f16-b096-f118bb8fca1c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fix-cpuhp-=
state-names-v1-0-32e62361ce1d@csail.mit.edu?part=3D4
