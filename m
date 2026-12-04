Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368737;
	b=QalJ7AO3fmyFrs+mcs3qbXuFC4LOEBXPoiBSIwhDp2D7PE2Z1p6021eXxsSd6rzvIsBS
	 pH8vfYlyxxuhoUGb90ZOokrQ0YVPOWBJLlEUgP6QtHq8xbEPD2RmdU25afiNsrbqp52V9
	 bl0QQKHFKCV7OLwmkmEcP/kXdZc/aE+Dz9wtzKiZqKa4KIBpXb77WZU4VQN3vcCv+X8Gb
	 GtnaE61V3/QQ754A5bITbV4hqnKkIwBvHzmZ0pcFoelEe9Tk/5Vq2r3ENZ9qE+1aBZCxQ
	 PVOJ/Z2JlAekxtbxD0vK0QHUeEc0t3GWBXVpaQbRkzSbD/Ywg6UAQASn370c/+ElaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368737;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=JpmQ8DmH6gWIgqKEB0l70XawBh6Y3iH1UZ5OWLF8UZA=;
	b=YWzidZMCqXmiAIoXe1Oc6ObThZsH+6JTmWpsqvDflE+Whs/4zYbiAUoLYV8Vy1ZTSaGT
	 dTe2KBlw955b3U+YxUNP8vJhnB5u4tqgRhCIO8PMQnOECrzJmlv7Jzd9djtAwLjPibFXR
	 DDsSnDdR0r26/UVneC7VkoskurHf6j8TmCBgUC54970U6WQ4JSvQhFZvySkgVrjPaE1Cm
	 v1+JHszJgD64aoW6D7O928wP5OVuzFXZ1UtaSyorlzMXcBUxUw/Xe55Yjc1FMDnjeiBoc
	 f/lvCV6XWsI27kvH0UE4SJnEnfPsuF0rx9QAIhlScCzK1/GemmaQYiySneRdvXqVX2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=M93VUaFX;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EFB3606A335;
	Fri,  4 Dec 2026 07:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFB3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=M93VUaFX
Received: from [10.94.176.68] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 32CD420B716B;
	Thu,  3 Dec 2026 23:18:35 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 32CD420B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796368736;
	bh=JpmQ8DmH6gWIgqKEB0l70XawBh6Y3iH1UZ5OWLF8UZA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M93VUaFX8U+sS9AYnlEl+bsShQDdzndNiE2ORdnR5pj/Rp2WGbFeW1phD8TCNXaBt
	 Hdg/4GENepROFYpShPGeqlV2Cg484use2RJ24ak3cHT8lmqVwZL63ZFbTkEqgDCh2B
	 goFCMLfPh+qUpxSkIF9mGQmX+X0jDZmu8u3wYp0Y=
Message-ID: <307390ec-a326-482e-8d62-ff8f264ae4c4@linux.microsoft.com>
Date: Fri, 4 Dec 2026 12:48:33 +0530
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
Subject: Re: [PATCH 06/14] firmware/arm_ffa, cpu/hotplug: Update name to match
 the hotplug state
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
 <20261204-fix-cpuhp-state-names-v1-6-32e62361ce1d@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-6-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 04-12-2026 00:46, Srivatsa S. Bhat (Microsoft) wrote:
> The per-CPU interrupt callbacks are registered at CPUHP_AP_ONLINE_DYN,
> but the state is named "ffa/pcpu-irq:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
> 
> Rename it to "ffa/pcpu-irq:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Fixes: 897e9e60c016 ("firmware: arm_ffa: Initial support for scheduler receiver interrupt")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/firmware/arm_ffa/driver.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/firmware/arm_ffa/driver.c b/drivers/firmware/arm_ffa/driver.c
> index ae8cc3a2ba2e..47429830afa3 100644
> --- a/drivers/firmware/arm_ffa/driver.c
> +++ b/drivers/firmware/arm_ffa/driver.c
> @@ -2048,7 +2048,7 @@ static int ffa_init_pcpu_irq(void)
>   	if (!drv_info->notif_pcpu_wq)
>   		return -EINVAL;
>   
> -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "ffa/pcpu-irq:starting",
> +	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "ffa/pcpu-irq:online",
>   				ffa_cpuhp_pcpu_irq_enable,
>   				ffa_cpuhp_pcpu_irq_disable);
>   
> 

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
