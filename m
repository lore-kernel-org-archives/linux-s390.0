Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614586;
	b=psY3IJooxmBiI2iIah5UQ969QW2mNPR6bkHhz7OqVI6+FEVU1mInvkr2ts9JZGHuSPyH
	 FuZyxliLZGdgQ3UMJ2v7k6ilpfW9kTzRXyyq+YA/I0YJBBDI1RNmX9/P8Tyb9O++Ebztm
	 MMHfEARdx99ta2eb9fTPdkBAZRqwvDOCK94xwsZnBZAfc0TTJqHED1s8CHxxSDj2We9Mk
	 LwAkBNSdbaw3x/a5KC5bvAmwjI/o58073LcAdxCVMna5+uesrqEDQBOo99mp+O2t2cRF4
	 jCmQDMTWNkvd7JH5VYYHcFDh5N5VOTH4yTla9cgNU7/zVYGj5xGiMW1iMFr951cSovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=44QnS2lvZDYzeLirTeTmqwV+CyUMolxL3f87Q5oXwNE=;
	b=L3m/9Ao9vmV6bW/pwAo3kHX0IxLSx9rMjJ9BFLGomqVSp06rU2nHXHNg22ICyQzyObYE
	 MfxVBL56Atr/rxFp0OtL4aVl2KDqbSWPpkNA0fSuIYarlkHFnUO7yUD9zXPufqFLrRhfT
	 A2tZYus+7eSf4Tkpedca+1LI1hnu1TE+bVW2a8qhlwgheTPm/Ed27eznBeEj8aq1R9Sjz
	 W5i4nAHkK3GeaRAffzi2+BicBb+W7HWfyPuSX4XXQ8CeN7/ibnGaUCSvVcKAXPlajqPHN
	 VUpQHHqQ7uQaV1HEaZD3z6Ogen67ycE+Oh1YHmHKxrgHix8BI6RG1ODzgihXKeuhVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IPe7Gs7n;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4F5606A31F;
	Wed, 30 Dec 2026 07:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IPe7Gs7n
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70KML467857;
	Wed, 30 Dec 2026 07:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=44QnS2
	lvZDYzeLirTeTmqwV+CyUMolxL3f87Q5oXwNE=; b=IPe7Gs7na/DuSwnAWT/OSo
	UoBnzKlR6OM7dVyvUoHZkrih5XdoImkk14xG88TyiXF0USUSbU67zFRbY9vKGsWO
	gsQp9+0uGxmFbY301rtRW/q745T0g0Ll3EKQQZ5wFFAQLonbE5in7X5A+XCCNt9N
	ezqpDc/nr4XXe/1zTDH5DjBirAA1bA4Pk11H2UHmu2YRY3rti/CjWmSaftF3aIzl
	0FzxNIfwFvf1hAVNwjtNczraxME9IPvQ5UupiHhKH0Hu3csXjRiw6Pheo5gpyHbz
	srDxbotGLZPv6OKHEcnVFZE+gTyogfbgo0oLtAkQqzn3uDj3lsnZOUHaZ3GlT2vA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40e4w7q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 07:09:38 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YMHZ999783;
	Wed, 30 Dec 2026 07:09:37 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgtmm0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 07:09:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU79aJs197582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 07:09:36 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD8EF5805C;
	Wed, 30 Dec 2026 07:09:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 504D758054;
	Wed, 30 Dec 2026 07:09:34 +0000 (GMT)
Received: from [9.123.15.38] (unknown [9.123.15.38])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 07:09:33 +0000 (GMT)
Message-ID: <df41528c-a8f0-4ea0-833c-ab3b21e997d7@linux.ibm.com>
Date: Wed, 30 Dec 2026 12:39:32 +0530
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
Subject: Re: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument
 updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
 <sashiko-outbox-284129@kernel.org>
Content-Language: en-US
From: Nagamani PV <nagamani@linux.ibm.com>
In-Reply-To: <sashiko-outbox-284129@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX8/jV8tX7RmIL
 GlwwA6aaMIQPvYHhKwaJL4AgR8FQaoeQ8QwkwIsnmTwZzw+lyNzPrp7GwHPVkBeqtMV1UEjpS9k
 rUhvQYwgusrE/ddj3xo3aGnlvA2Gp3U=
X-Proofpoint-ORIG-GUID: YCpyNH_yKu8xeilUH-ao25C6r7g2M9x5
X-Proofpoint-GUID: YCpyNH_yKu8xeilUH-ao25C6r7g2M9x5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX9MSmT8HhOY6f
 foV4PNTFDRM7tzii9s4IN4puImMRW9kSiNXAIDNJ9+FNmkiCnZH+FUjGdtwCHr4VTSFy87GKuqY
 1kFr59LbghIfk0xhjOoNW58c3RfXeB/kv43U+/+PAyDalvfNE98kmsj4RMLX+WF7u8vZGFsrp/a
 bvE8IvEgQhvYyB/TjbZpYIwJEQEbzkR8pry0jATesyLDEBbmNxU99sy+ryGHBQKI2OewUbE1Ioj
 mwxRs7VJBUCE+DL+g5l3hOEx4BavwISGug3FiCIBrXQtgOqrNzEN+Q/ib3+EkmViSaVfvzkFJ9E
 NJ23dcdfUEhBZVmrYvuL2QFzuxbNeX9aaHpVShhDxeooq3YNlzXgtrqSx4gDRiNsXlNlRKk9ph+
 FhVeyZrtbPY4pchfO1eSSqjYNMTbU0AFUztc+cJAORsLgVSyxhYdNbvuDQTIofUivNTOmih2DJg
 nc866egAktnX7MmBK/A==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b34ae32 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=aRPlPRMa2KhdUX1lUzYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

Thanks for the review.


On 22/12/26 3:57 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can an ABA transition on timer_pending(&this->tl) cause fsm_expire_timer()
> to deliver a cancelled timer's event?
> 

Yes.  v2 adds an ->armed flag, set by fsm_addtimer()/fsm_modtimer() and
cleared by fsm_deltimer(), all under the per-timer lock.  The callback
delivers only if the timer is armed and not pending, so a cancelled arm is
never delivered.

> [Severity: Medium]
> Does acquiring spin_lock_irqsave(&this->lock, flags) across mod_timer()
> add avoidable overhead on the CTCM transmit hot path?
> 
It adds one uncontended per-timer spinlock next to mod_timer(), which takes
the timer-base lock the same way.  I have not measured a difference.

You are right that only priv->restart_timer changes its (event, arg) pair;
I checked all fsm_addtimer() call sites.  Binding the pair at setup for
the other timers is an optimization, not a fix, so I will send it
separately to net-next once v2 is merged there.


