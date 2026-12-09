Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823347;
	b=U9wety4lyPHMZyuGwkI5gLYa8Z1rzOQ9NJcdiAQVl8D5aaUmv99IiVkM9IhR16hmc2KJ
	 Fw/xXrKXKtDuq+XZiBWEs7GyuHf7GLsG2vXFSU2F8F6jAgSd1d0s/6RUwB6ZAuTbsrUUH
	 47CYvXlIsBJn/B73hwNeidNtmGEhc9+HS9LJ0byxiL/vqU6CJ9RpkiKnqUZ7lLlh2NR2W
	 mlTFEgaySoIXuiUaOH2PrjkCfwbJ1eQoYXGcc6qRkxt2KGv1DT0PVrD/QovEtfJnNi6TB
	 2/axw5QxvVq0gQ0+Nm1D2JLUCjCoQXZ302+aWv8WZthzy15MhgcU9Csgb+9p44YBz/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yFIyYXe7aDFzarhWdMd//bLgeiMk+db0a2gpX9rP90=;
	b=Bpx36+tvMH52jTecqC/AtiKUuj3RLrEN4DySLU8Zh2R4e5rsw8FhovB9IRf4IxhI5ulV
	 PEkuu+GaXQ5RJlOUAAi8ldNpB9dlDfLHAHeRNazZoOz48IKaJaBjOvrI4gbAxgOhle1Ko
	 LwZIuf3IZkL/XRI1o9LOaxmiorwMwb89fdK0/zxF2MAfIJ1rcGe/xItwNlHhhT5hZSHDi
	 Tnhv/4nFHm3MR2fiQhZX6D2gwR+FpBnU2q7/PjneKpsIB8HPp/n/EwqvQmsqLfp3ZZzlb
	 NsPexFrp79s5PEBiJ6Qbqvj4YH4/LBgns0J95dORIMg3oQGXUgM05ZXMLg5LMhowYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F+7GthqV;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EF6606A330;
	Wed,  9 Dec 2026 13:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EF6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F+7GthqV
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUHuf3495348;
	Wed, 9 Dec 2026 13:35:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3yFIyY
	Xe7aDFzarhWdMd//bLgeiMk+db0a2gpX9rP90=; b=F+7GthqVckCgvc6qOJLD7P
	6zRjeGm9I/kRUFSJaLQg2rVBTN+6wNelBJZ5YkHta70uGC5lWhjHSIH2IIggrmeN
	MD0ykB2LLrSfVl+YfLTEqz9KgH78Gpu/Cz8FcAV5SvTR/6BXIg1aZMmqLVQBwBqM
	vaGOGYrI2OPKbH7gIhAH8JZdHXpmw7nVNKh+Zzp9Mg+Pyod8d6jRp/gYcqtaO494
	PEZnZd+l1IcoKBZQIniW4MtHHE3hBHJhxihk1jeBvc5dSHnAEqq1upItBuDZ92mr
	kF/UY/1FxtYg9KzFXScQxyL1igYpKpFwv7cfgq7FwjL4kzFUg8IAOUtBw/bRdbiw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ufu3j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:35:44 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYERm2820155;
	Wed, 9 Dec 2026 13:35:43 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285f9e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:35:43 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9DZg0824969960
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:35:42 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 52D2858053;
	Wed,  9 Dec 2026 13:35:42 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E23F5805D;
	Wed,  9 Dec 2026 13:35:40 +0000 (GMT)
Received: from [9.61.100.180] (unknown [9.61.100.180])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 13:35:40 +0000 (GMT)
Message-ID: <7112f740-8419-46c3-816b-2179abca8cd6@linux.ibm.com>
Date: Wed, 9 Dec 2026 08:35:39 -0500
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
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Yi Lu <cod2643377464@163.com>, Matthew Rosato <mjrosato@linux.ibm.com>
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
 <be0e08c4-b977-4736-8fc8-3836c240e10a@linux.ibm.com>
Content-Language: en-US
From: Eric Farman <farman@linux.ibm.com>
Autocrypt: addr=farman@linux.ibm.com; keydata=
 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
 y8m0x6unNti2MZIUMy0m2gcE
