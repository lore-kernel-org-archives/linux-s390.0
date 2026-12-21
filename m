Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862231;
	b=1WMNwZDJ81qMbArGULCoufXKfLJtc/8eAIBHqQpWZ4uGgWe9kjQKafD98wDCb6cdO/Q8
	 3DLbznksdmkt4T8hkG0HBseIdjKirh61pa+m4D14fkmB5Db0S2+MN7i7a3PHNq6zYf3nF
	 fM8+/44SEJjJwdMLD2lEY3jG2TXcNTz/mkWUfB0T+VhLizo42OEI6X5uPodIvPcHT23Wk
	 MjZ7hS3B7T59A8CJMZMae90Jgf8vcM4tmYzWSK0Fi/mtm/MyDIeXnPQSduVddLN9FdR0r
	 qdhilCS6+xSc/K/xMk4J1eqMg5GZmF4eSkvWZEh3QVOJsbN03BiKnA0cm8T0/jle5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WtP5w0RyxTJxG0BYIYdXw9FSDP/rWob6CtSWfFTKplk=;
	b=y+M4G8wpJeOi2D77rqbScuix63GCRwX26X5UYB7oJesL/HlYWVL283wk79feF5H9tCWd
	 0dHFUHT9r4PIB1VFDpCI6N7uHpeHYeNS3cS0y80wF3YbpIIpv9aIoNnKW0NuY5zqeKO/o
	 kj8Qc7dIf+kovwK+t+Cr4U3K9CtRROi/jIx5gfR3vJqXL5cuttzYztziMy3FU5w5xjBVN
	 G1r0poRXj5PPB8exvfYb33s5OKhcrhlzbHw/83j35jQeMWSdEhIf5Ws/q6a/0WE5u9nfo
	 cuyDFxb1HEWhaY7/psoGoWI/DIaXFgX9PbSsqpHYKHEVKwo11g6qh0ywcRbQl6uzErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J1TOeK+4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E985606A333;
	Mon, 21 Dec 2026 14:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E985606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J1TOeK+4
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUGh91488828;
	Mon, 21 Dec 2026 14:10:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WtP5w0
	RyxTJxG0BYIYdXw9FSDP/rWob6CtSWfFTKplk=; b=J1TOeK+4C6R0r0S0AfLLYb
	Sad85DAcP8aHaWDoTdRLDGZJ/qez+u6XWloOtKngUR5KVlXp4eDEWJcTAk9iyhOt
	GA3PTL9eYFXb6vaJwYkgl1fOlgERYuZTWMuyigJmOTZ/65L1y/nAkuBU+xPQ5Yci
	3bmgeNjbCoeR5wk2T6oyWlmuG2Nvwqd+83kKLEJL73K24WzltJoK8FuvuaMxpuav
	RSq18Ph/T03gtVPUVkO71BVNcXZ7zGDgJ+INiwfrfAXXmkEacg9tKhS+Qj+tmuo0
	r2T66XLDWqv3szWg25xRq+vcTidRDbH2wzZVTDbuQJX3mmOTglSfIEjj3pyZk+SA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uep7w2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:29 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYDxp3326901;
	Mon, 21 Dec 2026 14:10:28 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xycu7u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEAQid28443378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:10:27 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85D5758064;
	Mon, 21 Dec 2026 14:10:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B133A5805A;
	Mon, 21 Dec 2026 14:10:25 +0000 (GMT)
Received: from [9.61.137.152] (unknown [9.61.137.152])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:10:25 +0000 (GMT)
Message-ID: <dfce383e-ff33-4d11-a7b3-74e237f13e63@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:09:06 -0500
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
Subject: Re: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-5-jjherne@linux.ibm.com>
 <239f6607-6d3a-43d0-8492-c0c165d10c5e@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <239f6607-6d3a-43d0-8492-c0c165d10c5e@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/iisCumXBqV9
 Yr+Te6GHPIC+Fz120FuecDZy6WzuNJijoTjatGA/gF76Jy/rM4Ok397aWGgne8txCWLx2Ksu6YR
 h1ze+N0EBgSBsMZe4ZX+ernPGKW1Z6IKJVq7in0WNT3KWBt3NgHDYF1Ektz/ex1mGKsCDx1fIde
 zn6aAyGZTP5XFDFFX4CrwGR+h58pAFqK5BW5EyQTeWZgqmNLHrIfp3HewTmOJMuoYqNchQIqyQe
 aacv7Gx2+j63Qs6LW0vuuonvM1bIHQ6Ft9ChFXzDcGnjCeD4AyFmGPRNpWyZa4o89s1hJD0HBOx
 8vqNG3df/rmUjrlDpScKXukg038cpjdnvNuooUCH73HlmCT32CtHLCNjxGzaVw6XR05VC4fOs5X
 QsEuH5cEGjJtT3GEhKyJ5KyrZY6hgS4JiWmEDEfRSaUYBvpyJaGwBdKYH8uwHaZSGHNUagCKXQl
 Uvuj2DHjje/HN2+l6dg==
