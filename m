Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014271;
	b=FnSxFEdZ8qAZLeEDhYKQlDJNDH36hTWUQwts2csaFFOh8WDRGsdTdDPxcimH+JR6BnDt
	 nO5IuYEgvAt8nS856aK+ea4p8VjJQvttRr6HansR47CP9VPc5528p6/zjNQk9kmN8sjny
	 4YFP5C3zymqE9wceMUzt9oBkLN0l8fCztkPlHax4qHacfEYYLMRRMVvfXarJ8HQ/N6COf
	 rrETGoSdeglOGR0dJj/Xqihx2jP02xNJRLvtyw9X42OLKT6RMPL39haJ1jERUjsfXGZab
	 AetkwaVd0vZzlO9qz7r7JAvGqsi+fESUQk5qfhxF6j85PAH9KOM8gw39IP4uhPhBk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TYmav0kqnPkx7W7hSOEF5HCIC+Q0/cMJADdVJc7VZYQ=;
	b=dbQ/y/n4GSvQLZpUSCYD14skKQp0nPCtrZbde2qcWNTpb5p2PFB6+dC3CMy8Ut8FyrK1
	 wuvBwth4YpR4W52X7uWmM7jlpweN341T3/KyulrCyvJCSW1MTV9+LOinVv/2mytFdlOIl
	 tzs7lRZu0r6tni1Rq3NMo0b9yyWxU2t1RcLL9K6LxjQt0xV5BvOpC0PaEJosx1UxLXlf5
	 4LK4efPGsqHU7m5Glv+ocwB/rVFXEPhSGJe0Dn+BrRbdxNw7WqYNBNCmN9YxLmmLgTyDp
	 HDuYWBnYCh2PQiM4e+nOWYaiv54OG9V/vMN3fD9GhztMc4+GgTANJqPraAddJXhW6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qXa62sBH;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F003606A692;
	Fri, 11 Dec 2026 18:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F003606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qXa62sBH
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0GEU1933849;
	Fri, 11 Dec 2026 18:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TYmav0
	kqnPkx7W7hSOEF5HCIC+Q0/cMJADdVJc7VZYQ=; b=qXa62sBHRZVaF6603nb3MU
	IKLqxVgK3QMLVo9ZgBrTOhaRkLm5K0IYFw1gYA5uwbtHwnSZHN4/lhSc4FXBn8Fz
	LGAcx7Xb0m6mrEzFZI15qcSec55SgudRAptyWga7+G/CW0jTVj1SAERzcT9TTbbl
	qgVvkpdC99g1bYNfwgLmJrSj2ad7CwDIzF+j2NmzvsZ6ffOuhAc9qRD8aSfsbz8L
	VFaBGjZFZ6j7m6DXeDEEQF+9LRlUeqj8i6pEakj82XELqhhfOE7pdCP84leY6RR6
	0OE5pzkFJ7dMIINvjv3g0VbWyHG/FHZ8VzaJIEglhRHob/ssps362RyaZ2DXr82g
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qvtka-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:50 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4F44062374;
	Fri, 11 Dec 2026 18:37:49 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6m023-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:49 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIbmlr34800298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:37:48 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EA6658053;
	Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B4F358059;
	Fri, 11 Dec 2026 18:37:47 +0000 (GMT)
