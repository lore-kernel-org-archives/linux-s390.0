Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873346;
	b=YZhqeFS0Pma+uKVSZc7nWggWETK609QkAGLPZtbGM940IuO0ZM7oy6gdmk3SKuf1RJl0
	 KfyHRxgx6/8YPktdnH4hX1UCh7urFDxI6GB/z4+F4YDK9K6NlPD4/7x3ZGWRTE7YrP4iT
	 rjHSAl3IppDPSJFq+ulCTrKeIBm0QsPgDzJuI780sUOa8pSiNRtk8dUCnX9tN6GIUDwoF
	 e8gvqIDDeegUSoT0Dyz/QNTF8vPjWJsHZk7YmCVAPR/V+VqC/kHBBXx0lRjotGJMqu3J3
	 mYeOsc7zHDsKidng59t+xKbVbhUxS/qzucBWRfPp0z1s5KDeASNs2rF3O9MkLLnKf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B6yRZgLUQ7cYu+tlV4zPM+r2p01lNyA6AOrcfTje+70=;
	b=JUmc4d2ao242h5DlXzr5bAkdeb55HzvxGQpLJ3dtu7XFTyCHvochmMIPBkPMPhr1oV+F
	 XR9J4+LJDuifLL6sP0GW7u0XtOSCem47ozyTLrJj2F6D3aG1DoWWFIEolMemBeUVSkSph
	 u1AEfpLeai/R71CEyeYH6RHfmCCCbCjvh6uZXb53DZ9lDZnlZ98HAxIcSzLoAg69ffbSU
	 TixgYVO13tpgla8uGJqnLO2IeLGo1bbpWGgHHnHAn7R89lRm/Gb6FGHzwz38pisQJQPL/
	 R2MQgOI6iHre7aZIKlHppt+YUG25Jfj6j6kMRTl2NBHuQCKtQoKZ+doU06jBCMGVdVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BA0aBEfx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B35160A261A;
	Mon, 21 Dec 2026 17:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B35160A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BA0aBEfx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUYlG1981169;
	Mon, 21 Dec 2026 17:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=B6yRZg
	LUQ7cYu+tlV4zPM+r2p01lNyA6AOrcfTje+70=; b=BA0aBEfxBvTVEKe8uy3Ae1
	fVv5Ash/v7lTxJV5R04Mc+en/9noWyuPC08BUTqqJp1jzLzpISRmLVRz9ilqSh7F
	3lINljxg4+95jw1fgXQMB4lLJMzt2mTByo0joa1pHjzAhU9YI3ig4rGtrE3N5P12
	tuhzy8F1KY9a1VsDz2ajOce3AtuWfWQyVJKdFax+ORYLUdWKX6Mewnd+6WsU1cPB
	rf6pWQp0cBRiBGXg6+H5T0CdA/eHGfnIuhn1ZlW4m6sg9QlJ7jADHohACYmeS3R4
	AkdbdbWxT5MmvhOA/MODnGNGcABTLslijl72VhJKQgt6433/DObLYUfHaZ/K9P9g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk9s54-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:15:44 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYHS7911974;
	Mon, 21 Dec 2026 17:15:43 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jwqhy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:15:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHFg5o62718446
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:15:42 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4451558063;
	Mon, 21 Dec 2026 17:15:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 470C058058;
	Mon, 21 Dec 2026 17:15:41 +0000 (GMT)
