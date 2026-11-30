Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047829;
	b=4FjCeRykf0Ne+CaBnt/wzBQwhXD9uRpxCOLqLiOTMjXnlwYfCn0fGAN8cyZ/prURFSiG
	 qUBHFm2zkE2TW6gtnis7QRehySNb5FFC49nz5hF7DWWtCdRxAGB6vTOswVP+I6bwLvRIy
	 q7oGc5OBiRF9Y9MDCcLDYV6qwkyQRJpkjCwump3Vq163AEwg4ElaeALAgpKIqP59JYulh
	 jBTWxSWQljz7VfY1OmHvcO6h8EEJdkmzgMBuEIM4w0JDznLUuUFS7lDvyEDQxWI+taq8F
	 s1X633qp/Dma6PCChdwv+3A97Cs0LpsM69ox5FgrMrNns3dNsoYqzSBXswwG2rElBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xVNNBltmAtxBQQiTyVSRQehzzJZhAtdNDPZ/BDneaMw=;
	b=Wf1nnZk3I6EItadQxXJbKAk2DGS3O0BMku06scxtRj03mVoHFRoOG8pQxxvbuyDkqSMM
	 5c/hq1LJeK4CNf1nR33xCyCUX1OPIxjRqNjiC81bD1q5qxkcnpmb4fXvqHC5n13lbZ++L
	 7k7WWwDv4LYLgpIDgfGL+gyo62n3NbBD4/zQpdY52W3IdjRwfv7PKr2DBFWw023Bu6AMx
	 NwcKt5xOaltX7UyLmLCwUSGwFsBo7Yr6vZyIkPjfMvmPVLtztOCItia6yxBdNn51PVE13
	 Q06DpyEXz6hZr2ll/9e/aPYNYVSYkQKm1SKZ1UaKbeIPhL7MvSX+kE88VFrepqq974A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WwsNG9ym;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C24B606A338;
	Mon, 30 Nov 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C24B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WwsNG9ym
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYuqv2019111;
	Mon, 30 Nov 2026 14:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xVNNBl
	tmAtxBQQiTyVSRQehzzJZhAtdNDPZ/BDneaMw=; b=WwsNG9ymCV6zQROd0rzAKN
	l+oRVmmHJEbC/plsaW0caKKlckDVwahHcq0E5OZonJ2hOofpzw95k5rUu7M8EM00
	Loewl11Tjk65VWfgqLwpIHROt14A3JSd7OZITA4IdRq+L4+l2kIS71yehbWRHSZy
	YtcOGNc4s6I9oFLdMNM1u+ZgD+Kb/bRi1FP/WOMrYr7bcq1B+7F6iIuNM9u9OrX5
	NjYmjGCzK4JFRXtGxELWAGBaCKSjMu4XNBTovaqskNtwp35/ejdZjyU9z2vrWvO3
	5M9Fkthr36MhzKbTxgQSd64obn0tl3wj+8tWkzHzIPC7Q7owQuwqyzmE77uGsHKA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchfujr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 14:10:18 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJO1l090123;
	Mon, 30 Nov 2026 14:10:17 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxvwgv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 14:10:17 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUEADLp39846212
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 14:10:14 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E2CDC2004B;
	Mon, 30 Nov 2026 14:10:13 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E43520040;
	Mon, 30 Nov 2026 14:10:13 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 14:10:13 +0000 (GMT)
Message-ID: <142e48b3-6909-4aa6-a8be-cd48ecd2a78d@de.ibm.com>
Date: Mon, 30 Nov 2026 15:10:13 +0100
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
Subject: Re: [PATCH v1 02/12] KVM: s390: Fix potential leak in
 kvm_s390_get_io_int()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261127150411.221072-1-imbrenda@linux.ibm.com>
 <20261127150411.221072-3-imbrenda@linux.ibm.com>
 <5911108a-6fec-4c78-b348-2e48758f42c2@de.ibm.com>
 <20261130150415.53d2cf96@p-imbrenda>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261130150415.53d2cf96@p-imbrenda>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX9i0rXmDC+jgQ
 tnAyB1C0RHAMp35ZPCLmDtB6ZQKQeJ5a9JOnMCTlw/ll6clOL98C10cCu71Rm55QW+Vh/KsRkHt
 JoGc6C35Qyc6cbWySh3bOqD3Fyq28JvP1HKXXRq8LOalI/aIOPGFQmiAXlbr8g9hhJG9BKkiwwP
 SwO0pvKdMfdVFIIGlzBK6jtxD4qT6xPcZ17awiJUyVSlHbSniRztFhj33Rwcm3taE9/EbPAihV4
 JRRabkuD4D3jwY/wUwMA4xMA15MR8C1/sfIlmAZwVU6Wm8F/MVr5RhSrheBaeUO5R+EkH5V+YA1
 JdRLJF2nPQe2HOjDAgoj4/7spKKzTsRzxRoIPrCC1MVZPJlisW+m73wo6x4N89fGG3ovQtEuN+t
 Wek5heFAT24t1jQF4LycEQNEwRZh80pXNCTBZchq9s1FJh8f6y7gyr1iMUEVkGYMVmJI5VsrtfC
 gpjqXuk5oKHtTreTMpQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d83ca cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=XIhePHW4NSt1sgmx1xUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: omtjZ0ZaCzvXfMEsW0F4gAl2QB5-59xK
