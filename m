Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732759;
	b=xTkSJkvYdRrSh+ImEKJnHRjMyBFBaYlymcWCy2O4K8RPyKZOQlj9QI3u5EFni7Vnb6pt
	 loT9/6ZQCTY5iBBBQLplvHEyRg9Y/nxSyTnTmf702tl1J/+SjfbmGqhAM39UMcuXp3jJ4
	 TzE3NQSCiqzx1U2ZGchz84WqlwcsE/5YzVvE+jkj/+H07w2gjYfeA7R7p7oh07vqZCjwo
	 htzhRX9CbDV/05rSr4FU/qs6lxlL3bZLRJrjXDo/0ay0glQkvqyUSI1lP4WvUQfUTlJZe
	 62SJ25ep3psc5aO0kNm61g9qd0Xi1jjeIAgYjQRiLJMVOOMIiq1tkNBcI1J1g9TyefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gc6cOZ4+LwOKaUjpSucXrRkHl4KsSBKhvi56mWWW3eI=;
	b=5RVGJAFmMCAi7c7yE6odljSr9c9S7VDw9QNVb7PSUio94X7jfSi6RVxrw+ynpIFxOcPc
	 X3+oqwbraRms8hHPuCQOYxFlUmMcUJjvltixe5nqCA9EVD5ygaSrsCPEFMSoVSHZh2nZ+
	 6dj3W7ESPor5i0yugKFRiWycClVSvHlk+1/Og98JgFvevLdH/eahzMWImp4raezyUt52a
	 hoVx5vlzCA2AwZg5X5pK6ZdceXZ/b1fvBl1OB2IJOk7kXsRL076Kj3JaBKLKZVmrgF2Id
	 Tcb09AtPQP6wHvn6yChPnp3rtLturfeEAG/RLDOznifiY5UAjxZJ6PV2PTXT8793t/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fG3xnovg;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1802606A31D;
	Tue,  8 Dec 2026 12:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1802606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fG3xnovg
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BUGAL3640243;
	Tue, 8 Dec 2026 12:25:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Gc6cOZ
	4+LwOKaUjpSucXrRkHl4KsSBKhvi56mWWW3eI=; b=fG3xnovgDY9ZPPwihadzoS
	RDMo4XTqOvu2kudb7kk3HMVD/YO5lQ2fmVE86gGnyIRl+MmViNLERyJkHNWTkwb0
	AlKG6UEFfWk91ulcS7jdGWPGN0OWGIHYbhN7z1WG+i5dJSSm1BfBv0cZV16KDKxZ
	DqCqPQJCAiUPklf++XWRWDd3ScbjqhsYVnsTb4MVzH1rYztaNQ8YbJ/fNPP4Cqdn
	YrCWeeBxZlZjwP/Ec3/cmOH6ADokgbdQziIjwoqTY0WIRS8hE0Iv5eJPF66py9C+
	vmslkxwInna+FlS/xa1t1Oh0jN0CUO7KD4ZZhbtgsxd8S+93KdBLzk7bqloQMCeg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7k559-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:25:57 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BYUad2943464;
	Tue, 8 Dec 2026 12:25:56 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h24s1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:25:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8CP2Im28050074
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 12:25:02 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2AD258058;
	Tue,  8 Dec 2026 12:25:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4DA1F5805D;
	Tue,  8 Dec 2026 12:25:53 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 12:25:53 +0000 (GMT)
