Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718832;
	b=D3IxWd/sph1gek64mF5sfSOyDHS5e5bf7PU2WT1r77s0y0DQHcf8VzE5Nfae00ULuFcr
	 i1UwXOtK54RznMVlvTaORN11tzk5Ay++mj09ZJM+2AlsiUfEUhxHDq8ybdr2q5tYByET2
	 qvEGau5U/dbzea7nLQcFaQYfa1957izfEteovfSOETObUIy8MH6DbYOvh/eiyU6MDek2i
	 1XHeIpSKLj/PDQOhfNEhZ2PoQJwFca4xVdvrYK+WtMw2GMpWMT+PzothKMl4WgecEU3rB
	 yycY7Ygp7D4CMJZEs5+dgWZjyZM7tbFs6YVHk65OMuJa6slFqIudUViJGhAyciqPU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718832;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=HRBpi3yksq7F3fsWKVStqk9VRSogz7X5/f9AomvUWP0=;
	b=LhfS0OLb1dXn6NMQHx65jzKuxpT/Fm3WZG84A6C06WCnLGs2pUQTx6VaaCugTSw7wEkP
	 36+kAvwChAQwh5aKFc2lweSRHhBmo4W2jOfL/M4AeeWYZAqqQGbESfYF0Hep4lwiXJ1YJ
	 56MxQ1TfzXMN3Ueoh2LkmQ+b14K6WDY3Kb/bfxAZwBcxBqSsUWCChVMceje9xOaC6yrY3
	 KwBMbLAF4RdeKZLLwvatBEkoAAy5vRk615/WhuhanahSK7BTMI8xZ4xj4lDLbvzmgscug
	 UlrKMUVARIZwVsd43FmcjGeXrKF3vy4SX/zYUVDeP4OxYOhQftN8xipi0scUdztHsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b="R/QlVeD7";
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232EB606A69E;
	Tue,  8 Dec 2026 08:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232EB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=R/QlVeD7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HRBpi3yksq7F3fsWKVStqk9VRSogz7X5/f9AomvUWP0=; t=1796718825; x=1797582825; 
	b=R/QlVeD7X/CzsByE+Was4koMiuiolz0YJ7neSQtQ25tQDehYVXBk8a7peEfg4yGCbblmw4AOMUh
	f9ADHT2NgG8sHdRcL7daGYjH2ENOk83Mo8/zWdBeh5fSXPA9xWTdYlDyat0MzD9DIhyN26jdTduo8
	LwwesExvn5o07XfbkRcteONwevAxXTlZ86w3Cc73YYI1EovkQA4OS64P+5AVcs9PRtWQFhmf7mk6L
	jZaU+1cFllPZyOQvjqMVLRHO00YdL8zp8O+dk02w4wxzzyciLDXSVn2wlJIeEOmeVPmqAvbPiBjTL
	UbqW8pHoNeJRUv9Nq+rsSIvn4lrkZF2JA0+A==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqds-005w1B-2F;
	Tue, 08 Dec 2026 03:33:44 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:32 +0530
Subject: [PATCH v2 14/15] csky, cpu/hotplug: Update name & callbacks to
 match their hotplug state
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
Message-Id: <20261208-fix-cpuhp-state-names-v2-14-c358f263e6de@csail.mit.edu>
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

The C-SKY PMU callbacks are registered at CPUHP_AP_PERF_CSKY_ONLINE, but
their callback function names include "starting" and "dying". This is
misleading because they suggest the earlier, interrupts-disabled
STARTING section, and not the ONLINE section where these callbacks
actually run.

Rename csky_pmu_starting_cpu() to csky_pmu_cpu_online() and
csky_pmu_dying_cpu() to csky_pmu_cpu_offline(), to match the states that
they are associated with.

Also, the state is named "AP_PERF_ONLINE", which is confusing, because
there is another state that is actually CPUHP_AP_PERF_ONLINE, which maps
to "perf:online". So, rename the C-SKY PMU state to "perf/csky:online"
following the naming convention documented in
Documentation/core-api/cpu_hotplug.rst.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 arch/csky/kernel/perf_event.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/csky/kernel/perf_event.c b/arch/csky/kernel/perf_event.c
index e0a36acd265b..1f786534832a 100644
--- a/arch/csky/kernel/perf_event.c
+++ b/arch/csky/kernel/perf_event.c
@@ -1277,13 +1277,13 @@ int init_hw_perf_events(void)
 	return 0;
 }
 
-static int csky_pmu_starting_cpu(unsigned int cpu)
+static int csky_pmu_cpu_online(unsigned int cpu)
 {
 	enable_percpu_irq(csky_pmu_irq, 0);
 	return 0;
 }
 
-static int csky_pmu_dying_cpu(unsigned int cpu)
+static int csky_pmu_cpu_offline(unsigned int cpu)
 {
 	disable_percpu_irq(csky_pmu_irq);
 	return 0;
@@ -1318,9 +1318,9 @@ int csky_pmu_device_probe(struct platform_device *pdev,
 		pr_notice("[perf] PMU request irq fail!\n");
 	}
 
-	ret = cpuhp_setup_state(CPUHP_AP_PERF_CSKY_ONLINE, "AP_PERF_ONLINE",
-				csky_pmu_starting_cpu,
-				csky_pmu_dying_cpu);
+	ret = cpuhp_setup_state(CPUHP_AP_PERF_CSKY_ONLINE, "perf/csky:online",
+				csky_pmu_cpu_online,
+				csky_pmu_cpu_offline);
 	if (ret) {
 		csky_pmu_free_irq();
 		free_percpu(csky_pmu.hw_events);

-- 
2.43.0

