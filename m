Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446992;
	b=lNk+hQj/OLGhCoMhYRld4ocKBFnFhuBKQJbZcQF4rsV493SieBvXEI1p5Wj6Xi9cBq8h
	 5SR4GJML/nNFVOGeC7VJyEbS54PFluMKz7ptwXD/BYSxQ/y2ODVattmiET3OjLPZoHgeH
	 4HFaKPyYDmzFA85etPiDJDl9ThcD/zw7tWS8L/QtoDaA6A3+Wwnmb+rfwG54iCsBMLEkX
	 dC4EzFE66Z6w/1uYYXud5KdxtnB0XXoAe3LLyc0Sps95OM1xrQiODYJ99jUGkT30uIFY6
	 LeOy4YyTcCmE8JV/W+ZhyNX2xNXnq34ajeP3BoABDjjV59v3CEEGKeRt8F2x/4tK9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pqYDJFK6C/vYThMEWMSk3ZusTP4wnDfY3ZbcymQMV/k=;
	b=ZkN1BwhZh+IjaT30Zxti+2st2AI6QkUKrg+9JqsDUNaPCQFRvXGxBz/cHljJvGSPO5hC
	 WIVyiO5XaVa/KZz0PRSqjOMvTs/EkOMjHIGiYdOOk9Xmu5u3xTEX25c3H7hXd8GIBt/I3
	 LpYV2DJ182vzJw6hci9FmokNFiNBcbPHKA8E3Os5j7hmBKqCgEtiVN+lfV+Q2npZLumDs
	 wWcm98+mP1GV59K/VX/calyX/IQWwk3kAY/SuwxKXD4kA/N70Jwtl/ueqTJy+81pFNlXl
	 tCP25rZw1gvcJg97i054dw8FM1AJKY+urvcMnRYk+OWR+ZdQvwzQpdmb76lWLaWHv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QWdPsrs5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C59606A683;
	Mon, 28 Dec 2026 08:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C59606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QWdPsrs5
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80FUB351607;
	Mon, 28 Dec 2026 08:35:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pqYDJF
	K6C/vYThMEWMSk3ZusTP4wnDfY3ZbcymQMV/k=; b=QWdPsrs5H/WdnAhCT72v9C
	9Leh/g3d2eMJ+CcP2nwv6X9dSySw1ANpyGLnvS0u3Bg1aPTJJ3B2r+r89/Q0ICz+
	GLaF5rvJ648hVnSHcRjQw0I/qfh2/vmmJsGV0DSpjfFo7QMBdLecD6iNrNODCmAt
	XmJXIT1Df41E9Wp91GiAWqOR0qydMZ0z2uusfg6sSl3g30eursytQGRk27nL0aPc
	SKHqihMTbq/JOb30QZ+BZjZKazqw1/XScECAoA+b3LNTMFcIkiRlbSCtETU2tEkA
	4lM25nMdv6dFKsQEmPeGFVxCYi9t1ReGeV1qssQTa6v+bES2qcWHWXz+mBwtP9Xw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57unvfq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:35:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oFPi400939;
	Mon, 28 Dec 2026 08:35:52 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3xnk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:35:52 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS8ZoWt26804772
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 08:35:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD71D5805B;
	Mon, 28 Dec 2026 08:35:50 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2A6058059;
	Mon, 28 Dec 2026 08:35:43 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 08:35:43 +0000 (GMT)
Message-ID: <42409ac4-dbf5-4305-9876-274c1533b1f9@linux.ibm.com>
Date: Mon, 28 Dec 2026 09:35:42 +0100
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
 <20261215022449.1757605-2-ynorov@nvidia.com>
Content-Language: en-US
From: Mete Durlu <meted@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-2-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: uaX4UmR7It0Gm7m-Wsoz5AsaAZhwoU13
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX5Ai010lYKKlW
 jiiXrl7jRst9P0OVj7/wzbabrQGxE1fw0rD4zKpYMAyu+LLchq3VY7h+p0Gbg8GLy6jWIh5TUz0
 cAgWvJNFkRcKBt/mluG981plSJSuMSk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXw2z8qydk3m/K
 boLpIlC0kNROf7Kk9rrYwWPkVHlR7bP/xezBg6KP8vKIFcRxJoiXHGC2A2fgygiSKrX1ytumFRh
 UUyjH/tXRPpq6ZX16FKZMv7n1wUqRO7pp6g0TTxf3+LUTNjjNtqXdPS7n+Gxdz7vYhISimlj2Jj
 2k9f3pr5MyWHGDF1Rp/u1QV5gmjd1YFMGg9vcstsbL9MNkVyVza5w/dUZqtBzaGdrjrcDhRpFzf
 RewmT3yXjWuZ70unLcYdRpaDLPtDVnjcpf7xU1fdWqeBKCqq9J3MZeU5mQLBhI+mkV2Mb1odN1H
 cspEXlF25iwQde2cz5b1ChUN0+McelZp4weRixyP6+eHopw6xW3UuH4srxgc63Um1i30u0pw206
 zBwKEWDYJiB8kvUol3faF43A3fIUSf9kDvKLN79IWV92/7AwLuyebBYx8X03BFd71QIj+JkGZKu
 pHswPVpGUAnIkj5RcLQ==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b321f69 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=Ikd4Dj_1AAAA:8
 a=i5b0B0EseE9bn2p6R5MA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: RN5UhHyUvkFF8CmgXhuFp26KODkXoaL7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032

On 15/12/2026 03:24, Yury Norov wrote:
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
^
Stray new line here and you remove it with patch 3.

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
I agree with Shrikanth here, maybe it is better to keep it as
a loop.

Would it make sense to merge patch 1 and 2? Patch 2 has a "Fixes"
tag, but it is not possible to directly pick it and have a compiling
tree as patch 2 depends on patch 1. Just a thought for backports and
such.

Thanks!
-Mete
