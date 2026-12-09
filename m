Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830634;
	b=iSKRPX+yWh7z0DVWIWCdF1t///LEI1Y+LVqnZKNrj4LLT5Ph5nOxommWEy80RBhDLiUI
	 GG9jaCsyj6ewMCQAl2ay9BoUm6d8jUI9OPFhl11D/lOfOsh4SuEuwPO+FfR0DTHrLrEl0
	 xID8w2Bt55ECLvRn9nmMu392FJBLjZXZiP6t3YFcM1I6jg1xTePT1/Rw5hPiTc/nt3VDk
	 Bugcs25T3el3naDXaQZ/pTHp/JrTsoTUKVSgeQRqOptQSdsznFxbvtBVpt2rvX3Rg2Lof
	 1itgdJM2RBPQMa4gTzRs+4HQ+X1kU7dick7oVIXjjHsjXcBosoTQFkw0VF5JyQaaogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+l6VMsoYJQ8qgdjCE73i/yTLLPhUkKZwnTSUjiQM3Kk=;
	b=rEMrS3r6SYhy3hGqbReNYNjWuHZljjFFLrLmT10dXU57qVGc+LVERAUKL14lLtdIoRoz
	 GCczAoVR3/Gl6e/xSKJHUuH8MGZ5L7dLcA1bqzDryV3HHWjCVS1ozqpaCstUXINzLKMxr
	 HvZ3AqlkLCCM0Q2jSFhy+HdliUF9WarPxoFLLpsqqeFp/8zYfTCNsg2C4YKbrt/CTwbzz
	 kbg3nA0cWWC272qdZ0DZC3tXLMfs58Wnlti3qu6nIFttI9lec57yX7uPTWVwwKqMdyOCk
	 /zrHLsr7sr8fcGo0feoZUz5LCTK8EszniQTp6OcwTmMMU4ydftXjcxKUivarGaJS4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E5+MhlmL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B839606A33F;
	Wed,  9 Dec 2026 15:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B839606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E5+MhlmL
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUUVi3495272;
	Wed, 9 Dec 2026 15:37:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+l6VMs
	oYJQ8qgdjCE73i/yTLLPhUkKZwnTSUjiQM3Kk=; b=E5+MhlmL34W6DhtP4bkbp3
	+2wQcJyw4kHIyB9/IiVd2fUsgc0TxPRFU/fA80PfxkEmXXL2Mew93m5f6W+9NmXY
	aqAvgnQblLK+bE+n5db/ZJDQOro2eK/PYew/wwpL/Q02/cMV4HtzDMxC5euBh8t9
	HRHRjZ7fSHCUvfKUdO1l93W3CjsNM+tt+lZo+yQ1pt8l9W2dyJrWsfFkwxNTFM0o
	rORvAeHwbC8fzXztgTt5f6eIihFzzWD28R5dgV+NQLWfE4+qNhE9svaqNDRBSOxC
	X0o6p51etdwlMdXoSLMSkkd3l9+rOnB9YmIU9wZhRNH8Umzd7Vcd7KG9OpzLKDQw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qguwx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:37:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FIRIK264969;
	Wed, 9 Dec 2026 15:36:04 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84k8c8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:36:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Fa3FJ6882216
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:36:03 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB0E258064;
	Wed,  9 Dec 2026 15:36:02 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A96BD58058;
	Wed,  9 Dec 2026 15:36:01 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 15:36:01 +0000 (GMT)
Message-ID: <62848fe9-4f9f-4cd4-94f7-653e274ec930@de.ibm.com>
Date: Wed, 9 Dec 2026 16:36:00 +0100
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
Subject: Re: [PATCH v3 5/5] KVM: s390: Fix dat_split_crste()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
 <20261207170946.56593-6-imbrenda@linux.ibm.com>
 <8a8efda7-cd26-4f11-ac13-b1781b539d17@de.ibm.com>
 <20261209162922.3004bc44@p-imbrenda>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261209162922.3004bc44@p-imbrenda>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Pn5BsBY4Z6CgoXHLIxC-PJug5LfXyz9Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX13H0X3UdSJRK
 wYNuaNga/nqlC9gRXTeMHUxucRA2SQVWlsjPEZNh5sywGQdfIQR/2YEtuTenu/JAZa49wnY9hra
 /uaypkUhajowS4P0FCSnoeQtWADVzfbki6rXtGDakK/uvOZ+pFSh4tBbsG2ll9JI1Q6O9EoBVyJ
 RRlDc++/XuA5i5UQM0LM4mPvkRCRMgZu6x7LNV551BmAGCAgygcuzRMeo9X7R5gKVRmGiV/6kln
 D4PQdLovXaX3CN60mCNMP05uqiNdosHsvQ6Vk1oTwDc22apikHyHWJKQ7EpFn+IOn+gU12UGkJv
 uWKE37CfMb5qoNYkOphV/Y6J/mMo+L+vl1/Q11zdlr4lsqi7KFLozvbsIeKE8z663KVm7kzGhP9
 fEfmQnMQytKMSoOnPrvkVPdCPCrCYJZxoXY51UqJ3XCO5L2M2+eai6Zv/M3a7DonP+rPhYuVhSo
 rZ0QIO9OikBCWHRwwsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2R4Hy1/iyRaN
 EBehRAgUSn5ySO+ixjhqiffSYXiu5+IHo50x7Wedl3r26TgEZAUaf7Y67BcfCPSCvTCBHXeFJup
 3V2BWSJAr3trbSe0T72KFWbjUpQJziQ=
X-Proofpoint-GUID: Pn5BsBY4Z6CgoXHLIxC-PJug5LfXyz9Y
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1975a1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=RTX25_eFXIpFdilNFOUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056



Am 09.12.26 um 16:29 schrieb Claudio Imbrenda:
> On Wed, 9 Dec 2026 16:00:17 +0100
> Christian Borntraeger <borntraeger@de.ibm.com> wrote:
> 
>> Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
>>> A large region-3 entry (pud) might have stray bits where the segment
>>> index is located, which is not a problem by itself, since hardware
>>> ignores them.
>>
>> architecturally those bits are reserved, so in theory this could change
>> in the future.
>> Luckily this is now handled by patch4 now. So this patch is just defence
>> in depth?
> 
> yes. I think there are other sources of stray bits.
>   
> This was the only place where we used the bits as-is without masking.
> patch4 took care of the specific source of the stray bits that would
> have ended up here, but in the future they might come from other places.
> 
> in general I'd like fix all possible sources of stray bits, but for now
> I want to make sure we don't get any surprises


Makes perfect sense.

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

> 
>>
>>>
>>> The problem arises in dat_split_crste(), which assumes that there are
>>> no stray bits. The stray bits were not cleared and could have ended up
>>> overlapping the actual segment index of the split table.
>>>
>>> Fix by clearing the segment index in dat_split_crste().
>>>
>>> Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
>>> ---
>>>    arch/s390/kvm/gmap/dat.c | 1 +
>>>    1 file changed, 1 insertion(+)
>>>
>>> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
>>> index aee22867309c..02bc874d004f 100644
>>> --- a/arch/s390/kvm/gmap/dat.c
>>> +++ b/arch/s390/kvm/gmap/dat.c
>>> @@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
>>>    		init = old;
>>>    		init.h.tt--;
>>>    		if (old.h.fc) {
>>> +			init.val &= ~_SEGMENT_INDEX;
>>>    			for (i = 0; i < _CRST_ENTRIES; i++)
>>>    				table->crstes[i].val = init.val | i * HPAGE_SIZE;
>>>    		} else {
>>
> 

