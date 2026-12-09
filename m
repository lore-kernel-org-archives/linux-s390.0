Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824836;
	b=kdlKxtlDjFbDay6NnSsWeI5Uk0xEcll3VjhVs7yOdAsb6zNqxEm2pvA+tie/YjrQyMv2
	 cvaTmoP6Emf6r5MicTBmi5HRSJExGyT7T3Tr7U0RV401RpUuPXlHzIjfS3HnDV5yZ3B6e
	 O3BCKnbW4gPxnanNdp54XCnHqynZgVwYXLbB1WSLnhrsJ+jShUmva7CvhsxTvao6OfKtx
	 iOXMf88aNOryGLo6kWuX56j8uQm2M7V2+HokXaEQnW6bmbqb8ZaWqFBvBBtdG+tJvX87r
	 hhSjEPRWKwOiGuEtITz5CDOjTXRQ+6Gyh5KT3ia0r/uXHFVVTmHvS91BDe+UvOO28xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mf/92Awz3x7X5sQ0w0gqAHsBKPq67xLv5OS6Qma82d4=;
	b=GY+NINeX4Vs9Zuworz4J+Qvx7+sUpRIy6A+sZ0UZPZA+hlfPtByRyQYUS9fzG5rvuQIm
	 1uKFLxPEJUHgt3RskLV27FqRUYBzqBo72aGZojLf0GKAHJENn30QGPIZXokjW0gP+odvR
	 qg1AHBXRLYuuAy9UejvMHLeG9T93lKi+Mtf1G9eGs/oZNUZtdTH4xUGPa5pninIQNQrVU
	 EYtQYb7Zod8xSzR8dn14+vgLFAVk414myS2XeuB7cEmMjrO6DAAndr/TZMmE2sGaXWAtD
	 2ie20pt6zFe3fcRxrlYY7nIDlBIcgir9yhNiNeb3rXBT39i+buu574290DgjfbhESPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="rltn0/0+";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E1606A31D;
	Wed,  9 Dec 2026 14:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rltn0/0+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUHb61844562;
	Wed, 9 Dec 2026 14:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Mf/92A
	wz3x7X5sQ0w0gqAHsBKPq67xLv5OS6Qma82d4=; b=rltn0/0+L00LFkuyDB4IIu
	Ek3j6RittZznqurikhXLKpli0z29AX51+D/4BlwQhoBeamHB5MQcB0xj3ccfqVO2
	PwvNWG3vpTCDdyQ5TsqOV8WLu/4ZCuG3uBM+ulA3drnKh4YkpRl9KY/Jl5eJtsYE
	agcS8RUIC3rmZmKg9QPJLcbN/E951HCrzDTC/xQEHGviXRcXxNwltHXs+bp+JCgs
	Dsx/LLZJ+eBklQE2VWPoJ8XXmfuxmx6YhEB/MUYIXA1BL/y90Uj+rKCrgm/2L6kb
	4RnBxd773h6W51oXPjcSPBq1RMXXoWwnuiUc62IzTw9MnRulibls4wsh3Xka1fUQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9quxf2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:00:35 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYHgX2500493;
	Wed, 9 Dec 2026 14:00:34 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehf08y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:00:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9E0X4Z7733996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:00:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1FD9D5803F;
	Wed,  9 Dec 2026 14:00:33 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 656BE58063;
	Wed,  9 Dec 2026 14:00:32 +0000 (GMT)
Received: from [9.61.24.183] (unknown [9.61.24.183])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:00:32 +0000 (GMT)
Message-ID: <77d6a434-c18f-44ff-aed0-69a5eaf191d0@linux.ibm.com>
Date: Wed, 9 Dec 2026 09:00:32 -0500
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
Subject: Re: [PATCH v2 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues
 filtered from the guest's APCB
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-6-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-6-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: AQjJOFDaoQPXd-p7CgE0IzarDCa1XCFG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX41OUh9ImrhN7
 HhJ4dVeIz2wK97OHMklbSmLTBfF+t6EA9hiuUfxrW9Ih194M1oEikqMSmWdqURguKD8EPze59ev
 WfwctpksXZC5NlOKMjz/O+U+1KUJvS/wUUpWfY11MY4fOe9t/PnW2qC1GZDeebaXhAonyYstoz5
 TUr+SFT4tfaXrH0S5aMmisb9ltzy05ToT+aEXsyGpAvxWlrr6sCr5JNdbMK9JjLfmJusEzRXzbq
 XdHu/ta39/AYVVWXLrhnXixqXb0CUQJmKNKZJqk0mYfqamFPOUL09M1/v26PRfWJoNJJ7eKbkpU
 U9WPX8yoq+8zvLkXBd4el1xC1jk1Epfci5NsZuWgbi5M8Dk7Yt5CDbLCdeYLLVeKwzKkpvO7EzE
 6VsXvdZQqBgZo8jyfm7kr4lJwvvTnV8+0CBbWeH0jKNkmdyixx6fdImaKVMs8JIarPMZST1vcVN
 uT0/dvso8RrU0bseqQA==
X-Proofpoint-ORIG-GUID: AQjJOFDaoQPXd-p7CgE0IzarDCa1XCFG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXwTcnBUSntQHE
 xvpHUQeb4hb8ZGFQYCqsoVI9zqjyu8pNap2tx9Ph2S+MF0dxWGi4kCSFmoPFTa8dLEsziw/cwaM
 /w5Ow/1uxvIrXKGCj2Zt1oe8uNUTQrQ=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b195f03 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=TzLk7c7pR8kxUlUQWyIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> handle_pqap() looks up the target queue in the mdev's queue table but
> does not check whether the queue is in the guest's shadow APCB. A queue
> that has been filtered from the APCB stays in that table, so a guest
> can still issue PQAP(AQIC) against it, pin a NIB page, register a GISC
> and arm interrupts.
> 
> A filtered queue is not available to the guest. Fail the request with
> AP_RESPONSE_Q_NOT_AVAIL, as is done for a queue that is not bound to
> the vfio_ap driver. This also ensures that a filtered queue holds no
> AQIC resources that later paths would have to clean up.
> 
> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
>   1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index aac457eb5256..0e4ed7ee88b0 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -611,7 +611,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t *guid, unsigned long *uuid)
>    * REG[2]: NIB
>    *
>    * Response.status may be set to following Response Code:
> - * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
> + * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not in the
> + *   guest's APCB
>    * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
>    * - AP_RESPONSE_NORMAL (0) : in case of success
>    *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
> @@ -670,6 +671,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
>   		goto out_unlock;
>   	}
>   

Just a suggestion: Maybe move the block below to just after the
matrix_mdev = container_of... above to circumvent all of
the code below that?

Other than that:
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

> +	/*
> +	 * Don't allow the guest to operate on a filtered queue. Filtered means
> +	 * the guest doesn't have access to that queue.
> +	 */
> +	if (!test_bit_inv(AP_QID_CARD(apqn), matrix_mdev->shadow_apcb.apm) ||
> +	    !test_bit_inv(AP_QID_QUEUE(apqn), matrix_mdev->shadow_apcb.aqm)) {
> +		VFIO_AP_DBF_WARN("%s: Queue %02x.%04x not in the guest's APCB\n",
> +				 __func__, AP_QID_CARD(apqn),
> +				 AP_QID_QUEUE(apqn));
> +		goto out_unlock;
> +	}
> +
>   	status = vcpu->run->s.regs.gprs[1];
>   
>   	/* If IR bit(16) is set we enable the interrupt */

