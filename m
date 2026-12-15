Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344493;
	b=z0jr98L4SUjen3vSCIBVLz0Q5Va+PfUNOEqdIHgv2OW0lGC4nt/OKxc8HE7eEBW6seoZ
	 IJEIQlEUqWM0DsBlPEOEx3EjAh9XBDJpo32GpTG6eiheLGhPebtqtvFrS2awnZDc/H/0c
	 uSMCpNz7JW2/Nb8mpeKdTrbUc6tloUzgS8+F2DMkSScf1VbzX7jXP8smRDy5lu5zLy7pg
	 2d5i/czrtzb3UQVyIzZe7CS3LGIqDUXc3JFOAbYhJeVJJBBIPe33yT2pH2KZaOQJsPtNB
	 rpOmJ4atag6Mvzl7VLj2ZM4svsRycHx3w7bnHQiU594J+6vJUWyAa85dDtu4VKIcUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kZBy+aDIGmdUT90SUJV0zsB3b+QYKXwhXP4YZBw5bEw=;
	b=UKu7rk4HRvmXfkqbHZh2Dq1oxjliQuOejPbjP+JciU34h78ADHc77qV40DkoatBtsnPH
	 3UXi71wajV3r8C41ttGj3FcWUwec3EmsvqEYI4Mg0KsIO/7mkMYuPBQeGR6n+y21zrpE1
	 hcHGrgH1a5Osi/LNGGbM3dyOdp3H9INyGDY7j/0OlY0WLKHAoDGDMWiSTcTf2qanYI1ES
	 KmtrtMUK9zpJ5N4DCVUHht0WJ1XlCTIBPG/3rUv+5+VkB6Mr541b3rYYvuExtp45Mvsjh
	 V8WZZJVIjOpxj/kBQSvnS7Y9qo9sOBcHm9hW+2/Sr8wlLu20sarJpT2UIkp0nVOO4KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jvt3jg2z;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA1E606A33B;
	Tue, 15 Dec 2026 14:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA1E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jvt3jg2z
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0Mu93135298;
	Tue, 15 Dec 2026 14:21:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=kZBy+a
	DIGmdUT90SUJV0zsB3b+QYKXwhXP4YZBw5bEw=; b=Jvt3jg2zaP7cRI3HGav/gG
	qdjl6ID+SUq5h6UEGuYihCk7Re0KrsGIuqlHujTCqdVzsn9CBsLQDGXP2aPpM6LN
	lLQxt8yTiMujEQhg9f4w+Ge2BTNAOPk1xMFY1SiWWFtuAzgw3V9qNbr2/lziTiEd
	poq8/uk5nAmVRid7CyESWTWNOuRfqcLt7bjCWcT4vj7y7YT7GzN5JXBdexgy8QFA
	MmyB8Wz5vKIeeSeu30uCu8C5yeAjVQNJooe0xXhjMadzoUzbBu55CqXplIXkfcpT
	ZeYqra4Hm7Ncl1LuQHvBDOqfrJGMuit9ZtWzkgQbFtcYuSeC7rfeTcylKAFMzF9A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemftfy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:32 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4OIq1780460;
	Tue, 15 Dec 2026 14:21:31 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvhtqg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFELT2U53084634
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:21:29 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 667015805A;
	Tue, 15 Dec 2026 14:21:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D18BC58056;
	Tue, 15 Dec 2026 14:21:27 +0000 (GMT)
