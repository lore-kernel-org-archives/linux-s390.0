Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348792;
	b=UjirxYBWQHWYjiQctTyCjO6OYpso+Wepee3n4QxEZlRR4SrG61pMRDuQAHQNzaKpGogu
	 LUX+2+uSFlTWaCzWkp+xt6hpxYrntw7hoG30V/9fhPzFXBPL0KXlCuebKxgx1Nx/rvKXW
	 8ANEcaJlUWI1u6tiAbxiSvO+aSS0GDJtPnLJwWX87/ivaeVfLxJPN9ZPvXVADYQFyLUdJ
	 A0tsLIMusrsn7GeXDG8EjRXPWFOIpK7k0tQ9aAZNJc9u2YWRdcgGOS3Vx8r/ZksvyOrRn
	 AHZfhfiGBn2X5f4660FASdiRIwZkO5hx6II4hwM6SsgIlxwpPSRViX+9YsAfPGFNFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/RtE1qPtxs/R9q1wXGYcFd4m3a9fluXgjB9wCnXvhrg=;
	b=BqToDYedPjhaH+kXAs7oZeFDQOEdvD2K1Aq5NOEWYOHUCMsIH+xTmPGVDOCdBIQiw7Fm
	 N+uh4Vzjx5DCio6dcoFGbee4La61+Qz4cGIgHONT/2bW+4cFfhq5AkFckt5RpRMy6Hehw
	 d9r/jMgQrlbAQTkhMeYn87ba/sZOMpr2ocSUcG842deogvBIjK67ZBdkwFtmAZFKHCvC1
	 rRkTndphjWw4qYhj6Ve6G2+R8EghKlPYfqu4LlJMm2fLLOtbjj/KTXVce/McRll2emRnT
	 OQ8wsJ/97o+vDGjuu3CldVTtHYzoaZ6ZBDr5v07qqkuH2lsv50iQjYysN+4eh0j4FNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AvTpKeAJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5754A606A321;
	Tue, 15 Dec 2026 15:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5754A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AvTpKeAJ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0PPt665064;
	Tue, 15 Dec 2026 15:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/RtE1q
	Ptxs/R9q1wXGYcFd4m3a9fluXgjB9wCnXvhrg=; b=AvTpKeAJfHJJ4YRZnLlaLb
	/VZa5ABG/FRPUW6jPIJlNf9KXgtNRKMUPUy9lq9AwHYyQpPBWXkHv6O6I9WTHgiN
	RA0hmpqqcdC3wz1pRVB5QrinMzqGPYKWK3d1ETVnq66O+s+lXdF5nnq4JRkMsIlT
	wXYBbs9HbN0au6yDQ/6TdqURpSuTkUZgnzo7HTSulZ/MhsfB6s94o2e/1zOBpncd
	8ApjZwuIC/EhHOdL7UcbaLY8zk0nv9/5U+oMP9u/XGOjkeWT9CI6xQ/3d7Q2SrUU
	C0FJdkwJ/KaO79I1c3BZspJ74NDPCzOVT4sTEI48FuWB52lmvFgjVIE9k227KUYw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmfjys-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:33:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4Jfs3958439;
	Tue, 15 Dec 2026 15:33:10 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k31557-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:33:10 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFX8E818219592
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:33:08 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C24258050;
	Tue, 15 Dec 2026 15:33:08 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 465F658045;
	Tue, 15 Dec 2026 15:33:07 +0000 (GMT)
Received: from [9.61.48.250] (unknown [9.61.48.250])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:33:07 +0000 (GMT)
Message-ID: <b4f986d5-bfd4-4dfc-8391-c1f5e0a93372@linux.ibm.com>
Date: Tue, 15 Dec 2026 10:33:06 -0500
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
To: "Jason J. Herne" <jjherne@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        frankja@linux.ibm.com, imbrenda@linux.ibm.com, jrossi@linux.ibm.com
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <762892c1-48d2-47f9-a0f9-2bf7fc36347b@linux.ibm.com>
 <0fa48041-a151-4840-9181-47a82124e0c2@linux.ibm.com>
Content-Language: en-US
From: Matthew Rosato <mjrosato@linux.ibm.com>
In-Reply-To: <0fa48041-a151-4840-9181-47a82124e0c2@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b215db7 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=h6VAtI0b6u3ej9aYqgsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: jZr72SGDnst_HdDj6oqdZ_SteN900t1k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXy9PzeL/ymZnv
 NB6oWX5XmHSdO0cmDH1vGC8MirEInS2Z3xQTQGFYGOLGusDTvU1qoWMBg4TCbhyo5T9GXu6UQA6
 Q8DCw7i71m969fY797xiiPkDHR8J8H8=
