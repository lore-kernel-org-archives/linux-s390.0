Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882778;
	b=WbqboQRwTolst3iNetYoXWDu61EOu7IZmkbsTSVfm1kQIkaVoOiTpaJcJeLsHsDXd+L+
	 fQQnJdCUCAb7i3U/TcLQhTOam5RNjeYfbQFH+V4048O+pPWHSkTC2305mNeLBzSTLLMyW
	 VGrIMGomFFDOmTr01UoVd4TegY7WJBtEHIcRFS5+nbwacty1tB4cwlccGzssDsvZ3Dc9S
	 OcqG/QAvHaNn3ouaAu9/DGXAA5eX9EoM+xqyHuLasx8kHVWgyLv3/ttW+AKI7d3q8Z0jz
	 JC9eqfcDrcrom+WIsnO6rSMMnt9FcItOZrF6Q+28Fg9SMD53PpcdTONXJJhl5hfsZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VcEPYh4m3HLj487R7lkhmtE7uG4vWbDILGPCYSUOaQg=;
	b=PUlaNYCpkpk8sPNJUgBf5LXIA+kSbVbyTroqKeX0OcT7Xh7TQSPWgM5Bf9ODhuV/95OT
	 vrzTYUnM05mQ8k40csNIATBpgqXTUaVtrcBVKBB9E0rOtDURDqsA0hMdFu8+wOIUc9wMP
	 VuDXLWe4FGSnMdmoTUvazQY69OdB3jIjfjiqPgTNB4bXAVxFLKOrz9Gnam5AB2f2sdMW+
	 mlUvuPKnfrds1a7yYr/ERcz4U5e7Nkj0ZJbq8H5WX0gW4x7PMwfQxMZHbZ/LS8yWBB96B
	 L5D25D+LR/2Pe8/V8qbUhQPgyWYqsaIXJVZ2UhAoYE2QUc9rlhDoIVMq7+h7wuLrcug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uxsdtosm;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1564606A330;
	Mon, 21 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1564606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uxsdtosm
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUIx41980859;
	Mon, 21 Dec 2026 19:52:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VcEPYh
	4m3HLj487R7lkhmtE7uG4vWbDILGPCYSUOaQg=; b=UxsdtosmWv2/piAtftZTwv
	PbX+/EmYBzSirEOsI+e74a44DBbGRkjJaUrYJrMdkfdpYSanHrxm2aRnz/lYMTtM
	/bzKQPLPGlpP+Hxk4xklCbhj3WDQy8cRUuYdC0tvGVmsYGCxKUf0bW8/VLs7Qxp6
	bRN17VFb99+rSWTKNKbQHRe+WTdCRSL9D1Xr0xjsNPaGA3KabjOFPoOQNmfS0EXd
	2k/v52D9pQ8Zd8VVNJyYlyVNXwDTvf7MvdLnLO9ZRHvgJiv/3Ii3k+uzcr4ZAwZA
	MLtrV0Xhph51b3aA/iBVrvjaQMzg4Xba4G/qaBlQA+51BRMC3PMsLZhxREso2BiA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmka95u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:52:56 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnK6Y1190042;
	Mon, 21 Dec 2026 19:52:56 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jx5j4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:52:56 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJqsAR30606010
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:52:54 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C5D7258053;
	Mon, 21 Dec 2026 19:52:54 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85F7558043;
	Mon, 21 Dec 2026 19:52:53 +0000 (GMT)
