Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950580;
	b=Via5l6qdfccMo3hsK5wJUHICTc0mtJuAGLsHW3qEwJf1T+5fOpj+j+iQrV4kbsicZhY6
	 O27cWQfpo0S/QVkCJJ0j0G7+pzgVnKoKOI9PW90cKNgTFRTglgmI/jSdM4Yg7DxPKb8iu
	 pniafLOQPiZa0gT9D5+vgrOlbc/4Q/hcjb9bcRSUpR/7cyGuo19ZFRZBGg84y/kehK3BO
	 SnMN4/SxQ37zD0kXJIMgDqYoLk0cKkobJrZwdikbRnY8p3KaCeIn9eE/h/QOmBV0OEcy6
	 cnXap52w6MXdOdfy8RqQOrGPL6Hs+tOneCoU7UaYHdwESksI+4JRe5nu7lI+a9FjY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pEwGih132laSPvy7NQe7zkwl6EP936ZHvJt4sMK4m1M=;
	b=tl3XY7Zp2eIengv05npozk8hoh6Chn4KkbtcT4BfyrqIXnC4ABdGzUWeeyItLonMA6fp
	 izkckFUJK+z+FKGkl6/im13lVrpSkGCRPvK+GC022UHrUBWfGR2ouaTL8KrmSAk4LEypF
	 NbS91nSUFP3Y3nhx8BKBzpgVVCFDYbWTuMeQvOFWm9Wp2VBcS5a6iLUJx3JAyxK/JIcrZ
	 IjEpVUuhvCdat36zb8807xmsGkiU/P1Vq01GUYK+j/9oQSjUNwSd9uV6J3jqXXvZ35MEm
	 KAaNds2iNTkPOcPw/Y4md9evaiZulCRJ9y/VJCaQHXiXJmtO5MSqI/0PGkDUlCq1JGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pa12OZYI;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3925B606A31A;
	Tue, 22 Dec 2026 14:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3925B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pa12OZYI
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEUDM93296352;
	Tue, 22 Dec 2026 14:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pEwGih
	132laSPvy7NQe7zkwl6EP936ZHvJt4sMK4m1M=; b=pa12OZYIiiCtOUMJtxPD2r
	YPvKwtIMdIj2xCITaaG6wCqlkgi6gMC4kzMd9E8zBvKEqgkXxaDeKSVVJ6duutsr
	H1AN0JkigjwB3sz7C8hQOsJE4HcOf+UOPoVnIgJkoDXNmuraRd1v6xLe/rn3bYGh
	x+l9GWfd8YIFPPKOpCeqck5WL6qiIj0c65dPO55Eg+6OKTgTLI6ERNtWFSkXiqxh
	uhMiyVGwWuXu08nMAPMasd6oi4um9ni2v1aZJp5R1djCKGSUp6SkvLcfKtA0gafr
	hdldCY2MfRUwNlfdUzy6F5UerilVWnAQJF42/dmMzjWJi+O9iu0hMmHm/13YJKQQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm6gd5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:59 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMKIo2000299;
	Tue, 22 Dec 2026 14:42:58 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh117b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMEgunA33554998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 14:42:56 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78A045805D;
	Tue, 22 Dec 2026 14:42:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6F9BD5805A;
	Tue, 22 Dec 2026 14:42:55 +0000 (GMT)