X-Proofpoint-GUID: omtjZ0ZaCzvXfMEsW0F4gAl2QB5-59xK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfXyS6+fXbhAZyo
 JaQ4WYgxa0Mly7x9nRR/zegS7rrMU6dnyTVMvBqlzxdbTKsZAujZ//jDel1T8cwVWyJlec/+oi4
 9Vfj9bQVCrDgGDZkr0tipREc8SaqUuw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300056



Am 30.11.26 um 15:04 schrieb Claudio Imbrenda:
> On Mon, 30 Nov 2026 09:23:37 +0100
> Christian Borntraeger <borntraeger@de.ibm.com> wrote:
> 
>> Am 27.11.26 um 16:04 schrieb Claudio Imbrenda:
>>> In case all of the following apply at the same time:
>>>
>>> * a higher priority GISA interrupt is pending
>>> * a lower priority classic interrupt is also pending
>>> * the pending interrupt queue is full
>>>
>>> then kvm_s390_reinject_io_int() will fail, the classic interrupt is
>>> dropped and its memory is leaked.
>>>
>>> Fix by checking whether the reinjection of the interrupt succeeded, and
>>> free it if not. The interrupt is still dropped, but no leak occurs.
>>>
>>> This is not expected to happen during normal guest operation, due to
>>> the large maximum size of the pending interrupt queue.
>>>
>>> Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
>>> ---
>>>    arch/s390/kvm/s390/interrupt.c | 13 +++++++++++--
>>>    1 file changed, 11 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
>>> index 31a6074feffc..33672f093322 100644
>>> --- a/arch/s390/kvm/s390/interrupt.c
>>> +++ b/arch/s390/kvm/s390/interrupt.c
>>> @@ -1775,8 +1775,17 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
>>>    	if (tmp_inti) {
>>>    		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
>>>    		tmp_inti->io.io_int_word = isc_to_int_word(isc);
>>> -		if (inti)
>>> -			kvm_s390_reinject_io_int(kvm, inti);
>>> +		if (inti) {
>>> +			/*
>>> +			 * The maximum number of pending interrupts is so
>>> +			 * high that this is impossible in practice during
>>> +			 * normal guest operation.
>>> +			 * Drop the interrupt if the limit was somehow
>>> +			 * reached anyway, and free it, to avoid a leak.
>>> +			 */
>>> +			if (kvm_s390_reinject_io_int(kvm, inti))
>>> +				kfree(inti);
>>> +		}
>>
>> can we do an even better another workaround? make the gisa interrupt lower priority and keep it
>> queued and inject the classic interrupt instead. something like
>>
>>                   if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
>>                           /*
>>                            * The floating I/O queue is full: deliver the classical
>>                            * I/O interrupt and leave the adapter interrupt in GISA.
>>                            */
>>                           kfree(tmp_inti);
>>                           gisa_set_ipm_gisc(gi->origin, isc);
>>                           goto out;
>>                   }
>>                   inti = tmp_inti;
>>
>>
>>
>> This is still a violation, but wrong prio is better then a lost interrupt.
>>
> 
> fair enough, since it's already almost impossible to reach this
> scenario, and dropping an interrupt is a violation anyway, we might as
> well just disrespect priorities and not drop anything.
> 
> Shall I write a proper patch, or do you want to do it yourself?

If you can do that, feel free. This is probably not super super urgent.
If you dont have time let me know and I will do it.
