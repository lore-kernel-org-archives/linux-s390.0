Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369185;
	b=4napryGs+OqjGxf+KvITfs9aFe0tr8GQi/q+v/uxae+UdxaYcH4t3CzSVTMcjwkJcubE
	 kExUIfR0+NRq57sQjhWtJuVE9SpSdGxiv2AekZkTG5cV3KGlZFAeURSz3NdwRW6HFIBkJ
	 A36C7J+9JBrwQRRf5RKqVqH/mZGRyognhERuG25QsigxIDKvxFU+N4t8j+ETJbwl9FAIp
	 OPWr2NClSLBP2ocFyhtiId4IURUtIWQ84+hOOh11n/BDO1qyrP/GmUg21VenhnNTsK95O
	 tTMMvAghb9nyXKc1/F2Osno5QAtIuAuSCqW2ktmxgV3Aicu8hlIn/B7kEZZVDPLhnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369185;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=pTnzS88DbsHMJR07HutyTrYoJuzfyvRLjBQPA9lDu3c=;
	b=k6S8kricnf7fyIJ3umS3jy3tuAqhzUryBuSkMPDyOlFcDWhomC/VQK+9zM7oa2EO1aES
	 fC7evW9vqyfxHkYad0ESoqs8s1MjBx99KxXOBN8k4BJPHuTyoPSlDD4a1ytcIYiYdx9hZ
	 oq8UZpt3m008msQIuATTVaZ6tZP9T65E1jn011N7O+nEiFPWYCdNtu8NVW7/ALF4S9+9c
	 enR70bAcv0R4SRkZtVB2Wn36OXSnkD0k04OGVdi92/NHmVmO+uExFROKMlalivkWRrLB1
	 6NT46MfpzKBzva3CGz776X4umP3YgcWkL8LXzAdLOUPiaPrEwskqm+nChl0j90Dpmgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QfIu6yBD;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E3C7606A32C;
	Fri,  4 Dec 2026 07:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QfIu6yBD
Received: from [10.94.176.68] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id CEACA20B716F;
	Thu,  3 Dec 2026 23:26:04 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CEACA20B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796369184;
	bh=pTnzS88DbsHMJR07HutyTrYoJuzfyvRLjBQPA9lDu3c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QfIu6yBDbVmnS3OsSYcJ/FiHthF5VUITehJbPzUrChXwhKYo5nM7te2ZHuNEoUn9w
	 24va7GZzZMlAIyPjWX90kKKkjvLEv7aT/FU3ntInDnDjU6tm2hCu8HrfMEKU+RlwR2
	 KQ2Gp+FUUW7Ue0ADPvoWLWZ92KmjOgu3tzpkc740=
Message-ID: <8b1e4247-a0ff-4b44-9f03-d9c2f1dfccf2@linux.microsoft.com>
Date: Fri, 4 Dec 2026 12:56:02 +0530
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/14] optee, cpu/hotplug: Update name to match the CPU
 hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>,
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
 Christian Loehle <christian.loehle@arm.com>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>,
 Etienne Carriere <etienne.carriere@linaro.org>,
 Andrew Morton <akpm@linux-foundation.org>, Zqiang
 <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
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
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-11-32e62361ce1d@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-11-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 04-12-2026 00:46, Srivatsa S. Bhat (Microsoft) wrote:
> The per-CPU notification IRQ callbacks are registered at
> CPUHP_AP_ONLINE_DYN, but their state name is
> "optee/pcpu-notif:starting". This is misleading because the 'starting'
> suffix denotes the earlier, interrupts-disabled STARTING section, and
> not the ONLINE section.
> 
> Rename it to "optee/pcpu-notif:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Fixes: b3b4ced12c1b ("optee: add per cpu asynchronous notification")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/tee/optee/smc_abi.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
> index 51624443359b..152f51b526e6 100644
> --- a/drivers/tee/optee/smc_abi.c
> +++ b/drivers/tee/optee/smc_abi.c
> @@ -1153,7 +1153,7 @@ static int init_pcpu_irq(struct optee *optee, u_int irq)
>   	optee->smc.notif_irq = irq;
>   
>   	pcpu_irq_num = irq;
> -	rc = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "optee/pcpu-notif:starting",
> +	rc = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "optee/pcpu-notif:online",
>   			       optee_cpuhp_enable_pcpu_irq,
>   			       optee_cpuhp_disable_pcpu_irq);
>   	if (!rc)
> 

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
