Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447751;
	b=IxZ++DT/oOjEFy8CntonHVNM4sqIzk6d7xMlT9lZTovBhm9lS3M+zDTiMQ8dT15e4+/p
	 zG2x5XpMS4ZJFUTTl/nmFGfX+F4FfiTB/K9aHs1iGWuaHq1g40u5JHhnhYouJc6Hpvxvt
	 CP3Qtmnm0bZAQEyzhmgFTzvT806okiHcXNmf/Hy8WaG+HU5GQanwKww/0/+plg/5z+Xh3
	 IHcxz7Mw7Q1/fQQ6TjqksIup8wbe5tIEZotMONwIfa93iV+6HrdBie3vCKmFzWi3VLcJy
	 C4cSceuqHrA5UvHMcd0sjwrtAQmxPkxiT5nvH+MYPnopNBRd+bUGrHFv1T2sv8wo3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/7XebeKwrPELgBZJPmv27gMQ+iBoVOh+xtLFhHME2Ro=;
	b=xnD5ikaCxZovrvrju/OFhV3amOJ3hMhCv7Dzjg1ttEBMlCEt67GZS7LnSXBT1GfmrzH4
	 4VTgfCzpivc9PVDlZYd2o3KyECupCDqtsRicoFM62eJ0BqmtnpZvSyjLFH8AU9gKf7lGU
	 v14ldINucRY1B4C6Vqz4V9pAgSr+zjFXtO3MQAj52kG7LK1M7AeMM+ahdNViWR8zI/7lg
	 mxnIS6RHl3NHZb/TWCh+AgasM66JJx7u/zQf3cQFGZJ8fc8hkyGNgCVRKXcqw3GPvT3YV
	 jFvA2Ne7kvBoyXK2Jm4KZDO+Py21bddQFdlzBbY/E42N7laiI11QjmyK712+wy2g2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CopkKRVG;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A222D606A31F;
	Mon, 28 Dec 2026 08:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A222D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CopkKRVG
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80R14373075;
	Mon, 28 Dec 2026 08:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/7Xebe
	KwrPELgBZJPmv27gMQ+iBoVOh+xtLFhHME2Ro=; b=CopkKRVG+JinTNcIBu6y1C
	Y2qaQM7M6ms0LVqAyA7xSyDFS3fuag9YcMkY9SRohRuFvvepJkEM50US7OATz71t
	yNTR19I5tMXo3eZ3ifpdKCes9iZbt7mLGO1gdsFVmcFpaeo/sy12cEZo6HUMyHcF
	/ylMPqsB9WSpS+UTLpoWG5v+u0bEFbv/f8Tf25xiuCmE6ffFrMXJUpkDbLqdpW8o
	wI34e4ZU6y9eyEBJem3M2Z0jkGMrlLVhTDt46EIgwJKx/1y1b4PUh2rbvBOVYQ7R
	VYzoOAdsdIYMWE15qFxwXQiccQPJrrCnpUnN5gGKhT1WOLM/tXBSYZpuxyHEFW5A
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hp62k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:48:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7ndGs2633644;
	Mon, 28 Dec 2026 08:48:35 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjkv10-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:48:35 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS8mYv924052340
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 08:48:34 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F35358059;
	Mon, 28 Dec 2026 08:48:34 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67C8258058;
	Mon, 28 Dec 2026 08:48:27 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 08:48:27 +0000 (GMT)
Message-ID: <458a7777-6986-485e-bcac-3e0d16fa079a@linux.ibm.com>
Date: Mon, 28 Dec 2026 09:48:26 +0100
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
Subject: Re: [PATCH v2 4/6] virt: steal_governor: remove the minimum
 elapsed-time check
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
 <20261215022449.1757605-5-ynorov@nvidia.com>
Content-Language: en-US
From: Mete Durlu <meted@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-5-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX7Q4MzHBed9KK
 AcQCYlLljD5g+49t1QuRsTVoqFKMWGt2dTWTlYO6FNQgPQCwGN+75JcDMWcRtFo/bsY8Q8i3+e7
 9kdLX7K/o28hv0lbH5s/p5AWKNR4HRc=
X-Proofpoint-GUID: 7BdYW-zJB_j8yBqypE-CelnjyOEzXDOe
X-Proofpoint-ORIG-GUID: ZoEOZ2ewj3aM64C8zkq_qPjgBAr7W3Fo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX1wTaa4BM4IHf
 BaJnCG2GclXMkdnq4Vir3gc+Jgd2goVxvNQwB7s0dQt3XC6rzj0Xk8/lax8q1AS3GGtQ5ah0nJu
 s14zxpgB9S7TEQc6OmwtaTgL86or4LyeS9eJSXI1hwvu+Mvwzv8hJyjTrvKuIz4XZctxPzAwaMh
 r/Kef7bCjGBh25wGhPIH6nuG8qgZ8MQb2otTez3pq4AMYH2WhU4YERnvANAzsXVw2iXFfk7s8yz
 4xg/SdX0tXkK7MuEWOY7C5/a9YdZ+O6etflaxM0aCo51f85Q8yOUs8RPRQyJKKdDu1rZeX4WAL3
 ofBWX1q3w49AQsU8mUWOEJQLkZ3yr/kwC7Z6viMdLNULAcX5C2atYYv+nM8bX1b6rLVZ4lCMlyz
 2h16PsxMXLgerusF//EfBdmPZES0ipJkbY8j0jwQx6Z/V8K10nh68v0WK5GWUno009gqr8Lzfcc
 Hd0NB7641fnvkcKIBZA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b322264 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=Ju6JnfByJVP8HGpHArIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032

On 15/12/2026 03:24, Yury Norov wrote:
> The governor queues its worker with a sampling interval of at least
> 100ms, so its one-millisecond elapsed-time check is redundant. The
> existing denominator clamp already prevents division by zero when
> calculating the steal ratio.
> 
> The following patch adds a hook on hotplug events. It may trigger this
> error path pointlessly. Just drop it.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   drivers/virt/steal_governor.c | 6 ------
>   1 file changed, 6 deletions(-)
> 
> diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> index bd6aad75904e..311bd1ea0f20 100644
> --- a/drivers/virt/steal_governor.c
> +++ b/drivers/virt/steal_governor.c
> @@ -220,11 +220,6 @@ static void steal_governor_loop(struct work_struct *work)
>   	now = ktime_get();
>   	delta_ns = ktime_to_ns(ktime_sub(now, sg_ctx.time));
>   
> -	if (unlikely(delta_ns < NSEC_PER_MSEC)) {
> -		pr_err_ratelimited("work scheduled too soon delta_ns: %llu\n", delta_ns);
> -		goto requeue_work;
> -	}
> -
>   	curr_steal = get_system_steal_time();
>   	delta_steal = curr_steal > sg_ctx.steal ? curr_steal - sg_ctx.steal : 0;
>   	sg_ctx.steal = curr_steal;
> @@ -251,7 +246,6 @@ static void steal_governor_loop(struct work_struct *work)
>   		return;
>   	}
>   
> -requeue_work:
>   	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
>   }
>   


TBH, I wasn't sure why this check was present when reviewing the
original series. I remember it was being discussed back then too.
Nice to see it got cleaned up.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
