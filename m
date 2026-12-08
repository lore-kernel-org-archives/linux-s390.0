Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719261;
	b=p63s14OFlUeS3B8FVwDxOqPjKr6pGtpIlKEyXnBrZIiRV3wxU5o2qKJOrO0doKWS+UnJ
	 L45tjEPIANDxmg3d+ultnp3IVhEHloWrWJOgv9Ga0+mqEW++Pn2/cxrTq9kc9pSIvLTjJ
	 9mb3xIBiXRu1PiJ2BM/0FvgfUOTV/r69f83nFegCScFsIBpcfJhizhvAqb+NMOcRIP2Hw
	 lU6X1WO1zoRtBCU6N7pzKuxdirnh4qk0NkwI0jeCQ4/ObbEigxvcoHQJW+dJs3gymYO5F
	 tYwvZ8Gh6lAs8YCFpDiNuPp1TgLkygBTjfW5nMEUMCNiXSakGhfdFQyZB0a6qW5a1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FYqqDtibnBP6qOJVGfCZtouLqRC5IAe6BR6GvvC+F2o=;
	b=JdMOSrK41tQelCctm0fpo2YOvLCbO3PeuvHFrJwCvh0XRutP6xtbmnWnRXhGAdp3vfzq
	 7d3DTEW8POL7+u71+IxARsMWziQ8at0Ozcmlgci+HoLCSzwdb9QbeFgeyO64rYRBVGQ8U
	 HWeQQ9x+EC/0HUEqkI5ZWBQyExpcRAEAYZJsWO1RaBfYM7itGYS7Cu+jCQUgsHvBJhF1Q
	 GQIS2Rl+uks31eUYTZTnFVyyhitesz4HwhpFuhJIaWqz7+QZ+PbK8jeLW1OW6Z8r7c65i
	 /nGlZf4W8iJBX2sCS0NaeKBwLQ6h8A6ZpMvolXPFcK1VU2dOYUqG2JPP4WJ7DXQd21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxTQLNQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C49606A688;
	Tue,  8 Dec 2026 08:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxTQLNQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F2E1F0092B;
	Tue,  8 Dec 2026 08:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719261;
	bh=FYqqDtibnBP6qOJVGfCZtouLqRC5IAe6BR6GvvC+F2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxTQLNQwCVnk9dY0+gTSPGZxo54gFTF4stXSm7KiBE3qins+9FyApiB5tb1ML7X+d
	 JdgBvWNmAko5PMmzDSrqb2GXQyrjepQiRQCMzyZEd3B0CWDLLTPJB0NM/f7A6HiL4o
	 TUVAljdpa24S+exSft9ufn/1Fv5AhYdWBu4S66QbUA3m7UA02400oXTRDMpMQ0fVyp
	 akGneun4evKDIar9FKH8zuEqFRZVVhxI/DoHH+EugLAM1oZ3iHF5aKO3zVTXXWVQ6b
	 nuoYc5voxQDBR5ocnaIzGY8Dr7wcdNB/vZccCW9XFH9YPt1gyKKCI5uJfg52r0fy+y
	 AIhoySWeP6riw==
Message-ID: <sashiko-outbox-255994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/15] leds/trigger/cpu, hotplug: Update name &
 callbacks to match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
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
Date: Tue, 08 Dec 2026 08:41:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: trigger: commit subject prefix violates LEDs subsystem
  convention
--

commit 706395a1a13f31b63e0bfed6f286e6f81b9e5a8f
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug s=
tates

This commit renames the CPU LED trigger's CPU hotplug state from
"leds/trigger:starting" to "leds/trigger:online" and renames its
startup and teardown callbacks to match the CPUHP_AP_ONLINE_DYN state.

> leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug=
 states

[Severity: Low]
Should the subject use the LEDs subsystem prefix format
"leds: <driver>: <Capitalized description>"?  This patch only modifies
drivers/leds/trigger/ledtrig-cpu.c, where a colon-delimited prefix such
as "leds: trigger: ledtrig-cpu:" is expected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-cpuhp-=
state-names-v2-0-c358f263e6de@csail.mit.edu?part=3D10
