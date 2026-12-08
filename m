Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718617;
	b=zvYeyClEk6L6O1YEMqawpdA4t3K0qhCH8JDA0SF2um988xS3RA0kp6Fb1aMiOU8mE6/+
	 ++111WT/FAUTpJAogwMEGMrXAvp8sHfQZ2fGY3qqPrJeUciiC2elrbMl7KY5LmS5VK81t
	 98GsrlfCNA9QmDKZINEHe5Sx6YxpAuXzBR9FUPpcOM0Mu5KRHR9eOjAefNt70GMg1NpXl
	 f3w4IqmxYAyV+/7g5s/yZsLHsryV2mC5I8StrhIr5kCzcl1zfP2Ov6EUS/RY+p17N6c3L
	 w+eZIjRN6fEbI6sP1lnwLASZBgi7Iv99+eGiJJocvPb6/WULUv5s74FBmCj4dOCwSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718617;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=zrcG/qqxNnx7Sdi02/WodPWluvIFsbtYr8NYysnchso=;
	b=eVrZuWV1qeM1Uf+ee9PkVeGR0v28I231bardD7fV6avqTpSg+tLJ4t2Bm1TPp7S2TNfL
	 AF1QwwGvPjhD604kaH1YdBbECESiUdnjz0LVKlxdEHDe/vkQCS58kK+9vaiL/K6PuSvBH
	 rJLX+YijGt+t+89M/zu9bYsTUgeDhTC/yf3uY6L0E8aUNmgh/Jox3/4JLl7CGA+497H1B
	 4tym4MxzS5IygpeW+srcy6bsocKBhq6GfiZsfCFv6rcYMPaD4SYBG5iff17alvPapC9Lu
	 P4FHYn1c0bekgOZ1/33ywYks7F911I/CW3pwAUaf7iv+lPcSs/fuEBOcTfdEAdeVjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LAN6ZaS3;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04919606A31D;
	Tue,  8 Dec 2026 08:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04919606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LAN6ZaS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zrcG/qqxNnx7Sdi02/WodPWluvIFsbtYr8NYysnchso=; t=1796718616; x=1797582616; 
	b=LAN6ZaS3fd4cJ4GMTn/0NZYSbBigZdlAAVO8DwDxxPc2vchx9YhL/vBt9o+f25tqQrdXYhkpX1v
	4gTV1vahnEf2BulsAxreW1GEdJUX+aYdIuNUWW0wTrTxyEKtJuU9hT869onCs5/bf2y8n4DfxmZ/S
	83jErgvVa9hLBgYPbGB5ERP3CVzx2OBPSgmdboMleEmdDav1mthJuPqWw4f6km/QrQI53ttVR2+/F
	wWAqeElJkd//3eTvIG34y/77diSkS5euw0bZPcKZUfqAM0oCvQpvuFpWmlFzAqmknKp82lWV8aZnp
	vt+8jX+YUYpG8FfxYJEQPkD71T383KBEVG/Q==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqaV-005w1B-Kr;
	Tue, 08 Dec 2026 03:30:15 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:21 +0530
Subject: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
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
Message-Id: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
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

The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
but its state name is "riscv/cpuinfo:starting". This is misleading
because the 'starting' suffix denotes the earlier, interrupts-disabled
STARTING section, and not the ONLINE section.

Rename it to "riscv/cpuinfo:online", following the naming convention
documented in Documentation/core-api/cpu_hotplug.rst.

Also, rename the registered CPU hotplug startup and teardown callbacks
to match the states that they are associated with.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 arch/riscv/kernel/cpu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
index af84b97af3a1..2eb4bd346f30 100644
--- a/arch/riscv/kernel/cpu.c
+++ b/arch/riscv/kernel/cpu.c
@@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id)
 }
 EXPORT_SYMBOL(riscv_cached_mimpid);
 
-static int riscv_cpuinfo_starting(unsigned int cpu)
+static int riscv_cpuinfo_cpu_online(unsigned int cpu)
 {
 	struct riscv_cpuinfo *ci = this_cpu_ptr(&riscv_cpuinfo);
 
@@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
 {
 	int ret;
 
-	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:starting",
-				riscv_cpuinfo_starting, NULL);
+	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:online",
+				riscv_cpuinfo_cpu_online, NULL);
 	if (ret < 0) {
 		pr_err("cpuinfo: failed to register hotplug callbacks.\n");
 		return ret;

-- 
2.43.0

