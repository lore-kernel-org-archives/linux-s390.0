Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449944;
	b=eHoUsLghdTF/ulGgAuGbPgyr2+p7mqk4rbE/HTyslNVUoNlGLhUgH3LwzWGZ4zImasQI
	 CLc3xJQmKRqy3B3LlABiJwf1uozAvp9wnp1ydFU1lCY7VO774ga7eT3sS/0+CcSJv1den
	 blV/NQ/CD7Dp/uqv/AfCAafEChlOyOHtN2JnhKpeBDNxHK46sTAnmlFKwm2EuIVkBmpvW
	 KZLgce0pWQgaDNAqE9uYgbYoJGlks1a87KL0ffN7BrsDMuxT1nhiZPMrgTt/ZiQ0cuB9R
	 +eutSV65SKyK9IMdq8WoCw17y2h9eBZb1EDvHcInUgBRplIOfBuszs+6U53E9pKbfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JyTFvO/uUaZn9L+tsU0Ys7kjoZQxy/DFUEIZr8XuhBo=;
	b=gcU7wy0yyJ5N7qF/RV/sJiuNulHIYxCulwj+FXB4PIXX8vN5SdsJmCgBURN9weURc4fq
	 D2w+1luRY6nPaWZeUXmwLzky/1f6OndkBDhA5Hu7jzPCqRgaGePkBsv+30wkYRicCr4LC
	 gD1/mUVDYJd7d/GFxRyA+Ic10iQwB0AjeS0vNW7zN0lydTM9kddrAIKV1kUDgR0S9Cf8g
	 2zZiV7/tVcJQFsT1xOn50MtuBDjJhIZ4ICrd5prlgeRdLyb+eDcFQQ5OZ315xsJ/QfLGv
	 KlYUxikZckTD5Ddp00F3XkvpBjXV0KEsLPZmQQXkDsZaF0eY5ROK3WdS7DKLIgSYzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FKtgythe;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8A5606A31F;
	Mon, 28 Dec 2026 09:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FKtgythe
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80kpp352685;
	Mon, 28 Dec 2026 09:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=JyTFvO
	/uUaZn9L+tsU0Ys7kjoZQxy/DFUEIZr8XuhBo=; b=FKtgytheP7gJpvm9Ya6LqX
	4jEvwMoehCeM9Whos0HXTmcasqZlln5el/iLvo1lBFEhO8EO++4rmA85h/VrSCt3
	tZKKsNPFc3gXKs0wm8Zbq26hpxfpTigOsABcfp3WSy5tB5rPHmIx53dXqXIEn/n9
	r09WCpNph13bdK15BE0p20lb1Uhl4JR7mQoXF8DFSRqYY+blOoXLHffrurBAXH+v
	GKHAwyWla41lZzRHn3E3NkCBExoTUtnEne4uQGdjamJUZZRkQ//T4aDnKcO5EzIA
	27cPzjv1ETrHAZ3VqGg0aIt4Z2N1XljRIEChvYzqvs9FFyq1UX2OfckmvGITGbmQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57up0sr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:25:11 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7nbRT400257;
	Mon, 28 Dec 2026 09:25:10 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w42h9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:25:10 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS9P9mx19005968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 09:25:09 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F28D858059;
	Mon, 28 Dec 2026 09:25:08 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 97C2C5805B;
	Mon, 28 Dec 2026 09:25:01 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 09:25:01 +0000 (GMT)
Message-ID: <742cee57-2622-4ea8-9f89-d034bef238b0@linux.ibm.com>
Date: Mon, 28 Dec 2026 10:25:00 +0100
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
Subject: Re: [PATCH v2 5/6] virt: steal_governor: restart sampling immediately
 after CPU hotplug
