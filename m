Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413505;
	b=2tP6TLoxQc7FRrSxf6nvEgmkH8hAnLepwMEEOWAvYkvntXcXxxSFxCDxwKVZpV5ddxLI
	 HbsF3+Z2dbZnv+EoqQZnt5edWPTPBza3IB8vCw/0tJHWabcN7pDeVe30VglLPlEbg0xML
	 mF0L+j7UZdRDYfgYnkIuBlxbZPdBSjdRhDsniLPqmy6eQ9xiDla6QVOMoZA+CEUy9cT0Y
	 7fLwHQnR5SzrUiqiAG7GsgMfpy3XJiPLemYmWj2NAPIm4R9nCEifnh92PGwZe+EYyFYCA
	 iVc2eRdCjGBy7UQEqZwi7PMb3VtnMsxLczYS1mTSX1S6QH/4DeCfax/kTo+WSLW5ssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sJtLnkaK3bKbnPa1NMaxCwGDklfw0d8KSrh2uzn5Hfo=;
	b=AOKGB00fh5yuuIayNlowcy2p5NjTGiBzeQsb3GQBjhH9hK7Nlz+a0O0vDgP+B81TWXBW
	 i7yh0w4trXX6LUCWGPYjx4RvZj93424tHFvuBiatMXha0h1a/EdmVBzTSKydeR4hB39Lf
	 0yR5XoC+N/v4zRivUo9Ckr8ibyWQh/3cRsVX64POyIOXaRKMj8ocGbrRpT7pBveLUgEW5
	 fwM/ksENzNJ6XDBc6wIdh3eJ3t3XAvmKtnYK22cOP9USP0D5iaKfYnhWOspnfKz/EYQSH
	 1+Lgc3gTYxoE6GVaeHMzJf/15izOKeQYLJKxvpAzA45Pb6esBjDb5x+ZjPKEpLpVoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XufqWCn+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D586606A32C;
	Wed, 16 Dec 2026 09:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D586606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XufqWCn+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UHU91533356;
	Wed, 16 Dec 2026 09:30:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=sJtLnk
	aK3bKbnPa1NMaxCwGDklfw0d8KSrh2uzn5Hfo=; b=XufqWCn+Eantxm0hJJQbs0
	GEpN4VaqhMavCcpbXFlymlUiudraB8yK7xzApAsPcYKw9hqDKHnxY1szOcP+L5f7
	r8jK0cWhRtQwJ/1sl7LCIr8oJz0CBkt2g60UNJ8xLUd5XwRLutUz6Q/+TYzUrmIO
	lWiWu6jkNt5/cJwyNdCLaCao7O9VmvgxlLBQH4Ry5NVpCXmlebaTypyzamFFi8h0
	yXPir1HbqCJ+k9H23HJCG3p8uAQKLsk1xZ84fMTHsT3JBRth35Q5mNwX/vmXIPGg
	Rven27KF4iYsOIpmndlJxY3l5rWv2ecJVoI+jD6Gk4bRicPd7hnVzLu1SX0HV27Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemn1wf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:30:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JStJ3681363;
	Wed, 16 Dec 2026 09:30:30 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptcnkf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:30:30 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG9UQNH37945634
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 09:30:26 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0EBB02004F;
	Wed, 16 Dec 2026 09:30:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCB1F20040;
	Wed, 16 Dec 2026 09:30:15 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 09:30:15 +0000 (GMT)
Message-ID: <f8b44297-5760-4d8c-9edc-7d2a62ec54ca@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:00:14 +0530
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
Subject: Re: [PATCH v2 3/6] virt: steal_governor: serialize sampling against
 CPU hotplug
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
 <20261215022449.1757605-4-ynorov@nvidia.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261215022449.1757605-4-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXytxTZTcTa2+d
 cIJg39Vi3te83qxrs/rgJnjbtf2Fnbfpmj4rNu3pApMZ6bl/mkZYOr2gjBMSdsr9JJ9NsW/rR5Z
 pPqzESEYpxRkmeWXmxhsegcuTdu4jnE=
