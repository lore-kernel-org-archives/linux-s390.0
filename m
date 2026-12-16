Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432578;
	b=VB1brj94gLSsAu7KOYLKY9UH4IcZGm+56E/OYTB6e7jVmcgAyZWYtvwOeQfpnHZr26w0
	 HvYbjXH4Js0myQYY4JNgV4HnkDzJMht3fuuHlRmX/hdxYbKT4cWgUdsiLuZUtHHNGx0rC
	 IoCj5ulXtDX37w3AqplANJX6kDeVt8c4OzSrcob84LroRfGCsmoQOtyZdvHFGiChkvpW5
	 eBa7T5gmN74z/wVaFcsOM2QCgk/GKVtyX0gS5POqhwnVlwkIl/IF+vYswRPJHFE/TEpgm
	 MmkqFcSyTW66RSvynO9Oj2c9YfdGJxdjDmQHF3vfoSV2hbYUnYOSRBBkiMlhNTQBNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d3w3i2XJf2Km+4CHtN6dk+3G57YgU1GMHgtf9Qu6lvw=;
	b=48pDcaYnT1P9ME6WpAwoqR/7CsIRSqYJiGdN6+scXhMxLsVUWArIUm0sIq6llJ9rQq+I
	 0PuResntAegb83nX2g7F1WPbsD4fki82Js16bHh0f5JaUzHKw32oLWqYu127YYj3M+NgG
	 jq4kLLXouicq/Byo1XruwE9zgSTchzwsS+jIqhJq7D90l/red43TI9iUoO3ySFkJlxsC9
	 ghGdqZVE/3uoP/ffJaMx6aOiyn3K4oxMFhTiXht0kdZH+1VNNdW0D6JqI0uQ5p7K5R6iT
	 VYQNziCYycpAHqYJcNM3PRTILUaQU3H4TsbSjqqm3c8uWBfZVwxPFaKxgmfkXGyrTpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h3Nnx77o;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24484606A31D;
	Wed, 16 Dec 2026 14:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24484606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h3Nnx77o
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0f953609962;
	Wed, 16 Dec 2026 14:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=d3w3i2
	XJf2Km+4CHtN6dk+3G57YgU1GMHgtf9Qu6lvw=; b=h3Nnx77ohnJYZxaP9Dm+Wc
	YBN0QW0uH8/Q0y6Mg/iunJaObDsYe1GF7YWgilW2PZHzC9LSvfhnDyKDr27b2/PY
	qjEqWUIpUAvsQSXpF7mH7d3JTpekfRd0KncjeTq3O7KBfs2YAQVFxtbmKLi2I+Kr
	h5Ca6zdafWSb4WC03aZ+k05PKENXxBRfSmIZQdglz6aQVV7os/qZ9AytB7snwwxN
	Srk0JSq0gaWCeOiSidcjqxpbemrx3YD+pWBV0WMIkG2YJcX40li4AcPZ3cgsUWPO
	39gfWzW9RDkwWqPlwDER7S4TlGR6mLE5jS33wZBefRFJvPLlP+0K1F0OiRW+bUuQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbnjvf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:49:14 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnKmx3304841;
	Wed, 16 Dec 2026 14:49:13 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf9ekt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:49:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGEn9fo46465484
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 14:49:09 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E2DC320043;
	Wed, 16 Dec 2026 14:49:08 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 795AF20040;
	Wed, 16 Dec 2026 14:48:51 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 14:48:51 +0000 (GMT)
Message-ID: <7a27bbb7-7b96-4a8f-ab42-da58423b1b4f@linux.ibm.com>
Date: Wed, 16 Dec 2026 20:18:50 +0530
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
Subject: Re: [PATCH v2 2/6] sched: restore preferred CPUs when hotplug removes
 the last one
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
 <20261215022449.1757605-3-ynorov@nvidia.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261215022449.1757605-3-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: EfthqF3xnHW-qEI4VW7D8aXFG0jyKxpC
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22a4ea cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=Ikd4Dj_1AAAA:8
 a=CoqLv5D2cgyCPcx7LaIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9dZZXLIOoqhx
 4XrR8NDnN2CjTN8kWbi2K6W7md664JwOzcr4YZUqueE7uk3IEjJDqkGxdb/urg/8Gwopy1tdr5o
 5r06JaHyhx+g+YenJd5XUNbe1TONz3QxaJGLIWgaLTXpMpWFNBt7DxuPcMTXkHmLGJ4geB4ay+j
 eMUgC3+/w+D/ew7r18S4D60HmCxIT1imVU7hVoUxVf3yrbBrRuroscPPJqfOGNq4e3URV7YiCII
 NKg6qdavTy9K9ZB3vHBkyP8ddKCsaWwTbLKJLiY96c/CUgxsb7YCMggDP9mCleVw01+cGH0SH5e
 ZDgrMcNvwkYRaOoszCaGn+sSiWbvjrs7BgcRipq2Kj1h+bP6xA/EAGSo2dg04iGkncPiXNSWQFa
 2dM4KhWBssAgOsCa/4Y3jx25ajaOwfhrn84eJ7zp92H8vFpc85stN9XZqY7OKIwzRaVNKv7ccNh
 uOasfO5afltCVjQlU+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX5GBMn4mubRSl
 WCf3TJxZAnf9ipm2EjZOKFFJSwAAsTRAj7iC+R6squclJEdwf/cnVXaV8gu1gydxIZBXTXjB3Vi
 cBxI7Dfad+8zGbAvIVuUhUxbK+eAGrY=
X-Proofpoint-GUID: 5SlTv8WWlnhdmdKZUZV3njm0CrF6YyA1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

Hi Yury,

On 12/15/26 7:54 AM, Yury Norov wrote:
> Offlining the last preferred CPU leaves cpu_preferred_mask empty. Normal
> fair load balancing stops, potentially leaving CPUs idle while having
> queued tasks.
> 
> Currently, steal governor is the only module that may modify the mask,
> so it takes care of it by resetting the mask to mirror the active cpumask.
> 
> The design allows alternative preferred cpumask managers; relying on
> loadable modules to maintain consistency of the core data structure
> is not worthwhile in general.
> 

So either module is loaded or not loaded.
If it not loaded, mask is same as active and never changed. So no varition there.
If loaded, if mask becomes empty, and loaded module restores it.
I didn't understand why/how it becomes inconsistent.



This patch and eventual patch 6 (which is due to this patch) i am not
sure it belongs to this series.

It makes sense only when there are alternative managers.

> Restore all remaining active CPUs as preferred in sched_cpu_deactivate()
> path, without relying on the steal governor to recover.
> 
> Fixes: 4ee29b029058 ("sched/fair: Load balance only among preferred CPUs")
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   kernel/sched/core.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 175b52a7ea79..1929be229e6c 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -8723,6 +8723,14 @@ int sched_cpu_deactivate(unsigned int cpu)
>   
>   	set_cpu_active(cpu, false);
>   
> +#ifdef CONFIG_PREFERRED_CPU
> +	if (cpumask_empty(cpu_preferred_mask)) {
> +		reset_preferred_cpumask();
> +		pr_notice("sched: last preferred CPU%u offlined; make all active CPUs preferred\n",
> +			  cpu);
> +	}
> +#endif
> +
>   	/*
>   	 * From this point forward, this CPU will refuse to run any task that
>   	 * is not: migrate_disable() or KTHREAD_IS_PER_CPU, and will actively
