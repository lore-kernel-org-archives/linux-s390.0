Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822508;
	b=OfSNHCg45eXm7Qc5sKm1j4vWc0oKDcT+bMo1copo0ZEPOSuXUxTkTWLzeEuzEHuS1tDA
	 aEzJky2nODGhlVU4g2WwyAi1hcpl8mfqaaiodfrq8ZaaVoTW7BTIzdtmIPb6xOKsPx8Wz
	 EjqG8NLVSc/OUbfhWTYH/T+6l8338VMFU79MrVneC9HhESkvYW51XGrQc5DV/cd6qVFXc
	 vVIukI8f+C7mUnX0bZ320RGxnSGesvSCqUdIFvD9g0kWCARIfUsnM2S+KR4vorRwxL9CY
	 N6SBbV20rRXRbGtOvoXRldXWJ1hRrf8b9b2QIhkg3QiJ3IawnSA488ykqIxiv0Ma0PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j0/VJRljFzVEuo65NI0RModRgPlTHhetS/krtZjo62I=;
	b=tZsBzFxBP6Sk+XPEX5BxhyK0cezc0lhfG/0gJbCGBYDRAYICEHv+gK1AipYabKgWH8lY
	 dl4R2Svlz2yyKKxBp1fjbkZQ0lqo9bqv7N3GRG3Q9IIB1AeGodPj6Vt5Ezas4jDNqZEB+
	 7H+P4+IXP1lGm3cGRJLex+nb7AQugc0FWkUQDDCqN6lChDAS/Slh+NpWVRAa5987vp6zC
	 2MYqp4Fx6VRnWGGlc2cVIjnRUb8mWXmUfz+w92VWbK3D5dYBdA+byW5jOEaG+ji7AcThM
	 TNLn1R4NcH4xU+jGjg20iriUk5rM7+Rux1u/tmVTee/Sv6dR8KgYLkcKo7bq185iGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DYZXNibJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95A606A339;
	Wed,  9 Dec 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB95A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DYZXNibJ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AU9gr1844345;
	Wed, 9 Dec 2026 13:21:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=j0/VJR
	ljFzVEuo65NI0RModRgPlTHhetS/krtZjo62I=; b=DYZXNibJ9/lIwRj4EiUdY3
	xUtasjSnIiIBeUNvejclga95rnSZDtBLNLVRS6dEE5RntsK8Q3vFYJtgVPJiir2z
	QruqD5MMvj0hScZNa0z7mDGwcUloeixtq0i+p8EWl5B0L7oYjLfX6D2GkodzvwPb
	lCW/XC3aF2eX2ynvRptRfrGudWImlB8CFDATC4qSAkjCheYbjD6khRKhb378v/uz
	ebHx82vdCu4BgNTYb6YqmoU2bTD8M2y3b+1q+qgmAK7wWP/Nso4ytFrmjHmCjs2K
	db1Et4K/LmuOvgQZ4jJ2N6UmHasREp1qB0xdNeIq41hbfQ/zKaRjhsIv/5+RC6yQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qusp4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:21:46 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYH9I1284973;
	Wed, 9 Dec 2026 13:21:45 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjn232-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:21:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9DLilg31982124
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:21:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E236C5803F;
	Wed,  9 Dec 2026 13:21:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E5055806C;
	Wed,  9 Dec 2026 13:21:43 +0000 (GMT)