X-Proofpoint-GUID: quNlHmfzq_QigsFbcwEPFnaPttiOm7Xp
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b225a37 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=vTYw4I_uiD353Us1akgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: WVP1vXj_XrjQS4Z-mcTkCy3sYSMBrjH5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXxnEqOUT+ow9G
 qtXBAYqQnYmxzSz76S1+sP0IocrOdeiDp0jkKqEBWt4FoduPBNgdNXwIwNbkRpe6ATzmRelR9Ce
 mmxCFot1Jj4PTb6vrWEqMdTCuhjwEYEgJQNGcn0Qq4S+YkVBwGLo/hwJLWlnW2tnqCPl4fq2mZO
 REGTP8caPciGZCJm7vFo7KMSSe3eqDMWsserZqXOqb7WUIRiT0CO8ZXu0odInw6e5SuiXEO+1bx
 93VmytsaGStxJMFcK8JnJYGPBRNaOcg1mUk7KAjv5b83kDeNVwYZF223ZymJ5wqUYpO2zmab7tg
 18d1j1EB9vblT2pmgsNq1MOrRZ80rz3WOKY7hDDLps101+PCrNqcJPq8ter+4g6ciJ3CR7UgtmP
 1IZsAfwStPbqdmOcCgKR0Mtqb9HP9eSiz7OzLVqFZLSEyEAWDjSB+56BpLSQrJMVOLVvNCk8dVx
 S1kk7sFo3WuruQKX94A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

Hi Yury,

On 12/15/26 7:54 AM, Yury Norov wrote:
> Steal governor is not safe against a concurrent CPU hotplug operation
> because it can change active and preferred cpumasks during the governor
> sampling.
> 
> For example, both active and preferred masks contain CPUs {0,1} and no
> cpus_read_lock() held. Steal ratio is within thresholds, so neither
> update helper runs. Concurrent governor and hotplug may race like this:
> 
> Governor worker                         CPU hotplug
> 
> preferred_cpus_valid():
>    cpumask_empty(cpu_preferred_mask)
>      -> false
> 
>    cpumask_subset(cpu_preferred_mask,
>                   cpu_active_mask):
>      load preferred word -> {0,1}
> 
>                                          cpus_write_lock()
>                                          sched_cpu_deactivate(1):
>                                            set_cpu_preferred(1, false)
>                                            /* preferred={0} */
>                                            set_cpu_active(1, false)
>                                            /* active={0} */
>                                          cpus_write_unlock()
> 
>      load active word -> {0}
>      /* {0,1} is not a subset of {0} */
>      return false
> 
> /* Useless and misleading */
> reset_preferred_cpumask();
> 
> /* Skips schedule_delayed_work(). */
> return
> 
> Taking cpus_read_lock() in preferred_cpus_valid() alone would fix the
> race above. However, CPU hotplug can also change the number of active
> CPUs between collecting steal time and calculating the steal ratio,
> or change the preferred mask between making a decision and applying
> it.
> 
> Hold cpus_read_lock() across the entire governor loop so that sampling,
> policy decisions and mask validation operate on the same CPU topology.
> 
> Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   drivers/virt/steal_governor.c | 10 ++++++----
>   1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> index 99bebd3dee8c..bd6aad75904e 100644
> --- a/drivers/virt/steal_governor.c
> +++ b/drivers/virt/steal_governor.c
> @@ -139,7 +139,7 @@ static void decrease_preferred_cpus(void)
>   	int target_cpu = nr_cpu_ids;
>   	int cpu;
>   
> -	guard(cpus_read_lock)();
> +	lockdep_assert_cpus_held();
>   	cpu = cpumask_first_and(housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
>   				cpu_preferred_mask);
>   	if (cpu >= nr_cpu_ids)
> @@ -179,7 +179,7 @@ static void increase_preferred_cpus(void)
>   {
>   	int first_cpu, cpu;
>   
> -	guard(cpus_read_lock)();
> +	lockdep_assert_cpus_held();
>   	first_cpu = cpumask_first_andnot(cpu_active_mask, cpu_preferred_mask);
>   
>   	/* All CPUs are preferred. Nothing to increase further */
> @@ -193,6 +193,8 @@ static void increase_preferred_cpus(void)
>   
>   static bool preferred_cpus_valid(void)
>   {
> +	lockdep_assert_cpus_held();
> +
>   	if (cpumask_empty(cpu_preferred_mask)) {
>   		pr_err("empty preferred mask. stopping\n");
>   		return false;
> @@ -213,6 +215,8 @@ static void steal_governor_loop(struct work_struct *work)
>   	u64 curr_steal, delta_steal, delta_ns, steal_ratio;
>   	ktime_t now;
>   
> +	guard(cpus_read_lock)();
> +
>   	now = ktime_get();
>   	delta_ns = ktime_to_ns(ktime_sub(now, sg_ctx.time));
>   

Could you please add a comment above the steal_governor_loop
describing it holds locks across and should aim to complete in
minimal time.

(time complexity should not grow exponential in future even though it
runs occasionally)

Other than that, it looks okay for me.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

> @@ -243,8 +247,6 @@ static void steal_governor_loop(struct work_struct *work)
>   	 * module restores to active if CPU hotplug breaks those assumptions.
>   	 */
>   	if (!preferred_cpus_valid()) {
> -		guard(cpus_read_lock)();
> -
>   		reset_preferred_cpumask();
>   		return;
>   	}