Received: from [9.61.7.166] (unknown [9.61.7.166])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:15:41 +0000 (GMT)
Message-ID: <a30cfd01-a5e9-43e1-a0f7-50d396434839@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:15:40 -0500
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
Subject: Re: [PATCH v4 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-5-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261221141358.48320-5-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: UP277HUfFrb8JILdlGLQixDoWWhH2v3D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX2YC4OU+2a+gZ
 qLt9m8zuanAlf/1rbdsK+MX8U5ZwgXoHrzv55XG4e4G3+DlkPNHIStc4kNHtqfEeR/+CD3zXAbL
 kK8nldCMPOwow5heT0DSn/JE/pskPMQ=
X-Proofpoint-ORIG-GUID: UP277HUfFrb8JILdlGLQixDoWWhH2v3D
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b295ec0 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=ghLLZXqYut7JkC8pheQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXxNa49yUVH5WZ
 nhI8od+5hjYPwHftYZ9BGtIVmFLhNYlJFsiBeBRBkXTicySu9cGn8tAA2caF/D0OeEy52EquYjc
 96BetVP/yAh9t0CM0iEF+tv5BcRXlMAauKTLUBjeOsaLgSYbGskWpN6hQGytzfscNqyk8QZmgj9
 x/Y1xC9wBrmsrdacrUl2/ir8sCxHFtyXN4UVzJcg2FxIllVaNxJiebeBZeTlBgglkgyUc8iNq83
 i93nrLKPnvuBjggBhkzrzBj9EF2mmfbxp9QUM4u6NGLHU3gYRBtTzZArAdGXnucLMU5ij9o7oEX
 QyFMrrH6PDFMWcDjD4psYklq/HCJ/1z2QY/4TR4rD1oZEfKQtiESm6vigqHOWg3yK+oItmLjH35
 +i4A7NXQqDu1DGHNhZXToADqoJl6bGGvPt2ga26UVeMmmGcv77TbwFaEZuQp0SNppcUyWnhb+nY
 G5CibXlQ0zLIK4uvCrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041



On 12/21/26 9:13 AM, Jason J. Herne wrote:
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
> RESET_IN_PROGRESS after the last retry, returns an unrecognized response,
> or succeeds but TAPQ still shows the IR bit set, but only when called from
> unmap_iova(). That path used to free the resources, including the unpin,
> even though interruption may still be enabled, and it cannot return busy
> because VFIO requires the unpin.
> 
> Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
> guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
> PQAP(ZAPQ) without interception, so it could keep the queue busy or
> resetting across the retries and repeat this to leak host memory, since
> the leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep
> the pin and the saved NIB state and return the busy status so the guest
> can retry. The resources are released later by the reset, unassign and
> remove paths, or when the guest enables the interrupt again.
> 
> The guest chooses the NIB, so repeated leaks could exhaust host memory.
> Bound them by fencing a queue the first time it leaks a NIB page.
> handle_pqap() then rejects all PQAP(AQIC) requests for that queue, so no
> new NIB can be pinned. A queue leaks at most one page until an
> administrator unbinds and rebinds it, which clears the fence.
> 
> Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
> Cc: stable@vger.kernel.org # 6.6.x
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> ---
>   drivers/s390/crypto/vfio_ap_ops.c     | 145 +++++++++++++++++++-------
>   drivers/s390/crypto/vfio_ap_private.h |   6 ++
>   2 files changed, 114 insertions(+), 37 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index f4cd58be0368..e436078a3145 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -227,16 +227,18 @@ static struct vfio_ap_queue *vfio_ap_mdev_get_queue(
>   }
>   
>   /**
> - * vfio_ap_wait_for_irqclear - clears the IR bit or gives up after 5 tries
> + * vfio_ap_wait_for_irqclear - Waits for IR bit clear or gives up after 5 tries
>    * @apqn: The AP Queue number
>    *
>    * Checks the IRQ bit for the status of this APQN using ap_tapq.
> - * Returns if the ap_tapq function succeeded and the bit is clear.
> - * Returns if ap_tapq function failed with invalid, deconfigured or
> - * checkstopped AP.
> - * Otherwise retries up to 5 times after waiting 20ms.
> + * Retries up to 5 times after waiting 20ms.
> + *
> + * Return: true if the IRQ is clear, or the queue is not operational
> + *	   (deconfigured, checkstopped or not available) and so cannot raise an
> + *	   interrupt or store to the NIB; false if the IRQ state could not be
> + *	   confirmed clear.
>    */
> -static void vfio_ap_wait_for_irqclear(int apqn)
> +static bool vfio_ap_wait_for_irqclear(int apqn)
>   {
>   	struct ap_queue_status status;
>   	int retry = 5;
> @@ -247,7 +249,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>   		case AP_RESPONSE_NORMAL:
>   		case AP_RESPONSE_RESET_IN_PROGRESS:
>   			if (!status.irq_enabled)
> -				return;
> +				return true;

I don't recall whether I've mentioned this before, but when
response code 02 (AP_RESPONSE_RESET_IN_PROGRESS) is returned,
all fields, except the response-code field, in the AP-queue-
status word are set to zeros. Consequently, the check for
!status.irq_enabled will be true and vfio_ap_wait_for_irqclear()
will return true without verifying whether interrupts have been
disabled. Subsequently in vfio_ap_irq_disable(), the AQIC
resources will be cleared which could cause the memory corruption
problem you are trying to resolve here.

This is easily fixed by treating RESET_IN_PROGRESS the same as
BUSY (fallthrough).

With this fixed:
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>


>   			fallthrough;
>   		case AP_RESPONSE_BUSY:
>   			msleep(20);
> @@ -255,15 +257,17 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>   		case AP_RESPONSE_Q_NOT_AVAIL:
>   		case AP_RESPONSE_DECONFIGURED:
>   		case AP_RESPONSE_CHECKSTOPPED:
> +			return true;
>   		default:
>   			WARN_ONCE(1, "%s: tapq rc %02x: %04x\n", __func__,
>   				  status.response_code, apqn);
> -			return;
> +			return false;
>   		}
>   	} while (--retry);
>   
>   	WARN_ONCE(1, "%s: tapq rc %02x: %04x could not clear IR bit\n",
>   		  __func__, status.response_code, apqn);
> +	return false;
>   }
>   
>   /**
> @@ -272,7 +276,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>    *
>    * Unregisters the ISC in the GIB when the saved ISC not invalid.
>    * Unpins the guest's page holding the NIB when it exists.
> - * Resets the saved_iova and saved_isc to invalid values.
> + * Resets saved_iova, saved_isc, saved_page.
>    */
>   static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>   {
> @@ -286,28 +290,69 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>   	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>   		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>   		q->saved_iova = 0;
> +		q->saved_page = NULL;
>   	}
>   }
>   
>   /**
> - * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue that may
> + *				 still be able to store to the NIB
>    * @q: The vfio_ap_queue
>    *
> - * Uses ap_aqic to disable the interruption and in case of success, reset
> - * in progress or IRQ disable command already proceeded: calls
> - * vfio_ap_wait_for_irqclear() to check for the IRQ bit to be clear
> - * and calls vfio_ap_free_aqic_resources() to free the resources associated
> - * with the AP interrupt handling.
> - *
> - * In the case the AP is busy, or a reset is in progress,
> - * retries after 20ms, up to 5 times.
> - *
> - * Returns if ap_aqic function failed with invalid, deconfigured or
> - * checkstopped AP.
> - *
> - * Return: &struct ap_queue_status
> + * VFIO requires the driver to unpin pages when it is told to invalidate a DMA
> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference of our
> + * own on the page before it is unpinned and never drop it. The page can then
> + * not be freed and reused for something else while the queue may still write
> + * to it. This leaks the page (the whole folio if it is a large one).
> + *
> + * Every leak is a permanent loss of host memory, and the guest controls the
> + * NIB it supplies with PQAP(AQIC). To keep a guest from causing repeated
> + * leaks, fence the queue: handle_pqap() refuses all PQAP(AQIC) requests to a
> + * fenced queue, so no new NIB can be pinned and the queue leaks at most once.
> + * The fence is cleared only when the queue device is unbound and rebound,
> + * which requires administrator action.
> + */
> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
> +{
> +	if (q->saved_page) {
> +		pr_warn("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it; queue fenced until unbound and rebound\n",
> +			AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
> +		get_page(q->saved_page);
> +		q->saved_page = NULL;
> +		q->fenced = true;
> +	}
> +	vfio_ap_free_aqic_resources(q);
> +}
> +
> +/**
> + * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
> + * @q: The vfio_ap_queue
> + * @must_unpin: true if the NIB page must be released even if the interrupt
> + *		could not be disabled (DMA unmap), false if the caller can
> + *		retry (guest PQAP(AQIC)).
> + *
> + * Uses ap_aqic to disable the interruption. In the case the AP is busy, or a
> + * reset is in progress, retries after 20ms, up to 5 times.
> + *
> + * If the disable command succeeded, or the IRQ disable command already
> + * proceeded, vfio_ap_wait_for_irqclear() is called to check for the IRQ bit to
> + * be clear. If it is clear, or ap_aqic reported the queue as not available,
> + * deconfigured or checkstopped (the queue cannot raise an interrupt or store to
> + * the NIB), vfio_ap_free_aqic_resources() is called to free the resources
> + * associated with the AP interrupt handling.
> + *
> + * If the queue is still busy or resetting after the last retry, ap_aqic
> + * returned an unrecognized response, or the IR bit could not be confirmed
> + * clear, the interrupt may still be enabled. If @must_unpin is set, the NIB
> + * page is leaked by vfio_ap_leak_aqic_resources() instead of being released.
> + * Otherwise the resources are kept so that the guest can retry; this keeps a
> + * guest from leaking host memory.
> + *
> + * Return: &struct ap_queue_status. If the IR bit could not be confirmed clear,
> + *	   the response code is set to AP_RESPONSE_BUSY.
>    */
> -static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
> +static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q,
> +						  bool must_unpin)
>   {
>   	union ap_qirq_ctrl aqic_gisa = { .value = 0 };
>   	struct ap_queue_status status;
> @@ -318,7 +363,11 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>   		switch (status.response_code) {
>   		case AP_RESPONSE_OTHERWISE_CHANGED:
>   		case AP_RESPONSE_NORMAL:
> -			vfio_ap_wait_for_irqclear(q->apqn);
> +			if (!vfio_ap_wait_for_irqclear(q->apqn)) {
> +				/* IRQ disable could not be confirmed */
> +				status.response_code = AP_RESPONSE_BUSY;
> +				goto end_unconfirmed;
> +			}
>   			goto end_free;
>   		case AP_RESPONSE_RESET_IN_PROGRESS:
>   		case AP_RESPONSE_BUSY:
> @@ -327,17 +376,22 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>   		case AP_RESPONSE_Q_NOT_AVAIL:
>   		case AP_RESPONSE_DECONFIGURED:
>   		case AP_RESPONSE_CHECKSTOPPED:
> -		case AP_RESPONSE_INVALID_ADDRESS:
> +			/* Queue is not operational, it cannot store to the NIB */
> +			goto end_free;
>   		default:
> -			/* All cases in default means AP not operational */
> +			/* Unknown whether the interrupt was disabled */
>   			WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>   				  status.response_code);
> -			goto end_free;
> +			goto end_unconfirmed;
>   		}
>   	} while (retries--);
>   
>   	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>   		  status.response_code);
> +end_unconfirmed:
> +	if (must_unpin)
> +		vfio_ap_leak_aqic_resources(q);
> +	return status;
>   end_free:
>   	vfio_ap_free_aqic_resources(q);
>   	return status;
> @@ -493,6 +547,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
>   		/* See if we did clear older IRQ configuration */
>   		vfio_ap_free_aqic_resources(q);
>   		q->saved_iova = nib;
> +		q->saved_page = h_page;
>   		q->saved_isc = isc;
>   		break;
>   	case AP_RESPONSE_OTHERWISE_CHANGED:
> @@ -506,7 +561,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
>   	default:
>   		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
>   			status.response_code);
> -		vfio_ap_irq_disable(q);
> +		vfio_ap_irq_disable(q, true);
>   		break;
>   	}
>   
> @@ -635,13 +690,25 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
>   		goto out_unlock;
>   	}
>   
> +	/*
> +	 * A fenced queue has leaked host memory on behalf of the guest; refuse
> +	 * both enable and disable so the guest cannot cause further leaks.
> +	 * See vfio_ap_leak_aqic_resources().
> +	 */
> +	if (q->fenced) {
> +		VFIO_AP_DBF_WARN("%s: Queue %02x.%04x is fenced\n",
> +				 __func__, AP_QID_CARD(apqn),
> +				 AP_QID_QUEUE(apqn));
> +		goto out_unlock;
> +	}vfio_ap_wait_for_irqclear
> +
>   	status = vcpu->run->s.regs.gprs[1];
>   
>   	/* If IR bit(16) is set we enable the interrupt */
>   	if ((status >> (63 - 16)) & 0x01)
>   		qstatus = vfio_ap_irq_enable(q, status & 0x07, vcpu);
>   	else
> -		qstatus = vfio_ap_irq_disable(q);
> +		qstatus = vfio_ap_irq_disable(q, false);
>   
>   out_unlock:
>   	memcpy(&vcpu->run->s.regs.gprs[1], &qstatus, sizeof(qstatus));
> @@ -1874,7 +1941,7 @@ static void unmap_iova(struct ap_matrix_mdev *matrix_mdev, u64 iova, u64 length)
>   
>   	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
>   		if (q->saved_iova >= iova && q->saved_iova < iova + length)
> -			vfio_ap_irq_disable(q);
> +			vfio_ap_irq_disable(q, true);
>   	}
>   }
>   
> @@ -2000,6 +2067,8 @@ static bool vfio_ap_zapq_status_check(struct vfio_ap_queue *q,
>   		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
>   		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
>   		     status.response_code);
> +		/* Unknown whether queue was reset, it may still write the NIB */
> +		vfio_ap_leak_aqic_resources(q);
>   		return false;
>   	}
>   }
> @@ -2022,11 +2091,12 @@ static void apq_reset_check(struct work_struct *reset_work)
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
> @@ -2039,22 +2109,23 @@ static void apq_reset_check(struct work_struct *reset_work)
>   		    q->reset_status.response_code == AP_RESPONSE_NORMAL) {
>   			/* Tapq rc is 0, and the last zapq was accepted. */
>   			memcpy(&q->reset_status, &status, sizeof(status));
> -			if (q->saved_isc != VFIO_AP_ISC_INVALID)
> -				vfio_ap_free_aqic_resources(q);
> +			vfio_ap_free_aqic_resources(q);
>   			return;
>   		}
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
>   		if (ret == -EBUSY) {
> diff --git a/drivers/s390/crypto/vfio_ap_private.h b/drivers/s390/crypto/vfio_ap_private.h
> index 9bff666b0b35..29731b454e6d 100644
> --- a/drivers/s390/crypto/vfio_ap_private.h
> +++ b/drivers/s390/crypto/vfio_ap_private.h
> @@ -132,6 +132,10 @@ struct ap_matrix_mdev {
>    *			  vfio_ap device driver
>    * @matrix_mdev: the matrix mediated device
>    * @saved_iova: the notification indicator byte (nib) address
> + * @saved_page: the host page holding the nib while it is pinned by VFIO
> + * @fenced: set when a NIB page had to be leaked for this queue. The guest may
> + *	    no longer issue PQAP(AQIC) to it, so the leak cannot be repeated.
> + *	    Only cleared by unbinding and rebinding the queue device.
>    * @apqn: the APQN of the AP queue device
>    * @saved_isc: the guest ISC registered with the GIB interface
>    * @mdev_qnode: allows the vfio_ap_queue struct to be added to a hashtable
> @@ -143,6 +147,8 @@ struct ap_matrix_mdev {
>   struct vfio_ap_queue {
>   	struct ap_matrix_mdev *matrix_mdev;
>   	dma_addr_t saved_iova;
> +	struct page *saved_page;
> +	bool fenced;
>   	int	apqn;
>   #define VFIO_AP_ISC_INVALID 0xff
>   	unsigned char saved_isc;

