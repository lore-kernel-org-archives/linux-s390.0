Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431225;
	b=FsDy5f7MTlXjzmXE8zNqmyrx1Mw6l5cMu4bVqxtNYRdEM4jJy7CSjxz3cE+2+5vrDYM3
	 t2v7Z/v3EQU69bPMw6LCCUuOC9JWY9vt39tT3MLBoDnphOsDg0r0hAzdxuLKhC4h/7+Zc
	 nRDb9SEL38O05DptvfAiwFlSSoK7Yjro0tcwF71kK7fxRWXBvCqwPIA9v+U45fm9Ti7ZO
	 tJqm41zwNUyokRQaS6Ikx5ALhYainpuZvPzuLyGZ0EG/DQ5hjFFIhuM//4QpsgzMJFVPR
	 jZk+nZYOa8Q5Lmwc8UsDXZlzASyfNAfMkhgT/SsH26yO7ZlObkHAxNFG7THuGjqUbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MnI+40mIIU0I2Gjq2n+h1/PTdPKJafM237Vp7SRixH0=;
	b=bTJr3soZsH9k5PBPobwGSAi9fWmudpGcNjK/2j2YKKK5czOy4JSwNFy676zvLl9e3/Ds
	 Eo/dq6Ivvstp34/TjiV6TpW/cvsvYgqyZoMKNROf6WFsM2Cic+fq5GEsOLPw+xj/AWZGP
	 UI7NJsJjS2YDqd422JzliuchUddqu7vDkXbFQzMU+Td47CoBPDcSVbaRAuErjSS4UWi51
	 z+ZEkDc/zK4vSCqli7I550bvf2/K/h1VUEoG6mDCSL4bI5C+bn3Eo/QJMGMyvMJ4YckMY
	 p1v20X5OU8mnOExFS63iKgofBY+P2F1scfnTriuOZ46siv02aRlqZEXrksW5CxI6nMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VrwhXbMq;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38048606A31D;
	Wed, 16 Dec 2026 14:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38048606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VrwhXbMq
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0HSm3672517;
	Wed, 16 Dec 2026 14:26:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MnI+40
	mIIU0I2Gjq2n+h1/PTdPKJafM237Vp7SRixH0=; b=VrwhXbMqGdh+k4hIcoR7AQ
	FwSEFqa0Uz7DJClvLKesr4Jo8gcqgJmevQfOnHEozkistYV/TmKR8h65DVwA1Pud
	OynUFzUrtvH9qvXSb3HJwmqqEiH7DtiIR2r2zf7ZJj4BxEvewqiK3FXtphUr/ddA
	nKKF+EC4OYJLgLT+zynPkgAcV+pnCQs1wWuELDcPoIn520+JrC9enlgBKHenACG5
	u3G/lBb9k5h+356NG9MPnt+j1qQ/3ofe5BAKsGVUJLGmKiJQuHZy7NGNvHl9pxXI
	sA0geL3GGJcqCQb4EhO0276mP7/yO6tRJ+1kZxU02FTd04ZravFCD4/gCka2rCYg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmng3u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:26:34 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnW9H1297163;
	Wed, 16 Dec 2026 14:26:33 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k35t2u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:26:33 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGEQTod39453112
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 14:26:29 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7FC3820040;
	Wed, 16 Dec 2026 14:26:29 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F3E2D2004B;
	Wed, 16 Dec 2026 14:26:20 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 14:26:20 +0000 (GMT)
Message-ID: <b6c3d9e4-7976-4916-83c7-a76959319c00@linux.ibm.com>
Date: Wed, 16 Dec 2026 19:56:18 +0530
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
        Vincent Guittot <vincent.guittot@linaro.org>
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
        Mel Gorman <mgorman@suse.de>, Mete Durlu <meted@linux.ibm.com>,
        Randy Dunlap <rdunlap@infradead.org>,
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261215022449.1757605-6-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b229f9b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=3Zp1zRyoByoizgxCIp0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zQgdkm7HjKTFuemWQqD-f0Tww755JN1x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX1ryHps3Vnwzy
 YPzbLl3LUKEepU+hUMC4Nc7bNno6azrQ8Z+XFQocAdLsOV1PEyp37VFbGNhRnYv4EfjoR/b3lEp
 zukdwM9PyntwlOWzvipL7TKqb4wBPN4=
X-Proofpoint-GUID: tQtNdJowbfhRvsVify38tYEqILrMS1oR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXxq/F6ZMyDXwZ
 8aU4zN0BEA+U5T1In8s3Yoh1U8JUnHRwGzyeI6CdLPOduzdpmONKsB7T8BgO9ArZJ7kpFKs3EB8
 OUXrbtYHNe36yv/9vdht3z1JcwZ/9twFEn6GXHmu7pfxns+nnNpQx1mcuig1htPX8m075cjaoSH
 j2tTUaUEa9taHL15s4VBACDH2fon/8bRa2I+SdDdLDg4LVwkIX1+GQ3LXgVcWsZKoeNDlDd917/
 sugZA6OGgtyIiahfbv7T6rfq08pFHvBfKH1o1PrB6GFCSJeQoCebCso3wwgw10+oDcapk3+vxvs
 bMy7QxOxC83e+CX+SQSUQXoQg7k4Om/BYyxYE/apZE5gPPqrHu3KGylxtZ0yyaOuSLCvFANTJhR
 YCDO4sNhjaUo77eXIkrzL6ydibgWEUOa3nKKQBdwyFKsubtV00YJE0fqquT+g/f1IVmQW0Wt6Eq
 Q1qWHf3YI1ijD6/osjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160055

Hi Yury.

On 12/15/26 7:54 AM, Yury Norov wrote:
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

That was temporary, on the next sampling it would restored the preferred CPUs.
But ya, if one continuously does the same hotplug, it can get confused.

though unlikely usecase, this hotplug race seems worth to fix and fix seems simple.

> Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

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
> +	}
> +	if (ret < 0)
> +		return ret;
> +	sg_ctx.hp_state = ret;
> +
>   	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
>   	pr_info("enabled. interval: %ums, high_threshold: %u, low_threshold: %u\n",
>   		jiffies_to_msecs(sg_ctx.delay), sg_ctx.high_threshold, sg_ctx.low_threshold);
> @@ -277,6 +307,7 @@ static int __init steal_governor_init(void)
>   static void __exit steal_governor_exit(void)
>   {
>   	disable_delayed_work_sync(&sg_ctx.work);
> +	cpuhp_remove_state_nocalls(sg_ctx.hp_state);
>   	guard(cpus_read_lock)();
>   	reset_preferred_cpumask();
>   	pr_info("disabled\n");

