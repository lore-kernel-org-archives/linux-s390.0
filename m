Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829567;
	b=J+eT22c2l44KT7xqV7BXo5K5oNuqvAshOOZo/sgJgGifYBEVKP5CAtUnz/XvvIO3NdRR
	 HS2TlTjD6WL845oKx0V2UsWC9fivIedQiQ9UbnBS+4Z0xdJAEWk+Ko4pNMI1+4WSWDJ9+
	 7UxCzLJ+tgJvqq6PF90dqY2xN78BxSGOUjtrepr5NXVXjMd1zas+k5/vIb9PUxPjJo2y/
	 uVCHykMlE7wC7YEyydWvQGgskFkUXsOSsmw2ZQamP+27QSvcXfcm/j4MuJdviTDYR+6bL
	 n383KGjHWrfqVVkro/aHie8SKZLOv7ABE1c64UKrgwF7QHpTFsgv3Lfrv5hVTtP+MzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YW/OrEuKspxis38OKYKRPwysA2nCBc+kB/tylbW0Xa0=;
	b=qBx0jrzPcI5nhym3hmYHzzCvSgJ75nitJO5V4vwA/fCOCJaKd+c8L9GHx9eeXgjQIWhf
	 XNxx8f4ZExJU6Yo2bTtOfomZ9Rzy21wfaPkUE+ysQccFAltN13kKEruzAqqiYdmp3JVeK
	 lS8RC95dCKyPwNuIws8pfye9JVRBzaXfE0DuQ6GIW/t8UvNZnQFfa5ugCYmYwentcqetv
	 Q2xkJH/dInlsJFVpHL8bm+x+UPoLqYOrDnQPvuQSE+AdPKaGcQ9fmInPOSfF6H5Q3Xgli
	 JroDoYQi9dE5BbSRckBIYevm7zth7RIE1dokUqMUUYB/MBIqpNJw99vl1huW5Ljj55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h1yHiMHF;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2D9606A32D;
	Wed,  9 Dec 2026 15:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h1yHiMHF
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AVjBw3497260;
	Wed, 9 Dec 2026 15:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YW/OrE
	uKspxis38OKYKRPwysA2nCBc+kB/tylbW0Xa0=; b=h1yHiMHFEXCkiGwtZiBq68
	BgGBt9IYX29YFeKaysqBsdZv8oL/2v22omD/ncwK6QIqnVjMYj90SSKi8bYI2wpx
	ksMp7ieS2XELWlGvVJAXrtDPKrdNYVqxMxFRzBz6jYAJf7kHG5AiU/6WPXtFOyqs
	JYK8qZWXPZy6Q4zT7yMS0O4dBmskMxQggcTjdDb+onws3zpqAbhJo1SzfVXz/xeT
	i+cgx+1Pl18igPS9bCr4roHV/Kt1y+HolXTcVWe32OGG22Mk9lHwkmXxA48jGhIe
	2X/9nUGrpwsNGRzPUTcLXAu66V4i8qbG3Dc62di39BJeAXiiCQk2l1WEwoEUdkSw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uga0v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:19:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYCOA656500;
	Wed, 9 Dec 2026 15:19:25 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69vfy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:19:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FIUq530868112
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:18:31 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D1A3558060;
	Wed,  9 Dec 2026 15:19:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1FBCD5805A;
	Wed,  9 Dec 2026 15:19:23 +0000 (GMT)
Received: from [9.61.24.183] (unknown [9.61.24.183])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 15:19:23 +0000 (GMT)
Message-ID: <fc1e6679-6a42-4c58-a9e9-61e369444abe@linux.ibm.com>
Date: Wed, 9 Dec 2026 10:19:22 -0500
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
Subject: Re: [PATCH v2 7/7] s390/vfio-ap: Fix resource handling for rejected
 AQIC enable requests
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-8-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-8-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX/+wOzcXo3oLU
 kNIVbVBqZv89/2gkAQcYgfkJezklUeXBTGmdnti1sQkWxa3VPAJahi2ZcX+C8hMx+JQd+8vlKxz
 7R0UblBG/6VpHIpT/inRzXuw2YjEbBW+v/X92JU/HFwWBLvP0WfoIXvmScJVJZr8ps5n8Y7C9R8
 Ze2N4gxqtvQ7p+tOFGu//vy+OkKmeP/mYB46fn1UyTFnv3BHvqTpBTaI0vt/2QdtLaz4xKr2x79
 mBQCz21M4dMgOPzcpvQNR+aRLlSvI7o6y0GzDl8I0Zso0i0GaJm/75MD1Svtk5UrVCNujEv9KRa
 YHmZfyzNUwFAsd5MO5TxKZHh+Babwl+yy4P6r/nRHHUid1HB2rhBgolNeyGJkm3u8up5/pcWcQC
 U5Hx0+a4WcMQ46WyiNzIr3yQ8YsRuPNxNWiviqukN91ai6GBRyE+Mt0nvfrUaDW5MHVdPksC92z
 37I4ewTm6Sc9hFDbpGw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b19717d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=LNUolbBr9OXNy5Rhvt0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ejBhq6G5i9rXzs8KPpMF71RCUdhdxCSb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX7OHqRq7mFnYG
 JJneLhVjD49iJ2/28CCWTZIo6/w/x2YrvFLVtFa54fMyyzAQPQOFwMit7fywNx9g96wiNbUPheF
 mb5NUSwXyyjLSYdu0j/MUA4+TmLsvJI=
