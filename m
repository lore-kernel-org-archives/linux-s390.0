Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431568;
	b=qkHy0TPoq5zQtdWREpdnUc70M1x1OXDi2T9aahN/pmhNxdOaf8WvArmQ7XsfMr4GVbqU
	 f6XN1TGAn4HjjTe/sycwNPUHq+ATUw4A0jez+QyepJ5pqrQIS9G87NKeK96uaYcwQscg+
	 p4MIVlhFj8tHTDyZMVr0kxCNL8VBvDAGLFTPYSwcZn14K/a9L2RgfyPGyyGqzywAjhAwm
	 G/CO/3GMVNOdTqU+aCihuNqMfpj89FFm7qH7dyDiwo2tD7u3PrKMsEZZLkg3WQIr2NQhq
	 XI2XJRMy/PH/31dMj+H4wjLyDftySvu+5peqqzN4VLs0KP7i0TPIjbW4dHUSTNcXPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bPZ33ZwIzJjkqIYyKpY6IY5C1ypX1fGPwRYNP89JEQ=;
	b=iFFEZKZeHxb6fx3frdCEgmxUMGbnAZ1KfACGGyRpKKCcZXVtHWm9ghRlzsGwNfyUmg8/
	 i98ZAZrOmnqNKH7/cxZfdzPq3vCiGvPe8lGEu2H09n37WWJ+CT8roYcw/nh8ieC82eAE3
	 T+1Gp5zaexKleyAdRoa5SqTJU6IDCSWptwz3cwFDludkmyyqKtk0eX/pj6AgnPC2kn/qY
	 bq6CK1r/loOTe92S5Ao2QZm116x2S5PbPjC+yivBNk/uxtPnLIO8qQk0phFFTUqkyTdbk
	 ZbgyuEa+LKvUpd+k9JkjCDfKIe7QNWJkUDkyX4T7gnlC0/kOYz9rQy+KYy0XKFNKHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ObI0/0Cq";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0DE606A31D;
	Wed, 16 Dec 2026 14:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ObI0/0Cq
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0AIM3606534;
	Wed, 16 Dec 2026 14:32:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3bPZ33
	ZwIzJjkqIYyKpY6IY5C1ypX1fGPwRYNP89JEQ=; b=ObI0/0CqVrVophstQmJ9qd
	oe+m12p+2EIBeWKTSFo0w/KVniwKXyLrRWqyHBAwBUeN65tkjc6TD1kJDOTHHkN2
	7fmNtpS3TV5SgcS2D20TUVFKh7TqUvx4U9y5Eie3wvCKj2Vm8TWUpkcSEjIMgNpC
	wutJwzEnCWMGMgTmS/AON0lcVgzb3RlML0clk9NoXFHqAkJvfQSixlZv35vUc+ZJ
	I8he3hY4oNWcRqbQsL6trUlfBDQHbcRc6Sz5/Q4KWRN+0SUbtfVW6+ai5mcDaV4J
	3aDsnC4reqzBbcxUxdXAHBlspX3kWA2QY48eESknZG0lxP6fOYv51x/3vxKz0+pQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwe59g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:32:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnSTi4032652;
	Wed, 16 Dec 2026 14:32:15 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725vyxj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:32:15 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGEWBdp45547994
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 14:32:11 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1A29220043;
	Wed, 16 Dec 2026 14:32:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7534C2004B;
	Wed, 16 Dec 2026 14:32:03 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 14:31:53 +0000 (GMT)
Message-ID: <36b0adbf-931e-4bc1-b743-e8ca623cccb8@linux.ibm.com>
Date: Wed, 16 Dec 2026 20:01:52 +0530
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b22a0f0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Ikd4Dj_1AAAA:8
 a=3Zp1zRyoByoizgxCIp0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: lQNhajbVf_TSXqNjiPmwqXA8eIaxP0nz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+dV3aBwMUTFp
 u+L3XWtP5iwwGEMGKWWgzCvNc2Sl+H6STbjI2rSA6I5q1Z2UXHpZ/asttFoFJA8fDomp/klKZc/
 B8YBI+hbWcUSpR8IM5Wh+87h32zxI+E=
X-Proofpoint-GUID: 6wq2LJ-JcW7GgdyEhpCsPvo7MwF9SVcP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX1G56DKJmv2+T
 xtoE9OnAxq2PC/zeTYk7GDbJRusR+OL66w1WfaCv7Lamo1YQBaZfXCOYg4aJXPaFmGDHmC2/9vm
 7C8e13HieOwx7iYx2wwDPFaWRWHxTD7shCUYAY6NySC/BqrhhyQE6b+XhnRyBheIn2ksifiXDih
 e0FvOKBXPj1PrG4NzLfzQPCnDjxv6cwKF+xOrWelDdA7E0CCIMlTvpklLi/YosjXoQEN8JQcBjy
 hUT7voTpIJHeBfEmiFEWcUO0ByYmjqcXd4I8kNskYbwQSEoyxo4YqSUkDBTsMGZmKwCyjlpQeBy
 W4tRGjm3EF0Hko7aaaZOo6+vmRxGrKTzXs1YX5VzGdax19UnrI9EZwfeWfghR1poP8juklGbOk2
 +r3SX0gQZ0uqIxcwYZc+ggFCuQWhi/LOIcfxIGgF3MNAirXEuLOTe25gCkRSYISdWxNwOAFJsYv
 08Nh0HC/2YFWGoV0QZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057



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


nit: Should these be pr_err_ratelimited?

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

