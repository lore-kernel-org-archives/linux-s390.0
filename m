Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926180;
	b=GvZ2GuStbhncDl6uzZ44/qBX4YGVUR6Z6rfWYWt4tpaJ2Nig95rLFIaG8QL7kB0fqkNq
	 w6la0FeH+VZTO7jpj7LCnogCHXHSJEu4dM5mZ7Eqp6o88ZrZnL4FhZZUPWbEo2+zwdTMs
	 Q5WBbGxfj7g1XDSEEPuHUSuzuiLlV0dRXZPI3E8/UANgFrLQc20q1IY5U3NkQicpk65Wv
	 Q+XWV0PDWc/SSt6J9z+HRLk5tgi6HIEoq+sweABUsdB1B0ENWIQT2Q8Irxv/bD4H7Lqtf
	 eMe2a35B6nc2R7y0NCsQcZNmTMl5MEeNiAom5qq0jPilfsSVzK+4QgK+2alq8NufIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+lCWZ9rTywWZxZjZH1auVMDoKf6LKwpCA8+j+LPKoHU=;
	b=JQtErKEcbZMQFC2iSiitoYtIV40De+QR6cr48bP5wA3ensSVkYglXrmQkk1XHI9EfKHc
	 yacLrcbJFEUCg/9pXO17zUnfI862/oUe+uUakfu0QBcwhiHfNZ37DiG8AR9VYrrCDCiYE
	 MKA4CVzBFg3xh81+BihwcFTlmlrzMzvwF8YX2e04SC53bmoUE7C8drIlTRnuCXE+KoYip
	 6O92I5ikPBDy4HwyBb8xHm8u1PcE14BgTjRLhYO+ho1vjugkAt+7LxIqnqK/YS5VdjrtC
	 fsYLU4xiXdmX30DsQULI9AZo/iRN5TO3B5icLQfFK61DZF3Q1Nz40cXip6AaDr9mBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OTz5blWS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B7606A6AB;
	Thu, 10 Dec 2026 18:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2B7606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OTz5blWS
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD9cEg2219746;
	Thu, 10 Dec 2026 18:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=+lCWZ9rTywWZxZjZH1auVMDoKf6LKw
	pCA8+j+LPKoHU=; b=OTz5blWSKeD9QEsZ7KWvVK89tvbFWjhnvy+m7mqmkQn1XQ
	xFVo+6HvGUQAB5z0/Z/ChyAan9j1EDMA83sil05CVEvM6wqgJtJt35OxCIH80PwJ
	PWxTU28WJzauQBLhltBA9wb0G9qHdxQiBxGENl3S9CGtwNk1F1IsUDa1hvw6dnbn
	a+lH6oojVU7qpxeQ4tvSafSUJ+sMD5HmUViiFs62F6uEtkoTX6ZjZaF1Pv1ty2i6
	9pqaClVfMTfqSfbQTBy3P/jQS1+oPaMNJC6SpzLsojlnXT3zJa39p/J4SvtnSn8r
	HhFm93Wkm/jypZRBy6m5Y2TLQRyEK7gZJk9TKdOg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ykw3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 18:09:31 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGNPxW3523618;
	Thu, 10 Dec 2026 18:09:30 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuu61v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 18:09:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAI9RlI45482246
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 18:09:27 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3167358059;
	Thu, 10 Dec 2026 18:09:27 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3E1B458055;
	Thu, 10 Dec 2026 18:09:25 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.148.124])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 18:09:25 +0000 (GMT)
Date: Thu, 10 Dec 2026 19:09:22 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Stefan Bader <shbader@de.ibm.com>, linux-s390@vger.kernel.org,
        stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2] s390/tape: cancel delayed work on device removal
Message-ID: <bef2e912-f42f-4c4e-87f5-555cd9e5e4ca-agordeev@linux.ibm.com>
References: <20261019225606.1864082-1-tristmd@gmail.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261019225606.1864082-1-tristmd@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8vpbZT6TzNMn
 S7ddPb6UaZQ975wyxxPCPFpjPsT1WuYpsuEmEcddL9UToN/GvKElxHcCrcAXUcNkf0EW064ItNY
 FRRUG3pDHARK0v72Zk8Hwib/TatLOaS0yH/Jldju2X5t8ceQ9IJ8bydScT6zLpgaI4l2SS7H2Oa
 9pr5CfV9UkHlqsfw6TWEoFABN+1oQacMQsGDLYtATJPCSyt05MP9T3NS3WMmtX9KqNhd17KvdQP
 I6SIXAFzMwii3fG3KlcddfhOUs++Vy3macDmShtGarso9gNx2NiOhJm2ISzD0+NNOAHSNifzfMP
 dcm/QROOabVmdaVUOjCNPv/YohSdKN6qQU//MYQP6QwLy6+FG3M5nxHmyfAyYWX1pP6IaluBG+l
 l+SfXLSx7sAfkTVvAhISudymLGU480q8eAzQdWS7hj0IUzvj1IwOOKQsgVLfvdxph/3cm7mGkgJ
 +g5CPzBNAht3JsDDQ2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/GCq0wLzrqcP
 sndcstaEaPxrEjS1YehVMRd6CeKJG0SjxY+FBlWqoKzoUtkTbeZDDrp737ZyXmOnKBoNEJOeINX
 HCRbaQJQKIgUxFUGlB8UscJ0mOHFuQI=
X-Proofpoint-GUID: hSrvsGq5w8J9NEZ715jDt2znTxAhF-rT
X-Proofpoint-ORIG-GUID: ieEFZQVLFBZL3tm_pOyIHUbnGJDTRA45
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1aeadb cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=J_-Nd1mkAAAA:8
 a=VwQbUJbxAAAA:8 a=yz48tl7roECV0Z0XeD8A:9 a=CjuIK1q_8ugA:10
 a=n8ForQn92ZFaZtFqRdMw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Mon, Oct 19, 2026 at 10:56:06PM +0000, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
> 
> tape_generic_remove() drops the device reference without cancelling
> the pending delayed work tape_dnr. If tape_delayed_next_request() is
> still scheduled or running when the struct is freed on the final
> reference drop, the work function dereferences freed memory.
> 
> The cancel cannot go in tape_put_device() because that function is
> called from atomic context (under get_ccwdev_lock with interrupts
> disabled) and from within the work function itself, both of which
> would deadlock or sleep in atomic context with cancel_delayed_work_sync().
> 
> Add cancel_delayed_work_sync() in tape_generic_remove() after
> dev_set_drvdata() clears the device pointer and before dropping the
> final reference. At this point the spinlock is not held and the device
> is no longer reachable for new operations.
> 
> Fixes: 4111796d89b8c ("[PATCH] s390: channel tape fixes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
...
> diff --git a/drivers/s390/char/tape_core.c b/drivers/s390/char/tape_core.c
> index bd8e3deb11993..cb5db2cabd21a 100644
> --- a/drivers/s390/char/tape_core.c
> +++ b/drivers/s390/char/tape_core.c
> @@ -662,6 +662,7 @@ tape_generic_remove(struct ccw_device *cdev)
>  	if (device) {
>  		sysfs_remove_group(&cdev->dev.kobj, &tape_attr_group);
>  		dev_set_drvdata(&cdev->dev, NULL);
> +		cancel_delayed_work_sync(&device->tape_dnr);
>  		tape_put_device(device);
>  	}
>  }

Applied, thanks!
