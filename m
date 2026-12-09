Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829364;
	b=G63icX5Nzg0py18qGPg99Ki82Oshv2xvxxxll5Al6zDe5g14Xd9oSBFXKM9si/TUjwF6
	 nYu/loL2ag4eoZOs5JZQwBzajF4T375aRaY9F0mjBVYiI+FlQiJ6BkeznzbIz4UQGEE4X
	 +oMlwLxKz/99QjUSpRlWxM1VQi4lg9cLoaVFsews70TBTUuLmdOGHgNxROuShjC5ZsRjO
	 3UDW5DeTR06hbWVJSqJyL/Gx6pf25EztLa4W027dssdRerc8//EjcDwhcRnfabYFdp6+3
	 NzQ2rlFooKkrB4O+lO9fe7ZqAebn2wRsNB237pET9KnFc/0fPBTZNn6XwKQavSvUdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XJZBuSH1GK2xEzpPkS6jONI633mNCcIC1Mt4PYDfTHw=;
	b=M97L/5SPj4XiabqsovMBumvbYbDCaQs3xzXk23seiypH6I/BGXC6IOMbpBYozFVmofdJ
	 wAaeqqcjuwYe1pDf46b30kU1SI9D6tpwn1n5EAk5Q/HYgB1zQvEz1u7820pUjc/SBqvRZ
	 UfIKLDFs6le/fJ7UtCE0Z++2CjKQAfwontEHLp6j0m74+az+YF2fmZtmD2UWJUbgVw/CV
	 z/y6GdYIrlQsMjXJh4T39IIEzPiClaa4fsGWIaMr4+6DvKVhBR/SEc5IErCahdUWzXJf0
	 Ujrn5JAowuq9GZQbyzMsiUDF4H7aP7FskRWqrZjeRdaExMCcvwa0OCUUrGGebB+f4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PKmZKXwj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AD5606A31D;
	Wed,  9 Dec 2026 15:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PKmZKXwj
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AVEwS2221167;
	Wed, 9 Dec 2026 15:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XJZBuS
	H1GK2xEzpPkS6jONI633mNCcIC1Mt4PYDfTHw=; b=PKmZKXwjfE173HZfdQSPgc
	lFhkgEM5+OlJFfkPf50AOMJHIcG0y49TYB+kzzmuEtULySuDgMifpHYEcr5d9xbN
	axpF5TXG8lMas4jrO8y5EYG7s9OCrCS4PQc29Ns8V7CM0ZAIb9khKhVVzz2pL4b9
	rz55F+sm59/teScJv/ku9RaBUyzoifbyQ4vXDwJZtY4iVLmKiKJAK52ApuFYBPEI
	vjLtwJxiG33L5io7eb0XY4ICIO0hnbnZk/jdrwduYmzKIeiXfVAWqjgxffV8iYoV
	blNtQDhFnMIRkPQH40sT1PLMNKkuqvqCvcKB+/6R9sFxlk6x2gp2gcUnWnQILtgA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7s50p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:16:02 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYEnW2820174;
	Wed, 9 Dec 2026 15:16:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285tn9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:16:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FG0tK6816300
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:16:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 35C5958063;
	Wed,  9 Dec 2026 15:16:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70AF658056;
	Wed,  9 Dec 2026 15:15:59 +0000 (GMT)
Received: from [9.61.24.183] (unknown [9.61.24.183])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 15:15:59 +0000 (GMT)
Message-ID: <c3ffc29b-9a00-4558-9170-1216f561725b@linux.ibm.com>
Date: Wed, 9 Dec 2026 10:15:59 -0500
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
Subject: Re: [PATCH v2 6/7] s390/vfio-ap: clear matrix_mdev link for queues
 not reset on unassign
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-7-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-7-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8ipDOUbioot0
 AqwvIfskQnbA71T0qVTdoiDeXipHbcqtLeDvenE4tsUeogpv0yyJQOfn03o2FTs0e0uaeH98PXc
 13hZgAyhnyh1Hr0J6jJmpyz214Ad4rSPAQG3SUgZYtknu6PY2H2k7PLh93VYKfqOIUygmHu6tfx
 h+pv7gTpGkaQ3KqYrDl5earGci3xgW9ZGXRrabN6VPQ4xb5ASToX9zwATV2BS1ybMhoZqBma66A
 1DbUVBkm7t9P26pdAeSmgnxX2ZLffiBq3ixGquGxb346grHfLhKswAmwWWA0qfV3iw0S22lhNl8
 KluxjZX/Yu/CskorV00HX/+4TNNWrz+8mq8kLo7FtOz9qQvkTyRsREP2fqLApd45pkCxpsHaMRE
 qe0twCbCSXqeM78O81StDSVqGBv7O39dvFH0f+GL8cp/NAmVe+PIL/1fmz4xE9eGJZA3RHMorVz
 xG7//0N2y/vwBuxX1wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX6xslUzTALBzq
 0mrpZkGRwDE30RKyx4TYz38tbfy8QD2ICic7zyP7vPt1Wc7GD1sVeSDw12bgAIKHIzQmdfN1c3l
 D6qaZ2MqlDXdWYUT6cxu6qqGyqRWk7Q=
