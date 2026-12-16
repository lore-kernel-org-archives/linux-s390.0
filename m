Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405106;
	b=EkxQHoGQLAJhtC6QXf9bErCbpYvCLAZQgB6ZLdYQ77SAc32VzMIUOGsogA3Osj3nI+Sk
	 wH1ucaxOqsbbymEreZJ/1+cWq8m11gjBPR1puQXoW+sQv+I9PS2HQroY7uPyR6whPdJkr
	 hMOwRw3WRSM+BJ9N4+mtqkRW1MKwt1/9FM5iZ9YJ/r4+vqU+aI6d+CrZmSIqFxEZTj7ei
	 PEi63bRzPAmrWwWwO9oJu0nH86XCMM4vyRf8qp+CRRzRqhsZUDhVOg14gRNrg9t2JTyrY
	 ZeOTo9VILqf6tciu2HXPQaMZS1gBR8D6NwXRyN6dWrRrlO6LQ5h9LEoXpAdLfqM6ImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HMrcSrMbM5ebgpJKC5IFUKqieFa/qIa9pbAsjeMjM78=;
	b=m+t6FQSXkKnrvweWjSVdoImnXeeuAjwSU29zsQ5274SldzB/clbkdpfHvsWg2P8rTK0m
	 QvW3HYfCXOL9cBHqowH+xc1koifQrCs/kVKPgXYiSwcVyCQxq+E/UYJRQ03hS4cWARzta
	 HvaQznocuIapYhc3NMsSJDdBn4G9pF1hlRXy3O9RuH2AKJBup1lsqjVm9Xfu9h6YM/7yK
	 wHNoUaTKKuU3IbO7q2O17neDzV+b20wdqOvUEEAz34S1cWgo6VOSwuvYdUlmA4s25A3t0
	 0N7wRibbZPcu5k5O2dwEY7sQQxpzM/OX8rKG2P4AH+cwibIUeY9F9Y+odV5nxRhDyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETvguR8f;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDF3606A31D;
	Wed, 16 Dec 2026 07:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETvguR8f
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20PXs2335628;
	Wed, 16 Dec 2026 07:11:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HMrcSr
	MbM5ebgpJKC5IFUKqieFa/qIa9pbAsjeMjM78=; b=ETvguR8fBIrEzUNaF4MOt1
	+qssAzB5Qp19dwAiq9DdxRPnqu5d6gYDX4i/NMkLWpRr1pDsIxr5coKtc7yzV1wF
	AYH/RZck7rWThckmo9rWFO5Ssz6SHufZ1buuE8l+DvPGa9o0cpInytxppdGPbwAQ
	yDswMaOpEJS/4f1TbuWx9HgNm67yApRT9E2pSeYB1jhek/yQJrm48TED7gURaWWT
	vxNMjYMDI0P37IamnSf839Zb/a7jqqPJsUK5EQvWoK+oiz2GzdPc+nyMz2m5hjW0
	Q0XbG1buP93lbBPejw34vlodgq8egz8kAEh9qKJQYBVvQB0OhHrSdO1WkUNARmyw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbkxeh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:11:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG70FeC2985633;
	Wed, 16 Dec 2026 07:11:12 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf81fh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:11:12 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7B7BK44892520
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:11:08 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C88252004B;
	Wed, 16 Dec 2026 07:11:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1862720043;
	Wed, 16 Dec 2026 07:10:51 +0000 (GMT)