X-Proofpoint-ORIG-GUID: qjYqnDQqkwNa1xDKq0FWHxqHM2aAlLgj
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b293355 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=PmnEy9tI8BkZNqntmM8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXyw1KTl4IMSXO
 ITLsHecyauobi8nB+0bLUDN2THYwTHoFKuvy6PNFT/TTK6LXP3xRfqjA21nvepAbolwOi+riBO7
 wGermkcXFhjRZDKJaDPBULnnrExN4pk=
X-Proofpoint-GUID: qjYqnDQqkwNa1xDKq0FWHxqHM2aAlLgj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033



On 12/14/26 1:37 PM, Anthony Krowiak wrote:
> 
> 
> On 12/11/26 1:39 PM, Jason J. Herne wrote:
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
>> RESET_IN_PROGRESS after the last retry, returns an unrecognized response,
>> or succeeds but TAPQ still shows the IR bit set, but only when called 
>> from
>> unmap_iova(). That path used to free the resources, including the unpin,
>> even though interruption may still be enabled, and it cannot return busy
>> because VFIO requires the unpin.
>>
>> Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
>> guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
>> PQAP(ZAPQ) without interception, so it could keep the queue busy or
>> resetting across the retries and repeat this to leak host memory, since
>> the leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep
>> the pin and the saved NIB state and return the busy status so the guest
>> can retry. The resources are released later by the reset, unassign and
>> remove paths, or when the guest enables the interrupt again.
>>
>> Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in 
>> kernel")
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Cc: stable@vger.kernel.org # 6.6.x
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c     | 125 ++++++++++++++++++--------
>>   drivers/s390/crypto/vfio_ap_private.h |   2 +
>>   2 files changed, 90 insertions(+), 37 deletions(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 14c2d630d593..bd0c6fe686c6 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -227,16 +227,18 @@ static struct vfio_ap_queue 
>> *vfio_ap_mdev_get_queue(
>>   }
>>   /**
>> - * vfio_ap_wait_for_irqclear - clears the IR bit or gives up after 5 
>> tries
>> + * vfio_ap_wait_for_irqclear - Waits for IR bit clear or gives up 
>> after 5 tries
>>    * @apqn: The AP Queue number
>>    *
>>    * Checks the IRQ bit for the status of this APQN using ap_tapq.
>> - * Returns if the ap_tapq function succeeded and the bit is clear.
>> - * Returns if ap_tapq function failed with invalid, deconfigured or
>> - * checkstopped AP.
>> - * Otherwise retries up to 5 times after waiting 20ms.
>> + * Retries up to 5 times after waiting 20ms.
>> + *
>> + * Return: true if the IRQ is clear, or the queue is not operational
>> + *       (deconfigured, checkstopped or not available) and so cannot 
>> raise an
>> + *       interrupt or store to the NIB; false if the IRQ state could 
>> not be
>> + *       confirmed clear.
>>    */
>> -static void vfio_ap_wait_for_irqclear(int apqn)
>> +static bool vfio_ap_wait_for_irqclear(int apqn)
>>   {
>>       struct ap_queue_status status;
>>       int retry = 5;
>> @@ -247,7 +249,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>>           case AP_RESPONSE_NORMAL:
>>           case AP_RESPONSE_RESET_IN_PROGRESS:
>>               if (!status.irq_enabled)
>> -                return;
>> +                return true;
>>               fallthrough;
>>           case AP_RESPONSE_BUSY:
>>               msleep(20);
>> @@ -255,15 +257,17 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>>           case AP_RESPONSE_Q_NOT_AVAIL:
>>           case AP_RESPONSE_DECONFIGURED:
>>           case AP_RESPONSE_CHECKSTOPPED:
>> +            return true;
>>           default:
>>               WARN_ONCE(1, "%s: tapq rc %02x: %04x\n", __func__,
>>                     status.response_code, apqn);
>> -            return;
>> +            return false;
>>           }
>>       } while (--retry);
>>       WARN_ONCE(1, "%s: tapq rc %02x: %04x could not clear IR bit\n",
>>             __func__, status.response_code, apqn);
>> +    return false;
>>   }
>>   /**
>> @@ -272,7 +276,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>>    *
>>    * Unregisters the ISC in the GIB when the saved ISC not invalid.
>>    * Unpins the guest's page holding the NIB when it exists.
>> - * Resets the saved_iova and saved_isc to invalid values.
>> + * Resets saved_iova, saved_isc, saved_page.
>>    */
>>   static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>>   {
>> @@ -286,28 +290,61 @@ static void vfio_ap_free_aqic_resources(struct 
>> vfio_ap_queue *q)
>>       if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>>           vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>>           q->saved_iova = 0;
>> +        q->saved_page = NULL;
>>       }
>>   }
>>   /**
>> - * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
>> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a 
>> queue that may
>> + *                 still be able to store to the NIB
>>    * @q: The vfio_ap_queue
>>    *
>> - * Uses ap_aqic to disable the interruption and in case of success, 
>> reset
>> - * in progress or IRQ disable command already proceeded: calls
>> - * vfio_ap_wait_for_irqclear() to check for the IRQ bit to be clear
>> - * and calls vfio_ap_free_aqic_resources() to free the resources 
>> associated
>> - * with the AP interrupt handling.
>> - *
>> - * In the case the AP is busy, or a reset is in progress,
>> - * retries after 20ms, up to 5 times.
>> - *
>> - * Returns if ap_aqic function failed with invalid, deconfigured or
>> - * checkstopped AP.
>> - *
>> - * Return: &struct ap_queue_status
>> + * VFIO requires the driver to unpin pages when it is told to 
>> invalidate a DMA
>> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a 
>> reference of our
>> + * own on the page before it is unpinned and never drop it. The page 
>> can then
>> + * not be freed and reused for something else while the queue may 
>> still write
>> + * to it. This leaks the page (the whole folio if it is a large one).
>>    */
>> -static struct ap_queue_status vfio_ap_irq_disable(struct 
>> vfio_ap_queue *q)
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
>> +/**
>> + * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
>> + * @q: The vfio_ap_queue
>> + * @must_unpin: true if the NIB page must be released even if the 
>> interrupt
>> + *        could not be disabled (DMA unmap), false if the caller can
>> + *        retry (guest PQAP(AQIC)).
>> + *
>> + * Uses ap_aqic to disable the interruption. In the case the AP is 
>> busy, or a
>> + * reset is in progress, retries after 20ms, up to 5 times.
>> + *
>> + * If the disable command succeeded, or the IRQ disable command already
>> + * proceeded, vfio_ap_wait_for_irqclear() is called to check for the 
>> IRQ bit to
>> + * be clear. If it is clear, or ap_aqic reported the queue as not 
>> available,
>> + * deconfigured or checkstopped (the queue cannot raise an interrupt 
>> or store to
>> + * the NIB), vfio_ap_free_aqic_resources() is called to free the 
>> resources
>> + * associated with the AP interrupt handling.
>> + *
>> + * If the queue is still busy or resetting after the last retry, ap_aqic
>> + * returned an unrecognized response, or the IR bit could not be 
>> confirmed
>> + * clear, the interrupt may still be enabled. If @must_unpin is set, 
>> the NIB
>> + * page is leaked by vfio_ap_leak_aqic_resources() instead of being 
>> released.
>> + * Otherwise the resources are kept so that the guest can retry; this 
>> keeps a
>> + * guest from leaking host memory.
>> + *
>> + * Return: &struct ap_queue_status. If the IR bit could not be 
>> confirmed clear,
>> + *       the response code is set to AP_RESPONSE_BUSY.
>> + */
>> +static struct ap_queue_status vfio_ap_irq_disable(struct 
>> vfio_ap_queue *q,
>> +                          bool must_unpin)
>>   {
>>       union ap_qirq_ctrl aqic_gisa = { .value = 0 };
>>       struct ap_queue_status status;
>> @@ -318,7 +355,11 @@ static struct ap_queue_status 
>> vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>           switch (status.response_code) {
>>           case AP_RESPONSE_OTHERWISE_CHANGED:
>>           case AP_RESPONSE_NORMAL:
>> -            vfio_ap_wait_for_irqclear(q->apqn);
>> +            if (!vfio_ap_wait_for_irqclear(q->apqn)) {
>> +                /* IRQ disable could not be confirmed */
>> +                status.response_code = AP_RESPONSE_BUSY;
> 
> I think if AP_RESPONSE_NORMAL was returned but the
> vfio_ap_wait_for_irqclear() timed out, it would make
> more sense to return AP_RESPONSE_OTHERWISE_CHANGED for
> two reasons:
> 1. We know that the disable was issued, so we end up here
>     because vfio_ap_wait_for_irqclear() timed out without
>     verifying the status.irq_enabled is cleared. I think it
>     makes more sense to indicate interrupt control is already
>     set as requested or the async portion of a previous
>     request has not completed. In the former case, interrupts
>     may actually get disabled by our AQIC call or a reset
>     if the TAPQ was rejected due to AP_RESPONSE_RESET_IN_PROGRESS.
>     In either case, the guest can decide what to do and may
>     itself check the status.irq_enabled bit.
> 2. Some AP models do not produce cc=3 response-code 05.
> 
> 
> With this change (unless you disagree),
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
>

Ok, so, this is a little more complicated, now that' I'm looking into 
it. There are really two cases (ignoring default: which is a bug 
catcher) where we can return false from wait_for_irqclear(). 1. tapq 
BUSY timeout. That case is handled correctly by the code today. 2. tapq 
indicates the interrupt bit never actually gets disabled. This would be 
correctly handled by returning AP_RESPONSE_OTHERWISE_CHANGED, but then 
the busy case would be wrong.

The best way forward is to handle both cases correctly, but that 
requires more plumbing. I'd like to research the possibility of 
reflecting the last tapq status from wait_for_irqclear() to the guest, 
including the bits, not just the response code. But this is turning into 
a biger rabbit hole than this commit should hold. My suggestion is to 
stick with a BUSY response (or OTHERWISE_CHANGED if you feel it's more 
appropriate) for both cases, and handle a more elegant fix as a followup.

