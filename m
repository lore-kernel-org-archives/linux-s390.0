Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730837;
	b=Vicb153BsXDVBmz3+MMVB/Kxt3utxu9L6q8mf3LEZ1tE7Le/IUjFTslGtQ40H0EcGuge
	 LkMqxhwYE9ZnEPZRSKYXEsV542NTUlsdCjl/w6RnWwEVWTiJRA9GojyfHYosBp9pM4njC
	 /bI+qu03F4Y1U97egKUepngEz0xQDqbiws2h0iBtEelaD+v+sO5MkFNmCCw0bmTDkcIza
	 O6uJWJQMmB0ly2NGFYGLtQ0/MJ4E/ETGYDR375oviTEfJEGw8vGmF/m5O6ZhZdamlxHpg
	 7AhBOjUM0GToQ8x/ONHTWnGXuhs6tBQ4AHFgXOptXgKYUYPP9FDriZnATXfKdmw7V9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=krxmXoZ8yobVL/5aN5FOKsFyI1o5+SCFw9MmtkVW4JM=;
	b=v8ZzNJlD/EtNLUO7Pkli3+1X88OkLEFOTixjrjCmLJFyc3QfKEGfnVAf+vKSirgKGAYM
	 xgjKvkXH67Hb5OwmrZjNjzZoTrfFFdc1si4ZcCmlddZFpYVSH/ZnpnRF3SwdgJwgXtQiV
	 NcUMr8eokowVfAmAF42HzY/rfqSgkaTD9zAFMnURvJubGmvI8z06KkdaAt6DTMCon0+7R
	 SCKHC7Yf2CJQyuGEcJhuC53KdqxCKbhkSDReGlvcsqBnMr35fxNL7AptkJjUrVRGaeGqz
	 PlezhGI/AHIUILS/PriTBPFV9HEpRgauS/L0yeeliQNBcDD9wEMIrkEMeMIxPNTeLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oyr4EJ3A;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CB1606A31D;
	Tue,  8 Dec 2026 11:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oyr4EJ3A
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BU9x83274558;
	Tue, 8 Dec 2026 11:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=krxmXo
	Z8yobVL/5aN5FOKsFyI1o5+SCFw9MmtkVW4JM=; b=oyr4EJ3AwUqvI4zgAukPTa
	9bWhXeE5GjVOTmbYDW5ffxXpJfMv72wfUSICjNHd3MD3DUWB4X+Os8xkivcxxY8r
	jgo3OiE2rAQBSBTLpD4cLTYeWbUdjq+/4mg4hYvgxihud3rZFp8mv5khdiDnx9/T
	mXYMCKn2YsUGUlFT19FcY/reLBOr2uN0B7RnCzc/aMquO4EyK9a503p7mkWp4TLC
	QAm1IqTn7AbeLTaAl4URNPq6hy2U0xowKu6E8jtPlm0v8Q4NekPvzOdbKBC8E6BK
	SQZnHpBbOdgQC32AhTX/D0scZ9T6bUH3XQ3Y7KAZSak0eVoP14trnpqLSI9ilvHw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnx7v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:53:55 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BYU0o3336834;
	Tue, 8 Dec 2026 11:53:55 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtb21-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:53:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8BrrdF31523408
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:53:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9ABF858063;
	Tue,  8 Dec 2026 11:53:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2983658058;
	Tue,  8 Dec 2026 11:53:52 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 11:53:51 +0000 (GMT)
Message-ID: <0ef908ef-7913-46e0-a099-58498a324896@linux.ibm.com>
Date: Tue, 8 Dec 2026 12:53:51 +0100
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
Subject: Re: [PATCH 01/10] s390/sae: Prepare handling host interrupts during
 SAE execution
To: sashiko-reviews@lists.linux.dev, Andreas Grapentin <gra@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-1-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249798@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <sashiko-outbox-249798@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: LP9CKITnEwfyQ9uyeZA8XiJud0DWZcB8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX61INwh0eDMlU
 QmxNQNvGywGGi1WEHyMiWnd0Y679L+hn+gsk968LAfF/taWkrnkx5AFOvKLlZIglhwDMPstgy32
 l2nJTPfR3MCeCM1BohbPUJ0xLesMLrwz3ps5N8hgu5c0w1lRq6FdGf5G6JqLQL8pdE9dAF60E3C
 iXBUdRd2KGp9EcuyQ6nlWm2oV7YbRar+/p1FRGgOJuYayVP80dh8EYrdP0bg/OBp3NhNsoTuPKT
 kax8VoqKL/kU4EFd0Lx/Kc/zFj9Z2KMME3ZSWxzLKlqMdIl3ZOCfZyA2yOsr6V+7P6vPoYF9dGZ
 o8s5tkglerrQJasaYscu6OlnTD2Aw8SMnsYgNqw8QXXEjnaNvFU8EQ7nt5rpeTY4L6EEsXTR4QM
 gV+I0gFsyTNt1wWk1Yj+x3uiZGK68OXGxe5UH7NDcIYjXVnyH0Yc5TSRiDJlH92ja6p2DpaKb4h
 82njctZbrv3nZ/O0BmQ==
X-Proofpoint-ORIG-GUID: LP9CKITnEwfyQ9uyeZA8XiJud0DWZcB8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXxnIHw2YDJnAN
 LZKup6O7+SAktVQnoq7/hPVEEVTKe8LwSr5f1sEetKUCE/7DPKV0W/GkNoSdVz/B2mpsg1cLacK
 MDXVBNXe7M3O8nNm4YByYI9vDly1b/E=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17efd4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=2Pp_F38hAbWxxqxXYrYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038



Am 04.12.26 um 13:31 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: s390: arm64: virt_to_phys() called in noinstr
>    arm_vcpu_enter_exit()
> --

virt_to_phys() now runs inside the noinstr window, but the SIE path
does the same. Something to look at later.
