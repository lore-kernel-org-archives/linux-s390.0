Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824740;
	b=leY2cEoYLYz80Ry1MZnNIX5IuSfOqv/FXbpb2BtVnNKytn3ri243pNSAskyjvNtX/gMb
	 BxeiybKRFtyk706XA7nairPgyW9ELHLbf7mMG9x1d00iyiKWfsyRfamk2bGoZbr17iuah
	 hjP5F7ZmsEhOT/e86FAaNEaS0K5DsSles4PZwflE4hgdiwe4iHnDrtHL4AW4kNPcyEx/K
	 7qIeo/OtXO+Ao3TE89fzLmrA9dAGJ0oXx5kgoTMFFuXlRbCcRYZEKqbo/rIDu/0qrU/Z6
	 //GouOHbZZee2wWYty10zAI6S6rwONamIR5cLqxrDEVN6qKS7kEBOnEZRzoWxkVjTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VpQp4W15OdXBWnfxUp06uQmBb/8KSfiqvH78sJ0BHzk=;
	b=MNuYn4Ma0dIVocvZpdJ5oHvuy+E0vW3dUDwAypQLmUzaFyj6ZkrrGRBUv2gSub4QBqaz
	 5X+PMtK8qfUtuKp7Ab8Sc8A0fLaEfigYlhwnZiswyRc6f1wIc+ezkSkypvGD3Veu3KK5w
	 VT8sSkCOlYsDu96WTKd73DXl1z+1hxle3aNjrgCe2ZqveYda5HqCyUJlm1FNniKy0PozG
	 8wSXg/vLAi5J+T5V3TNGghHaoHL8ZAwff7aePnKrN0FR6qpi/6FQXLylEMwWluk0zuRYP
	 CH/T27RboiSnDRyWWzreZM1FZXYQuO58GpFzd880PJjFj48yfSkGCDnpflaf2W8beFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D1ZxglOW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001ED606A31D;
	Wed,  9 Dec 2026 13:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D1ZxglOW
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUDe53645473;
	Wed, 9 Dec 2026 13:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VpQp4W
	15OdXBWnfxUp06uQmBb/8KSfiqvH78sJ0BHzk=; b=D1ZxglOWmhINEHhKycD1Xf
	Lpp97zJTrqfDdssmUgysBxGsUbCNeIh6cX9sVcZ3o5qViX0AejCc5U5AgOJC8yGa
	QwWEDRY+y6fqBw3JgnI3x5zeN1X/sPbR9DF/SWW060RBslHok51a4eTnm9WZzeC3
	r4DZdqOpyI/kfskXtcWljQG4n3M3sU57dUdYqZmjXI5wx6XBjQXDI58LgSGG6XMc
	ul0tqrXfKEeoQr4u1klIxoPw/tP5hBb4PWjQm6r9cP6aHaZpqUIKNzztDAaYfuzv
	r2VJzQ4LRP26qAogqo0hfzqXkfdXhiiVBiO2LczgS1cc+vUmDdz6rco8gjjmmM9Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43c0ds-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:58:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYHFd1284973;
	Wed, 9 Dec 2026 13:58:56 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjn51t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:58:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9DwsQX40305212
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:58:55 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A044158061;
	Wed,  9 Dec 2026 13:58:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE1B858057;
	Wed,  9 Dec 2026 13:58:51 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 13:58:51 +0000 (GMT)
