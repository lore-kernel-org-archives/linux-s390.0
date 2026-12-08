Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718637;
	b=qTpNYUzLjKIsxvIFM+JS46oj/KqGTGOZp2n+QZscVR4DqHnEbpYch5jba4ZVWbi1CGcJ
	 NTZs5mZbQws69x8zzEpJZ/KVXiLNzm/tEDboEhyLqEljPovzKuLwsE0W7LflVu431pADe
	 UInZ8nH9JL/i8VqRvb2qWlzNX7i4oZ/lgx47c+N92JJnf8cnJJLNIpNZqmkrDdikvh0sF
	 DJHMXyRMCG5ej8AA1b9jt0EgyURr1tTDzFlJOeKJQ5/FhzmsBWc0NtNgaFUExVmaGR41X
	 Z/WRvHfVcX4cS2/XglUeeBmNxTuFHPJdxIRhp2fGaV0aS2ckvPA/uvcEwTWhEbguxdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718637;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=zAD/iqYjzTzS7XAdw7YCLSqNGE/XtJICqz05U6vJWxg=;
	b=Thfk26eimeatTRbNEKkMTIZV7fr0KO7BYIkCdzw+0HRablCjkPHyfMpijDWZ58/xToHc
	 Dw8lRSVQmG+FQy5PxRJBwrOfh13yXXMGz/5yBgpG0IvLXPmEMrLWwRkJ+STxklHY4tR2N
	 EiTe7n1vr5UlStoOeNc4ltnXunVP/3lPF0oH5QxAZCaGaIbWeR5erGYL685fDt7ZQP/GR
	 CMFPn6t6pvt3dujl8tRiu1GIjdzdVfiFoZm6OC+ChgzS64Yth08yVn61bjvsDpXKhzLqa
	 uy66vDP05DLPkZjzDNZkE8VOtosXeMOO7xJsNu4yq8Do1y3fK24i2QBbdB3aBh1Et7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LS+wfW4W;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C19606A32D;
	Tue,  8 Dec 2026 08:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LS+wfW4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zAD/iqYjzTzS7XAdw7YCLSqNGE/XtJICqz05U6vJWxg=; t=1796718636; x=1797582636; 
	b=LS+wfW4Wetsg6yX6me+uKO1PP0fch1u7Hk/qm6Jf4nrg98L2emhU00SY2mty+4j1AJjEmw0eETC
	0tNuxPJat5yihb71kpmpFDUS24ZyBFNSZfvn4gsOkrSDptvQi3KOaXl37O+ggZNVDomu+Dwf4cUKC
	eh4Hv1DYAALaV0XILYJOJEJS3+f5Zpc8bz/Bg7WFSZPrysZxbokcNA/zQ8Tktsa0wR3X+zOaHxemo
	vazF4p7qX9OqYgVuqyD+fasDyLehUZBdyOPxkKM6FKDecKyiciN3W7CxtOtV4WhJteH4FO9/DWx5C
	WKG4kgj6zAdyCCwtYdweSNyJM31EqDP3SQjw==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqao-005w1B-Lc;
	Tue, 08 Dec 2026 03:30:34 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:22 +0530
Subject: [PATCH v2 04/15] clocksource/drivers, hotplug: Update name &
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
Message-Id: <20261208-fix-cpuhp-state-names-v2-4-c358f263e6de@csail.mit.edu>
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

The EcoNet, NXP PIT, NXP STM and Renesas RZ/N1 timer drivers register
CPUHP_AP_ONLINE_DYN states but name them using the ':starting' suffix.
Conversely, the Realtek Otto timer labels
CPUHP_AP_REALTEK_TIMER_STARTING with an ':online' suffix.

Use ':online' for the ONLINE states and ':starting' for the STARTING
state, as documented in Documentation/core-api/cpu_hotplug.rst. This
makes the hotplug state names describe the actual callback execution
sections.

Also, rename the registered CPU hotplug startup and teardown callbacks
to match the states that they are associated with.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/clocksource/timer-econet-en751221.c |  6 +++---
 drivers/clocksource/timer-nxp-pit.c         |  6 +++---
 drivers/clocksource/timer-nxp-stm.c         |  6 +++---
 drivers/clocksource/timer-rtl-otto.c        |  2 +-
 drivers/clocksource/timer-rzn1.c            | 10 +++++-----
 5 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/clocksource/timer-econet-en751221.c b/drivers/clocksource/timer-econet-en751221.c
index 1859335345b5..9faa54becba2 100644
--- a/drivers/clocksource/timer-econet-en751221.c
+++ b/drivers/clocksource/timer-econet-en751221.c
@@ -93,7 +93,7 @@ static int cevt_set_next_event(ulong delta, struct clock_event_device *dev)
 	return 0;
 }
 
-static int cevt_init_cpu(uint cpu)
+static int cevt_cpu_online(uint cpu)
 {
 	struct clock_event_device *cd = &per_cpu(econet_timer_pcpu, cpu);
 	u32 reg;
@@ -159,8 +159,8 @@ static int __init cevt_init(struct device_node *np)
 	}
 
 	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
