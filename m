Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325517;
	b=tsLc7gu12FxFYmhWkJiTc4lUg4xoDWR/SuddGOXnzjRp8M4qpKJ1MGxHM8y2wLqDToVD
	 jcl/1Et1AGyX3QyB1kHpwzFZn/zxyMIzHmrWE1ekRQjPWkL+QHV2xaWu00wqztjPBqueb
	 mlZJR/eKj2/d+/ikTd29bt15nFab1PC1uJ6nFbPh7hbhHQuLDWOQ3iPW7ggucZzUDL03n
	 0Dj9bZhdEzKOZKLyFlu9ER59ZwSs4/U5WVHzsTgYeB72NNVbWRqC+4PPCWi1Bpa7da1W7
	 CTZ1Gadq/ZtDoNr0OgPszBoCuobLwUn9AQARfQcfbI8wX991NR3iIbY6COgIkY7Vneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325517;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=51XuldGQcgIfhWXFfr3bULo7/x62KTnKwWfnrp4s+wo=;
	b=2zmY2fsLOlW6K8xpCqGLZJ9TyVjNuJR5ZTBkGpkMCeQ4s/q3jvpGgbm3wbmIfc2d/BV6
	 qIvdJXwLhgyKZItIbBw9Najm3ZZJjPCpsx8s3wfaKvC7yPN6r2qBRtiwjFSJeWugEp+t2
	 v3PT8V3IVjUZzA+UfWKQMj6Rg9EtwNI8Os2mDryV1G6wClFV/IyFJ5BeXJH442YB2/+6P
	 RX+iQFt6Ilv+NR4WqAzWQMtzpTdjp0yBJorswONmMW7rtRExvG8JH3On1DWqrkR9o47Ip
	 2rQzf++DBNMz9OocaOA/6GlD+UoajSlbEMi7j2UiANnYTVdTycVLbhLHJzRk4vD0ewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=j2lPUtlF;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B8F606A33F;
	Thu,  3 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B8F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=j2lPUtlF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=51XuldGQcgIfhWXFfr3bULo7/x62KTnKwWfnrp4s+wo=; t=1796325516; x=1797189516; 
	b=j2lPUtlFvTLos2HdMRr9SyGR/+Ibl3s21sylmurNA2PljaVehxw4dhU1BCY36q0ytIft9MxQJnA
	3IIxA+uS5qrZqmL0J5b5dN2BvjaAJW/lxH/9+UUsWI6ex+01sxfavrrDncPGKpQCyGTqqyHsQOLkR
	GWosZ/b0zrHBFUUySOnEit6AbpUt4cfPe3QCM5pS8rnTqvwChueU7PovzqPzdYWay99O/rjkneYvl
	7M5Ou3tATD9BhcSM2vvXGfaCzUBtoc69JEAni5kvEe6QHwf9JU46zp5LNQ92vQrAfZfbkP0bAPXQP
	6kVfFwGW7+IXcArGNZ5TbX5a4onXkSHpZzuA==;
Received: from [49.207.236.52] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCK8-0028Iw-DR;
	Thu, 03 Dec 2026 14:18:32 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Fri, 04 Dec 2026 00:46:37 +0530
Subject: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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
Message-Id: <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, 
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
 Etienne Carriere <etienne.carriere@linaro.org>, 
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

The PSCI and RISC-V SBI idle drivers register their hotplug callbacks at
CPUHP_AP_CPU_PM_STARTING, but both state names end in ':online'.
This state belongs to the STARTING section, whose callbacks run with
interrupts disabled, not to the ONLINE section.

Change both suffixes to ':starting', following the naming convention
documented in Documentation/core-api/cpu_hotplug.rst.

Also, rename the registered CPU hotplug startup and teardown callbacks
to match the states that they are associated with.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Fixes: 9c6ceecb6541 ("cpuidle: psci: Support CPU hotplug for the hierarchical model")
Fixes: 6abf32f1d9c5 ("cpuidle: Add RISC-V SBI CPU idle driver")
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/cpuidle/cpuidle-psci.c      | 10 +++++-----
 drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psci.c
index 3c48876aef85..fbb349a53591 100644
--- a/drivers/cpuidle/cpuidle-psci.c
+++ b/drivers/cpuidle/cpuidle-psci.c
@@ -119,7 +119,7 @@ static int psci_enter_s2idle_domain_idle_state(struct cpuidle_device *dev,
 	return __psci_enter_domain_idle_state(dev, drv, idx, true);
 }
 
-static int psci_idle_cpuhp_up(unsigned int cpu)
+static int psci_idle_cpu_starting(unsigned int cpu)
 {
 	struct device *pd_dev = __this_cpu_read(psci_cpuidle_data.dev);
 
@@ -133,7 +133,7 @@ static int psci_idle_cpuhp_up(unsigned int cpu)
 	return 0;
 }
 
-static int psci_idle_cpuhp_down(unsigned int cpu)
+static int psci_idle_cpu_dying(unsigned int cpu)
 {
 	struct device *pd_dev = __this_cpu_read(psci_cpuidle_data.dev);
 
@@ -208,9 +208,9 @@ static void psci_idle_init_cpuhp(void)
 	int err;
 
 	err = cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
-					"cpuidle/psci:online",
-					psci_idle_cpuhp_up,
-					psci_idle_cpuhp_down);
+					"cpuidle/psci:starting",
+					psci_idle_cpu_starting,
+					psci_idle_cpu_dying);
 	if (err)
 		pr_warn("Failed %d while setup cpuhp state\n", err);
 }
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index eacffd4c02fe..94e9c54ebdd6 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct cpuidle_device *dev,
 	return __sbi_enter_domain_idle_state(dev, drv, idx, true);
 }
 
-static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
+static int sbi_cpuidle_cpu_starting(unsigned int cpu)
 {
 	struct device *pd_dev = __this_cpu_read(sbi_cpuidle_data.dev);
 
@@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
 	return 0;
 }
 
-static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
+static int sbi_cpuidle_cpu_dying(unsigned int cpu)
 {
 	struct device *pd_dev = __this_cpu_read(sbi_cpuidle_data.dev);
 
@@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
 		return;
 
 	err = cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
-					"cpuidle/sbi:online",
-					sbi_cpuidle_cpuhp_up,
-					sbi_cpuidle_cpuhp_down);
+					"cpuidle/sbi:starting",
+					sbi_cpuidle_cpu_starting,
+					sbi_cpuidle_cpu_dying);
 	if (err)
 		pr_warn("Failed %d while setup cpuhp state\n", err);
 }

-- 
2.43.0

