Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257445;
	b=3ULZ7bztb5g7UgNfqIWkNjYy9v8XZlFXTbiKIKqSeumBbM9T6BRpNNmVWmx+lRJ/6EQ8
	 DTEqLFdKRkj4hAHFL0843R2CNWjxjmQBHqx9uri+6WxvVGEMc3g4Egey8MNdXsNp63unc
	 FHpvxIGejsoqRxqJ0o4oXD9Y1KzoZiVVCeIE+2IpvPx6fBRjK29+Ocm4dfWxT4KErjkCP
	 ruhfSXB/j0SQn4UBijp1C2ZgYqHLK4uqYBClwH2n2hFUUP7yoSs3BB38AYyiZU0dXMxw7
	 DF1wIL8QdB56dUze+iyeINNYyY2DVibdsYhmjMsSSpnRLTmV0NscHgx+2lF1BsF6ARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=32CoLgibyAzIehyoMxjpqu5VaMk6NsrIR+RHwWwLkU0=;
	b=XGF0V7cAbbtgfEAbR/6Qgi3Hcme1hr3AFRNJK3RDu6otasWw/9oB/byeaCscdK4g6Mfe
	 HvbfrBZSte3ib3mtsUv2LJk56cHDqMgg5E4hZo+aOmDR0fNwH3oO4YMB7+Z0QsbWY4vCT
	 BuETMoHZOiRZ+5Y67WHKzbJxdQygDPGuGOEeM5Je8N2iBtUrrpuy0XHPOXqONHu02r4tR
	 MpInL8rUna0JpEkvIWJKncdkqkeLPwbOgtRqraoXTjhJDK28zsAJAvzx2vMczZZeZ26d6
	 hgxI8Mh/dHIGbjdKQTy9fH80F4/ptMwj2ZxWLebcvyMrc9TwtxYsu1PTyHVxtx28hvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rIRGUhnK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DDB606A31D;
	Mon, 14 Dec 2026 14:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rIRGUhnK
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0OMN540906;
	Mon, 14 Dec 2026 14:10:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=32CoLg
	ibyAzIehyoMxjpqu5VaMk6NsrIR+RHwWwLkU0=; b=rIRGUhnKJUWQwegftKfkvJ
	Fyq3uPQ9LuRrv6FkPlw5g9btt/qkk7YqifFrrun0hYzl0gfUSVLULe0vm5mX53jI
	pOrGH8HtoXpxR2CKJichyhTiKs/shEkEAkYHpSu56mI9kjkCrESMUsZoPLOIlh6p
	uM8cxac6g2BQIMaohhK8WesuH8CTfW0ZmCWFfsDYiuoTmsLwvokJ32cn39fglSld
	cy7gEKBgkKkrVmiyTdrUINV4qwsyF0LRigmOZzonr4XvrRSBSEaJZQZ2Nj9rP/sb
	mY1sztx3+OjuZZl9gNLDZOmF1rIhDMZQ5yDbs5t3BIwcomAgwN3VWiHFUyjjUpWA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfh3t4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:10:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnPfB244675;
	Mon, 14 Dec 2026 14:10:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvd89j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:10:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEEAgv024707792
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 14:10:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1417E58060;
	Mon, 14 Dec 2026 14:10:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4AE315803F;
	Mon, 14 Dec 2026 14:10:41 +0000 (GMT)
Received: from [9.61.99.47] (unknown [9.61.99.47])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 14:10:41 +0000 (GMT)
Message-ID: <4cfa261f-e8ee-4805-ac5c-5d8a871d2264@linux.ibm.com>
Date: Mon, 14 Dec 2026 09:10:40 -0500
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
Subject: Re: [PATCH v3 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-4-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261211183954.526982-4-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: pBLWCI6zxtsZYuuCykO1okr4T0VZRNis
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXwN+y03xLVs5p
 ktP1mPzyXDZhzrkBeUEx1SDYQsAAJKqwYUIsktpGbmW1lsYakKasFkyzIo+dRUea9X9Ph1huGGC
 dcfMPndKb2rVlzqfBbpGFL+kBkcQ7NM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX+AeH48avCkLV
 19eo05dOU6eZfBvg+/nMHzAati6JugZp5QRUR9aDc6o9b/oVPJdMFMzS5ClSHNjT01DuQIr2oXg
 Q7PLdb2TXhbXnguUNGgh+OyewHSWQnh1Nga5eUtfzZa+BEqksQ4q4+8uU/ZV6IotvuY1YOEHFFu
 d2aXV1w/oELcN5iqOjWpKjU29WZM62DeH8eOjKWhmlQCF92oyp33DIKbKYL3d6UC07WXErgTkup
 ZowtxnyqyDbHO2+wNkUrXLNMZAXyCUzCOJSNP8Edy8kNLs9wIUqPjmhEqX9lbZULoK0MHLGHswB
 i0UwOIbbM/WAwAn/71gFk62c17opq+p1xwJwDWjhka6gPUIoQY6Wgmthm3QMJPC9ZfmqFVL7xkq
 EbIE3rZCom69Dv6mpeI8dWGe5ahKI9Ug+YAhJoES23gah1V/XirYUallT+hT+awzOV9Hekzg52i
 dpCapJ7Bpled+93N4pw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1ff8e3 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NDCxoVt-CMrSplM5fGIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: pBLWCI6zxtsZYuuCykO1okr4T0VZRNis
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140055



On 12/11/26 1:39 PM, Jason J. Herne wrote:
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
> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 46 +++++++++++++++++++++++--------
>   1 file changed, 34 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index dfb3928d4dc2..14c2d630d593 100644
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
> @@ -2002,6 +2003,30 @@ static void apq_reset_check(struct work_struct *reset_work)
>   			vfio_ap_free_aqic_resources(q);
>   			return;
>   		}
> +		if (ret == 0 &&
> +		    q->reset_status.response_code != AP_RESPONSE_RESET_IN_PROGRESS &&
> +		    q->reset_status.response_code != AP_RESPONSE_BUSY &&
> +		    q->reset_status.response_code != AP_RESPONSE_STATE_CHANGE_IN_PROGRESS) {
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
> @@ -2009,19 +2034,16 @@ static void apq_reset_check(struct work_struct *reset_work)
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
> +		 * Because ret is now 0, that means whatever condition was
> +		 * blocking our last zapq has cleared, and we're free to try again.

I had to spend a little time thinking about this to understand how/why
we ended up here. The reason is because the previous (original?) ZAPQ
was rejected due to the queue being busy processing another reset (could
have been a RAPQ so another reset is necessary), busy with something
else or because an async response code needs to be cleared (-EAGAIN).
Maybe something like this?

"ret == -EAGAIN, or ret == 0 and our previous ZAPQ was rejected because
  the queue was busy and is now available."

or

"The previous ZAPQ was rejected with an asynchronous response code
  that needs to be cleared or because the queue was busy an is now
  available"

or

Whatever you feel is more descriptive of why the ZAPQ is necessary here.

Other than that:
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

> +		 */
> +		status = ap_zapq(q->apqn, 0);
> +		memcpy(&q->reset_status, &status, sizeof(status));
>   	}
>   }
>   

