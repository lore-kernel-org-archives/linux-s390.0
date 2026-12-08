Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737526;
	b=FhLdrwvaab9K3BnxjvcFqkYQjIxdB/DHjC7+2TsiJ+hVFGhHmpsV1Vy+AW4QpV9WPiU3
	 znlOfRcuS10IkU8q8ySjFz13quMU/uJImm63PwC5LaIufteg/39QH698WiGiY9L2LJn80
	 6JTxqFJjB2DszKsJ6Xt1pHYOTPaFyUXwvN2b5+t0PJDfmogDNFtzYqxGQyNo8qZNgC/vp
	 okV/q5Gx+gr300a8LE2MSkauNpvq+6pMpMNAL6bL8YuRqYifKRpt2Iag990ToJxrlXyQM
	 R+z689CY4QPc1RmmulCAjGFlu3mL76w6x0xsA3qRjYlciPPTUCxCzlXTikRY/F/hIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BOLtKVG+klaITV9Aspmkaq3MVexKXmYQ79f2vGLHtY8=;
	b=JTOX7VqfGIpyrCjacE8804Flo0BqGW3+xEtIkKYuZPqWxiZqllKTm8UpyBUiB9r3h8NT
	 orOvd0mnzKBfUsf0Qvr2CzxKxNVnHNpg7nLquvBwWPOP/ObOzRwiyrgVpeMJxenGR2D+b
	 85oFqLHa8CvmrxR7dVZaprrMkdj2/ArrSQ4wMx/NaCyC5dypY6eXjAe7eTyqyfFm48oGo
	 GL5UBQs4fFhyrlpw9affh3DPcxrq5HIH/ICnGemt3TWnM8srhldfYCMtesd4xWpcHCyu5
	 knYzQE/IQ3kwZf+Y3G+004AH/oLzyLFayeWy7zxWSZblbUW2GdD4jwfu28OLRDrliwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JoqyfO2Q;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC186606A31D;
	Tue,  8 Dec 2026 13:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC186606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JoqyfO2Q
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUSop3760391;
	Tue, 8 Dec 2026 13:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BOLtKV
	G+klaITV9Aspmkaq3MVexKXmYQ79f2vGLHtY8=; b=JoqyfO2QmzCY+0c8XeGThh
	miqURjc00xKJxsFTzCdBVc85bdYOCW+5KmthLY45dpagKFyVIPQB2brkWG6mplta
	jdGSYPcm37hVqdD7/hXHQigFfqEiiZGT7keqKzwCcGRD1agGzGOpGo2oO9trQH3j
	Xom4g1c7oPIM780HuHJ3+D+hZDcVVSbncTWV18bxPUYQBT0c1IeMud+VIolz8NZF
	6lElB/arql46MBMVKJJ57fn7+KHUQvZjRoFRj8cDePD+PrXdsu+lZKyS1v971gEM
	JottU5hVMi5RdRx6tyRYpM/qP0EUuGqpH/xgqH9RbM68+9/2O+P+1r+Jh8IONHNA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7kear-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:45:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYWY03401638;
	Tue, 8 Dec 2026 13:45:23 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtn7w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:45:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DjMdY24838750
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:45:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C34B58062;
	Tue,  8 Dec 2026 13:45:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D03B058058;
	Tue,  8 Dec 2026 13:45:20 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:45:20 +0000 (GMT)