X-Proofpoint-GUID: 0pc3CynFAUpQEFLjwLVCgaPG8xnooUeU
X-Proofpoint-ORIG-GUID: 0pc3CynFAUpQEFLjwLVCgaPG8xnooUeU
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1970b2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=5X-xwKODKKY0w4FvEVUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> When an adapter or domain is unassigned from a matrix mdev,
> vfio_ap_mdev_unlink_adapter() and vfio_ap_mdev_unlink_domain() remove
> each affected queue from the mdev's hash table. Only queues that are in
> the guest's APCB are added to the reset list. A queue that was already
> filtered from the APCB is unlinked but never added to that list, so
> vfio_ap_unlink_mdev_fr_queue() is never called for it. Its
> q->matrix_mdev keeps pointing at the mdev.
> 
> The mdev's matrix.apm/aqm no longer include the adapter or domain at
> this point, so vfio_ap_mdev_unlink_fr_queues() called from
> vfio_ap_mdev_remove() will not visit the queue either. When the mdev is
> freed, q->matrix_mdev is left dangling. Later paths that dereference it,
> such as vfio_ap_mdev_remove_queue(), can then access freed memory.
> 
> Clear the link for these queues in an else branch. Queues that are added
> to the reset list keep their link until the reset completes, as before.
> 
> Clearing the link has a side effect. vfio_ap_free_aqic_resources()
> needs q->matrix_mdev to unpin the NIB page and unregister the ISC, and
> vfio_ap_mdev_remove_queue() calls it for queues that are no longer in
> the host's AP configuration. Such a queue can still hold AQIC resources.
> This happens when the adapter or domain is removed from the host
> configuration while a guest is using AP interrupts. That path only
> clears the shadow APCB bits and does not reset the queue. If the
> adapter or domain is then unassigned before the AP bus removes the
> queue device, the link is cleared first. The later cleanup hits
> WARN_ON(!q->matrix_mdev) and leaks the pinned page and the ISC
> registration.
> 
> A queue outside the host configuration is deconfigured, so it cannot
> write to the NIB. Release its AQIC resources before clearing the link.
> Queues still in the host configuration that were filtered from the APCB
> have already been reset, or had their resources released or leaked by
> the reset, so they have nothing left to free here.
> 
> Also drop the "qlist" NULL check. Both helpers have a single caller, and
> that caller always passes a freshly initialized list.
> 
> Fixes: 70aeefe574cb ("s390/vfio-ap: reset queues after adapter/domain unassignment")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>

Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 40 +++++++++++++++++++++++--------
>   1 file changed, 30 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index 0e4ed7ee88b0..d019a2b48f95 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -1193,6 +1193,22 @@ static struct vfio_ap_queue
>   	return q;
>   }
>   
> +/*
> + * Unlink a queue that is not being reset. If it is no longer in the host's AP
> + * configuration it is gone, but vfio_ap_mdev_remove_queue() can't release its
> + * AQIC resources once the mdev link is cleared, so release them here.
> + */
> +static void vfio_ap_unlink_mdev_fr_unreset_queue(struct vfio_ap_queue *q)
> +{
> +	if (!test_bit_inv(AP_QID_CARD(q->apqn),
> +			  (unsigned long *)matrix_dev->info.apm) ||
> +	    !test_bit_inv(AP_QID_QUEUE(q->apqn),
> +			  (unsigned long *)matrix_dev->info.aqm))
> +		vfio_ap_free_aqic_resources(q);
> +
> +	vfio_ap_unlink_mdev_fr_queue(q);
> +}
> +
>   /**
>    * vfio_ap_mdev_unlink_adapter - unlink all queues associated with unassigned
>    *				 adapter from the matrix mdev to which the
> @@ -1211,12 +1227,14 @@ static void vfio_ap_mdev_unlink_adapter(struct ap_matrix_mdev *matrix_mdev,
>   
>   	for_each_set_bit_inv(apqi, matrix_mdev->matrix.aqm, AP_DOMAINS) {
>   		q = vfio_ap_unlink_apqn_fr_mdev(matrix_mdev, apid, apqi);
> +		if (!q)
> +			continue;
>   
> -		if (q && qlist) {
> -			if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
> -			    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
> -				list_add_tail(&q->reset_qnode, qlist);
> -		}
> +		if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
> +		    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
> +			list_add_tail(&q->reset_qnode, qlist);
> +		else
> +			vfio_ap_unlink_mdev_fr_unreset_queue(q);
>   	}
>   }
>   
> @@ -1412,12 +1430,14 @@ static void vfio_ap_mdev_unlink_domain(struct ap_matrix_mdev *matrix_mdev,
>   
>   	for_each_set_bit_inv(apid, matrix_mdev->matrix.apm, AP_DEVICES) {
>   		q = vfio_ap_unlink_apqn_fr_mdev(matrix_mdev, apid, apqi);
> +		if (!q)
> +			continue;
>   
> -		if (q && qlist) {
> -			if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
> -			    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
> -				list_add_tail(&q->reset_qnode, qlist);
> -		}
> +		if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
> +		    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
> +			list_add_tail(&q->reset_qnode, qlist);
> +		else
> +			vfio_ap_unlink_mdev_fr_unreset_queue(q);
>   	}
>   }
>   