Received: from [9.61.24.183] (unknown [9.61.24.183])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 13:21:43 +0000 (GMT)
Message-ID: <3208745c-d011-43e8-aeba-1f507611c1cc@linux.ibm.com>
Date: Wed, 9 Dec 2026 08:21:42 -0500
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
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-5-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-5-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: MuhjTptj-i8HBDw6kTcsp8Ne9zOZM2RG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfXwx6QmmAWboCf
 q1CL/Okv3TgWJXLpjdzqzmQZmwm6vcRKjJ3GjOW6Wa88xhhJz+Ae43T1DimKpikUYp3ohqrV6CU
 yDqF4MKcepvXWzquC0U+ny2yephKonsqi6P9I3dgLZ5QLE7+m7U9BBWGyo19FkXJv/El+qSRPTI
 J10T3ut7++bVuLrJGJ0xQRqwI3FvQuDPuHvIdcHUh9AapU7POeRdVWRsDXV7RCY2oZ1OVCtGB/N
 b0kssz4gE7IAjSacKqrZPF+8pRzGBCzfOMKbpXtkCOWVt0SPTSe/gS66UwCLaQGKdqod6D6gNUZ
 E7VqaVUBrPKE6GZAcFeEx7AUOmz4YVYsMa23X7wjLBJq3dGRQiGTYVh3f7WMljS6l3uIAs6q1cX
 xMJ9x2BqImQZBLsgzvecVEplvEnmD+8Hh6eVKM9QiBqTZ7LPEKXfaI0MQDYoZEbHU1BoGGCcsk6
 msVj39XbXxU48CVzhGg==
X-Proofpoint-ORIG-GUID: MuhjTptj-i8HBDw6kTcsp8Ne9zOZM2RG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX9GGLHZKO/mtj
 Xt4RK8Wu19a9UVK1ZTzkHJY/iT96tiH1ZrowOTt95UA6ax5PV69WQrTicqzOS437Ovsj4ztChYw
 +Jy/UyCA5o7E511CJLZfvCSMpk1xhN8=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1955ea cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=tLxck8NJIiettA2hbk0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090048



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> When a queue reset times out or returns an unrecognized TAPQ or ZAPQ
> response, the hardware may still write to the NIB. Previous behavior
> left the NIB pinned in VFIO to protect the page, but VFIO requires
> drivers to unpin on a DMA unmap callback. The pin is also orphaned when
> the queue is freed. A later VFIO_IOMMU_UNMAP_DMA of that range then makes
> type1 loop until BUG_ON(++retries > 10), which panics the host if
> panic_on_oops is set or hangs the container otherwise.
> 
> Take a reference of our own on the NIB page before unpinning it from
> VFIO, and never drop it. VFIO gets its unpin, and the page cannot be
> freed and reused while the hardware might still write to it. The cost is a
> leaked page (the whole folio if the page is part of a large one) per
> distinct NIB on an unconfirmed reset.
> 
> Use this in apq_reset_check() for the timeout and invalid-TAPQ-response
> cases that previously skipped the free. Also use it in
> vfio_ap_mdev_reset_queue() for an invalid ZAPQ response. That case queues
> no reset work and previously left the NIB pinned, so the pin was orphaned
> when vfio_ap_mdev_remove_queue() freed the queue.
> 
> Also use it in vfio_ap_irq_disable() when AQIC still returns BUSY or
> RESET_IN_PROGRESS after the last retry, but only when called from
> unmap_iova(). That path used to free the resources, including the unpin,
> even though interruption may still be enabled, and it cannot return busy
> because VFIO requires the unpin.
> 
> Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
> guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
> PQAP(ZAPQ) without interception, so it could keep the queue busy or
> resetting across the retries and repeat this to leak host memory, since the
> leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep the
> pin and the saved NIB state and return the busy status so the guest can
> retry. The resources are released later by the reset, unassign and remove
> paths, or when the guest enables the interrupt again.
> 
> Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
> Cc: stable@vger.kernel.org # 6.6.x
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> ---
>   drivers/s390/crypto/vfio_ap_ops.c     | 58 ++++++++++++++++++++++-----
>   drivers/s390/crypto/vfio_ap_private.h |  2 +
>   2 files changed, 51 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index 39bf15480437..aac457eb5256 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -272,7 +272,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>    *
>    * Unregisters the ISC in the GIB when the saved ISC not invalid.
>    * Unpins the guest's page holding the NIB when it exists.
> - * Resets the saved_iova and saved_isc to invalid values.
> + * Resets saved_iova, saved_isc, saved_page.
>    */
>   static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>   {
> @@ -286,12 +286,38 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>   	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>   		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>   		q->saved_iova = 0;
> +		q->saved_page = NULL;
>   	}
>   }
>   
> +/**
> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue that may
> + *				 still be able to store to the NIB
> + * @q: The vfio_ap_queue
> + *
> + * VFIO requires the driver to unpin pages when it is told to invalidate a DMA
> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference of our
> + * own on the page before it is unpinned and never drop it. The page can then
> + * not be freed and reused for something else while the queue may still write
> + * to it. This leaks the page (the whole folio if it is a large one).
> + */
> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
> +{
> +	if (q->saved_page) {
> +		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it\n",
> +				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
> +		get_page(q->saved_page);
> +		q->saved_page = NULL;
> +	}
> +	vfio_ap_free_aqic_resources(q);
> +}
> +
>   /**
>    * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
>    * @q: The vfio_ap_queue
> + * @must_unpin: true if the NIB page must be released even if the interrupt
> + *		could not be disabled (DMA unmap), false if the caller can
> + *		retry (guest PQAP(AQIC)).
>    *
>    * Uses ap_aqic to disable the interruption and in case of success, reset
>    * in progress or IRQ disable command already proceeded: calls
> @@ -300,14 +326,19 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>    * with the AP interrupt handling.
>    *
>    * In the case the AP is busy, or a reset is in progress,
> - * retries after 20ms, up to 5 times.
> + * retries after 20ms, up to 5 times. If the queue is still busy or resetting
> + * after the last retry, the interrupt may still be enabled. If @must_unpin is
> + * set, the NIB page is leaked by vfio_ap_leak_aqic_resources() instead of being
> + * released. Otherwise the resources are kept and the busy status is returned so
> + * that the guest can retry; this keeps a guest from leaking host memory.
>    *
>    * Returns if ap_aqic function failed with invalid, deconfigured or
>    * checkstopped AP.
>    *
>    * Return: &struct ap_queue_status
>    */
> -static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
> +static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q,
> +						  bool must_unpin)