To: Yury Norov <ynorov@nvidia.com>, Peter Zijlstra <peterz@infradead.org>,
        Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Yury Norov <yury.norov@gmail.com>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrea Righi <arighi@nvidia.com>, Ben Segall <bsegall@google.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Danilo Krummrich <dakr@kernel.org>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Heiko Carstens <hca@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>, Johan Hovold <johan@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
        Mel Gorman <mgorman@suse.de>, Randy Dunlap <rdunlap@infradead.org>,
        Rasmus Villemoes <linux@rasmusvillemoes.dk>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Steven Rostedt
 <rostedt@goodmis.org>,
        Sven Schnelle <svens@linux.ibm.com>,
        Valentin Schneider <vschneid@redhat.com>,
        Vasily Gorbik <gor@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, driver-core@lists.linux.dev,
        linux-s390@vger.kernel.org, sashiko-bot@kernel.org
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-6-ynorov@nvidia.com>
Content-Language: en-US
From: Mete Durlu <meted@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-6-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: z_hCLJCQximfG3cA3edBuGU-xARKtmaV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX08WuTbIlrfKa
 FLao1P2XUUn6jOXJOYQXFqfUnqfh53Fx/z+Msc9SVd44dTSogvpUrgQxnXfsShv+h60dP6BSjB8
 CcMnXMbiZ8wbu7dGHK0eBGvSg+u5EUU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfXyeLGh8yN6Vyo
 5W+m0k2aTmGeMc9as4IEAKZlr6u5A7kmuApZIyp7cJScpkXXdcJCSDuToHdRgbjxLQVCBhWRF+O
 NOuQnoP4wcX2JDUHvIX2158QBX+41pIkbtKmUt3LUtOCUIjWzDAZfkPgxwZl6B7ITn/TlJaYz6Z
 +7RVadtkChvompFk03tyH90tfj273H/8MCpN92AwfU6KR5z1PmzmbPAUS1U3ZxCW0lnyVpJcqaL
 3IhItjwjnMGTLLodaHuOSpfnA5OBaE2yEnX5xMayctIjEHuPOGhqrDRqQHs9yOdZ6qZugwV9dmC
 FA7C/L5Ctog6pLYeLRyfcHkUHZqR+V3T9GXQ8WRvM5wVGhbGyIHZhocqj3dJ9KTZWP0Ny4rdUuf
 5qoJPpHAdwykmJ5GEalMKl+4nt83AMblcw3c5Foh0oE6o1ho1o7vWmfotK9uGJaNXNzivJ4xbLE
 Af5FsdDO0ueSV/2QycQ==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b322af7 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=0HZJD8Sdi3QcteILL10A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: wByS08f-k0mvDI8tmbHklUHWMe7mmEo4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On 15/12/2026 03:24, Yury Norov wrote:
