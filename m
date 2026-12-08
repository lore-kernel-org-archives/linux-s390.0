Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719548;
	b=sd7nilMkunHOaXgzsSoO1UY6oCIOqtZDs6/pPWstzHizS9ge9T/wuf/D6iwuYAYG+W9c
	 FGMR07S+VOmbY1LTI6ig5t/bsCTa4kHr+wH6UOSzsr02+rnAoOvCrr2Bl5wsBF/Qj9zo2
	 tmLtE5tdE5FTKRuaF4a7hnassdlubACOxJ5Vdhos3MFSc0ZvORI+nobe1th/t+Oq6BETX
	 +RZJFIh3Y+eOVfh93fpvWnFHrv7B2ckPSdOBoC8Y+rrZxIkBC9P76l3lKsiKAIo6Imjbq
	 dCQz+PJJ1JLjm3Y4dPzaIAb/KZHaep9yoMnensfa7kMbm6gnzWOQWjTBW9sokrMG43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R8pX/0U3slMx28kpCKSM9hJOSpMcFhGkP+om56Pjapw=;
	b=Rqg5+G/P8V9Xfa4qOaYz2nRNI0XiHRN7klQuMqhURxwQcki2HBKRgO52SxAv+p4S/civ
	 /jx7D9BsuhCffHtbjAwkBJ1BnSp8RMFv+cM3l8jpgHs0C4OUMdOJWYPB1o8p95JkpHl2R
	 VLcqHroFaEhnhcJfEaC7UsiYPWJVLQuXtXqwsnLPor8jPny3u277hpNFGYKVBEOoGT4Og
	 0BnNnUXJTObdFtQgfX0Lc7f9RT/pPZNUfaUmV4+aN6eyFUsIY4tRakStt+hAgedbC6q+a
	 BVMHw2biEnkznsKTJcd6vfc867wJucAgBj+/g4rJQXOGcmA8pNw1Y/2E9TTzzT1GibQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Imb95y4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D1F606A31D;
	Tue,  8 Dec 2026 08:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Imb95y4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14E81F00936;
	Tue,  8 Dec 2026 08:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719548;
	bh=R8pX/0U3slMx28kpCKSM9hJOSpMcFhGkP+om56Pjapw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Imb95y4INmM7Tw7ypq0l37VCki7LtQgWMAmRv8ZGEcrLkL0Hf5iP1w+k0Hi7W8xwq
	 2JiSd2z0jOKsMiGx+TDGBfXJ+5VaLuurETJlfE/0bNgatFhoFZIpmRbDoXm4ISXnA8
	 Srsivst9TfWSEBVsrYVLFKCGFavGh70EpDHvcmRu2+PV0TiLZnf6Y5FM1ubdEIPdDj
	 0+85WkLbykOX91KVpn4Nqr9+WMLPr6Rs/Ku30/3dou0YIVU9+ObuEmhq5teiKhiRvt
	 HpA0jfVyel0NaK7O32rPHQ9a9IDWmdpCkFB9/CUJlMqgVDZTnsO5nYqoBxr0YDZGtw
	 fvLDtmo1DCVMA==
Message-ID: <sashiko-outbox-256005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ==?= <srivatsa@csail.mit.edu>
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-s390@vger.kernel.org, lee@kernel.org, wsa+renesas@sang-engineering.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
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
Date: Tue, 08 Dec 2026 08:45:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] irqchip/riscv-aplic: wrong-direction fix retains
  CPUHP_AP_ONLINE_DYN
--

commit 879550a0c5a5adb15866c4a175801c4dc751d2c8
Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

irqchip/riscv-aplic, hotplug: Update name & callbacks to match their hotplu=
g states

This commit renames the RISC-V APLIC direct-mode CPU hotplug state string
and its startup and teardown callbacks to online/offline to match its
CPUHP_AP_ONLINE_DYN registration.

> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a8843164..2b58db452824e 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>  		aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), true);
>  }
> =20
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>  	if (aplic_direct_parent_irq)
>  		disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>  	return 0;
>  }
> =20
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>  	if (aplic_direct_parent_irq) {
>  		enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>  			 * interrupt on all CPUs
>  			 */
>  			cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -					  "irqchip/riscv/aplic:starting",
> -					  aplic_direct_starting_cpu,
> -					  aplic_direct_dying_cpu);
> +					  "irqchip/riscv/aplic:online",
> +					  aplic_direct_cpu_online,
> +					  aplic_direct_cpu_offline);
>  		}
>  	}

[Severity: High]
Should this move the APLIC direct-mode hotplug registration to a static
starting state instead of keeping CPUHP_AP_ONLINE_DYN?

On CPU offline, CPUHP_AP_ONLINE_DYN teardown masks RV_IRQ_EXT via
disable_percpu_irq() while the outgoing CPU is still online and targeted by
wired APLIC interrupts.  External IRQs are not migrated off that CPU until
CPUHP_TEARDOWN_CPU -> __cpu_disable() -> irq_migrate_all_off_this_cpu().

Across all intervening online teardown states, wired APLIC interrupts routed
to the outgoing CPU cannot be delivered, risking I/O stalls or CPU hotplug
deadlocks.

Symmetrically, on CPU online, smp_callin() marks the CPU online and
CPUHP_AP_IRQ_AFFINITY_ONLINE restores managed affinities before
CPUHP_AP_ONLINE_DYN unmasks RV_IRQ_EXT, allowing interrupts to be routed to
a CPU that cannot yet receive them.

Keeping CPUHP_AP_ONLINE_DYN also consumes a slot from the finite dynamic
state pool.  Like irq-sifive-plic.c (CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING),
adding a static CPUHP_AP_IRQ_RISCV_APLIC_STARTING state would fix the
hotplug ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-cpuhp-=
state-names-v2-0-c358f263e6de@csail.mit.edu?part=3D9