Message-ID: <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
Date: Tue, 8 Dec 2026 13:25:51 +0100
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
Subject: Re: [PATCH 10/10] s390/perf: Recognize SAE guests
To: sashiko-reviews@lists.linux.dev, Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-10-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249794@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <sashiko-outbox-249794@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX7taEUJ25f2KM
 kwrGib7WoXFmufaorFCFQJZ5/gs6o5KJdWRF0ehlqnWuMcBWYfjoE576aJw2aoEaFXSOQsAPmME
 5CgUsDQ7Ft09C6TLzwtT1iEE4f/Sbpt3f2QjmyUOQ8+d3StJ9jFUyc4Eis4lhvKlkBG83FIY/dO
 DU7i+eLthQMoWwr0ILyU5hjhoUpVL1JqldnE73B7FCVDY8a1yURb0yPdM1L0pnSeifJqCS8fWAV
 xoWEL6g00x0MoCGiU1pibqWFUMFn9vX+DXoiNf8gLLGehoQRKGaBBD4UGTgZublSL7HXbokJCoB
 bIFGxEXm8D48ZpmiwfIWYqP8A3d5hUV0jLfHOoHC6s6mtzX+wQDNZ97mncLtHnX6i/W2zBb7L0K
 wPK7HSZNYBRDXMViR+tywWGhuYMd5r7j9jXQSC0f1Psw+SE8xZUdAOP3H6V93ovLec5TSFDp6gt
 CijYJ9tB2vZVPMJbj0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX7ton3LmWMgUn
 c3e+wT9viy2FbIjuX2NkHbabA9PZtXI7cCULXqlVfG4eufGfM+iICG0pycsSwfGuDgxFfyesMRs
 8lh1hYz9tqioSnRDBtKCWOPBLBVzLcQ=
X-Proofpoint-GUID: JV-fujqBEjahjqH-zeDtxqr09kOYp5oQ
X-Proofpoint-ORIG-GUID: JV-fujqBEjahjqH-zeDtxqr09kOYp5oQ
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17f755 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=0HL7SomK31eXBuvr11MA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040

Am 04.12.26 um 13:30 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] s390/perf: NULL dereference of sae_block() in
>    perf_arch_instruction_pointer()
> --
> 
> commit 4b5d91e0d26617e654b0c5cf570e3076efc5d4a8
> Author: Andreas Grapentin <gra@linux.ibm.com>
> 
> s390/perf: Recognize SAE guests
> 
> This commit extends s390 perf guest detection to recognize ARM64 SAE
> guests alongside SIE guests, retrieving the guest instruction pointer and
> user/kernel mode from struct kvm_sae_block.
> 
>> diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
>> index 606750bae508d..00464fbe33ead 100644
>> --- a/arch/s390/kernel/perf_event.c
>> +++ b/arch/s390/kernel/perf_event.c
> 
> [ ... ]
> 
>> @@ -33,31 +34,64 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
>>   	return (struct kvm_s390_sie_block *)stack->sie_control_block;
>>   }
>>   
>> -static bool is_in_guest(struct pt_regs *regs)
>> +static struct kvm_sae_block *sae_block(struct pt_regs *regs)
>>   {
>> -	if (user_mode(regs))
>> -		return false;
>> -#if IS_ENABLED(CONFIG_KVM)
>> -	return instruction_pointer(regs) == (unsigned long) &sie_exit;
>> -#else
>> -	return false;
>> -#endif
>> +	struct stack_frame *stack = (struct stack_frame *)regs->gprs[15];
>> +
>> +	if (!stack)
>> +		return NULL;
>> +
>> +	return (struct kvm_sae_block *)stack->sae_block;
>>   }
>>   
>> -static unsigned long guest_is_user_mode(struct pt_regs *regs)
>> +enum guest_type {
>> +	GUEST_TYPE_NONE = 0,
>> +	GUEST_TYPE_SIE,
>> +	GUEST_TYPE_SAE,
>> +};
>> +
>> +static enum guest_type is_in_guest(struct pt_regs *regs)
>>   {
>> -	return sie_block(regs)->gpsw.mask & PSW_MASK_PSTATE;
>> +#if IS_ENABLED(CONFIG_KVM)
>> +	if (user_mode(regs))
>> +		return GUEST_TYPE_NONE;
>> +	if (instruction_pointer(regs) == (unsigned long)&sie_exit)
>> +		return GUEST_TYPE_SIE;
>> +	if (instruction_pointer(regs) == (unsigned long)&sae_exit)
>> +		return GUEST_TYPE_SAE;
>> +#endif
>> +	return GUEST_TYPE_NONE;
>>   }
> 
> [ ... ]
> 
>>   unsigned long perf_arch_instruction_pointer(struct pt_regs *regs)
>>   {
>> -	return is_in_guest(regs) ? instruction_pointer_guest(regs)
>> -				 : instruction_pointer(regs);
>> +	switch (is_in_guest(regs)) {
>> +	case GUEST_TYPE_SIE:
>> +		return sie_block(regs)->gpsw.addr;
>> +	case GUEST_TYPE_SAE:
>> +		return sae_block(regs)->pc;
>> +	default:
>> +		return instruction_pointer(regs);
>> +	}
>>   }
> 
> [Severity: High]
> Can sae_block(regs)->pc cause a NULL pointer dereference when called with
> synthetic pt_regs from CPU-MF sampling?
> 
> In arch/s390/kernel/perf_cpum_sf.c, perf_push_sample() builds a
> zero-initialized pt_regs (leaving regs.gprs[15] == 0) with the sampled
> instruction address and pstate in regs.psw, then calls
> perf_event_overflow() -> ... -> perf_arch_instruction_pointer().
> 
> Unlike perf_arch_misc_flags(), which checks !regs->gprs[15] before calling
> is_in_guest(), neither is_in_guest() nor perf_arch_instruction_pointer()
> guards against a zero stack pointer.
> 
> When a supervisor-mode hardware sample lands on sae_exit, is_in_guest()
> returns GUEST_TYPE_SAE, sae_block() returns NULL, and sae_block(regs)->pc
> dereferences a NULL pointer.  With relocated lowcore enabled, address 0 is
> unmapped and this crashes the host in hardirq context.

