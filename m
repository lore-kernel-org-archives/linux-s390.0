Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413622;
	b=hax/bdW73ZVnD733ei96TSYNRraFH/Po8Vvfqc241DN7tBREa2o0To/dipVGA0iTyAJ/
	 fqIo0e9mfU4NFE6nAYLfYzcPhimGnTzr7OqLYXSQE4JG755l1VVOZnVCRq/D8r3sl3Xt1
	 YJv/r/Hc9N4dmHcApHFf3Q0QaNpgz6cPMr6+CgM6CK4Oondxegl4rWwyW/5MVxnMfeTib
	 Y7h5pJvDFYz0zyTEyGtdh4TJ1CrhTLzadr58HqC6RpA/jRQ+DA51s+W8owp61F5Nr+ijm
	 55ADgols9QNIvqgPoZ4pDzqZuUZIIbRuJ9/h+BdAc041kCoR75NF/2rFk2ykk7khIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LUgqN6o+clbVR1/o0W0F7jx8fbGYxjEVsHJFRbL8jxE=;
	b=weS13EO/lYbPYjDx6Yt9p1dF+3naf7kaY5kqPZfWQHMWEKh+AFeH6Tr3NiWT4QqmPp8E
	 4VA+Xg8lBSpuA5PiZ1ZotukrBQzyTtt4Yb+NGjIWftbmnIqGlQicL8rG//DCAmUwnb+oi
	 MS2hIlH/5IqGiQRKY+zhWz0N0Q/w+VCcorqFT4j6NcGIBNZTo55+OQq1dHwq5NOYw4WLa
	 qc2HDMqb6NLNcjcWcUNr3JCeagBauflI3GAXxw4BhJataTBTWii0SvcixdUKqNqXxT/27
	 gCKdcjMH7gD/IrVerRTTdtJpfq5/mtiPfEDSh1k3aWzY8Yz+DiQ8ZT637NJoAWQ4NMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sCue7Mya;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4074F606A324;
	Wed, 16 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4074F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sCue7Mya
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UP3Y1533901;
	Wed, 16 Dec 2026 09:33:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LUgqN6
	o+clbVR1/o0W0F7jx8fbGYxjEVsHJFRbL8jxE=; b=sCue7MyaGCgvmDckRcuGHw
	qRxa/sDMOAHdFVplcTsB8BG8gbq8vErwuaXI2Bx4ZkrVoiains9Rc8GK8s47IWqL
	xG5nNPuZC3Yahd+SpkHcte9WhyuBzpUStFrYV5QHn8OFg1NZ/7PImrIJHZiiCd//
	yGQLHOzUeEaY6dli3JdRZjbl1lZTEX1yaH2odsJmLZznubrjX6lQA3K8l26T96l8
	bP8Gec47k+0Im6LN5aNYDeuByv2Hu1mTLN5BDVCku97TGvhHZn6VuvWXscFvwhJI
	zSr/Dlv5Oufv3TVUom1CaJnDJNw/ruya5wUyfx0GL/4PmeLaYFzbwN5re7tALxQw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemn283-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:33:11 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JV3n1066661;
	Wed, 16 Dec 2026 09:33:10 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k34veb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:33:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG9X5p141419158
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 09:33:05 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C689820043;
	Wed, 16 Dec 2026 09:33:05 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D81E20040;
	Wed, 16 Dec 2026 09:32:58 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 09:32:58 +0000 (GMT)
Message-ID: <52e594c6-f96a-4cba-9848-d63b53dd90f7@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:02:57 +0530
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
 <20261215022449.1757605-5-ynorov@nvidia.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261215022449.1757605-5-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX2y7J93QEJasf
 lpfRG++0/mwx6ybathH5VPp8Nes86z85fn8V+OsyTrvNMv6h3lB9xgguu/I7ZMAR2/Xp9AShT0G
 Ffoffw/eUEYLaDb2L2l7ot+kYZfy8Yo=
X-Proofpoint-GUID: B2KWN0Ms8aoVDKHH942zNbe11K2F3zYB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b225ad7 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=Ju6JnfByJVP8HGpHArIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: PlR4cJytm-aKsUJAOmPqLzwSd9UVXzl1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX4XAz0P322/cr
 fFW5ByDJOG/TdhijZhE4xAfk+VuUmdWwq76cb9KAsh2jTOPG5/PtUCFUBq2cJMXQhljCdXcK/ex
 93gEE4sAYtIOj3g9NsAGRkPvNQPSYMBJITzuog4T9s0YV+DIZmbNoIABZJ0AwCZ9ST+5DZWT4P1
 YcufCWR8o0x83LqgJ8YC4w68jWjlykAcuWA5jEmwpotHFL7KVMPycEMFGOA385S5t1051mVzZJp
 id2Q+H8hTAfcZJLIkFUALsop0uB/cD+ag4+eGhimduFfQoay/wvoFQxDI042j4WOwXUjcfm7zo9
 cVP/zGVfe8YxMrfZe0DtrC9T9pzZtzxCPrrwOE2qgviLvLYKMBH6t87mYHhAh45RSoIM7dhyeZ8
 OaKlKo52QD++m2FupOjFuE4H4pihWoNSVEKLcqZ2KpIbVIwhrA52YEfLbVrRTA51UEOwy5HVYGG
 rp9g6luCm3h0JjcAqMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

Hi Yury.

On 12/15/26 7:54 AM, Yury Norov wrote:
> The governor queues its worker with a sampling interval of at least
> 100ms, so its one-millisecond elapsed-time check is redundant. The
> existing denominator clamp already prevents division by zero when
> calculating the steal ratio.
>

Thanks for cleanup.

It was likely to never happen and but safe bailout instead of taking decisions
on small interval.
  
> The following patch adds a hook on hotplug events. It may trigger this
> error path pointlessly. Just drop it.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>


Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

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

