Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826961;
	b=lU+XbHapY/xP0alnvPFTFgNCbHttg+67VZjzKrpvYiKBXaXb1C8V/GKROnxl4OBv7Ow0
	 1ER6eyhG+cBxuSA/SkXrNtWltPMhZ5GIKXMq2ebb0yoB1uVHsClO/XiK0NV6yfAtJTZSH
	 b4HUk2m7xV9Ezvyct9MWzhxDb5xgjWuRRxo6x/lZ5+USDDcRHyFS1zVHUhhFZHqSF7s9V
	 60bGml7tkERg9VUtUgJiziuA/PPVkoYgCPtVyuCUfmrPiyOfBXm0MJxvzNpXZ4XLSDo1P
	 pAWbPprs84z7dhad2b80YY8WpozCKowuJqeLS3sojmrWZU2S+a8fxHIJpj4QNrOCnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PyCKbAIVKG/4KvHpgvzGIJngq3OhXxN3i4A/eQ8etcQ=;
	b=DLPHncUgDfx/nt/P7xurWzD7rd16BYW5XLEkiwUKKpQlFCq2bQs0ObySQsdB7TCE5iDS
	 mVb94+sv61Pifi0gFlAY4pCoCx/qUcSRFAxdNkSTtoXODIi8eDlei4zpgCkJsMfSZ8z0X
	 2odylpsK+oD7qkhqzCT4xgBPVujRExikTq/uUFav+TpUupXjXkyx1wVG1yO+/yoIzcgO1
	 WoHX3wNSge97W+4hYqvp+InEWuoXAfnSlRY6VF1Tx5CPlqTnEoMTZXjTYzjMFrROBg3Y+
	 9/hGbgV69Q++jIuGt0Aj7o/BsuWpLGM6r0s0ZtOwCfVqM0j+JTp07r5sjyMW310EVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ks00FBHN;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC82606A31D;
	Wed,  9 Dec 2026 14:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ks00FBHN
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUK6F3503036;
	Wed, 9 Dec 2026 14:35:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=PyCKbA
	IVKG/4KvHpgvzGIJngq3OhXxN3i4A/eQ8etcQ=; b=Ks00FBHNZAe5U0RY5JKY8K
	oVtqgxeov/YkStQkuWqvXnISgy0zPtzvtxDoHg6LP/R74gCqhVn1FmfxVUJE+zRo
	at0SiWNQIJFnbdFdweQCCFV20QBdzEt2iHGTxE4oNxVmB3mhJ3tr6oZ5M2/uNeDT
	bWODkypfJowVJ0oPfZXGZLC61BYPC205xoF7ORbEcYF6WRuinuXgdimXPk/GeXtY
	/zofDQal3EjbWzr+pV6vd4pZ1RkOnP0RQpYJOZKIjsYxZaKz0pzSf5TwPrNuOlej
	kRghb9s738F9Y5feA3zAosaO9PYn//32b/u4ygGwgG8+MQy8StPARsopSzTLj6Gg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab443aa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:35:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYEfm2820155;
	Wed, 9 Dec 2026 14:35:28 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285p3g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:35:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EZOaf48300382
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:35:24 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2CED20043;
	Wed,  9 Dec 2026 14:35:20 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1638420040;
	Wed,  9 Dec 2026 14:35:13 +0000 (GMT)
Received: from [9.39.27.209] (unknown [9.39.27.209])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:35:12 +0000 (GMT)
Message-ID: <11808146-4c7e-49f9-811f-0d85c4d12a70@linux.ibm.com>
Date: Wed, 9 Dec 2026 20:05:11 +0530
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
Subject: Re: [PATCH 5/7] virt: steal_governor: warn on unexpected preferred
 mask states
To: Yury Norov <ynorov@nvidia.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Thomas Gleixner <tglx@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Yury Norov <yury.norov@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrea Righi
 <arighi@nvidia.com>, Ben Segall <bsegall@google.com>,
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
        linux-s390@vger.kernel.org
References: <20261113184257.621707-1-ynorov@nvidia.com>
 <20261113184257.621707-6-ynorov@nvidia.com>
 <75748781-c20c-4b1b-acc9-ba8e6e06cf60@linux.ibm.com> <axb0Gst3W_EEqt4J@yury>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <axb0Gst3W_EEqt4J@yury>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXx4+jodnjPSjf
 o8ufZbfMg3prf1xRLqIhhKL4HzW6+IOTR1zRSR51f6Ti6P1XBvzXk4kCDkmORIzcgp6hi/zVqNE
 xsdB9oUe6eL8mGl6BUSToY6e9JcbmJ5Yvr0SAZK7aeuFXyK0UsmCAxcIRlI7LQ4vH0aaEby28Ay
 wGgDV/wRjH2Duo1LhYc7iVFljxNfBEpiGC8SN4Xa4yVTK1Sxadkw2ik7pz6FretKXhBE/P6lLID
 7XLlj65GZRy120kjFcnjCYA81T3MWJaPiO/04sMDYFFSPQg6HaZUaAaqMUBj0UuUvqPpHCX+VmK
 ai7a+e4zh/X7VPEMrkCgVDHVCLlsmUkohtYnBUvQ4/I9Bl6wqLxjUqYeO3R+Dn8T5dYIcCYzL2i
 InfS7ybqPncK8uKphd9i9f71KBtuGRP/nLUrrw+LuBIP9x3TzAjLehzCB1VPi9CSWgLKm6tpB40
 4QyQkTt2QlohB6V2KtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXywbv/pJZBRF5
 u9Sx/HYq5HkeF6hUKP28Bx7L36nPgbJh0+qhAT43BE+HQ6e2BxyNW7Xx+kPWZtZ4qaYCacN0VCu
 s6FRbN4Tjyz8iH3uDcz5U1E055zBPdk=
