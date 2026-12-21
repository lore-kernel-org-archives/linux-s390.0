Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873409;
	b=pRPFAX52CaquQovrA3IBuY6UgJ79VvZDtC+z3Lus5bXcX59x1KlimlAL9qbIaxL6tHST
	 NB+fcTvm4xq3i4MLNmuqyItcP2D4cxWpZjqVMFoeH+vSnadb8qhca5Y7BNh7RhdN4JQok
	 Pd+cfKpnQkLsKw2pfJ9fytnjMYP7rQiYYg7mLC3P4b68nQSpBcg409GEit0kxImoFXx4r
	 TFk4+R6vRjV3iuz0W1F1CJ9b4P8ZEhrlntcvjkac0NRwZPKKaZROHHhRwpo7TFVe11gva
	 GqC9wkiM7mpORvxYmRzoLnHNEsCZajMf7HgfKLxVSYuUqL6LTB6b2fOvbM9pKorz5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o2CFIi1+6pWUnqcmYGeN+fq+FXLn88otafJPErX22FU=;
	b=KAs/WVJz/9YUVdKTjOec/iF2a77u48wgaL1lQBfO6cidX8ADLBIbraMxFqZWHXJguDnQ
	 yg3bWTUJMpKM3GC7+09139KRXaS8NJ+OW88/I0+8vQ6MWxERmnDoGRTRjW6peaBHgPEI1
	 6Amr+39WVQ0fFxKEi/hO8virN3FfOA6GE6It3RrFzPyqc1VD2xrK0NmLyonFxM7a15gbm
	 tL5X8Wri25rwKhKHY1KidlLX01/uabSAaNRqmnPrEk+bYPcEa06vP4vx5TsVsKIPG+tJX
	 OAVCuJowJG563vbEtdOnhPv7yhPaHllX7UTYiF2SLwZQD80mGkviRLiw8Jy+GhNoi3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXtHswWi;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4554607B8EF;
	Mon, 21 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4554607B8EF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXtHswWi
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUKs21952753;
	Mon, 21 Dec 2026 17:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=o2CFIi
	1+6pWUnqcmYGeN+fq+FXLn88otafJPErX22FU=; b=lXtHswWihfxXr/y6ybzDtH
	qgmnPa4tCcN+I2CpNq2mFGXiE8dkfkRSmtqJYSyNkVaMdhf948hz708SUyXvIpHf
	rUqMPyKRwucFSgWU8ezHzymv/Im10ZMOa8OOfNilnyioPCk6avsi61v3Q34FTIFB
	OjVY69kLNN6lTNGGB+H+aLu6RssX//xlD3pVCkcoTqex83+QQYoMEF/MxVrqgrI9
	TLmmrhSj0NRiYC2etw34nP/LgCaH0wSInrtg8ZI2BR3VpJl3fsRguql4omLo9UL9
	3Y3vPlzddTyCA5EI9rpDowJyML2u3zYOTPvIXEtJQz7m1Z2+MBhsRAEaLAsUsY6g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkussvhg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:16:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYK87912261;
	Mon, 21 Dec 2026 17:16:46 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jwqsk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:16:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHGjs030016148
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:16:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 26BBC58059;
	Mon, 21 Dec 2026 17:16:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 28FAC5805D;
	Mon, 21 Dec 2026 17:16:44 +0000 (GMT)
