Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585132;
	b=Bm0dEB+qC+1XcEJgmDte5iOK0zjGJmsaXcCCVsh4JH5r6teOLazYnvFJLgLzbzzFQqqk
	 ODnBT73fukDvV5Rmn+NK67SDkK0mvpU3P9Rz8RcO3j5hUvPxW/V2YxY3jTLO5JbcuE9lx
	 iJBi811EGd99kxB4rBa1ipJrLqWHbzpy3ceBYJNE5na2i4Y3RMrfwX/bRyDDafnYS/IX0
	 AdF5yP9rjbiv4EmjXvKoE8IR5azQX9mfivwo3nQvupKbvKiWG7UJQclybLAIs1hoWANnp
	 VeFydUOgHV60HjYlwoTuWOJ7fUSZ+0SYaSRiWGycngX0Jsz1IoRZNMErUqiNmpo59/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585132;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zy4gzn5108PKD/QZbZ/wYZ20obQrfXVnshLJYklcPCQ=;
	b=AR9F33lbV5unZM3zp1CHSlcfS5uMYIxEUB3eDy8h7kOsggKIrEiJNbMUrRvg594ywkbg
	 X8OPVCrvKrbOTY9iLLQ0RO8EaAxhrGd5Lz9IkyPPKbKXw4LFRdAbQs/1Q8co7wuUmKJ/b
	 vkYN2ver+Ay3wTxNqwGMH2oLsD4Ejp5HzuNXvDbRj0xEEIqmWGnldtvzBjalDaaXgl/xx
	 YAAfGUVmL9LwyFnnbp+k4XdqlCCIG+UycjnMaZdpBLATe6fQ7Wy6ZgCzl0bSG9VscXiW9
	 T28JaGrYs+5Z/TOfFbLbLHxlk+3H+BQWUTIuAAP4f04uyVsD7oK3cYvwk8OfsDLaJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3+j9ogC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D90D606A32E;
	Fri, 18 Dec 2026 09:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3+j9ogC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A332D1F000DA;
	Fri, 18 Dec 2026 09:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585132;
	bh=zy4gzn5108PKD/QZbZ/wYZ20obQrfXVnshLJYklcPCQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=M3+j9ogCTy4fKBF+W1Pe7v7pBOnM+ShR+GKlFy690FBXp5g1UXWPe4AWOA3oqBMeF
	 cOmwTAwXtlzfD9aI3iru/7HISlB9qLWotzGsipc1CxIW51Pqc9AUSFczW6v9ZHNXjW
	 efNVeOZdhCnDMHmtvjn3UybiIjwLCssNukHzZ+lU44oG8p4vw8phu2Qk2Y/RZY94g8
	 c3Huu8mt4qH1uwzYU5P8zxjB6Lh03ycKoF5bAb0u+o7undR2GQx/aNcf0c7gwnKIj2
	 RaiGXIv+FBkD2ooC2DSj0khiimHJmacpgzg1F8pYkE/zesOVItFQkY+ajH+zhnMqUi
	 KPglRQs7Qr/Mg==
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
Subject: Re: [PATCH v2 12/15] optee, cpu/hotplug: Update name to match the
 CPU hotplug state
From: Sumit Garg <sumit.garg@kernel.org>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, 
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
 Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, 
 linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, 
 linux-pm@vger.kernel.org, coresight@lists.linaro.org, 
 linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, 
 linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, 
 Thara Gopinath <tgopinath@linux.microsoft.com>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-12-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-12-c358f263e6de@csail.mit.edu>
Date: Fri, 18 Dec 2026 14:41:39 +0530
Message-Id: <179758509915.13118.17419826883399226020.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1320; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=iWR1pPgQcFT+8B6krijl2dXRvjrgkTVbqYQTiGw+R18=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVfpyfu6x9jsoUOVeF41PzL5ScMP4fUvd5+/sTT/s6m
 GuFSrde6ihlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJzJdmZDhXVjsjXK9TjS+/
 fP7UO95HU41SboW4ack8m3B6Ddc/hb+MDPcXrl1yt2nDX08n3S2Jp2OmZnA0VVxadfzr/hnrli8
 +uZYHAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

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
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
>
> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
> index 51624443359b..152f51b526e6 100644
> --- a/drivers/tee/optee/smc_abi.c
> +++ b/drivers/tee/optee/smc_abi.c
> @@ -1153,7 +1153,7 @@ static int init_pcpu_irq(struct optee *optee, u_int irq)
>  	optee->smc.notif_irq = irq;
>  
>  	pcpu_irq_num = irq;
> -	rc = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "optee/pcpu-notif:starting",

nit for subject: s/optee, cpu\/hotplug:/tee: optee:/

With that fixed, feel free to add:

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
