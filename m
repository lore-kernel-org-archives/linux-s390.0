Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738872;
	b=RN/xVyz+ARtpeDROxf+G3CDO7tAsBQ4WCpyLuF2pxOcFbf/kZfmmqgjyL4NRjJ2gU5xy
	 5cvXLo0jeTBUoEs+1oxJH5JZ7dMufjpryJuoz+Wr4duCO81jBw7qq3+drDmA8008S2m7r
	 5YBswLqmRF7eEg9KJzPPCvaWgYPcDdOSr5jHAygm+0DMEwTOXHouCuchxuotirtY/0smV
	 gQSE5/AF7uNbEvrJLN1x2zGDkPbFtOuMaabjcK5fkTbg0i6/ddwFfw7w+OJ9M3URncDuS
	 kQu8D8eEe+COPVbTtcFFuFYrLRby6jRKrNNf+/IB9GaFDN6aC4nA4fVWEHAIRWschBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w5CA/BV+3jafGaYUfjSarICtPhURzHXDHeSLZsQg9gM=;
	b=bUZE+IrDjywxIM+bRFUOukkd13vrRVePFe3aoLVViXwna9GsMKNXbBqiB3Q06iqmNGfi
	 GcLnh9/W8hdKAjLFa/xqKpG6tsbBAhxTZVn5UkDoYTfD29d3jwrkuOwwODjw60c2mLSaF
	 QGOOMWqUWAi2rNh+1kPOaWImGuCkL+xgvrSvprvfw4Z8IRhny5iR1qLRzTitCH0b7u53A
	 1+rqAxA4jWQ4AxymawNB9QuyN3kJ7L//5LZRPNcn7iPod8aMtMG1OxInDDQ3lCZCvOAPW
	 yQzgUyg8kUgf20ZdmoF2/4icQdk3nyaw5Wlv+FGviVQGeZhgvsEEnoWcpdnvLpK2sZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NdQQF4qc;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D17606A6B0;
	Tue,  8 Dec 2026 14:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D17606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NdQQF4qc
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUBua3394931;
	Tue, 8 Dec 2026 14:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=w5CA/B
	V+3jafGaYUfjSarICtPhURzHXDHeSLZsQg9gM=; b=NdQQF4qc1fukHaNYEFYTjO
	0l1fP71TtkZtrOMYo0HdhNHB2oB4/+ZS28F7LFRudZnMEpepyxSVWcW5T3IXd/d6
	4rhhC31OXE43kdSpNMpwMfFStGrE+wk2oB3Pm/VhiHW0y/f5GvT/QnHPxE8UiCzp
	wK8nFnZyiq6+VAKnMcU40Jbe5/38Bb/ZDqTWL77ZkiWsXabKmssezq87QDlBnciO
	eAnz/U9LS71iUU2cYfdK+um6ohbq4VcO790nafXdWLtpJWIXB+sN8EQOStlTZPOV
	etzlYyK9bGmPkqoKbz64HN5UQ0YaUx3YZpuEgsZxE7a/kOtU7YDNEQ9YZXQVYKqw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpe88-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:07:47 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYK1N4030372;
	Tue, 8 Dec 2026 14:07:46 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjgpqf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:07:46 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8E7jo831064606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:07:45 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA62B58067;
	Tue,  8 Dec 2026 14:07:44 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEE2C5805D;
	Tue,  8 Dec 2026 14:07:43 +0000 (GMT)
Received: from [9.61.169.106] (unknown [9.61.169.106])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 14:07:43 +0000 (GMT)
Message-ID: <4c830373-ed95-400c-b707-fb8c65817b66@linux.ibm.com>
Date: Tue, 8 Dec 2026 09:07:43 -0500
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
Subject: Re: [PATCH v2] vfio/ccw: Flush notoper_work before returning from
 reset
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Yuho Choi <oss.patchbox@gmail.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>
Cc: Halil Pasic <pasic@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Vineeth Vijayan <vneethv@linux.ibm.com>,
        Peter Oberparleiter <oberpar@linux.ibm.com>,
        Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        linux-s390@vger.kernel.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106191029.469837-2-oss.patchbox@gmail.com>
 <4cb58287-4273-4518-8cac-aa3056dc28e2@linux.ibm.com>