Received: from [9.61.88.95] (unknown [9.61.88.95])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:37:47 +0000 (GMT)
Message-ID: <6829dfc1-ea5e-4a61-9727-99ee0bf04fdf@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:34:37 -0500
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
Subject: Re: [PATCH v2 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-5-jjherne@linux.ibm.com>
 <3208745c-d011-43e8-aeba-1f507611c1cc@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <3208745c-d011-43e8-aeba-1f507611c1cc@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXx+hulY1eZRAl
 78qPq6OCYfb3H2Cfpqk3BUwlrk/kMNkQW7kQW+GpA8bGfp7iONqcKkor/UbTd2K5C5coigLZk9R
 JL/MkVwmcg/bZhz7wu70392VvSGzhf4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXwVT1bSqFXlTc
 CGArBMUbmSclLEszEAjlj0aRB1GIv5WQBLjZONWu26vzcBleSMclV51O5OkRd5uwk+u4MHLignv
 L2zcnSlMXpdsRzTppO8xI4cvcMRBUSUxMCMRovXqe1taykuBTrNx0Juf/vH9+drBdAyNGrQfRPV
 FuAnN7DdM+xKNbi3joBMkpjHH/b+qx94IGJDDkQg/FdyewLAUF3jpZMOcn3B018tEsIY6RvO9Ks
 Qq2Oom5WdxnQvwQy8JWH1uHr3LeaJhZ9/FlNDv1nuxXm6JF2CBYrkq2P6wEwT7aqI3Bbl21XWIx
 eVbyumLXgQYmnuVismhozH0n8K4UTZ7yn45pVM0cOuPNJRswZLH9ly81MXIvOT55l/H/L9u8gGP
 h9x/VfAbQ1T+rbpAYs+a03K05XNNAA==
X-Proofpoint-GUID: F2eKt5GKNl6r5zzqCajCXDjx54kLcAUy
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c42fe cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=jBvvATPZ1wkNEO09_1MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: F2eKt5GKNl6r5zzqCajCXDjx54kLcAUy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110073



On 12/9/26 8:21 AM, Anthony Krowiak wrote:
> 
> 
> On 12/8/26 5:35 AM, Jason J. Herne wrote:
>> When a queue reset times out or returns an unrecognized TAPQ or ZAPQ
>> response, the hardware may still write to the NIB. Previous behavior
>> left the NIB pinned in VFIO to protect the page, but VFIO requires
>> drivers to unpin on a DMA unmap callback. The pin is also orphaned when
>> the queue is freed. A later VFIO_IOMMU_UNMAP_DMA of that range then makes
>> type1 loop until BUG_ON(++retries > 10), which panics the host if
>> panic_on_oops is set or hangs the container otherwise.
>>
>> Take a reference of our own on the NIB page before unpinning it from
>> VFIO, and never drop it. VFIO gets its unpin, and the page cannot be
>> freed and reused while the hardware might still write to it. The cost 
>> is a
>> leaked page (the whole folio if the page is part of a large one) per
>> distinct NIB on an unconfirmed reset.
>>
>> Use this in apq_reset_check() for the timeout and invalid-TAPQ-response
>> cases that previously skipped the free. Also use it in
>> vfio_ap_mdev_reset_queue() for an invalid ZAPQ response. That case queues
>> no reset work and previously left the NIB pinned, so the pin was orphaned
>> when vfio_ap_mdev_remove_queue() freed the queue.
>>
>> Also use it in vfio_ap_irq_disable() when AQIC still returns BUSY or
>> RESET_IN_PROGRESS after the last retry, but only when called from
>> unmap_iova(). That path used to free the resources, including the unpin,
>> even though interruption may still be enabled, and it cannot return busy
>> because VFIO requires the unpin.
>>
>> Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
>> guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
>> PQAP(ZAPQ) without interception, so it could keep the queue busy or
>> resetting across the retries and repeat this to leak host memory, 
>> since the
>> leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep the
>> pin and the saved NIB state and return the busy status so the guest can
>> retry. The resources are released later by the reset, unassign and remove
>> paths, or when the guest enables the interrupt again.
>>
>> Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in 
>> kernel")
>> Cc: stable@vger.kernel.org # 6.6.x
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c     | 58 ++++++++++++++++++++++-----
>>   drivers/s390/crypto/vfio_ap_private.h |  2 +
>>   2 files changed, 51 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 39bf15480437..aac457eb5256 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -272,7 +272,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>>    *
>>    * Unregisters the ISC in the GIB when the saved ISC not invalid.
>>    * Unpins the guest's page holding the NIB when it exists.
>> - * Resets the saved_iova and saved_isc to invalid values.
>> + * Resets saved_iova, saved_isc, saved_page.
>>    */
>>   static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>>   {
>> @@ -286,12 +286,38 @@ static void vfio_ap_free_aqic_resources(struct 
>> vfio_ap_queue *q)
>>       if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>>           vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>>           q->saved_iova = 0;
>> +        q->saved_page = NULL;
>>       }
>>   }
>> +/**
>> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a 
>> queue that may
>> + *                 still be able to store to the NIB
>> + * @q: The vfio_ap_queue
>> + *
>> + * VFIO requires the driver to unpin pages when it is told to 
>> invalidate a DMA
>> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a 
>> reference of our
>> + * own on the page before it is unpinned and never drop it. The page 
>> can then
>> + * not be freed and reused for something else while the queue may 
>> still write
>> + * to it. This leaks the page (the whole folio if it is a large one).
>> + */
>> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
>> +{
>> +    if (q->saved_page) {
>> +        pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB 
>> page to prevent reuse while the queue may still write to it\n",
>> +                    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
>> +        get_page(q->saved_page);
>> +        q->saved_page = NULL;
>> +    }
>> +    vfio_ap_free_aqic_resources(q);
>> +}
>> +
>>   /**
>>    * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
>>    * @q: The vfio_ap_queue
>> + * @must_unpin: true if the NIB page must be released even if the 
>> interrupt
>> + *        could not be disabled (DMA unmap), false if the caller can
>> + *        retry (guest PQAP(AQIC)).
>>    *
>>    * Uses ap_aqic to disable the interruption and in case of success, 
>> reset
>>    * in progress or IRQ disable command already proceeded: calls
>> @@ -300,14 +326,19 @@ static void vfio_ap_free_aqic_resources(struct 
>> vfio_ap_queue *q)
>>    * with the AP interrupt handling.
>>    *
>>    * In the case the AP is busy, or a reset is in progress,
>> - * retries after 20ms, up to 5 times.
>> + * retries after 20ms, up to 5 times. If the queue is still busy or 
>> resetting
>> + * after the last retry, the interrupt may still be enabled. If 
>> @must_unpin is
>> + * set, the NIB page is leaked by vfio_ap_leak_aqic_resources() 
>> instead of being
>> + * released. Otherwise the resources are kept and the busy status is 
>> returned so
>> + * that the guest can retry; this keeps a guest from leaking host 
>> memory.
>>    *
>>    * Returns if ap_aqic function failed with invalid, deconfigured or
>>    * checkstopped AP.
>>    *
>>    * Return: &struct ap_queue_status
>>    */
>> -static struct ap_queue_status vfio_ap_irq_disable(struct 
>> vfio_ap_queue *q)
>> +static struct ap_queue_status vfio_ap_irq_disable(struct 
>> vfio_ap_queue *q,
>> +                          bool must_unpin)
> 
> In vfio_ap_irq_disable(), if ap_aqic() returns AP_RESPONSE_NORMAL or 
> AP_RESPONSE_OTHERWISE_CHANGED, it calls
> vfio_ap_wait_for_irqclear(q->apqn) and then unconditionally jumps to
> end_free; however, vfio_ap_wait_for_irqclear() returns void. If it times
> out after 5 retries waiting for irq_enabled to clear,
> vfio_ap_irq_disable() still executes goto end_free, which calls 
> vfio_ap_free_aqic_resources(q).
> 
> vfio_ap_wait_for_irqclear() needs to return a status code (e.g., 0 on 
> confirmed clear, negative on timeout/error). On timeout, it must leak 
> the AQIC resources if must_unpin is true, or retain resources and return
> busy if must_unpin is false.
> 

Good find. Fixing for v3.