X-Proofpoint-GUID: jZr72SGDnst_HdDj6oqdZ_SteN900t1k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX6RXbMQukw5qj
 v7pUlVOsZ6lJGts47FIa4Ddqr4Y2XSQa7bVqgl0lkLJK4XR2ycOQHl+/GNCc46HZDF0gUzWexvD
 ctlhc5vLssoOucI3JScYvPP39b74nHySogF3d7O72eVjKA8byYb8EYjassAUbm09ODQzWzbgWlz
 RmW4LnDRGrH172c90fD59+aNxqA1OAfe1SdCzfZ7vbMfaLry6H2ZREUfjuEcD2CFFKZQNDjFUlX
 K0dBks+i9HsPx8ImB/mMknyIZQGMCSM7vE9gGuYwTqvjskIGpSOdokJKdsf8pay7dmHULL7Wosb
 kQrP3gs7ShEryUJJF8s8m7+R+o0bor6X4ZTsE0ld8jxtoxgRU/NX6IUjFqcJs9MVXB4ROi8miA3
 M2Qtq6YdxLBbr8O6WSscA8BbeT+rNUYLNfw8jllZ+BzPYfSasO9dsKtPsb1mWdDQtXm5Or4Lg/1
 yWGK4VBgEjKNC3bADeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

On 12/15/26 9:13 AM, Jason J. Herne wrote:
> 
> 
> On 12/15/26 5:27 AM, Christian Borntraeger wrote:
>> Am 11.12.26 um 19:39 schrieb Jason J. Herne:
>>> This is a bugfix series to address problems found during ai lead code
>>> review.
>>> Its focus is primarily reset & data security related.
>>>
>>> Summary of patches:
>>> - Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
>>>    through to guests so we don't risk leaking sensitive leftover data.
>>> - Patch 2: Re-filter queues when a guest is attached to avoid passing
>>> unreset
>>>    queues.
>>> - Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
>>>    infinite hangs if resets fail to complete (rare or impossible).
>>> - Patch 4: Hold a private page reference on unconfirmed resets to
>>> satisfy
>>>    VFIO DMA unmapping while preventing page reuse/corruption by
>>> hardware.
>>> - Patch 5: Reject guest requests to mess with interrupts for queues
>>> the guest
>>>    does not own.
>>> - Patch 6: Clear dangling matrix_mdev references and clean up AQIC
>>> resources
>>>    for filtered queues during adapter/domain unassignment.
>>> - Patch 7: Fix resource handling and state tracking for rejected or
>>>    non-NORMAL AQIC enable requests.
>>>
>>> Changelog:
>>> v3:
>>> - Patch 2: Changed Fixes tags to be more accurate
>>> - Patch 3: Refactored apq_reset_check() loop order:
>>>      - Check for successful reset completion immediately after TAPQ.
>>>      - Check for timeout before re-issuing a ZAPQ on -EAGAIN or
>>> deferred resets.
>>> - Patch 4:
>>>      - Fixed missing parameter to vfio_ap_irq_disable() in
>>>        vfio_ap_irq_enable
>>>      - vfio_ap_irq_disable() updated to leak nib on unconfirmed
>>> reset, this
>>>        needed vfio_ap_wait_for_irqclear() to return status.
>>>      - A new Fixes tag added to cover new work
>>> v2:
>>> - Added two new patches. #2, #5
>>> - Patch 1: Changed Fixes tags to be more accurate
>>> - Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated
>>> path to avoid
>>>    potential adversarial guest from causing host memory leaks
>>>
>>>
>>> Jason J. Herne (7):
>>>    s390/vfio-ap: Prevent passing unreset queues
>>>    s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>>>    s390/vfio-ap: bound the wait for queue reset verification
>>>    s390/vfio-ap: Hold a private NIB page reference when a reset is
>>>      unconfirmed
>>>    s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
>>>      APCB
>>>    s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
>>>    s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
>>>
>>>   drivers/s390/crypto/vfio_ap_ops.c     | 268 ++++++++++++++++++++------
>>>   drivers/s390/crypto/vfio_ap_private.h |   2 +
>>>   2 files changed, 206 insertions(+), 64 deletions(-)
>>>
>>
>>
>> Jason,
>>
>> 1,2,5 and 6 seems ok, 3 and 4 need work and 7 depends on 4. Would it
>> make sense to pick only those 4 for now?
> 
> I think this would be an okay thing to do.

FWIW if you are thinking of what could be included for the merge window
PR then I would vote for taking those 4 patches and splitting the series.

Thanks,
Matt

> 
> 3, 4 and 7 are pretty close to being ready, but splitting them out into
> a new followup series would be fine.
> I'm okay with it either way, just let me know what you decide and I'll
> adjust accordingly.
> 