Received: from [9.61.55.191] (unknown [9.61.55.191])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:21:27 +0000 (GMT)
Message-ID: <0fa48041-a151-4840-9181-47a82124e0c2@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:13:27 -0500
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
Subject: Re: [PATCH v3 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <762892c1-48d2-47f9-a0f9-2bf7fc36347b@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <762892c1-48d2-47f9-a0f9-2bf7fc36347b@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3Og/ebqnRPyQ
 weiIrs+107NoGJe7Z7urzramaLp25ZrYICBYO/REb+E++u6nRMk5ehowqbF6vD9zLpBJQoZR3sh
 k6j+Tt1MTGSfld2x6i3VSSmRFLRdQg4=
X-Proofpoint-GUID: oMPPVo4OdI1hzXuFqLD12PT8g4-eABsQ
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b214cec cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=A3zE3zcAFFoZlo7hDr4A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: oMPPVo4OdI1hzXuFqLD12PT8g4-eABsQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9WI3lcSFwCBq
 5gwJPJ9ia7xTj2Gpc+cLJoHI/AVvCDs5A5v3ceuFIiTNLfqixHFCM+C8uvraVmQjm5qRZAqx0/w
 8hRfytqu0f0bMGBHG6XiWBu4K4vR7eQC/UNeSeARq0fMQRKBx/wYecyVDnak17JQA9wo8KwVd1o
 JSmNNuYcsaR3L5iPCnXJnBziHbz91eq+d5fBbxj+zmhxTSasuDZJ4Y6uW0/5n6nF6k3QK8giFbQ
 FMOIWIDL9XKETsAm+/0iCUDygVRncThr+BMTuBtV71CvYA7U1Doexixjg4k1feS6i8uw5fJNYhG
 QfEKW9Ii/2SeDWc2pMRX9eds/wQb5sdEu4Ux7xu/LKkaa+julvyDO8gonM8SU2zKE/xigfYt53+
 ZfDzxvtJyoBAyQdqpXjNXJaz70RTxIWbVimddUyyHtxcSVPd3sU1sMCt1Fi+Rjny1TqNJw0TPUx
 i2p+mkLqdPAQLsWTrow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055



On 12/15/26 5:27 AM, Christian Borntraeger wrote:
> Am 11.12.26 um 19:39 schrieb Jason J. Herne:
>> This is a bugfix series to address problems found during ai lead code 
>> review.
>> Its focus is primarily reset & data security related.
>>
>> Summary of patches:
>> - Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
>>    through to guests so we don't risk leaking sensitive leftover data.
>> - Patch 2: Re-filter queues when a guest is attached to avoid passing 
>> unreset
>>    queues.
>> - Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
>>    infinite hangs if resets fail to complete (rare or impossible).
>> - Patch 4: Hold a private page reference on unconfirmed resets to satisfy
>>    VFIO DMA unmapping while preventing page reuse/corruption by hardware.
>> - Patch 5: Reject guest requests to mess with interrupts for queues 
>> the guest
>>    does not own.
>> - Patch 6: Clear dangling matrix_mdev references and clean up AQIC 
>> resources
>>    for filtered queues during adapter/domain unassignment.
>> - Patch 7: Fix resource handling and state tracking for rejected or
>>    non-NORMAL AQIC enable requests.
>>
>> Changelog:
>> v3:
>> - Patch 2: Changed Fixes tags to be more accurate
>> - Patch 3: Refactored apq_reset_check() loop order:
>>      - Check for successful reset completion immediately after TAPQ.
>>      - Check for timeout before re-issuing a ZAPQ on -EAGAIN or 
>> deferred resets.
>> - Patch 4:
>>      - Fixed missing parameter to vfio_ap_irq_disable() in
>>        vfio_ap_irq_enable
>>      - vfio_ap_irq_disable() updated to leak nib on unconfirmed reset, 
>> this
>>        needed vfio_ap_wait_for_irqclear() to return status.
>>      - A new Fixes tag added to cover new work
>> v2:
>> - Added two new patches. #2, #5
>> - Patch 1: Changed Fixes tags to be more accurate
>> - Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated 
>> path to avoid
>>    potential adversarial guest from causing host memory leaks
>>
>>
>> Jason J. Herne (7):
>>    s390/vfio-ap: Prevent passing unreset queues
>>    s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>>    s390/vfio-ap: bound the wait for queue reset verification
>>    s390/vfio-ap: Hold a private NIB page reference when a reset is
>>      unconfirmed
>>    s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
>>      APCB
>>    s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
>>    s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
>>
>>   drivers/s390/crypto/vfio_ap_ops.c     | 268 ++++++++++++++++++++------
>>   drivers/s390/crypto/vfio_ap_private.h |   2 +
>>   2 files changed, 206 insertions(+), 64 deletions(-)
>>
> 
> 
> Jason,
> 
> 1,2,5 and 6 seems ok, 3 and 4 need work and 7 depends on 4. Would it
> make sense to pick only those 4 for now?

I think this would be an okay thing to do.

3, 4 and 7 are pretty close to being ready, but splitting them out into 
a new followup series would be fine.
I'm okay with it either way, just let me know what you decide and I'll 
adjust accordingly.

Thanks :)
