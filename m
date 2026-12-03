Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325480;
	b=RfIeVKSDXgezTwD87hUFLnzAHqa8SupxlMUaq+SX84B52mKT/TvYY9OwUIfxle1piey5
	 MYFswpIFF32deobw1+cDundR/ANiBxxX8rG5RMeAZODPXsiq4Zzz47rK/r1hQT3DHqS5s
	 ApUGR97VGE0NrL09w+HeB9qPUCRy0p2IFqIUxE+fMNoPh5FvIJqG4iaNVgjlBwEq2OUTk
	 JceSGR/Fkw0JIXJSMIa8MBrFvhkFtwobx3oay2YsvX3bF5Joq+QM7Maf1BWKTYzcZwl/J
	 KPiW6HD9kJtb8YVD0Yklg0FJtTOQqvaUFUs3Jd3FTpF/45jywH2qOSSZG7kQy8rCziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325480;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=kLyXFIULIvYzcLcnX/DWhXHbc7CtK/aWSjhIAi5p6ak=;
	b=q+g5AitXyHiHKoabaexuXz0PA6D1D0PhqLgpkEinv/deah5b3a/uUzgaNvkpZkRfS6Ua
	 MKNVVRuskcQwd+qGXkr/HV05TLo0u87emcrjoUaOGlFkdp/JQyxy57BvmeE94WhVzCIO1
	 nMPXaX/mZhEKzRqCS7IikEHfnqLk1Fg5G2anhE/1WTqokQQ0fIa+p+a5Q+aBMUB4yRbVq
	 CyNTzQP9xhk2RHA4zHD9blbpVweKVUdqVSWn1oZ/p3Wz0HIQ9fSQzf6/+oeVFvs1gev56
	 7l9x/rEnqWh+IDYaVRcYllYw7jkq2Cu5qDCDmSvy6ROsJlodSwVAXE8wpPxzzRkoFVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=FMBqlplZ;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F3A606A322;
	Thu,  3 Dec 2026 19:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=FMBqlplZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kLyXFIULIvYzcLcnX/DWhXHbc7CtK/aWSjhIAi5p6ak=; t=1796325479; x=1797189479; 
	b=FMBqlplZ7Voc9LREHPgJwRoHKY4PzqiC77wbDuSPRSjVD2ZXvUcXA9fY7p8UES6uX+tbkmsqv4u
	Sd7vKs8sYjNgymICtKiOJcoHpekBxTuvSt75HWPCgJUmPXxmTQX9lybqtgPxV3vxfE67OOvvn4m47
	bXiuJIsHX77QSf/MLS7/BA17yZ7xSrS7SRtp3B3A6SdPLM4tVLkuwsSsyzSCgmldSFmh8tWnKzmMb
	EWpPcZuTcVWz/g3OYkhlCnUOuETohZUkEueUYRjhTvbUigHSNcrkchFGRaKIVkZN1Guq234bW8TJA
	TbwM9kJJjvacXcw0975WqvClYB99RlgocELw==;
Received: from [49.207.236.52] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCJX-0028Iw-UG;
	Thu, 03 Dec 2026 14:17:56 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Fri, 04 Dec 2026 00:46:35 +0530
Subject: [PATCH 03/14] riscv, cpu/hotplug: Update name & callbacks to match
 their hotplug states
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
Message-Id: <20261204-fix-cpuhp-state-names-v1-3-32e62361ce1d@csail.mit.edu>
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

Fixes: 3baca1a4d490 ("RISC-V: Add mvendorid, marchid, and mimpid to /proc/cpuinfo output")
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

