Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332880;
	b=XnyU+MeUXVfeKB2ZBfwNJ8U6NYz6LqTLzgIbT7yzIFKlJvEIfvuH8ChoitsyAwZTd3Dh
	 K12hLgID3TL2akp5TyICmHe40sfuo7IcS97qeWbq8s/gfRY3QPm/uZoSK6RmI2qZuOaPv
	 EHws8kG7rkSwtGorpiKgERHegCWBgPi5fgEoAz8eEbOPawHFbNKgDq3+b0JX9IsVq3lt4
	 9HDcSiN2HmnZyLd7LKsl/TUNQVvaTD1tx4IxrHnVUWPml58bvt81phPBD7w+imgmTQ8fI
	 CUuXyVc/6I5PjVJFCFeqQXqsWc5wlvy10ZPvhvh9ZkiIdLsGLOq5xlzxzAdl+dGjVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332880;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=qN4tCiJahs4KDw4yaCEmaU7ocjCmQGQZ4KORP0ohgfM=;
	b=F/pYjD+JqyHzJtYpfhVriY1bJ22fhWs/I5l/8nK+CBvcYpXXRKg0dYsRKLt5ifPQOGxo
	 rUvDwPnjomAlX++Bqg/jG5A2SriXrt0OoyNJL4aaOtFoDWhidZp3bTKS0oQeTKccOEwIy
	 8oTkX2+AivnlGEMbr4q2/CfkdVZjOcI4tC70u4PW31fuN4wJMWGpcFaX4CjxWAynLJtN9
	 10/nrcZMwhcrj03gmpqA/DlZjmRBfO331+hxOcEp01ty0IIjDU9uef7kilqD38sLQTuXU
	 0tTZcJ9Qq/CAOfpm9CwXINWmkZOPvmiOkUFX4O17az2Efz5l0y3GcbWTj/qX1JhsjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q3xlPRvM;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525D8606A337;
	Thu,  3 Dec 2026 21:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525D8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q3xlPRvM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8CD9C026C3;
	Thu,  3 Dec 2026 21:21:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2FAAA60767;
	Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 045DE11EA18E7;
	Thu, 03 Dec 2026 22:20:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796332866; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qN4tCiJahs4KDw4yaCEmaU7ocjCmQGQZ4KORP0ohgfM=;
	b=q3xlPRvM4Fz2wVO9C7Mcvu7oJF9ymjNjHsy4qMEBJkM8NSvOM7a+nrv0tz+IaB+8rqiv2C
	sjsdMrfd3RQxxMqESG01pstraqlac7IzufUURLioevwM6tjTsjtZkYFd5G//dCsLb54IQQ
	zEVSuNgelKsQRpG4plIQw+fUjr0kFv+zFCuogk3e896ka4PNDtscUc3Oy3QjOfQJdk8Zzb
	0wn6YePEm3BilLlnKq80hdiRc/0QZS+BS9+7ilKU0K5GOaA6je18ekBtQpFgHY+JBlKS8P
	+02ko48axBbPVzsVE56BW3kKdnA+xihnrz4Zj41OK51nPrUSdPWN1qGiGl9CUg==
Date: Thu, 3 Dec 2026 22:20:27 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek
 <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay
 Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan
 Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Abhyuday Godhasara
 <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre
 Torgue <alexandre.torgue@foss.st.com>, Chris Packham
 <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen
 <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla
 <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki
 K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James
 Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun
 <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJu?=
 =?UTF-8?B?IFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere
 <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>,
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian
 Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han
 <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer
 Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S
 M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH 04/14] clocksource/drivers, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <20261203222027.2f964fe6@bootlin.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
	<20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Srivatsa,

On Fri, 04 Dec 2026 00:46:36 +0530
"Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu> wrote:

> The EcoNet, NXP PIT, NXP STM and Renesas RZ/N1 timer drivers register
> CPUHP_AP_ONLINE_DYN states but name them using the ':starting' suffix.
> Conversely, the Realtek Otto timer labels
> CPUHP_AP_REALTEK_TIMER_STARTING with an ':online' suffix.
> 
> Use ':online' for the ONLINE states and ':starting' for the STARTING
> state, as documented in Documentation/core-api/cpu_hotplug.rst. This
> makes the hotplug state names describe the actual callback execution
> sections.
> 
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Fixes: 3b4c33ac87d0 ("clocksource/drivers: Add EcoNet Timer HPT driver")
> Fixes: bee33f22d7c3 ("clocksource/drivers/nxp-pit: Add NXP Automotive s32g2 / s32g3 support")
> Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System Timer Module for the s32gx platforms")
> Fixes: 4bdc3eaa102b ("clocksource/drivers/realtek: Add timer driver for rtl-otto platforms")
> Fixes: 435167b4f301 ("clocksource/drivers: Add support for the Renesas RZ/N1 timers")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/clocksource/timer-econet-en751221.c |  6 +++---
>  drivers/clocksource/timer-nxp-pit.c         |  6 +++---
>  drivers/clocksource/timer-nxp-stm.c         |  6 +++---
>  drivers/clocksource/timer-rtl-otto.c        |  2 +-
>  drivers/clocksource/timer-rzn1.c            | 10 +++++-----
>  5 files changed, 15 insertions(+), 15 deletions(-)
> 

Mainly for timer-rz1 but also for others:

Reviewed-by: Herve Codina <herve.codina@bootlin.com>

Best regards,
Hervé
