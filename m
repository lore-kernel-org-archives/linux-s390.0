Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349297;
	b=LnVhUvgpqQ0Gnlv2EcMlZ3pUGX6Sv8PqxtiBgqEC/csW0KhqQNcAgEJQCX0+RXfArWxp
	 CCpZXCbnAPsb680XADnarhYDyb1hK0GlxAbl3tVOm6JIR2tnXdB/5Pj9RsNw88tcxaQdX
	 n2BhfTgYaAMgt7bqaWrzevQdoerA0dSboyKJQ14OGHX26CzT+lqBQ2OEyR/zkNsD83Heb
	 8A1UYG0bK/zwTmtcl8jNXgeOohOJnjKAUkYqvyd9aL7vHcmMVIdgYVVKCdxb6jIDCKP5e
	 NtjY1A/Wd/o91lk1Jr+MmLDpHBPo/98xR/a+Thg8u08S/helcfCaPUVUTKen4o+1SBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
	b=ytStfquvLWvIhmP7DCk2Wn0aWGsjw2yv5QDlvBOOgHBLtfYx2/n7TRLzcvHsE5yS1Y9P
	 hZmMhoUrhz6BInLye0AqHtANqhmnozM31nq9ZvXVEXQ1gf+npBYg9y1dxpcx8zXe9Gw+J
	 R9tf67ZySWn/9+tsioxxunqRfkBPmYFNWSmkTglQdn3UuJ4g+XtAC3/PjPWZgmjdJw7oD
	 Fbi1g6NiEf6g8psGZWk57fXTadlShO88KYz033n9q6o0iTJLE2S4KpB0bP7ms00u01oJe
	 KMQ+6+N0EqQRkwXGYVK9q0FQNcIQNPeb5IWH9YLFqk63pVDHGq9eHnCsjFgKxPTnI5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL9nvOp7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3059606A32E
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3059606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL9nvOp7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6489355e9.3
        for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 07:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349295; x=1797954095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=NL9nvOp7s/7pVCmK0o92fy/U586wtTOxL+2Ketw32zg3/eEanU9TLSgcQoszlAds9q
         WEkss7FH9o4ymqcKsZUH569ZPSNz0pndrvX3QeJ/xlJHWcdSI/QFmii5SCA2Xt8GXK6Q
         /koRQAnqw8IzwgBffo+eEBhfOofS6Z7N5kdGv+E+wK03OsngOSfPLJIMwxNb2I32pJ2D
         EC99SH+hG0Ku/t0w9/aq2bUxDkR3SJ8c2qOfO32oMALVplILMSSGHx9U51ynDKTAwWOz
         /x0EMdc2Op/lLDImDkZ+27zp7YKNxXqb8ekcLQztg7ZKJfuezSGhmYCve943k+HBhOhZ
         Nxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349295; x=1797954095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=KpPx3iQNnXQr6XXxiIPbinrBNHJNAkeA8KFt7lSiUMQRUrz3Kjj0TZcgkjduvmldHU
         TXlPo9S3SAddaxlWyqytx0gRYDv1JSZSCNpNrv9UCptQ3qxj7NEFC8k380T+A8zV6VR7
         +mGfwxMJIFAR52Egij7lPN4/sA1E7HBP7y/wJwgkWqGvgV8nxgfNz5fkszEX4gc8YUo8
         xVPHiSr/ruEBZ6hRzPq6M+FmLgmkapS5j6fDYmFkveaFm4wlOTBS/ltjjrDc8khAJ6VT
         PxhJ5bcneAq4Ybx+ClJ3UNtE/w30kG2gmkalX3u41V0U7aiSDTNAw/7jC1nLnZ62SvLg
         Gkeg==
X-Forwarded-Encrypted: i=1; AL+hErH/0XHRFCcAETGwGDtF1C8yqUb4HfuzXgAKSqtGFT5ynJ92bBDUxSBCoeMrRKG7243f+93hNVh/MZhY@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ0ZI4cGf8fTyD1FnxMgtRfxsSanOVleDdozq6+GCSEIBRIt1n
	4kKArCl1qJPRK6uFZyv/4yW5l+sTnCHIDfCdDUTH1Nc5wj4trVybwdipbko+rnJClVM=
