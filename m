Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649379;
	b=LyKbomvDyILKUqnu1LvbDp1uV7EGab9Qdshihxroq9gelbiS0luTpxf5qDrrK63ZaHUX
	 tNtaUX+iF74OHU2t0XOqRpJ4T/QT1rtCozk40sW+q/tJ8DwdyohJRKPzTJNqo/I5i9zjd
	 MxETjAso0npoABK2E6fLgWiXgU6A6MQGu/JfT0/1DyejL7rW6fSztVPnpdQ1yikdogc/9
	 GPKxtEDxo9WyrKstNC38r400j4GnBlVIdAuJliu+Ooe5um7URw4ggTN0/Vjz5miMfaG5O
	 rBzl0CD5N+ZJrLAw8ZdLq75DJZC3UXYWzzSlL06jrg4oP9WAYKdSDVUJ7Whb1CDMIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qapiaDLsjuhHzebpzgxkhB5ZbzWyX9ZpS25wLZa/ZQc=;
	b=afZIhMPZ3eIbwsdlNhvQpT3xe3TuU7blwjix4P4LOJm/08X5iHVg1F7Lwb3LovHQ5EcX
	 PVbykWRl5NzfoUsUaqbN4jnHuJsa+z/SEm92iVsAdaE6pH2laIQ9TxsOmmMOAz2aPkIED
	 kUbl6UAFyLOExiBwrZt19sgQugxp6onz0sAv9CzFo9NEQ1vxWorZ3ekRBquHhcjf3n6ot
	 mBQs/YZfjnJHMr/lYCom9dCeLQ3aNjTmnQ9TY51iwWVp9l5v2PmVHhI05DraON4sB8b54
	 9EP7zoyuhl3oVCQIWIVIdPRDXy9akKoz59cuQbISKVT2q4KL+K1QjEstI5IqCMKskgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F2RLpYg3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AED7606A322;
	Mon,  7 Dec 2026 13:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AED7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F2RLpYg3
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULPR1912668;
	Mon, 7 Dec 2026 13:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=qapiaD
	LsjuhHzebpzgxkhB5ZbzWyX9ZpS25wLZa/ZQc=; b=F2RLpYg3mHx4qm5iAfD8Tx
	VWj6oa6fhrZ7U9frhg8vYz9E5v8AYhNcxy5zHiEpKxL4+YNCFwrxGTzkl4qyO2Y7
	nFlFN082HSVLCMgqp85hpTOfH+HjWcJ0sY3SY4rL/Wg8pDZwJerv3HTtRuL0cWNC
	Wml0C8iy/WrIlGqxCiJNA9+h5CRDqui71TTvxFDiFoopD81pbrCAT7WvV51wKZ5y
	pFxBGxUlxhWoprI7PXVtNHvSAS4tQdBI1p5InMIFjEFo9s4ghh5VHh2I0qZyNLjG
	+4hr1msQw5sqi0YWwBApew7UPRm23twFhdPVFiwI245vEVlrHDlpQ8pgL59OIXrA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0nrq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:16:16 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYFWK1641653;
	Mon, 7 Dec 2026 13:16:16 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavn99b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:16:15 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7DGEsm17629718
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:16:14 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 164BA58060;
	Mon,  7 Dec 2026 13:16:14 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D67D35803F;
	Mon,  7 Dec 2026 13:16:12 +0000 (GMT)
Received: from [9.111.32.229] (unknown [9.111.32.229])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:16:12 +0000 (GMT)
Message-ID: <22cf14c4-6cb4-430a-b712-1fc32b3f5ed2@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:16:12 +0100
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
Subject: Re: [PATCH v2 1/5] KVM: s390: Only allocate page table when cmma is
 enabled
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, borntraeger@de.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
 <20261207115911.155224-2-imbrenda@linux.ibm.com>
 <db12ba56-1e63-4d92-9cb5-d71d07c54bb2@linux.ibm.com>
 <20261207140210.19a8cac4@p-imbrenda>
Content-Language: en-US
From: Janosch Frank <frankja@linux.ibm.com>
Autocrypt: addr=frankja@linux.ibm.com; keydata=
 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