Received: from [9.61.137.152] (unknown [9.61.137.152])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:52:53 +0000 (GMT)
Message-ID: <c620668f-e328-4251-a850-d38a38319cd7@linux.ibm.com>
Date: Mon, 21 Dec 2026 14:51:22 -0500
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
Subject: Re: [PATCH v4 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-4-jjherne@linux.ibm.com>
 <b720a558-222a-4b10-9c3e-697825f8a614@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <b720a558-222a-4b10-9c3e-697825f8a614@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: x8zpksSmSWA3KeBc-OCX4YpDmPpCT67V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX9rXPJMctLEGU
 DcAKpdE+/2Hxt2hyevy34+kzuYEVYnDnajEJmRJuvU197/9bRuvknDPYmjGfy9Gbe+t6iWLeOgC
 2wPVHqjH4KAQGhOwUsI5MRcQQeFTNeQ=
X-Proofpoint-ORIG-GUID: x8zpksSmSWA3KeBc-OCX4YpDmPpCT67V
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b298398 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=fKQvNrFTXPoFMcJaDMcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX9MUYrXH+QFhi
 atolv0rul5bzbKgxH3yjrDlIddb5a8K6IdAuS7QKb4k/CQ9kGGIBLd/+Vx7kRcQphRv+1D96eSG
 fQeY+GX53kRmSSdXzOK7kHUyr7FiGg+VJqfI2vK+lo3fmmg9cOA1/EyiIDUPLoQUM7F6hzIE6QX
 FWfkTcwsIQWkBmQpEY/JnHZNys6rJraTOAQEDYjaI+YGQFW9K4Oz1pG2x5dXWlyew3SpFMri7+1
 SFAM/kPLxtRyqQtuLSRVClXPwFUbh2iUBRxD8NhCmp4lK7e2alMwNVVVWBH6xoyZ+yGBAnZHM2n
 TwdbBjkds50pjMANo5KEwzbL9X+vTsxZjG1d2o4WqI8aQrChQeWa2MASGzNL3Lnl7H5px1OPYDT
 sxjGkQ4K97IKRW1F6Psdyl186aXQNqbu2FrTTogX7HOjKddEipwQKeDHUXH0gPhW4gRJ/ol/CVY
 ytscSeCurq+fTGBLLMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045



On 12/21/26 12:16 PM, Anthony Krowiak wrote:
> 
> 
> On 12/21/26 9:13 AM, Jason J. Herne wrote:
>> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
>> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
>> reset to complete") removed the time limit, because the architecture
>> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing 
>> the
>> AQIC resources could let a still-active queue write to a reused NIB page.
>>
>> That left the loop with no exit if the reset never completes. This can
>> happen when TAPQ keeps returning a busy/reset-in-progress response, or
>> when the ZAPQ is repeatedly rejected with reset-in-progress or
>> state-change-in-progress (or the queue keeps reporting an asynchronous
>> association failure) and is reissued on every pass. The work item then
>> spins forever, and anything that flushes it, such as
>> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
>> forever with it.
>>
>> Give up after 2 seconds. A timeout does not confirm the queue was
>> reset, so do not free the AQIC resources, which leaks the pinned NIB page
>> rather than risk a write to memory that has been reused.
>> Record the last TAPQ status in q->reset_status, substituting
>> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
>> considered passable and the reset callers report -EIO.
>>
>> This keeps the original safety property (never free resources for a queue
>> whose reset is unconfirmed) while removing the hang.
>>
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> 
> 
> I noted a very minor nit below, but you can keep this r-b.
> 
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 101 ++++++++++++++++++++----------
>>   1 file changed, 68 insertions(+), 33 deletions(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index dfb3928d4dc2..f4cd58be0368 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -31,6 +31,7 @@
>>   #define AP_QUEUE_IN_USE "in use"
>>   #define AP_RESET_INTERVAL        20    /* Reset sleep interval 
>> (20ms)        */
>> +#define VFIOAP_RESET_TIMEOUT        2000    /* Max wait for reset to 
>> complete (2s)    */
>>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev 
>> *matrix_mdev);
>>   static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
>> @@ -1971,6 +1972,38 @@ static int apq_status_check(int apqn, struct 
>> ap_queue_status *status)
>>       }
>>   }
>> +/*
>> + * Record the status of a ZAPQ and act on it.
>> + *
>> + * Returns true if the ZAPQ was accepted (or is still pending) and 
>> the caller
>> + * must verify completion with TAPQ. Returns false if the outcome is 
>> final and
>> + * the AQIC resources have already been dealt with; q->reset_status 
>> holds the
>> + * ZAPQ status so the queue is not passable.
>> + */
>> +static bool vfio_ap_zapq_status_check(struct vfio_ap_queue *q,
>> +                      struct ap_queue_status status)
>> +{
>> +    memcpy(&q->reset_status, &status, sizeof(status));
>> +    switch (status.response_code) {
>> +    case AP_RESPONSE_NORMAL:
>> +    case AP_RESPONSE_RESET_IN_PROGRESS:
>> +    case AP_RESPONSE_BUSY:
>> +    case AP_RESPONSE_STATE_CHANGE_IN_PROGRESS:
>> +        return true;
>> +    case AP_RESPONSE_DECONFIGURED:
>> +    case AP_RESPONSE_CHECKSTOPPED:
>> +    case AP_RESPONSE_Q_NOT_AVAIL:
>> +        vfio_ap_free_aqic_resources(q);
>> +        return false;
>> +    default:
>> +        WARN(true,
>> +             "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
>> +             AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
>> +             status.response_code);
>> +        return false;
>> +    }
>> +}
>> +
>>   #define WAIT_MSG "Waited %dms for reset of queue %02x.%04x (%u, %u, 
>> %u)"
>>   static void apq_reset_check(struct work_struct *reset_work)
>> @@ -2002,6 +2035,28 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>               vfio_ap_free_aqic_resources(q);
>>               return;
>>           }
>> +        if (ret == 0 &&
>> +            q->reset_status.response_code == AP_RESPONSE_NORMAL) {
>> +            /* Tapq rc is 0, and the last zapq was accepted. */
>> +            memcpy(&q->reset_status, &status, sizeof(status));
>> +            if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> +                vfio_ap_free_aqic_resources(q);
>> +            return;
>> +        }
>> +        if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>> +            /*
>> +             * Reset timed out. The queue could still be active so
>> +             * leak AQIC resources rather than risk wild DMA write.
>> +             */
>> +            pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: 
>> leaking NIB page to prevent host crash\n",
>> +                        AP_QID_CARD(q->apqn),
>> +                        AP_QID_QUEUE(q->apqn));
>> +            memcpy(&q->reset_status, &status, sizeof(status));
>> +            if (!q->reset_status.response_code)
>> +                /* Record BUSY status so queue is not passable. */
>> +                q->reset_status.response_code = AP_RESPONSE_BUSY;
>> +            return;
>> +        }
>>           if (ret == -EBUSY) {
>>               pr_notice_ratelimited(WAIT_MSG, elapsed,
>>                             AP_QID_CARD(q->apqn),
>> @@ -2009,19 +2064,18 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>                             status.response_code,
>>                             status.queue_empty,
>>                             status.irq_enabled);
>> -        } else {
>> -            if (q->reset_status.response_code == 
>> AP_RESPONSE_RESET_IN_PROGRESS ||
>> -                q->reset_status.response_code == AP_RESPONSE_BUSY ||
>> -                q->reset_status.response_code == 
>> AP_RESPONSE_STATE_CHANGE_IN_PROGRESS ||
>> -                ret == -EAGAIN) {
>> -                status = ap_zapq(q->apqn, 0);
>> -                memcpy(&q->reset_status, &status, sizeof(status));
>> -                continue;
>> -            }
>> -            if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> -                vfio_ap_free_aqic_resources(q);
>> -            break;
>> +            continue;
>>           }
>> +
>> +        /*
>> +         * ret == -EAGAIN, or ret == 0 and our previous ZAPQ was 
>> rejected.
> 
> Nit, but the period ('.') should be a comma.
> 

Fixed in v5.