In-Reply-To: <be0e08c4-b977-4736-8fc8-3836c240e10a@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX6EX4OFYB7McY
 yjaLuosqQ1zrEgumfBNcRbK1rQ2NN5rSmVAt0c4SH+oQ6Qs8VtpIJSrVzluqu9TcX+dLe3jYj6k
 PYouYVLDP2Nxd7+qxgVMONhdOJE3cVH97ptTDdwBPNOSJC1NVj6Z8Gs15mHzTLWa6zcZqAzVI8V
 u/+w5ZmHYauVIzli+bOP7VCQ76+gFMmV4JERI7GN94Y52ItOc36dFikQqTRK1d5V6r0eoMxuNdp
 gGGfAyGttH4v9kJJwkuwSHShQHIpD4MQb8H7TivJuhScr6BjWJf7cKwYgjNBTbR/1Rk8hA7u4vg
 lXormD/x6HYKJ6k21rVTFI+mvJZ32J75dpYyrcLboJ5r0OXwENM9GEmqrIjpFH9gLZeSVlVn3+u
 G4Q+1lvk6LyxBvxmmed67Xd5vxwN1dhEVhRUnErueD4/47N38PchlY6OC6F9hZ69gptEnsWJvcC
 EEwKRHEMEiqKeuF1/mg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b195930 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=kOGcsZEg4BSONsF1lUMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: S-8QIR_UFo8t0F4JqlxBF8DoHzWQJpKB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXxRmc6hvZHQ0/
 gFOI03iOrC+DDYYFGzGRwUbl5N5KgBLs4rYbIaCVxMBHwRdLuirB5bLmQwG5+I/cBnZ8aPTlBQm
 zbKC7s3cGPPovRHcVOXf5ZUvVOx+n8s=
X-Proofpoint-ORIG-GUID: PLkpPxsNqpSSAKyZ7rMRH5sUPUzES3MW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050



On 12/9/26 4:02 AM, Christian Borntraeger wrote:
> 
> 
> Am 09.12.26 um 04:28 schrieb Yi Lu:
>> From: Yi Lu <amatri@whu.edu.cn>
>>
>> In vfio_ccw_sch_init(), if create_singlethread_workqueue() fails,
>> execution jumps to out_regions where destroy_workqueue(vfio_ccw_work_q)
>> is called unconditionally while vfio_ccw_work_q is NULL. Unlike
>> kmem_cache_destroy() called in vfio_ccw_destroy_regions(),
>> destroy_workqueue() does not accept a NULL pointer and immediately
>> dereferences it in workqueue_sysfs_unregister(), causing a kernel oops.
>>
>> Guard the destroy_workqueue() call in out_regions with a NULL check.
>>
>> Found by static analysis on Linux 7.2.6. Cross-compiled for s390x and
>> runtime-tested in s390x QEMU with CONFIG_VFIO_CCW=m and failslab fault
>> injection to confirm the NULL pointer dereference and verify the fix.
>>
> 
> The fix makes sense, but I have a hard time seeing this being hit in real
> life. slab allocations normally dont fail. The only "real" case would
> be SIGKILL for modprobe hitting wait_for_completion_killable in 
> kthread_create.
> 
> so I think keeping
>> Fixes: 60e05d1cf087 ("vfio-ccw: add some logging")
> 
> and dropping
>> Cc: stable@vger.kernel.org
> 
> makes most sense.
> 
> Eric, Matt, can you ack/nack?

Agreed.

Acked-by: Eric Farman <farman@linux.ibm.com>

> 
> 
>> Reported-by: Jing Chen <chenjing@whu.edu.cn>
>> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
>> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
>> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
>> ---
>>   drivers/s390/cio/vfio_ccw_drv.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/s390/cio/vfio_ccw_drv.c b/drivers/s390/cio/ 
>> vfio_ccw_drv.c
>> index 7546bd1..06409ac 100644
>> --- a/drivers/s390/cio/vfio_ccw_drv.c
>> +++ b/drivers/s390/cio/vfio_ccw_drv.c
>> @@ -489,7 +489,8 @@ out_driver:
>>       mdev_unregister_driver(&vfio_ccw_mdev_driver);
>>   out_regions:
>>       vfio_ccw_destroy_regions();
>> -    destroy_workqueue(vfio_ccw_work_q);
>> +    if (vfio_ccw_work_q)
>> +        destroy_workqueue(vfio_ccw_work_q);
>>       vfio_ccw_debug_exit();
>>       return ret;
>>   }
> 