Received: from [9.39.28.209] (unknown [9.39.28.209])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 07:10:50 +0000 (GMT)
Message-ID: <be130014-3796-4274-aff9-6ee9799d686c@linux.ibm.com>
Date: Wed, 16 Dec 2026 12:40:50 +0530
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
Subject: Re: [PATCH v2 1/6] cpumask: add reset_preferred_cpumask() helper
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
 <20261215022449.1757605-2-ynorov@nvidia.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261215022449.1757605-2-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Z01Zk5EaBqxtK95FdiYbFzaYZfhqOhoI
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b223991 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=Ikd4Dj_1AAAA:8
 a=mEYHcMWIA2-6HVJa0OsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfX7UwOOt8Gyv1/
 eVMM0ZX0msV5lJnVpxmvTfm0IeSu3Ytt1vGy2+MkMJbQi6piN0puXOs58FcbRfp3wMe2GCRbPGD
 DEfSyQxiQeb7ZV4eQK4lBkNMPwzMKEfhi3y9GWSXaVz/a7S/fMtfIEKYUxuRkspcVhRSuRO4jkJ
 +PD87vh8a1Gp1RA6C3qH/RPgkFI2PsTk+7WXUWyeJ+l6Ri9RhYbt/U2hpVOF5zVsPGrC90q9uv3
 sUlH7uOmRh4MN/41MIX4EKXM1rY2NSwlaKbFq6Clu+bkf7IVD6D1T39tWSEn6bAjyks7NjDTyo3
 Zk3cV3pFshQo094CzosQmZML2J293EyEaiswTlHmZ8EecJ1zxjLu6do07duodJc1rDTM1XJIBiI
 KLUehAVt1GmiVk3u9VVz2q2mtqieI5ePMrfXySuQAWRrUNjhTzXD08M6HBOz1GIilTR30spRtTK
 TBqROv4F0VvX1le+CxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfXy6MG/Ki8WhWP
 PhEZY/oloGKClAIJDrzM3ETIQFg4FPG7DLRTj4qW/lWajbCtouhMx48Na5x8wOjs/aFVXpHngLS
 qRWnrCHRMeUh8d4enFAqDRaBA5j80fI=
X-Proofpoint-GUID: 1GEhZzlpzntt3n3CFg9-cXsqyAE--Gfv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160027



On 12/15/26 7:54 AM, Yury Norov wrote:
> The scheduler needs to restore the preferred CPU mask when CPU hotplug
> removes the last preferred CPU. Move the steal governor's reset helper
> into cpumask.h so the scheduler can use it in the following patch.
> 
> Rename it to reset_preferred_cpumask() and copy cpu_active_mask directly
> to restore all active CPUs as preferred.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   drivers/virt/steal_governor.c | 16 +++++-----------
>   include/linux/cpumask.h       | 13 +++++++++++++
>   2 files changed, 18 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> index 81e5089ba824..99bebd3dee8c 100644
> --- a/drivers/virt/steal_governor.c
> +++ b/drivers/virt/steal_governor.c
> @@ -50,15 +50,6 @@ static struct steal_governor sg_ctx = {
>   	.low_threshold	=	200,	/* 2% */
>   };
>   
> -static void restore_preferred_to_active(void)
> -{
> -	int cpu;
> -
> -	guard(cpus_read_lock)();
> -	for_each_cpu(cpu, cpu_active_mask)
> -		set_cpu_preferred(cpu, true);
> -}
> -
>   static int param_set_interval_ms(const char *val, const struct kernel_param *kp)
>   {
>   	unsigned int interval;
> @@ -252,7 +243,9 @@ static void steal_governor_loop(struct work_struct *work)
>   	 * module restores to active if CPU hotplug breaks those assumptions.
>   	 */
>   	if (!preferred_cpus_valid()) {
> -		restore_preferred_to_active();
> +		guard(cpus_read_lock)();
> +
> +		reset_preferred_cpumask();
>   		return;
>   	}
>   
> @@ -288,7 +281,8 @@ static int __init steal_governor_init(void)
>   static void __exit steal_governor_exit(void)
>   {
>   	disable_delayed_work_sync(&sg_ctx.work);
> -	restore_preferred_to_active();
> +	guard(cpus_read_lock)();
> +	reset_preferred_cpumask();
>   	pr_info("disabled\n");
>   }
>   
> diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
> index bf89bb3f30f6..b13d099474bc 100644
> --- a/include/linux/cpumask.h
> +++ b/include/linux/cpumask.h
> @@ -1195,6 +1195,19 @@ void init_cpu_possible(const struct cpumask *src);
>   #define set_cpu_preferred(cpu, preferred) do { } while (0)
>   #endif
>   
> +/**
> + * reset_preferred_cpumask - reset preferred CPUs to the active mask.
> + *
> + * Callers must serialize against CPU hotplug and other preferred cpumask
> + * writers.
> + */
> +static inline void reset_preferred_cpumask(void)
> +{
> +#ifdef CONFIG_PREFERRED_CPU
> +	cpumask_copy(&__cpu_preferred_mask, cpu_active_mask);
> +#endif
> +}
> +

I guess it is better to use set_cpu_preferred over the mask to avoid any
data race or torn reads as we had earlier.

(IIRC sashiko had warned of such cases when i had it as cpumask_copy
and I see it has warned of similar one now)

>   void set_cpu_online(unsigned int cpu, bool online);
>   void set_cpu_possible(unsigned int cpu, bool possible);
>   

