Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326753;
	b=Meobtpg2BXv2IL6R1VpG7nDAKgug7BxNlHl3iUfRgo6hUfAHVQSfCcIsjG+6LUMYHD1L
	 I53ZSlb+Hs9NJ1ufPyrJ4twShivRcFvzb4WPgAJoY1JcLGf1KCHht7V6KxEr+4LHFeizy
	 gDNWZirKxpsQvYXydn3OY1fohYjzfCpxCbVyQrvtLw4Si5F1ThYyW2yxkek00oQxpj/Ny
	 mn9qXkLh0qzOn3J9ttzZ4tlL7HIh3BS/e0OAgwCUnlSDEuk5/DtJ4/EkDwI1sM34niyxv
	 Hr/oyquvm+LFhhGaxoEj54OHjjWc4EL9HK8KuzG+BbRKts4odt55x7oTWCuOziMr/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TzxmCNEIPurosYBiImD8EbF8ddmqpHRTYDfHEe2QG7s=;
	b=EG9m0dGQx+12NHD8kFVLC1PHY1dnutswEhn821A4ij8cNIFL0ShYK5EJwKdrOxzhc5NC
	 LYvTawMtoHA9DIlxC31a+fky1vv4MHwsTnujOvqp6PBUdhWnjYHj3TEXtUnrbBxFhTuyC
	 mJdIfkyT4gjkMzy+vrmidNdEE2d7KHHrLKSOXtm/kb+j+EqUjoLbgjmst2V3sW01RHuGl
	 rMdgISq9MmQ/ZciQsmQFxPS18HopydRwZV4qoCq7iwvuaSPkoycaJnmQoQws/cI35qPIk
	 eFxD1TZy61RDpv0ZzMu5uyPnCe7rEL4yomEtwHAlxDzFqEoZBNKbjrh2yO6/bWh16pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHVEN4mO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3BE60A3808;
	Thu,  3 Dec 2026 19:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHVEN4mO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B1C1F000C2;
	Thu,  3 Dec 2026 19:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326753;
	bh=TzxmCNEIPurosYBiImD8EbF8ddmqpHRTYDfHEe2QG7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHVEN4mOtUPcsEx70e8isgiL+YOP7Zu3Ria1VSMwPuj2W1Vm2NM+rgnrIcDc6CIU+
	 JeSK4xuYAr91jpwdP+15kisD7Egde2inWx90zHSg02IwxuxABPlW8OA6PgM0SgFqjA
	 1SjrHKEWwE+47AdVGIo7Z67fPXJWOW7pxHF5PS3TvCKODPRL81XaWPIGIz70qYcmYx
	 USKkk2/yq/76RafufSA4rvSs79SHkPSVrtMZchiimxzPuUhDr0ruGWB0dB1/Eu4+q7
	 55AxPOW1CIx2Cl0goaMIkmvYDjHWSCNswVLGCoS+TsUel7OO8HTJuxRr+J6bBfHvRM
	 +QhDenfX8wSmg==
Message-ID: <sashiko-outbox-248529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/14] leds/trigger/cpu, hotplug: Update name &
 callbacks to match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-9-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-9-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:39:11 +0000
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
- [Low] leds: trigger: commit subject prefix violates LEDs subsystem
  convention
--

commit 6fdef4e7fcd3b602b782e9db5ff4cace2851daea
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug s=
tates

This commit renames the CPU hotplug state name in
drivers/leds/trigger/ledtrig-cpu.c from "leds/trigger:starting" to
"leds/trigger:online" and renames its online and offline callbacks to match.

> leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug=
 states

[Severity: Low]
This isn't a bug, but the subject prefix does not follow the LEDs subsystem
convention of "leds: <driver>: <Capitalized description>".  Since this patch
only modifies drivers/leds/trigger/ledtrig-cpu.c, should the prefix be
"leds: trigger: ledtrig-cpu:" (as in commit c10074a1e580 ("leds: trigger:
ledtrig-cpu: Fix incorrectly documented param 'ledevt'")) or
"leds: trigger: cpu:"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fix-cpuhp-=
state-names-v1-0-32e62361ce1d@csail.mit.edu?part=3D9
