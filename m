Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327524;
	b=zeeidaOSpkTDfxiFGnrbtZpquISgviEYbERjNJaQl1ZVdCV+uuQaplXSNpOL9cWOPnt0
	 mM6Wt01nlFirjhcVf45q2M+Ci4ESuLJdRhDq3MBT91Pw4OphF0iOtto9deoobEymQd92h
	 4tOzQWs+GawEdei5vOpt40oRq69EwJDdkicdV1tVX856D12EAUMPG5s2ldi7TJ8WiWYzq
	 dpFGQL8cYZ6SEIkjXqCRqzmo7wm3Wwz6rN3Ouhj0Kw7fJfluGjYsSELE1Cyqx2T++/PC/
	 EnkF3fJwY53/RTuetA4bRi1TT/SDVwvP/1dM8ZsNsdUpb5RdzCUsoZFsIyZJv+adgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h+nmDtKrOoqHK0ZLsHEW2catpW+eHw1Wglks3kekaqY=;
	b=MWu89nBsXgb+0UwsBZdhGRJm6syj6MG2lRXU/ZsNfJlI0OCGb1nNVrdfmTiQXCXrdbMR
	 QNEJyp0UAOZAQZYOsB+kG4byoqivLush89G0TLOEXPiCHvS7U6JGgd3co1lV31tLBeJ8c
	 9kHhwT3/pI5XXgOqoZJ5b/UyHU7Ha9TE7r6SOoFJ4ggbV+uaQhtxMyVKGuo6k8T2xate0
	 6pc3WOLqEj4JR3dgCuYAE4GxOIAuj2ZvDTwxX/6wZRNNWliYoWPk+eONOyy9mQs0wWWP4
	 Doc/lZMiXAkMtTYsLcF80XkLWFiL/AWfnudngXtf3/s33jw2oN5Bg/SOrBhj3RtYusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhlsbTSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A514C606A322;
	Thu,  3 Dec 2026 19:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhlsbTSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73611F000C2;
	Thu,  3 Dec 2026 19:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327524;
	bh=h+nmDtKrOoqHK0ZLsHEW2catpW+eHw1Wglks3kekaqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EhlsbTSKb+AEQj0fwze5nzXvoxc9LdFUbKGysJUyR3tf2LKbqZkN3YwMpuIIxV3g/
	 jY6c6jb5mNTVTTwTBHeT0qjJS+8Bz5gUz3GHv7uHQB6z6PKMsuYypM8q69XgeTlgnM
	 i+0H/+HfA7PCPMylm2qDAIWjn4QFJvojCGP62wZGO0FjtGc/hJ3caT27Tp+S6Y7x6y
	 3ixdxf25e2Vs7cFat/45aFHRTpjFJzFo1VglvIKLMlBsBhhQXv5u87Q4j0dNzasvpX
	 NGpE2kYz3NKQYQoqVMbidq73KENrjJ3NUyNtNzHl3aDDruzaeF7pPJZsFQzImQyo+s
	 EwNPXCOAoZA8A==
Message-ID: <sashiko-outbox-248566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/14] treewide, cpu/hotplug: Align state and callback
 names with their sections
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:52:03 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 2, 5-7, and 10-14: no issues found.
- Patch 3 ("riscv, cpu/hotplug: Update name & callbacks to match..."): 1
  potential issue (1 Low)
- Patch 4 ("clocksource/drivers, hotplug: Update name & callback..."): 1
  related pre-existing bug noted
- Patch 8 ("irqchip/riscv-aplic, hotplug: Update name & callback..."): 1
  potential issue (1 High)
- Patch 9 ("leds/trigger/cpu, hotplug: Update name & callbacks t..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, 8,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fix-cpuhp-=
state-names-v1-0-32e62361ce1d@csail.mit.edu
