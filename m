Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014274;
	b=0GRKQXrEh6QWCzatePw2W7klvhW2dsp0+nU8nD8BSR0r7ZNznLS4MACZIT7FWCgRRC4j
	 Bumvcc+zCQ0QcsRfBntDVQd84IjW+WH0CN5XlqdFfZ5dAVlVrbIhVHPc5dhR5aaow5oAO
	 ZR/0IOPcfk3uTzzhoe48j67DMtdbLqhQU1Zpv1IXkSbuivZKDxB67wc7u5FsD3E7M81JF
	 5Hpy3ju28ROapZ8Mbb/zXGv+cZ7K6JA8qOKpGK7xem10R4+RItBDkHmb1p5QAO7Wmyb2x
	 XtOk47wd9kTnqM4ePIGyvrfYEYx9PxskTP9zGXRk1iJgvgokb4mDOU9JOm7SIg85h0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pdeO++GBI+8ryh0hZTnFX1leBiFRGuOHgxBJPMz7s74=;
	b=uNutRBf35VJ9KbckRn+h8TqHsusgjg48ZIyH1BtbgHzuY/CjfTwre5jLxZDIfMVO2EhO
	 r4B364X2eR8vNCaXWkaF33fXQhYBcngzfrWUkwpd/lnauJAfAVPltnzv0ea9LS4uI8n21
	 orS3jW+8D4o/X2gLRa/PqBREx65Cmhf/H7PLGgzKh7Plpysfx1UeMV6UsfmBc3cRw6ey3
	 pWqzFCgaeEiWv3dH4QD4gbXFSNhvlleuaZIfAkV8yOff14gKA2tM/ewEmxowVBwxGiSkd
	 wtLrGmo+NUldJuelTRGwpwg8rcAgpwxjFM0guiCGLveD82G3vz/BAlRnhECghL0lKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JZImbVrt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30231606A684;
	Fri, 11 Dec 2026 18:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30231606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JZImbVrt
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0FF61909144;
	Fri, 11 Dec 2026 18:37:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pdeO++
	GBI+8ryh0hZTnFX1leBiFRGuOHgxBJPMz7s74=; b=JZImbVrtBw08FMeMqPqBsq
	UUAO87CqzAnOeJtj4591WTPFeWA03NRN2JXAY3OaLiBCphuo3aicCYEY6BAEy4Wq
	lfleU0soaEbok2iuTUy2BJUpW3OsbQ0B8u2AXyNXPBaETZqmCQsfixzyEMNbJtbF
	eP4slksYGL1o+IURGKXC708fcUSAO2h+TDxw0rX4ZB2pi9Kcotyd9D9jr+Ai5XdX
	YImHN2XFtB9RubrlJhuxj8k7SXoJRLG7GQ5fUBFVczEupp+ur5Vt+FoXheiixOCy
	FrFPLKmTVJRDaS7LRNWyN9snnCF6gs5E96E9wa3XVfZnIlo7vFtUGeDIcZgXtDCA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uve0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4HIn810042;
	Fri, 11 Dec 2026 18:37:51 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhedxqc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:51 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIbou925297638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:37:50 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB07F58043;
	Fri, 11 Dec 2026 18:37:49 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C2CB358059;
	Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: from [9.61.88.95] (unknown [9.61.88.95])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Message-ID: <6a8002d4-20b9-407a-b5a1-10a07fa20949@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:35:24 -0500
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
 <99dbab5c-6770-44cc-a3f5-1ae35e93d0da@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <99dbab5c-6770-44cc-a3f5-1ae35e93d0da@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXx3MpM7fp4A/l
 KGhElFitPORZV0aeaQ0fzyj6DlamN4ydc9Wov+7kuZ7jXFHzADw10vAYoLkrpOlhHRMAV6Nb5Gh
 0lOy/y5IJVzdqgIaI5S6SQmK4Ltp2o4Ae37DoBGItF4yeA+9UbZSp8iWQESa2+LCWkNv97wgt8w
 Y9kgRSCJGbVkN1Z+ww7NLvU/lDori0Q7nARK6ACQp+68XjDS0Bd0BC5CMz/GtU1tyRKaKvKvkOh
 eN64qv6SiwGs75qhbMbf5MnirnWbMOHd4Rui5oMUqlh0kkWsnI2tWM2tvXTKaQlE7m40H7sEwQf
 GzvSXRj7QIs71bt+JGvMPATAr4YtcvcQV7A8uGGNVlneKKydOdorq0Adhthh69j/ah2OWCALA9E
 vFIgJh8xjgb3BsARqap/MMqWJyQAnw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c4300 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=J4c090O3JSFGClPQT_MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: DVcxRJPtknB-UR__MLN6OgFmCwHrxOZS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXw6nDZxXYkFAP
 o7TU3WKYU4nesGyImSEFGfNeeWTdtfBrk52Ac2NmTApKTwZYPUGf+C26xe5QrIrGN3tk0GalIIa
 k5crmdoagyjpB/EYOQeB6CsIEJ6ar00=
X-Proofpoint-ORIG-GUID: DVcxRJPtknB-UR__MLN6OgFmCwHrxOZS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110073



On 12/9/26 8:47 AM, Anthony Krowiak wrote:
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
>>   {
>>       union ap_qirq_ctrl aqic_gisa = { .value = 0 };
>>       struct ap_queue_status status;
>> @@ -338,6 +369,9 @@ static struct ap_queue_status 
>> vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>       WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>>             status.response_code);
>> +    if (must_unpin)
>> +        vfio_ap_leak_aqic_resources(q);
>> +    return status;
>>   end_free:
>>       vfio_ap_free_aqic_resources(q);
>>       return status;
>> @@ -493,6 +527,7 @@ static struct ap_queue_status 
>> vfio_ap_irq_enable(struct vfio_ap_queue *q,
>>           /* See if we did clear older IRQ configuration */
>>           vfio_ap_free_aqic_resources(q);
>>           q->saved_iova = nib;
>> +        q->saved_page = h_page;
>>           q->saved_isc = isc;
>>           break;
>>       case AP_RESPONSE_OTHERWISE_CHANGED:
>> @@ -641,7 +676,7 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
>>       if ((status >> (63 - 16)) & 0x01)
>>           qstatus = vfio_ap_irq_enable(q, status & 0x07, vcpu);
>>       else
>> -        qstatus = vfio_ap_irq_disable(q);
>> +        qstatus = vfio_ap_irq_disable(q, false);
>>   out_unlock:
>>       memcpy(&vcpu->run->s.regs.gprs[1], &qstatus, sizeof(qstatus));
>> @@ -1874,7 +1909,7 @@ static void unmap_iova(struct ap_matrix_mdev 
>> *matrix_mdev, u64 iova, u64 length)
>>       hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
>>           if (q->saved_iova >= iova && q->saved_iova < iova + length)
>> -            vfio_ap_irq_disable(q);
>> +            vfio_ap_irq_disable(q, true);
>>       }
>>   }
>> @@ -1986,15 +2021,17 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>           if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>>               /*
>>                * Reset timed out. The queue could still be active so
>> -             * leak AQIC resources rather than risk wild DMA write.
>> +             * leak the NIB page rather than risk a write to memory
>> +             * that has been reused.
>>                */
>> -            pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: 
>> leaking NIB page to prevent host crash\n",
> 
> This message was added in patch 3/7, so why not just use the message
> below in that patch rather than changing it here. On the other hand,
> it may be a good thing to notify that the NIB page is being
> deliberately leaked.
> 

Yes, the two messages are different and this was an intentional 
decision, for this reason.