In-Reply-To: <20261207140210.19a8cac4@p-imbrenda>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16b1a0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=t1g-u_-ZrriC3Bs0gigA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ooq24dpAQ_RK90MMdwJW3R5YJ82WQYzt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX7xUP0+TuJCGV
 m/hM94ekmDawXMJN6pg6xk1q4rGG+leVtNBXKHTif19g7tDsuE01ghgIr54er78qB/x+NFJD14t
 BqVKG6uTRMVS5Nj07R5/gtg3laSyJV4PX4z5NYOADNzYCtbhrk5LQHGFLhyiLyUETF6+Z1roZMF
 EAwbY2J9jcLM3JJUyBKTM43SFEwhlO0Z12T5vMDABZA0lBWXtRZtE2hml/VoNT1qUT8Fw/DpxQB
 wgbf0gm4/yKxqm3Y6RsL20qRpLL3hskIPsstoEsU2qDQvkcRIOErKkb0B8Jfs0FiEfEZM8HKCDZ
 1JNWJw87HENRpKrOz8XUcDdP1LlHO+xkRBhUQttjDg/L0/N2hUbMVUMNngQc8GvpIAOQmJwiG/F
 VlPuWjuaMKLTK7ThT7MKOg1XzLD+tzZfp24fCqmE/gp4C89y5rjH7RZ2Sfc5on0/x/tvE8jHSRm
 hkG/FyuBXYL6gpfO0aw==
X-Proofpoint-ORIG-GUID: ooq24dpAQ_RK90MMdwJW3R5YJ82WQYzt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX8Q8zniNRfI+q
 UElqhWvdttoW2De9lxBMUmVBJ207j7nb8jxuNwQ3eDdAK1XLXlXoQ7lj3dssCba8wcSCc4RVbQu
 3Td92x3u3BDW6UbStpeHekXcWQmVuew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

On 12/7/26 2:02 PM, Claudio Imbrenda wrote:
> On Mon, 7 Dec 2026 13:55:17 +0100
> Janosch Frank <frankja@linux.ibm.com> wrote:
> 
>> On 12/7/26 12:59 PM, Claudio Imbrenda wrote:
>>> When a guest-originated page fault happens, if CMMA is enabled, and if
>>> the fault looks like it is the first fault in the segment, allocate
>>> only the page table, and do not attempt to also actually fault-in the
>>> memory. Whether the fault is the first one is determined by checking
>>> that the gmap tables have neither page tables nor large pages for the
>>> faulting address.
>>>
>>> For a CMMA-enabled guest, the first fault in a segment is almost surely
>>> caused by the guest running ESSA. Once the page table is in place, even
>>> if all the entries within are not present, ESSA will not cause any
>>> further page faults.
>>>
>>> If the origin of the fault was not ESSA, a new DAT fault will occur
>>> immediately, which will then go through the normal path (since the ptes
>>> are now reachable) and actually fault-in the memory.
>>>
>>> Without this fix, ESSA will cause a fault on the first page of each
>>> segment (1M block). If userspace is backing the guest with huge pages
>>> (hugetlbfs or THP), the page fault will be resolved by faulting in the
>>> whole huge page. The result is that, at guest startup, the whole guest
>>> memory is faulted in, since the guest will usually mark all of its
>>> memory at boot using ESSA.
>>>
>>> With this fix, no extra guest memory is allocated. This will also
>>> prevent the first page in each segment from being faulted in, regardless
>>> of hugepages.
>>>
>>> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
>>> ---
>>>    arch/s390/kvm/gmap/dat.h     |  1 +
>>>    arch/s390/kvm/gmap/faultin.c | 24 ++++++++++++++++++++++--
>>>    arch/s390/kvm/s390/s390.c    |  1 +
>>>    3 files changed, 24 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
>>> index 79efc56710b7..d273956b3eb7 100644
>>> --- a/arch/s390/kvm/gmap/dat.h
>>> +++ b/arch/s390/kvm/gmap/dat.h
>>> @@ -522,6 +522,7 @@ struct guest_fault {
>>>    	bool attempt_pfault;	/* Attempt a pfault first */
>>>    	bool valid;		/* This entry contains valid data */
>>>    	bool crste_region3;     /* Whether crstep refers to a region3 entry */
>>> +	bool guest_originated;	/* Fault event actually generated by guest operation */
>>
>> Can we go with mem_access, is_access or something similar?
>>
>> bool is_access; /* Caused by r/w access, not management actions like
>> ESSA. */
>>
>> For me, access would be a read/write and essa is a management fault
>> (PFMF can be either depending on the selected function).
> 
> but ESSA will trigger it. the point of that flag is to check whether
> the fault comes from the guest (actual fault while running the
> guest), or from the host (i.e. ioctl or other faults generated while
> interpreting instructions)

In my mind I read this as an essa flag...

The drawback is then that we'll get one more fault per 1MB if it was not 
ESSA. That should be reasonable.

Why do you fence that between guest/host originated?