Message-ID: <2239ec12-57be-4b81-9dd1-e56cb0d04e2e@linux.ibm.com>
Date: Wed, 9 Dec 2026 14:58:51 +0100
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
Subject: Re: [PATCH] s390/vfio-ccw: Fix NULL workqueue destroy on init failure
To: Yi Lu <cod2643377464@163.com>, Eric Farman <farman@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
        Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
        Halil Pasic <pasic@linux.ibm.com>,
        Vineeth Vijayan <vneethv@linux.ibm.com>,
        Peter Oberparleiter <oberpar@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209032855.395-1-cod2643377464@163.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261209032855.395-1-cod2643377464@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX3Rn8IQns2jGw
 TLd51SJRBDN9Z+kXA1osqskEq8hf4IitFh9goExxHFcaXk8ijcMk/0Dp+29cfdKyQy7UDdGSAJW
 2XNz07F2Lr697OJKX688Y4WlI5wEmx7k3npq6hUI2GEtUIsUGsy/dXdeRUoYOGo5DP+No78P9AW
 0z7P8PajrxnMRZwLOBuPpFJ83NH0cB/VLN/5JLMHLtskTcu231Ykp2nhPqKJ/eghj2Lm0kIcR7U
 f/YByGZ2LhkSm+HuL7FbihOghGfe3IweVvIR4k24sYcLk8H7prOSm8dLlCZbfpXjKsUGJlH+8gX
 cwvqr5kieQ3g/2AE+LfLrsxITPC8Vgy8MxPazGasd07nsaaGbBJCBJZIZZL9OJ0auHLQxtJcUeS
 dPYLoXv23Cgaf0L77Xjr10nyuAqM06QQM7VCZHxtGLHamsrs62+dMnXaimP8zR+sejFnAuxX0G2
 LvEBMpzTOBY1wC6/dHA==
X-Proofpoint-GUID: DuuV5AvbyAeDneLi-lhSydN5SX-r0BGN
X-Proofpoint-ORIG-GUID: F93UK4mPkKltsTVdQ6eCUyH0s39BV1Ga
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b195ea1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=XwWSJDqVp4xCvcEQyTMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXxf1xXZenE85N
 WD3pgseKXDzfcw3r4UgC3ZbAlrG22ffLVgt74OrqTHeuKRHjsNaIzTCNJsYLdkFtCANFWkWbPnl
 NuiBuYqCQDh8vtHk67z743onPas+gxo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050



Am 09.12.26 um 04:28 schrieb Yi Lu:
> From: Yi Lu <amatri@whu.edu.cn>
> 
> In vfio_ccw_sch_init(), if create_singlethread_workqueue() fails,
> execution jumps to out_regions where destroy_workqueue(vfio_ccw_work_q)
> is called unconditionally while vfio_ccw_work_q is NULL. Unlike
> kmem_cache_destroy() called in vfio_ccw_destroy_regions(),
> destroy_workqueue() does not accept a NULL pointer and immediately
> dereferences it in workqueue_sysfs_unregister(), causing a kernel oops.
> 
> Guard the destroy_workqueue() call in out_regions with a NULL check.
> 
> Found by static analysis on Linux 7.2.6. Cross-compiled for s390x and
> runtime-tested in s390x QEMU with CONFIG_VFIO_CCW=m and failslab fault
> injection to confirm the NULL pointer dereference and verify the fix.
> 
> Fixes: 60e05d1cf087 ("vfio-ccw: add some logging")
> Cc: stable@vger.kernel.org
I will drop cc stable but it might get picked up anyway.

> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
thanks applied.

> ---
>   drivers/s390/cio/vfio_ccw_drv.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/s390/cio/vfio_ccw_drv.c b/drivers/s390/cio/vfio_ccw_drv.c
> index 7546bd1..06409ac 100644
> --- a/drivers/s390/cio/vfio_ccw_drv.c
> +++ b/drivers/s390/cio/vfio_ccw_drv.c
> @@ -489,7 +489,8 @@ out_driver:
>   	mdev_unregister_driver(&vfio_ccw_mdev_driver);
>   out_regions:
>   	vfio_ccw_destroy_regions();
> -	destroy_workqueue(vfio_ccw_work_q);
> +	if (vfio_ccw_work_q)
> +		destroy_workqueue(vfio_ccw_work_q);
>   	vfio_ccw_debug_exit();
>   	return ret;
>   }

