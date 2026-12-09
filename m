Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806964;
	b=HQdizaWAAHFSWyAKZP4FIKlAmiFg+7PTqyR5xl/ReMP8Y5KbVJxGf1LpnM/FLD3DhcFw
	 o7npxBNpKnRIwm1zI1ye2AcznHpvFa3U+I5ClJGiial/v11ASzUVKltQmxkBtxZgLCjkL
	 U+JCWHtCAWqZN/hjMZg3n9B0nYbLQTiXpiptSQ3Z/yvL6/ngLoWhUZOC4ITUeCuUJK3xu
	 4n42dTr0BTicklpPbEw5r1ZkMr1+RP6M7rnjvkG+9LqhkvJNMTBp2lUpyUtWtIWMGCLfZ
	 nbf5WeaWBe3U8lIbLOgyQV+9rYqAUrWRPyy46kfb1xe7vHZRPsIUiKcpeLNLynT+m5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=977JOuXqPUFfKXM2SAd3+ZxIcYiCiia0eJMnx4iOe1s=;
	b=gCQL72QgJCgbpo18/xFWfNHTfSldJ1wvTFEZ5YzTQ41Xx5uhrwlg3zI66urJiPG7S1Sv
	 hJ7/M9y+IJ/NYJ3drBVgOGRbPBdQDBo0oscHrdmyxmnOCBE5goKSBlVNa/8DHi86Zhtzg
	 MQn42igXZxEkevyXN20KRqxTw1EIcc/JbCJtNH+JK8htXx3zxWi9g7VV8X1GFp/ADNoLB
	 iYhPhok424B5CCmUS8qIBxxjFX0VX6R64XicjFKTWNg6rLflouHOUozSoxiDLuqz+mPiW
	 5yfTai24ZbtcUIbZfjljsPJd0TWFKUrtExV3c3DJNwUj/CMgw+JmTvpnYkDESR39obQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXTGBRUf;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12520606A32D;
	Wed,  9 Dec 2026 09:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12520606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXTGBRUf
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9809AQ3192420;
	Wed, 9 Dec 2026 09:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=977JOu
	XqPUFfKXM2SAd3+ZxIcYiCiia0eJMnx4iOe1s=; b=lXTGBRUfNtiNNzuceCv/1A
	Of4xZBNvcr6vIgSe1t8bo1J0khkTCOCDeDu2Dgwi2CFAI6aEg6JCY9Wfz16KC365
	dqWbmiRurm4FKVKug7zATQ86HEvYTCF7tbjOXnO66jij+jNAOzphyG/1DxglPkn5
	mUkQDhY83olR/M/qA5X3Jkdbl3D6MFh9N5jEkFx5naBvbCS/8+o1EL3NC7uj1dQd
	Qdmfmg2QjxMUBzkDHqeWNgwSkrRGVUkhSs/ReWT7ABwcB0E5bou4jxDOnh4eqTei
	o4K7KIwGKz6BK3jv4BjZ1RIHnemvTtDdKeSUcW+gTMs9/cG7TgVlxA6363tTrlcg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab42rbd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:02:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YjbV1214651;
	Wed, 9 Dec 2026 09:02:40 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6m402-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:02:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B992dbn26673812
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:02:39 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1822B5805D;
	Wed,  9 Dec 2026 09:02:39 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 14C5858059;
	Wed,  9 Dec 2026 09:02:36 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:02:35 +0000 (GMT)
Message-ID: <be0e08c4-b977-4736-8fc8-3836c240e10a@linux.ibm.com>
Date: Wed, 9 Dec 2026 10:02:30 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX53gRV1FDH4pZ
 NF7H1IARk1D5zgLewAQ74PrUTLVkIE5Ghk4OiALVHXrv0yBnG2bRCB3E2/qqUeIx4UTNItQ6L51
 MtleIiZS81AQwbsYMw9EOSM6htiQNQ6l9xKHQq7IJRriwg19jrsoeneduyTliGAwdZCuSdne+NG
 /oq8SZwQB1CXD7uVh0ht1ZxnVe022WNipGPyp393aBiVSdVJhsPJZIl26YZ0U3dGbDfFB6Jdohu
 SUyRyZc3L/F6ldKaiIgZT5BPYjAlqFXtTjwCjBIw4dk5CZB1PCpFqqj8BA8eH+uhZYRyI8I+GBZ
 HAiIm4Ni1IaOQ3eqLaZyOePXqTCmWCEJBjdm0jDSK6NOQneyvoBzY+1x74c+Zu8zZQGhGbzyjS8
 7liQDIV3cWbzsP+UwsJQqp0j7o/gj3YkanNVEmmz3lZtd0U1EgbpbEDXWXObsAi66Pj7zaAKH+x
 yXcYlqJ3qpcuW69yo/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+oGfJmDCyOEm
 JUU92edh+m39CmCkU4tp5qu/WNhxFiB9lX4Vo+qlkcuEFMjNe5RqUWsfEKiBduTNciJQDfWrwku
 H+hU3unXZ6BkANf5MzU+OsSn//EQAeQ=
X-Proofpoint-GUID: 2mTfTeoaCJ6oOom3tv93SJbup4qPn7fQ
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b191931 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=XwWSJDqVp4xCvcEQyTMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: kfkBIjggW1wQaUIJrI7Do_i46m595t-6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032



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

The fix makes sense, but I have a hard time seeing this being hit in real
life. slab allocations normally dont fail. The only "real" case would
be SIGKILL for modprobe hitting wait_for_completion_killable in kthread_create.

so I think keeping
> Fixes: 60e05d1cf087 ("vfio-ccw: add some logging")

and dropping
> Cc: stable@vger.kernel.org

makes most sense.

Eric, Matt, can you ack/nack?


> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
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

