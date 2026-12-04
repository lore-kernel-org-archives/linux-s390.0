Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402829;
	b=xr8koIJaQOdN2j7xkFft0Xl79NOgV+Gp6HvD83IS358dCCKU73q+EWkHsnHqj4oWA/Oy
	 C0QSuGpDIZm7oHN9A6SEm0ZffNwYPDuROCilky5UWMz9yF03zFA1Fd4tmRHiCGYU3xqhw
	 Va4BboxjpylrftziFd1MVzAgUNGlshkbC33fXKUf15Dc+k1dW9+UJsPYtIeB/0zGQ2TSw
	 UwGoYHfRukFbvXhySsoZq2MUPP8no/9G1ctXMbdfAtlwNG6060JwOflEh5GHCU+18bjQf
	 cGXt7+yoJOkUeGEO7Z08JjwwNhx1Si6gG3RuU3gWyi/V1XP472eFaxvbpGQ1Ty3SgaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=LAttFOXuaPFCtpdNAWu9Ym3Q4Mv8JQtlG9lWW6LAb1w=;
	b=ekh6SavtxuoGQJ0ot38aKLSZGjN4NCY1NfpmZ852VfAKyqUp3uEIAp97xIVOeqvcAJ2c
	 yCIMJhCIBhBn7SVFjQCUqONcZVpw2o0yfxj5GBNfgpeYrPvtEtVk/jua9JrvE4vAqI4Xq
	 eg71S/SSIVWRZFEzI+1HYBn3Fhrwp3YPc7fGk9m++PjYPFmsiQ3MQvq0cGdiIC8Syr78j
	 p1rmqZwpN8llVSIE7Hz5BKW5rYQf0lJRXRhQLPf6Zn23lbh9WYZLQzfLRnKtUMEdal3Dr
	 r9aWxIXJn8PLYsIuO6d6LPjJ59GQ6Ih4FI9Mr/DUbeYL0AEICcrwxhB3zkcDRLsZDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSrZjr2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97576606A322;
	Fri,  4 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSrZjr2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DAA1F000C2;
	Fri,  4 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402829;
	bh=LAttFOXuaPFCtpdNAWu9Ym3Q4Mv8JQtlG9lWW6LAb1w=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LSrZjr2qvkLSyhcA1FPUYTVJQDAcSZwRT0AA8wjX2aNWUR4CnbIjjcrhn0s1mFNz+
	 //VfVFQUltFh50QMtfxzMrx4Jw09aBcQBmoLLcAyw/glfn3aj3wP9qg2OKuf4MNobL
	 ARF9mvbOkqkMn6WyTfMx7KUFZmyQ4UhGfVeEJ/7gaE0gUBP/8Q1Si42yuXt6qQx+/X
	 gIEXrzv35y2EG+cz8jCgB9KDLHD8Rsf4i5jDLWhCx+QRrSVMP3LrVwBBWnIQ9hi05V
	 md5Rv3PBDRk8aooQPTrtsNBwojOHcg9p/c0ASa8rMJiMVubEV/rus43mtMIgId1gS+
	 I09e9Wi+F2cEQ==
From: Thomas Gleixner <tglx@kernel.org>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>, Jassi Brar
 <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed
 Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abhyuday Godhasara
 <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>,
 Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen
 <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla
 <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan
 <leo.yan@arm.com>, Alexander Shishkin
 <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Radu Rendec <radu@rendec.net>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@rivosinc.com>, Lee Jones
 <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman
 <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander
 <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere
 <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>,
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers
 <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren
 <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu
 <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, "Srivatsa S. Bhat"
 <srivatsa@csail.mit.edu>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath
 <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH 08/14] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-8-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-8-32e62361ce1d@csail.mit.edu>
Date: Fri, 04 Dec 2026 17:47:06 +0100
Message-ID: <87ik19m1rp.ffs@fw13>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 04 2026 at 00:46, Srivatsa S. Bhat wrote:
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 2333df5ae51e ("irqchip: Add RISC-V advanced PLIC driver for direct-mode")

That's a function name change. What is this actually fixing?