-			  "clockevents/econet/timer:starting",
-			  cevt_init_cpu, NULL);
+			  "clockevents/econet/timer:online",
+			  cevt_cpu_online, NULL);
 	return 0;
 
 err_unmap_irq:
diff --git a/drivers/clocksource/timer-nxp-pit.c b/drivers/clocksource/timer-nxp-pit.c
index 2f70d1d5e21b..e446f5fe691e 100644
--- a/drivers/clocksource/timer-nxp-pit.c
+++ b/drivers/clocksource/timer-nxp-pit.c
@@ -240,7 +240,7 @@ static void pit_clockevent_per_cpu_exit(struct pit_timer *pit, unsigned int cpu)
 	per_cpu(pit_timers, cpu) = NULL;
 }
 
-static int pit_clockevent_starting_cpu(unsigned int cpu)
+static int pit_clockevent_cpu_online(unsigned int cpu)
 {
 	struct pit_timer *pit = per_cpu(pit_timers, cpu);
 	int ret;
@@ -326,8 +326,8 @@ static int pit_timer_init(struct device_node *np)
 	pit_instances++;
 
 	if (pit_instances == max_pit_instances) {
-		ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "PIT timer:starting",
-					pit_clockevent_starting_cpu, NULL);
+		ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "PIT timer:online",
+					pit_clockevent_cpu_online, NULL);
 		if (ret < 0) {
 			pit_clockevent_per_cpu_exit(pit, pit_instances);
 			goto out_pit_clocksource_unregister;
diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksource/timer-nxp-stm.c
index ca6c0df0e548..043c0dfec021 100644
--- a/drivers/clocksource/timer-nxp-stm.c
+++ b/drivers/clocksource/timer-nxp-stm.c
@@ -324,7 +324,7 @@ static int nxp_stm_clockevent_per_cpu_init(struct device *dev, struct stm_timer
 	return 0;
 }
 
-static int nxp_stm_clockevent_starting_cpu(unsigned int cpu)
+static int nxp_stm_clockevent_cpu_online(unsigned int cpu)
 {
 	struct stm_timer *stm_timer = per_cpu(stm_timers, cpu);
 	int ret;
@@ -467,8 +467,8 @@ static int nxp_stm_timer_probe(struct platform_device *pdev)
 	 * initialization by registering the clockevents
 	 */
 	if (stm_instances == num_possible_cpus()) {
-		ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "STM timer:starting",
-					nxp_stm_clockevent_starting_cpu, NULL);
+		ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "STM timer:online",
+					nxp_stm_clockevent_cpu_online, NULL);
 		if (ret < 0)
 			return ret;
 	}
diff --git a/drivers/clocksource/timer-rtl-otto.c b/drivers/clocksource/timer-rtl-otto.c
index 0d1b9a01a94c..6522f548de07 100644
--- a/drivers/clocksource/timer-rtl-otto.c
+++ b/drivers/clocksource/timer-rtl-otto.c
@@ -286,7 +286,7 @@ static int __init rttm_probe(struct device_node *np)
 		pr_err(" setup of timer %d as clocksource failed", clkidx);
 
 	return cpuhp_setup_state(CPUHP_AP_REALTEK_TIMER_STARTING,
-				"timer/realtek:online",
+				"timer/realtek:starting",
 				rttm_cpu_starting, NULL);
 rollback:
 	pr_err("timer registration failed\n");
diff --git a/drivers/clocksource/timer-rzn1.c b/drivers/clocksource/timer-rzn1.c
index 918e80ce5c62..1f6ad647c7aa 100644
--- a/drivers/clocksource/timer-rzn1.c
+++ b/drivers/clocksource/timer-rzn1.c
@@ -176,7 +176,7 @@ static struct clocksource rzn1_clocksource = {
 /* Timers table where 16-bit timers will be assigned per-cpu */
 static struct rzn1_timer *rzn1_tab_timers;
 
-static int rzn1_local_timer_starting_cpu(unsigned int cpu)
+static int rzn1_local_timer_cpu_online(unsigned int cpu)
 {
 	struct rzn1_timer *timer;
 
@@ -200,7 +200,7 @@ static int rzn1_local_timer_starting_cpu(unsigned int cpu)
 	return 0;
 }
 
-static int rzn1_local_timer_dying_cpu(unsigned int cpu)
+static int rzn1_local_timer_cpu_offline(unsigned int cpu)
 {
 	struct rzn1_timer *timer;
 
@@ -366,9 +366,9 @@ static int rzn1_timer_probe_first(struct platform_device *pdev,
 	 */
 	rzn1_tab_timers = tab_timers;
 	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
-				"clockevents/rzn1/global_timer:starting",
-				rzn1_local_timer_starting_cpu,
-				rzn1_local_timer_dying_cpu);
+				"clockevents/rzn1/global_timer:online",
+				rzn1_local_timer_cpu_online,
+				rzn1_local_timer_cpu_offline);
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "Setup CPU hotplug state failed\n");
 

-- 
2.43.0