X-Gm-Gg: AZFdTZfzCwxXKF+SvftkM38r1Lv2hPAuMqvdvWW73brrua4ZQesHqioBBeQLKEw4CT4
	8I5pXKRYnpDywIKyXXTOBUQHBAs+Jsj+ItFDmIwdmnmdl5/nXf8BGndUyVxXVDVkOyWVZ/B9JHt
	VejlyxwGD2/3sOPv8uSlo1sD0zPPonCjyG397Cj8nnpeWguXsQgr+JjfhgjAgaYkuQp0OSPV4cG
	Ud1HSBtcC0JU5n0AOmtp1MSdhdq2QKI97CdKWCS1+pyWKGFqyORUYtX3PHFboBZ//quJ6Niqtku
	R7IyGxSCHK8uwtiECd2g1FG5r2gzoYXWOsgM8/7O/yHaGx5V/hHPjoTn7lAa+Po48HK4qfndiMC
	6mCQoATuKX12X11qLlOXdZN5NVOO1LQpHTbCfm8KS3LUshn0O8eb4VQKayXjf7ztzagBO+x5HOD
	SDqgvWds5PYoIppZRYOfLYbpihILf94dELEQl+g4ymtVQRkglc2Px7qnde9vej9GACNCgRhr+ge
	hIXw/pZO3mb5sMSOqlIsRKFMMPwBro+oVLAvRsYSSs/8SYGAzEG/daH3tlqESL0nBwK7QRzOB1A
	tXtecsW5ILq6aERDSeqpzcOy2DJfAdF3dw==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr173581105e9.11.1797349295266;
        Tue, 15 Dec 2026 07:41:35 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm82313375e9.6.2026.12.15.07.41.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:41:34 -0800 (PST)
Message-ID: <be11a1cb-f2c0-40e6-a339-270c25195292@linaro.org>
Date: Tue, 15 Dec 2026 15:41:32 +0000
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
Subject: Re: [PATCH v2 08/15] coresight, cpu/hotplug: Update name & callbacks
 to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Leo Yan <leo.yan@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Mike Leach <mike.leach@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08/12/2026 08:17, Srivatsa S. Bhat (Microsoft) wrote:
> CPUHP_AP_ARM_CORESIGHT_ONLINE belongs to the ONLINE section, but the
> CoreSight state is named "arm/coresight-core:dying". This is misleading
> because the 'dying' suffix denotes the teardown-only states in the
> earlier, interrupts-disabled STARTING section, and not the ONLINE
> section.
> 
> Rename it to "arm/coresight-core:offline" (since it only registers a
> teardown callback), following the naming convention documented in
> Documentation/core-api/cpu_hotplug.rst.
> 
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/hwtracing/coresight/coresight-core.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
> index d2f9c1fb77d9..cfddf21e29d8 100644
> --- a/drivers/hwtracing/coresight/coresight-core.c
> +++ b/drivers/hwtracing/coresight/coresight-core.c
> @@ -2014,7 +2014,7 @@ static struct notifier_block coresight_cpu_pm_nb = {
>   	.notifier_call = coresight_cpu_pm_notify,
>   };
>   
> -static int coresight_dying_cpu(unsigned int cpu)
> +static int coresight_cpu_offline(unsigned int cpu)
>   {
>   	struct coresight_path *path;
>   
> @@ -2039,8 +2039,8 @@ static int __init coresight_pm_setup(void)
>   		return ret;
>   
>   	ret = cpuhp_setup_state_nocalls(CPUHP_AP_ARM_CORESIGHT_ONLINE,
> -					"arm/coresight-core:dying",
> -					NULL, coresight_dying_cpu);
> +					"arm/coresight-core:offline",
> +					NULL, coresight_cpu_offline);
>   	if (ret)
>   		cpu_pm_unregister_notifier(&coresight_cpu_pm_nb);
>   
> 

Reviewed-by: James Clark <james.clark@linaro.org>