> CPU hotplug between samples can distort the calculated steal ratio because
> the governor divides accumulated steal time by the current active CPU
> count, even when that count changed during the sampling interval.
> 
> Checking num_active_cpus() doesn't account for cases where CPUs go online
> and offline such that the total number of active CPUs doesn't change. So,
> implement the sampling restart on hotplug event.
> 
> Drop "stopping" from the error messages. The worker returns without
> requeueing itself, but a later CPU hotplug event can queue it again
> and restart sampling.
> 
> On my VM with four or eight vCPUs, steal normally hovers around 3%.
> Offlining half the vCPUs repeatedly triggered the governor.
> 
> For example, assume a constant 3% steal rate on each CPU, with four active
> CPUs for 900ms followed by two active CPUs for 100ms. The accumulated
> steal time is:
> 
>      4 * 900ms * 3% + 2 * 100ms * 3% = 108ms + 6ms = 114ms
> 
> The elapsed time is 1000ms. Using the final count of two active CPUs, the
> governor calculates:
> 
>      114ms / (2 * 1000ms) = 5.7%
> 
> This exceeds the default 5% high threshold, even though the actual steal
> rate stayed at 3%. Using the CPU counts over the whole interval gives:
> 
>      114ms / (4 * 900ms + 2 * 100ms) = 3%
> 
> To reproduce this, pin four busy vCPUs of a QEMU/KVM guest to separate
> host CPUs and run a competing task on each host CPU for 3.4ms every
> 100ms. Offline two vCPUs about 850ms into a one-second sampling
> interval.
> 
> The following table shows the steal ratio calculated by the original
> governor (Current), the ratio weighted by the time each CPU was active
> (True), and the first complete sample after hotplug with the fix applied:
> 
> 	Current   True   This fix
>    1.	   5.98   3.24       3.42
>    2.	   6.01   3.32       3.52
>    3.	   6.40   3.46       3.31
>    4.	   6.11   3.35       3.27
>    5.	   6.34   3.43       3.42
> 
> The original governor dropped one of the two remaining preferred CPUs
> in all five runs. With the fix applied, both remained preferred.
> 
> Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   drivers/virt/steal_governor.c | 41 ++++++++++++++++++++++++++++++-----
>   1 file changed, 36 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> index 311bd1ea0f20..3d35b242c863 100644
> --- a/drivers/virt/steal_governor.c
> +++ b/drivers/virt/steal_governor.c
> @@ -14,6 +14,7 @@
>   #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>   
>   #include <linux/cleanup.h>
> +#include <linux/cpuhotplug.h>
>   #include <linux/cpuhplock.h>
>   #include <linux/cpumask.h>
>   #include <linux/init.h>
> @@ -41,6 +42,8 @@ struct steal_governor {
>   	unsigned long		delay;
>   	unsigned int		high_threshold;
>   	unsigned int		low_threshold;
> +	int			hp_state;
> +	bool			sample_invalidated;
>   	struct delayed_work	work;
>   };
>   
> @@ -196,12 +199,12 @@ static bool preferred_cpus_valid(void)
>   	lockdep_assert_cpus_held();
>   
>   	if (cpumask_empty(cpu_preferred_mask)) {
> -		pr_err("empty preferred mask. stopping\n");
> +		pr_err("empty preferred mask\n");
>   		return false;
>   	}
>   
>   	if (!cpumask_subset(cpu_preferred_mask, cpu_active_mask)) {
> -		pr_err("preferred: %*pbl is not subset of active: %*pbl, stopping\n",
> +		pr_err("preferred: %*pbl is not a subset of active: %*pbl\n",
>   		       cpumask_pr_args(cpu_preferred_mask),
>   		       cpumask_pr_args(cpu_active_mask));
>   		return false;
> @@ -210,6 +213,13 @@ static bool preferred_cpus_valid(void)
>   	return true;
>   }
>   
> +static int hotplug_callback(unsigned int cpu)
^

Would it make sense to use a more descriptive and unique
name for the hotplug callback?
Something with "steal_governor_" prefix maybe?

> +{
> +	sg_ctx.sample_invalidated = true;
> +	mod_delayed_work(system_percpu_wq, &sg_ctx.work, 0);
> +	return 0;
> +}
> +
>   static void steal_governor_loop(struct work_struct *work)
>   {
>   	u64 curr_steal, delta_steal, delta_ns, steal_ratio;
> @@ -225,6 +235,11 @@ static void steal_governor_loop(struct work_struct *work)
>   	sg_ctx.steal = curr_steal;
>   	sg_ctx.time = now;
>   
> +	if (sg_ctx.sample_invalidated) {
> +		sg_ctx.sample_invalidated = false;
> +		goto requeue_work;
> +	}
> +
>   	/*
>   	 * steal_ratio = (delta_steal * 100*100)/(delta_ns * num_cpus())
>   	 * To avoid possible overflow, divide the denominator early.
> @@ -246,11 +261,14 @@ static void steal_governor_loop(struct work_struct *work)
>   		return;
>   	}
>   
> -	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
> +requeue_work:
> +	mod_delayed_work(system_percpu_wq, &sg_ctx.work, sg_ctx.delay);
>   }
>   
>   static int __init steal_governor_init(void)
>   {
> +	int ret;
> +
>   #ifdef CONFIG_XEN
>   	if (xen_initial_domain()) {
>   		pr_err("Cannot load in Xen Dom0 (Host OS). Driver is for guests only.\n");
> @@ -265,8 +283,20 @@ static int __init steal_governor_init(void)
>   	}
>   
>   	INIT_DELAYED_WORK(&sg_ctx.work, steal_governor_loop);
> -	sg_ctx.steal = get_system_steal_time();
> -	sg_ctx.time = ktime_get();
> +	/* Lock to prevent unobserved hotplug event during setup. */
> +	scoped_guard(cpus_read_lock) {
> +		sg_ctx.steal = get_system_steal_time();
> +		sg_ctx.time = ktime_get();
> +		sg_ctx.sample_invalidated = false;
> +		ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
> +							 "virt/steal_governor:online",
> +							 hotplug_callback,
> +							 hotplug_callback);

^
checkpatch.pl warns for alignment with parentheses here.

With or without addressing the comments above,

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