Message-ID: <99e35d81-bd3e-4b88-b05f-0e44ad1b31b0@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:45:20 +0100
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
To: Heiko Carstens <hca@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-10-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249794@kernel.org>
 <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
 <20261208134201.15006B05-hca@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261208134201.15006B05-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX5smwN2e2RwE3
 Vd0j84BGlDxXFNNKCL7GR23ouk0lNWrNNC7DCSV7/caKXsWRKOIHLX3DDwQySMPfCIJ6uIyf7hG
 ZVSiAiVzejhoai9P5M+MzR6byELuly8/krwbrYZSkBqW/viagbNvwKwqvlAX2+3oAL7Ml/o/J9a
 yiiYbIXmzTQ+ccmAgVWVgibnNfRd9/GRQ0tB8zGFKk9lj6MwfE6krgqde4xWjMhcssUUVxDKSFl
 t+lp8NZdIzBVaa4X6PWzrHZKShYvZ8C3vKtnQBUN95w4sSE2BOGjPCtpHJTRhYUM40TB4h+6rsn
 tTUsX5k+glTmYMC7gxAWX0tvUQuMsHraplIffkuhIxGzD51lnb+Kxtr/g1KuFpOLiVflUoPwwuo
 JEG4gYBOHtMKLKf2kMFfE4FfiL6UWi7BYtqVVKoJ8vqv/QxkegZ6ajkqQrqhuBO3yBg4ZuIMJpS
 ShxB6o496g0SnACjjVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXw5M7agv3v2QN
 mdbMKb6G9Zc2tI+W3lQ5rHGnOzzFAszA7jc2j6+IT1617iPtGLmHvQuwRdgxIaeLqv+ZPGk+557
 nzi5ytwePMmdHxToBAQexjRzPUlJ3no=
X-Proofpoint-GUID: IaPmN-jQQaTycYBpfeenB82B3Pid8hTR
X-Proofpoint-ORIG-GUID: IaPmN-jQQaTycYBpfeenB82B3Pid8hTR
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1809f4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=mvnebXgcRZHmyrlhoowA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046



Am 08.12.26 um 14:42 schrieb Heiko Carstens:
> On Tue, Dec 08, 2026 at 01:25:51PM +0100, Christian Borntraeger wrote:
>> Subject: [PATCH] s390/perf: Do not treat cpum_sf sample regs as guest regs
>>
>> perf_push_sample() builds a pt_regs from a sample-data entry with only
>> the PSW filled in; gprs[15] is zero. If the sampled instruction is
>> sie_exit in host kernel mode, perf_prepare_sample() calls
>> perf_arch_instruction_pointer(), is_in_guest() returns true and
>> instruction_pointer_guest() reads sie_block(regs)->gpsw.addr with
>> sie_block() returning NULL. That reads lowcore.per_address, or faults
>> if address zero is not mapped.
>>
>> perf_arch_misc_flags() already recognizes these regs and returns early.
>> Move that check into a helper and let is_in_guest() use it as well.
>> Whether a cpum_sf sample is a guest sample is already decided by the
>> hardware sample entry; a host sample at sie_exit is host kernel code.
> 
> Please shorten this, and remove the LLM noise to the relevant parts.
> 
>> Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
>> Assisted-by: LLM
>> ---
>>   arch/s390/kernel/perf_event.c | 19 +++++++++++++++----
>>   1 file changed, 15 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
>> index 606750bae508d..fe807ecfdf70a 100644
>> --- a/arch/s390/kernel/perf_event.c
>> +++ b/arch/s390/kernel/perf_event.c
>> @@ -33,9 +33,21 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
>>          return (struct kvm_s390_sie_block *)stack->sie_control_block;
>>   }
>>
>> +/*
>> + * pt_regs built by the cpum_sf PMU from a sample-data entry (see
>> + * perf_push_sample()) only contain the PSW: gprs[15] is zero and there
>> + * is no stack frame to look at. Guest or host is in sde_regs instead.
>> + */
>> +static bool is_sf_regs(struct pt_regs *regs)
>> +{
> 
> sf == ? I'm all for short function names, but this is not descriptive.
> 
>> +       return regs->int_code == 0x1407 &&
>> +              regs->int_parm == CPU_MF_INT_SF_PRA &&
>> +              !regs->gprs[15];
>> +}
> 
> Take the chance and clean up coding style like Andreas did with
> previous changes, please. Avoid multiline statement.

Yes, this needs some more work. I will probably schedule that separately as a
fix and take this series as is.