X-Proofpoint-GUID: BlxcEAGLE378GcPRQbfxToUOyNn4t_aC
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b196731 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Ikd4Dj_1AAAA:8
 a=mwSMZUyiRsed0sQlBS0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: XKMZbE2ifAa3ZL3S8IP2Gh1HdgPFLaNw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

Hi Yury.

On 12/7/26 11:29 PM, Yury Norov wrote:
> On Sat, Nov 28, 2026 at 10:12:27AM +0530, Shrikanth Hegde wrote:
>> Hi Yury.
>>
>> On 11/14/26 12:12 AM, Yury Norov wrote:
>>> Now that preferred cpumask access is properly serialized, and CPU
>>> hotplug restores all remaining active CPUs as preferred when the
>>> last preferred CPU gets offlined, the corresponding logic in the
>>> driver is redundant.
>>>
>>> Instead of removing it completely, add WARN_ON()s in the corresponding
>>> paths to harden the preferred CPUs mask management and highlight that
>>> this condition is not expected during normal operation.
>>>
>>> Signed-off-by: Yury Norov <ynorov@nvidia.com>
>>> ---
>>>    drivers/virt/steal_governor.c | 9 ++++++---
>>>    1 file changed, 6 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
>>> index 8cd5c0f3e3ef..c34d91267ec1 100644
>>> --- a/drivers/virt/steal_governor.c
>>> +++ b/drivers/virt/steal_governor.c
>>> @@ -142,6 +142,11 @@ static void decrease_preferred_cpus(void)
>>>    	lockdep_assert_cpus_held();
>>>    	lockdep_assert_held(&cpu_preferred_mutex);
>>> +
>>> +	/* We can't end up with no preferred CPUs under normal conditions. */
>>> +	if (WARN_ON(cpumask_empty(cpu_preferred_mask)))
>>> +		return;
>>> +
>>
>> With this, we will end up with 2 WARN's for the same thing.
>> Once here and once again in preferred_cpus_valid.
>>
>> What we have in preferred_cpus_valid covers this already. Why again here?
> 
> Thanks for pointing that. This one is worth to remove.
>   
>>>    	cpu = cpumask_first_and(housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
>>>    				cpu_preferred_mask);
>>>    	if (cpu >= nr_cpu_ids)
>>> @@ -150,8 +155,6 @@ static void decrease_preferred_cpus(void)
>>>    	/* Always leave first housekeeping core as preferred. */
>>>    	first_hk_core = topology_sibling_cpumask(cpu);
>>>    	cpu = cpumask_last(cpu_preferred_mask);
>>> -	if (cpu >= nr_cpu_ids)
>>> -		return;
>>>    	/* Find the last CPU which doesn't belong to that first hk_core. */
>>>    	if (!cpumask_test_cpu(cpu, first_hk_core)) {
>>> @@ -246,7 +249,7 @@ static void steal_governor_loop(struct work_struct *work)
>>>    	 * else: steal ratio is within bounds. Still do design checks so that
>>>    	 * module restores to active if CPU hotplug breaks those assumptions.
>>>    	 */
>>> -	if (!preferred_cpus_valid()) {
>>> +	if (WARN_ON(!preferred_cpus_valid())) {
>>>    		reset_preferred_cpumask();
>>>    		return;
>>>    	}
>>
>> Regarding this series, IMHO we should split the patches into
>>
>> 1.ones which are actually about fixing the hotplug race (PATCH 3 and 6)
>> 2.ones which are needed only when the another write interface comes in (PATCH 1,2,4,5,7).
> 
>   #4 handles hotplug during a worker run;
>   #3 and 6 handle hotplug between worker runs
>   #1 and 2  also have a case today. If hotplug offlines the last preferred
>   CPU, the scheduler is left with an empty preferred mask until the governor
>   repairs it. Patch 2 restores the remaining active CPUs as preferred directly
>   in sched_cpu_deactivate(), using the helper from patch 1. I’d keep those two
>   together in the hotplug series.
> 
> I can move the mutex part of #4 together with #7 into the sysfs follow
> up. Would that work for you?
> 

Yes. Having a series about addressing hotplug alone would be good.

I still think #1 and #2 policy should be within the steal governor
unless we have multiple updaters. But if you feel core should handle it, keep it.

> Thanks,
> Yury