X-Proofpoint-ORIG-GUID: ejBhq6G5i9rXzs8KPpMF71RCUdhdxCSb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> When the guest enables interrupts, vfio_ap_irq_enable() pins the new NIB
> page and registers the guest ISC, then issues PQAP(AQIC). The resources
> are kept only if the hardware accepts the new NIB. Two cases are
> handled wrongly:
> 
> * For any response other than NORMAL or OTHERWISE_CHANGED, the code
>    warned and called vfio_ap_irq_disable(). That issued PQAP(AQIC) with
>    ir=0 to the hardware, switching off the guest's working interrupts
>    even though only the new enable request had failed, and then freed
>    the previously saved NIB page and ISC. It also never released the
>    newly pinned page and registered ISC, so they leak.
> 
> * OTHERWISE_CHANGED (interrupts already enabled, or a prior
>    asynchronous request still completing) is not a failure, but was
>    logged as one.
> 
> Handle every response other than NORMAL the same way: release the newly
> pinned NIB page and the newly registered ISC, and leave the previously
> saved resources untouched. Do not disable interrupts in the hardware.
> Log a failure only for responses other than NORMAL and
> OTHERWISE_CHANGED. The status from PQAP(AQIC) is still returned to the
> guest as is.
> 
> Also update the function and case comments to describe this.
> 
> Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>

Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 21 ++++++++++++++-------
>   1 file changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index d019a2b48f95..fd068bb6c722 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -447,6 +447,10 @@ static int ensure_nib_shared(unsigned long addr)
>    * Register the guest ISC to GIB interface and retrieve the
>    * host ISC to issue the host side PQAP/AQIC
>    *
> + * The newly pinned NIB and registered ISC are saved in *q only if ap_aqic()
> + * returns AP_RESPONSE_NORMAL. Otherwise they are released and the previously
> + * saved NIB and ISC are left untouched.
> + *
>    * status.response_code may be set to AP_RESPONSE_INVALID_ADDRESS in case the
>    * vfio_pin_pages or kvm_s390_gisc_register failed.
>    *
> @@ -531,21 +535,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
>   		q->saved_isc = isc;
>   		break;
>   	case AP_RESPONSE_OTHERWISE_CHANGED:
> -		/* We could not modify IRQ settings: clear new configuration */
> +	default:
> +		/*
> +		 * We could not modify IRQ settings: release the new configuration.
> +		 * Keep the previously saved configuration: for most responses the
> +		 * queue is still operational and the hardware may still be using it.
> +		 * If the queue is not operational the saved resources are released
> +		 * by the reset/unassign/remove paths.
> +		 */
>   		ret = kvm_s390_gisc_unregister(kvm, isc);
>   		if (ret)
>   			VFIO_AP_DBF_WARN("%s: kvm_s390_gisc_unregister: rc=%d isc=%d, apqn=%#04x\n",
>   					 __func__, ret, isc, q->apqn);
>   		vfio_unpin_pages(&q->matrix_mdev->vdev, nib, 1);
>   		break;
> -	default:
> -		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
> -			status.response_code);
> -		vfio_ap_irq_disable(q);
> -		break;
>   	}
>   
> -	if (status.response_code != AP_RESPONSE_NORMAL) {
> +	if (status.response_code != AP_RESPONSE_NORMAL &&
> +	    status.response_code != AP_RESPONSE_OTHERWISE_CHANGED) {
>   		VFIO_AP_DBF_WARN("%s: PQAP(AQIC) failed with status=%#02x: "
>   				 "zone=%#x, ir=%#x, gisc=%#x, f=%#x,"
>   				 "gisa=%#x, isc=%#x, apqn=%#04x\n",

