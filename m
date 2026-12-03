Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325682;
	b=XuBtTTRUqrVLNlb5//HgdhCuAOnDbNwwThiGmzmsY6CIWdyLj1XxFCD0y0987XCs2m+V
	 50dCFZp9vJ0R2HhWvPusaB7Acd41ZTu3NoCAfdhay5lFm+XG34UhmCqRF0GcjnVB+iz4p
	 Sfy4sZ+Ddzu/l0dPuDYlUN4Fl6l09MLqT0rzMQbkygpMVE/lcxYDCtsx3e4Y9hHON5chb
	 F6JnuDM7uDXDOxcP82Kdgqkx3jgGUi9ZHn1MZ/MP0ClHZSqqwJqJRReGnzX0JxrjPVYpA
	 9wxubW4/6lafh2J0+qjO9LLpe++0898Ecp7XvVCOAqIOEuJTPevKi+BgcM0jO66ZqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325682;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=KyfLNcBzjQXWBltiOCSaV4jaWvWtnUENkdJlFSM1kUI=;
	b=UkK3F1qsyLm8iugQ9Ld8BxfRl7405YKOWe2JaiWIAKSZGOlhw/ApXVZ7PQTs0C0MGWOV
	 pkUbxc/xrxs9dOYKQEEQsD11bsWR624IroFa8KWG3hLdQPt+J3wJwkB6kKaKDEs2PVmZG
	 hjvyQTs6yEpZDve1h4ev5kIPAkWNfzbMcxe0rCyj/BBbrrNokYpGvXNDRyl/rSLPG9JBL
	 KmSd2uXANRtoA3gBgRdryXKZBspeng33RUoVbabsnvMOLTTz1Muofbq3VoFYQjZSvbaP8
	 8pAXLdyCkawaTBPdazw+eKcVtWLACHTVBBXIlQgfcIy+vv3P5DBRq9Ms1b+YsDYlwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LRHtq2zM;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E248B606A32D;
	Thu,  3 Dec 2026 19:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E248B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=LRHtq2zM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=KyfLNcBzjQXWBltiOCSaV4jaWvWtnUENkdJlFSM1kUI=; t=1796325681; x=1797189681; 
	b=LRHtq2zM3zJCr9YZib7HkExCz2QqxINHI6kTwKVkfCFNvwPF7x3+ryooJhf75ccJnioF5oAyVOq
	ZPPCMEc0A9CKtXZN7z/1l7eg4zd/ruoy5KMV9XXxaFfrCcohwxI8/+OXMDRDhDlMZX2ybUc5HOIKC
	7+OGgs5p+fdV2LVqioTOtLZON/MJh79L1D4tZ6RA+QtQntpgibbSpja8w+dZoTEEAfHmghGu+8JUv
	Xn2JJivTh7oyutdBqW5eJj6t1VObfLWUuqaf6o6thq9I0PpGpttZlFoIvLy5U4ug+C4ehkzLx4yAZ
	aBtU0+ND/4JFSLnFIIafIlRj3UkbsIsiszKA==;
Received: from [49.207.236.52] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCMl-0028Iw-SZ;
	Thu, 03 Dec 2026 14:21:16 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Fri, 04 Dec 2026 00:46:46 +0530
Subject: [PATCH 14/14] cpuidle/s390, cpu/hotplug: Update teardown callback
 to match its hotplug state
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
Message-Id: <20261204-fix-cpuhp-state-names-v1-14-32e62361ce1d@csail.mit.edu>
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

The s390 cpuidle teardown callback is registered at CPUHP_AP_ONLINE_DYN,
which belongs to the ONLINE section. However, its dead suffix suggests
that it runs in the PREPARE section on a control CPU, rather than in the
ONLINE section on the hotplugged CPU.

Rename s390_cpuidle_cpu_dead() to s390_cpuidle_cpu_offline() to match
the section where it runs.

No functional change intended.

Fixes: 01c162e27a05 ("s390/idle: Introduce cpuidle for s390")
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/cpuidle/cpuidle-s390.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-s390.c b/drivers/cpuidle/cpuidle-s390.c
index 1d02a77ebce0..c07a42a7362d 100644
--- a/drivers/cpuidle/cpuidle-s390.c
+++ b/drivers/cpuidle/cpuidle-s390.c
@@ -55,7 +55,7 @@ static int s390_cpuidle_cpu_online(unsigned int cpu)
 	return rc;
 }
 
-static int s390_cpuidle_cpu_dead(unsigned int cpu)
+static int s390_cpuidle_cpu_offline(unsigned int cpu)
 {
 	struct cpuidle_device *dev = &per_cpu(cpuidle_dev, cpu);
 
@@ -104,7 +104,7 @@ static int __init s390_cpuidle_init(void)
 	rc = cpuhp_setup_state_nocalls(CPUHP_AP_ONLINE_DYN,
 				       "cpuidle/s390:online",
 				       s390_cpuidle_cpu_online,
-				       s390_cpuidle_cpu_dead);
+				       s390_cpuidle_cpu_offline);
 	if (rc < 0) {
 		cpuidle_unregister(&s390_cpuidle_driver);
 		pr_err("Failed to allocate hotplug state: cpuidle/s390:online\n");

-- 
2.43.0