Received: from [9.61.9.220] (unknown [9.61.9.220])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 14:42:55 +0000 (GMT)
Message-ID: <9f1fe22e-5f52-48e8-a3d7-b03a05fccfc6@linux.ibm.com>
Date: Tue, 22 Dec 2026 09:40:51 -0500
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
From: "Jason J. Herne" <jjherne@linux.ibm.com>
Subject: Re: [PATCH v5 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-4-jjherne@linux.ibm.com>
 <sashiko-outbox-283302@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-283302@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX9xcZeVmgVIQR
 KVjGN1ChHx4cRhi5pQm36Zck1RiX6V2/vboBZxAKFyFJiz/rDGRZCSQWEVWC6i4IBB6ugRsN4Wa
 1YbpmU/IciOt/p92hxhVGTsZ9ANRgYe5DthLwitEOE8vT2c1WYM1hnJUrCkbW4qpuNp6c2o9nPw
 +lsjCDll9PiWRgoiMs98iLRYGrrx2EeOGEPpFEicsnVxBNaEp1Wz/lmMmlUubcteQzVT1kNba+R
 QecuI4Jxfmupx4UodohJoEHpoPTSQSo0uUeDBCxlpndmOjFkUwFnFQ+LgH/l9fapbRgIWPQTS0W
 yJds+c0iKR9xf79hibJFWtWrkUxi+j5NaT+CE5mNWRxh0osxnoGwDsHXv9WMRayW8gIPUon5a2Y
 2Fy4ukP2Q7pHcyFHNbifIEzxOjqQBEMqHwgorbrmRzkiuM9eBoV6+/zMDi3EGgzpDwYA1e7qSq3
 I16qFsjlmd2ntm2s7hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX5j/9Rvwq6nMP
 gAHJe2K607KYs9y5KMwfUbpbCKXWZtrHmYa0hsiguxzwImV/+oQNBazuEgEGCrAJ6s9y6OVoaRL
 mEoOi5xXzxBPf35fdhS+8J4aLa95jPo=
X-Proofpoint-GUID: xao9MmC5tjdYBsms_7NLvDvBcx49ZUwA
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a8c73 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=LU5XMiqtRW-_RT2XkvUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: xao9MmC5tjdYBsms_7NLvDvBcx49ZUwA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220041



On 12/21/26 3:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
>    still reference it
> --
> 
> commit f1b90bf3ca81b786659456987a1674d601d8a48a
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: bound the wait for queue reset verification
> 
> This commit adds a 2-second timeout to apq_reset_check() so queue reset
> verification stops polling when a reset does not complete, leaving AQIC
> resources allocated and marking the queue non-passable.  It also factors
> ZAPQ status handling into a vfio_ap_zapq_status_check() helper.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index dfb3928d4dc2b..d514e1ea0cdc5 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -2002,6 +2035,28 @@ static void apq_reset_check(struct work_struct *reset_work)
>>   			vfio_ap_free_aqic_resources(q);
>>   			return;
>>   		}
>> +		if (ret == 0 &&
>> +		    q->reset_status.response_code == AP_RESPONSE_NORMAL) {
>> +			/* Tapq rc is 0, and the last zapq was accepted. */
>> +			memcpy(&q->reset_status, &status, sizeof(status));
>> +			if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> +				vfio_ap_free_aqic_resources(q);
>> +			return;
>> +		}
>> +		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>> +			/*
>> +			 * Reset timed out. The queue could still be active so
>> +			 * leak AQIC resources rather than risk wild DMA write.
>> +			 */
>> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
>> +					    AP_QID_CARD(q->apqn),
>> +					    AP_QID_QUEUE(q->apqn));
>> +			memcpy(&q->reset_status, &status, sizeof(status));
>> +			if (!q->reset_status.response_code)
>> +				/* Record BUSY status so queue is not passable. */
>> +				q->reset_status.response_code = AP_RESPONSE_BUSY;
>> +			return;
>> +		}
> 
> [Severity: High]
> Can giving up on reset verification here leave the unreset AP queue
> referencing a freed GISA page?
> 
> In vfio_ap_irq_enable(), ap_aqic() programs both the NIB page and the
> host physical address of &kvm->arch.sie_page2->gisa into the queue.
> When a reset times out during teardown, vfio_ap_mdev_unset_kvm() ignores
> the -EIO return and lets kvm_arch_destroy_vm() free kvm->arch.sie_page2.
> 
> If the still-active queue later delivers an interrupt, hardware writes
> into that freed host kernel page (DMA use-after-free).  If reused memory
> has matching bits at the GISA IAM offset, it can be linked onto the GIB
> alert list, where process_gib_alert_list() reads ->kvm from reused memory.
> 

Addressed in reply to Sashiko v1 comments. tldr: Valid but deferred.