I think this is the same for sie.

@Hendrik, can you have a look. I might sneak something like this
in between patch9 and patch10




Subject: [PATCH] s390/perf: Do not treat cpum_sf sample regs as guest regs

perf_push_sample() builds a pt_regs from a sample-data entry with only
the PSW filled in; gprs[15] is zero. If the sampled instruction is
sie_exit in host kernel mode, perf_prepare_sample() calls
perf_arch_instruction_pointer(), is_in_guest() returns true and
instruction_pointer_guest() reads sie_block(regs)->gpsw.addr with
sie_block() returning NULL. That reads lowcore.per_address, or faults
if address zero is not mapped.

perf_arch_misc_flags() already recognizes these regs and returns early.
Move that check into a helper and let is_in_guest() use it as well.
Whether a cpum_sf sample is a guest sample is already decided by the
hardware sample entry; a host sample at sie_exit is host kernel code.

Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
Assisted-by: LLM
---
  arch/s390/kernel/perf_event.c | 19 +++++++++++++++----
  1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
index 606750bae508d..fe807ecfdf70a 100644
--- a/arch/s390/kernel/perf_event.c
+++ b/arch/s390/kernel/perf_event.c
@@ -33,9 +33,21 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
         return (struct kvm_s390_sie_block *)stack->sie_control_block;
  }

+/*
+ * pt_regs built by the cpum_sf PMU from a sample-data entry (see
+ * perf_push_sample()) only contain the PSW: gprs[15] is zero and there
+ * is no stack frame to look at. Guest or host is in sde_regs instead.
+ */
+static bool is_sf_regs(struct pt_regs *regs)
+{
+       return regs->int_code == 0x1407 &&
+              regs->int_parm == CPU_MF_INT_SF_PRA &&
+              !regs->gprs[15];
+}
+
  static bool is_in_guest(struct pt_regs *regs)
  {
-       if (user_mode(regs))
+       if (user_mode(regs) || is_sf_regs(regs))
                 return false;
  #if IS_ENABLED(CONFIG_KVM)
         return instruction_pointer(regs) == (unsigned long) &sie_exit;
@@ -87,9 +99,8 @@ unsigned long perf_arch_misc_flags(struct pt_regs *regs)
          * In this case, perf misc flags can be easily extracted.  Otherwise,
          * do regular checks on the pt_regs content.
          */
-       if (regs->int_code == 0x1407 && regs->int_parm == CPU_MF_INT_SF_PRA)
-               if (!regs->gprs[15])
-                       return perf_misc_flags_sf(regs);
+       if (is_sf_regs(regs))
+               return perf_misc_flags_sf(regs);

         if (is_in_guest(regs))
                 return perf_misc_guest_flags(regs);
-- 
2.56.1