In vfio_ap_irq_disable(), if ap_aqic() returns AP_RESPONSE_NORMAL or 
AP_RESPONSE_OTHERWISE_CHANGED, it calls
vfio_ap_wait_for_irqclear(q->apqn) and then unconditionally jumps to
end_free; however, vfio_ap_wait_for_irqclear() returns void. If it times
out after 5 retries waiting for irq_enabled to clear,
vfio_ap_irq_disable() still executes goto end_free, which calls 
vfio_ap_free_aqic_resources(q).

vfio_ap_wait_for_irqclear() needs to return a status code (e.g., 0 on 
confirmed clear, negative on timeout/error). On timeout, it must leak 
the AQIC resources if must_unpin is true, or retain resources and return
busy if must_unpin is false.

>   {
>   	union ap_qirq_ctrl aqic_gisa = { .value = 0 };
>   	struct ap_queue_status status;
> @@ -338,6 +369,9 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>   
>   	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>   		  status.response_code);
> +	if (must_unpin)
> +		vfio_ap_leak_aqic_resources(q);
> +	return status;
>   end_free:
>   	vfio_ap_free_aqic_resources(q);
>   	return status;
> @@ -493,6 +527,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
>   		/* See if we did clear older IRQ configuration */
>   		vfio_ap_free_aqic_resources(q);
>   		q->saved_iova = nib;
> +		q->saved_page = h_page;
>   		q->saved_isc = isc;
>   		break;
>   	case AP_RESPONSE_OTHERWISE_CHANGED:
> @@ -641,7 +676,7 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
>   	if ((status >> (63 - 16)) & 0x01)
>   		qstatus = vfio_ap_irq_enable(q, status & 0x07, vcpu);
>   	else
> -		qstatus = vfio_ap_irq_disable(q);
> +		qstatus = vfio_ap_irq_disable(q, false);
>   
>   out_unlock:
>   	memcpy(&vcpu->run->s.regs.gprs[1], &qstatus, sizeof(qstatus));
> @@ -1874,7 +1909,7 @@ static void unmap_iova(struct ap_matrix_mdev *matrix_mdev, u64 iova, u64 length)
>   
>   	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
>   		if (q->saved_iova >= iova && q->saved_iova < iova + length)
> -			vfio_ap_irq_disable(q);
> +			vfio_ap_irq_disable(q, true);
>   	}
>   }
>   
> @@ -1986,15 +2021,17 @@ static void apq_reset_check(struct work_struct *reset_work)
>   		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>   			/*
>   			 * Reset timed out. The queue could still be active so
> -			 * leak AQIC resources rather than risk wild DMA write.
> +			 * leak the NIB page rather than risk a write to memory
> +			 * that has been reused.
>   			 */
> -			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x\n",
>   					    AP_QID_CARD(q->apqn),
>   					    AP_QID_QUEUE(q->apqn));
>   			memcpy(&q->reset_status, &status, sizeof(status));
>   			if (!q->reset_status.response_code)
>   				/* Record BUSY status so queue is not passable. */
>   				q->reset_status.response_code = AP_RESPONSE_BUSY;
> +			vfio_ap_leak_aqic_resources(q);
>   			return;
>   		}
>   		msleep(AP_RESET_INTERVAL);
> @@ -2004,11 +2041,12 @@ static void apq_reset_check(struct work_struct *reset_work)
>   		if (ret == -EIO) {
>   			/*
>   			 * Invalid TAPQ response code. It is unknown whether the
> -			 * queue can still write to the NIB, so leak the AQIC
> -			 * resources rather than let the NIB page be reused.
> +			 * queue can still write to the NIB, so leak the NIB page
> +			 * rather than let it be reused.
>   			 * Record the status so the queue is not passable.
>   			 */
>   			memcpy(&q->reset_status, &status, sizeof(status));
> +			vfio_ap_leak_aqic_resources(q);
>   			return;
>   		}
>   		if (ret == -ENODEV) {
> @@ -2068,6 +2106,8 @@ static void vfio_ap_mdev_reset_queue(struct vfio_ap_queue *q)
>   		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
>   		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
>   		     status.response_code);
> +		/* Unknown whether queue was reset, it may still write the NIB */
> +		vfio_ap_leak_aqic_resources(q);
>   	}
>   }
>   
> diff --git a/drivers/s390/crypto/vfio_ap_private.h b/drivers/s390/crypto/vfio_ap_private.h
> index 9bff666b0b35..cd8fc1fba151 100644
> --- a/drivers/s390/crypto/vfio_ap_private.h
> +++ b/drivers/s390/crypto/vfio_ap_private.h
> @@ -132,6 +132,7 @@ struct ap_matrix_mdev {
>    *			  vfio_ap device driver
>    * @matrix_mdev: the matrix mediated device
>    * @saved_iova: the notification indicator byte (nib) address
> + * @saved_page: the host page holding the nib while it is pinned by VFIO
>    * @apqn: the APQN of the AP queue device
>    * @saved_isc: the guest ISC registered with the GIB interface
>    * @mdev_qnode: allows the vfio_ap_queue struct to be added to a hashtable
> @@ -143,6 +144,7 @@ struct ap_matrix_mdev {
>   struct vfio_ap_queue {
>   	struct ap_matrix_mdev *matrix_mdev;
>   	dma_addr_t saved_iova;
> +	struct page *saved_page;
>   	int	apqn;
>   #define VFIO_AP_ISC_INVALID 0xff
>   	unsigned char saved_isc;