Content-Language: en-US
From: Eric Farman <farman@linux.ibm.com>
Autocrypt: addr=farman@linux.ibm.com; keydata=
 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
 y8m0x6unNti2MZIUMy0m2gcE
In-Reply-To: <4cb58287-4273-4518-8cac-aa3056dc28e2@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: QMWyA3nM4RoA6Km4ThuhI0jMyeIWBZSz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX4MhOiMf5ceW9
 O6gOwW1TPWALKQSwTB2qMkbKNDsuaD34iZbdBmhHhGTm2IO/hGlu9Ru6N/V8cz6s3XCAix9dV9T
 7HudwKbZzJkRmK2NrBsVvtJtrWszw6KLEOztfG8aLIdoitOHht6RJLGfkITMjlkXDIVYFioHxy3
 1H0HpvNVzdZrvy+Y00Fim68/Rg3bcy1rWl6tRjzl5q0o50Gk1mnADJj3D3h2DRsBa+tGinX4U9g
 gBRghTPbMOIWLzk+Q+N/h49HHHXbI4G0ovc0o1aFk/5KYmBpsjyVebOxAfqUlmlKALXzUS+u4Gt
 FVAUGG1TwPgh0C4pXdcUkZP0TjAZP0QzgSGu5RHeTWmpjLCQkAZ3/IqZ7/yxirLle3jqcMIXph2
 3p04UKG9QemeTw5sAZLsdbW2xx/Y0SrHERZZAV0OuC+vgtJ8gEZqLGOxg3VMma2pTxo4J9DYUcW
 QCl7VmqacpxKXcjD1Kg==
X-Proofpoint-ORIG-GUID: 7R55Udi1dMxa0027a2dZex-e0iWeyA81
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX1X+U+wCZK5s4
 d+nmtPrcBfSOSOcu/DB9LPVPkDhhgFdKnoWwr7yGuvrUoPGuJw97Kc0cRGU2ywBJ8K55xu+yg0R
 XwQ/I/RWErkPRw7M7BQSI3UJZuUoLSM=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b180f34 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=eyoKOyWEbZ2LNz3W8EoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080048



On 11/9/26 7:38 AM, Christian Borntraeger wrote:
> Am 06.11.26 um 20:10 schrieb Yuho Choi:
>> vfio_ccw_dma_unmap() is the DMA invalidation callback, which must unpin
>> the pages covering the range before it returns.  It calls
>> vfio_ccw_mdev_reset(), which raises a CLOSE event.
>>
>> On the normal path fsm_close() calls cp_free() itself, so the pages are
>> unpinned synchronously.  But if the subchannel cannot be disabled or
>> quiesced, fsm_close() falls through to a NOT_OPER event.  Since commit
>> 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational"),
>> fsm_notoper() only queues notoper_work, which is where cp_free() then
>> runs.  That commit flushes the work in vfio_ccw_mdev_close_device() and
>> vfio_ccw_mdev_release_dev(), but nothing waits for it on the reset
>> path, so the callback returns with the pages still pinned.
>>
>> Because notoper_work runs asynchronously, vfio_dma_do_unmap() can exhaust
>> its 10 retries before cp_free() completes, hitting BUG_ON(++retries > 10)
>> and taking the host down.  A further CLOSE cannot help either, as both
>> CLOSE and OPEN are fsm_nop in the NOT_OPER state.
> 
> Does the the iommufd backend have the same problem?
> iopt_unmap_iova_range() keeps calling the unmap callback and gives up with
> WARN_ON(tries > 100) and -EDEADLOCK. So that path is also fixed, I guess.
> 
> [..]
> 
>> Fixes: 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not 
>> operational")
> cc stable ?

Yes to this

> 
>> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> 
> 
> Eric, Matt,
> 
> can you have a look?
> 
Apologies for my delay, but yes this is correct. If we go down this path 
the device is going to be hugely broken anyway, but this would keep the 
system limping along if it can...

Reviewed-by: Eric Farman <farman@linux.ibm.com>
