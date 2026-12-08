Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718729;
	b=pXEo116zQNdV2/1Zs6zh5xf1qCGpkH/wwlaJ8UkC7BS4AcqA3POMHpzpDqszT5ydmIQV
	 ZaDje5sgEvgONhxOM3ONtdbSSOlllF5zQmjaay3HxD31BrUqWrAVkH9v9ml/xBMc6tfK+
	 fLz0vaatcEb8i2KjdDzD9oEXL+DvDJpkGMrcfN8QvjAbUAUVdsxrdxuap7ak3JJevrRPG
	 /Iej8Dtm9swaxIIMvsg9frKyLAvtPvPSqLKudP4/tSdxUZMwGU2T6bLtS29ZooRHx1f46
	 YHICCvJPKxCtwvfrcKyIg2EodeaEewu8+mslFKJpCdzPDZ6LL//VZXVItx2EI069HDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718729;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=EI0EU7gZ0QXDkT6rtOoroG7adSVTlYJpYLWZCeQ2QU8=;
	b=CorvqMyKeXR8NlbwiETm8mcNlEm7EoXJmA9i4ZCqG99UhHAQpBM1erLD/8WqYCL5tm0W
	 Q7HmAc+sqd3YpJ5srqzy85JyVSJH7spDW6+p/WAthPg7YWM6idk1FOC8nq0Ud+knZ0vMm
	 KLPi63MErGrVRRpvHUSSzW/0RUclYohmz+iMY5UMEW8sZg1NfPbqkz7GY3/2ppP1VshgN
	 JADaCyx4lUuiqCaC0UKFvzwcYTZU9tb4aia9invyHvxcKCL7lhogRcWh/kd3vK4DR8KZK
	 ZOh9v7HXZrYFr3VPp8ts1dBgvQhKgzkMXaxUTwvRcHP3V742d0qUV91+9Ydnwp5gU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=PozO6y5m;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0E8606A693;
	Tue,  8 Dec 2026 08:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0E8606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=PozO6y5m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=EI0EU7gZ0QXDkT6rtOoroG7adSVTlYJpYLWZCeQ2QU8=; t=1796718729; x=1797582729; 
	b=PozO6y5mlhu6Q/OpkAIeEKdNhz/TwRe60vAJlyjPU58VEoGpdI18AJngTOPX585tE3oScGOIBmC
	BA4VcUWbPOmWQKg3f0ZT5iFnaDOqNG6V61BID04RdAJBaFvbfhoXAjur2YvSplWKIAdAHfIRnTanG
	V0JWiR83GVAl1ptY9XnM1s64yxV+zllBse6ZX0w/mfmEltM21nOCERD77La/Xjl22AovWk8H578/5
	3nuNL77XBacncCoJAr6AgEQos5MQU1Q0392RqZvE3sX5gMoT/SHlSHUEdP6ltr2fLfyRPmQ+eX51A
	k1oxF4b8B7na1/rIuJpN6V8G0GYQxOQVVFuQ==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqcK-005w1B-6D;
	Tue, 08 Dec 2026 03:32:08 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:27 +0530
Subject: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Anup Patel <apatel@ventanamicro.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Caleb James DeLisle <cjd@cjdns.fr>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Chris Packham <chris.packham@alliedtelesis.co.nz>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, 
 Sander Vanheule <sander@svanheule.net>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@rivosinc.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, 
 Sumit Garg <sumit.garg@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, 
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, 
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, 
 Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailer: b4 0.13.0

The APLIC direct-mode driver registers its CPU hotplug callbacks at
CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
This is misleading because the 'starting' suffix denotes the earlier,
interrupts-disabled STARTING section, and not the ONLINE section.

Rename it to "irqchip/riscv/aplic:online", following the naming
convention documented in Documentation/core-api/cpu_hotplug.rst.

Also, rename the registered CPU hotplug startup and teardown callbacks
to match the states that they are associated with.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/irq-riscv-aplic-direct.c
index bfd11a884316..2b58db452824 100644
--- a/drivers/irqchip/irq-riscv-aplic-direct.c
+++ b/drivers/irqchip/irq-riscv-aplic-direct.c
@@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *priv)
 		aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), true);
 }
 
-static int aplic_direct_dying_cpu(unsigned int cpu)
+static int aplic_direct_cpu_offline(unsigned int cpu)
 {
 	if (aplic_direct_parent_irq)
 		disable_percpu_irq(aplic_direct_parent_irq);
@@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
 	return 0;
 }
 
-static int aplic_direct_starting_cpu(unsigned int cpu)
+static int aplic_direct_cpu_online(unsigned int cpu)
 {
 	if (aplic_direct_parent_irq) {
 		enable_percpu_irq(aplic_direct_parent_irq,
@@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iomem *regs)
 			 * interrupt on all CPUs
 			 */
 			cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
-					  "irqchip/riscv/aplic:starting",
-					  aplic_direct_starting_cpu,
-					  aplic_direct_dying_cpu);
+					  "irqchip/riscv/aplic:online",
+					  aplic_direct_cpu_online,
+					  aplic_direct_cpu_offline);
 		}
 	}
 

-- 
2.43.0