Received: from [9.61.7.166] (unknown [9.61.7.166])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:16:44 +0000 (GMT)
Message-ID: <b720a558-222a-4b10-9c3e-697825f8a614@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:16:43 -0500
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
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-4-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261221141358.48320-4-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX1Gryw62dCcy3
 rxZt0o2rHNr8eUPibRxFvAkuOODAcB74MqrpEEUxwsgQhy3cUamDo7tGrxaDELn9YEz8lT5UDa9
 Bfy1CGzNTLRJiqUyKNWpOK+gWRaRQA+Jod/XuoZC0zVfGHSGRr3XCHxq+/ls7nbUslnIhyN/W1/
 q10YeUavIT/PWGt22Vn89c0ImtjXw7dO7oMFr3NnVMaNwqj5s1LjrmmdxJkuJCDv6wTp4ToaN2Y
 UESOdrDnjOBtIUfe1oeZCyEpE5rlvv8ogToMIkfZcxlX8nXtgjr+W7UyFmk/E3sQSAEzEsJ8JRF
 tSd3J361qHz268Ude5YXr7nvCrOKiMNxzBLJHDfp0YfAyknPru16HBMHCEavgKFREGkerf0gt4B
 qByXSv2j/zksKpl7VP4UKOMj9OWCDr+Dylil95F8dvpPxlHdecYftex/MER5/owEsV87ydoOJ+i
 mrqpGabfVFFqxzohUeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8/4pXvsCL7di
 +U4ZWva+UvE6+7B57VzGKEisvY5nw3LMMpSqMaNsiEJhWmcj/Ji8Yf43uvV9OEulKvrUG4+/g4g
 gC2Dgw5abpNpG8rhEcG7/TXUH5EUN9E=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b295eff cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=jvpX7fTEboATWXrxduAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: adaszEpzaA97JmkKzAJtx6SRs9lijqza
X-Proofpoint-GUID: adaszEpzaA97JmkKzAJtx6SRs9lijqza
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041



On 12/21/26 9:13 AM, Jason J. Herne wrote:
> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
> reset to complete") removed the time limit, because the architecture
> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing the
> AQIC resources could let a still-active queue write to a reused NIB page.
> 
> That left the loop with no exit if the reset never completes. This can
> happen when TAPQ keeps returning a busy/reset-in-progress response, or
> when the ZAPQ is repeatedly rejected with reset-in-progress or
> state-change-in-progress (or the queue keeps reporting an asynchronous
> association failure) and is reissued on every pass. The work item then
> spins forever, and anything that flushes it, such as
> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
> forever with it.
> 
> Give up after 2 seconds. A timeout does not confirm the queue was
> reset, so do not free the AQIC resources, which leaks the pinned NIB page
> rather than risk a write to memory that has been reused.
> Record the last TAPQ status in q->reset_status, substituting
> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
> considered passable and the reset callers report -EIO.
> 
> This keeps the original safety property (never free resources for a queue
> whose reset is unconfirmed) while removing the hang.
> 
> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>


I noted a very minor nit below, but you can keep this r-b.

> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 101 ++++++++++++++++++++----------
>   1 file changed, 68 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index dfb3928d4dc2..f4cd58be0368 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -31,6 +31,7 @@
>   #define AP_QUEUE_IN_USE "in use"
>   
>   #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
> +#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
>   
>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
>   static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
> @@ -1971,6 +1972,38 @@ static int apq_status_check(int apqn, struct ap_queue_status *status)
>   	}
>   }
>   
> +/*
> + * Record the status of a ZAPQ and act on it.
> + *
> + * Returns true if the ZAPQ was accepted (or is still pending) and the caller
> + * must verify completion with TAPQ. Returns false if the outcome is final and
> + * the AQIC resources have already been dealt with; q->reset_status holds the
> + * ZAPQ status so the queue is not passable.
> + */
> +static bool vfio_ap_zapq_status_check(struct vfio_ap_queue *q,
> +				      struct ap_queue_status status)
> +{
> +	memcpy(&q->reset_status, &status, sizeof(status));
> +	switch (status.response_code) {
> +	case AP_RESPONSE_NORMAL:
> +	case AP_RESPONSE_RESET_IN_PROGRESS:
> +	case AP_RESPONSE_BUSY:
> +	case AP_RESPONSE_STATE_CHANGE_IN_PROGRESS:
> +		return true;
> +	case AP_RESPONSE_DECONFIGURED:
> +	case AP_RESPONSE_CHECKSTOPPED:
> +	case AP_RESPONSE_Q_NOT_AVAIL:
> +		vfio_ap_free_aqic_resources(q);
> +		return false;
> +	default:
> +		WARN(true,
> +		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
> +		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
> +		     status.response_code);
> +		return false;
> +	}
> +}
> +
>   #define WAIT_MSG "Waited %dms for reset of queue %02x.%04x (%u, %u, %u)"
>   
>   static void apq_reset_check(struct work_struct *reset_work)
> @@ -2002,6 +2035,28 @@ static void apq_reset_check(struct work_struct *reset_work)
>   			vfio_ap_free_aqic_resources(q);
>   			return;
>   		}
> +		if (ret == 0 &&
> +		    q->reset_status.response_code == AP_RESPONSE_NORMAL) {
> +			/* Tapq rc is 0, and the last zapq was accepted. */
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (q->saved_isc != VFIO_AP_ISC_INVALID)
> +				vfio_ap_free_aqic_resources(q);
> +			return;
> +		}
> +		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
> +			/*
> +			 * Reset timed out. The queue could still be active so
> +			 * leak AQIC resources rather than risk wild DMA write.
> +			 */
> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
> +					    AP_QID_CARD(q->apqn),
> +					    AP_QID_QUEUE(q->apqn));
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (!q->reset_status.response_code)
> +				/* Record BUSY status so queue is not passable. */
> +				q->reset_status.response_code = AP_RESPONSE_BUSY;
> +			return;
> +		}
>   		if (ret == -EBUSY) {
>   			pr_notice_ratelimited(WAIT_MSG, elapsed,
>   					      AP_QID_CARD(q->apqn),
> @@ -2009,19 +2064,18 @@ static void apq_reset_check(struct work_struct *reset_work)
>   					      status.response_code,
>   					      status.queue_empty,
>   					      status.irq_enabled);
> -		} else {
> -			if (q->reset_status.response_code == AP_RESPONSE_RESET_IN_PROGRESS ||
> -			    q->reset_status.response_code == AP_RESPONSE_BUSY ||
> -			    q->reset_status.response_code == AP_RESPONSE_STATE_CHANGE_IN_PROGRESS ||
> -			    ret == -EAGAIN) {
> -				status = ap_zapq(q->apqn, 0);
> -				memcpy(&q->reset_status, &status, sizeof(status));
> -				continue;
> -			}
> -			if (q->saved_isc != VFIO_AP_ISC_INVALID)
> -				vfio_ap_free_aqic_resources(q);
> -			break;
> +			continue;
>   		}
> +
> +		/*
> +		 * ret == -EAGAIN, or ret == 0 and our previous ZAPQ was rejected.

Nit, but the period ('.') should be a comma.

> +		 * because the queue was busy and is now available. That means
> +		 * whatever condition was blocking our last zapq has cleared, and
> +		 * we're free to try again.
> +		 */
> +		status = ap_zapq(q->apqn, 0);
> +		if (!vfio_ap_zapq_status_check(q, status))
> +			return;
>   	}
>   }
>   
> @@ -2032,28 +2086,9 @@ static void vfio_ap_mdev_reset_queue(struct vfio_ap_queue *q)
>   	if (!q)
>   		return;
>   	status = ap_zapq(q->apqn, 0);
> -	memcpy(&q->reset_status, &status, sizeof(status));
> -	switch (status.response_code) {
> -	case AP_RESPONSE_NORMAL:
> -	case AP_RESPONSE_RESET_IN_PROGRESS:
> -	case AP_RESPONSE_BUSY:
> -	case AP_RESPONSE_STATE_CHANGE_IN_PROGRESS:
> -		/*
> -		 * Let's verify whether the ZAPQ completed successfully on a work queue.
> -		 */
> +	if (vfio_ap_zapq_status_check(q, status))
> +		/* Verify whether the ZAPQ completed successfully on a work queue. */
>   		queue_work(system_long_wq, &q->reset_work);
> -		break;
> -	case AP_RESPONSE_DECONFIGURED:
> -	case AP_RESPONSE_CHECKSTOPPED:
> -	case AP_RESPONSE_Q_NOT_AVAIL:
> -		vfio_ap_free_aqic_resources(q);
> -		break;
> -	default:
> -		WARN(true,
> -		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
> -		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
> -		     status.response_code);
> -	}
>   }
>   
>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev)

