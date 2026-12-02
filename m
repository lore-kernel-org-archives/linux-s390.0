Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223140;
	b=gQziBU989PD+bTrEKK1ayT86gzIRtYA3gmP8gXenj1wIZwKJ7wr3bRGzEpPRR699PEl6
	 f18QJDY2NeaRaSJaPRe4eZLnXj1AO68ZnK3R5+vjKaXR7Z8+oBB4JabkafmbaLt4cF0h2
	 piaR6X8m9Hezl7O7lGCYMQw1GJesBGdJVEMvJOe3NpdsvMSBIiBP6m96NT4gm7B2gqh2h
	 OM1a5wHiXO5DNuor83VngwmQniCUrpaZnmaMYkA85GWsGtkqerMMqYrbFpjp8QPhBq7iM
	 ERFABrnhnMrphFR78L5UtN1ApkQITalChtJZEHaLpYWVhXQR9gjvcqONG0ReyIqxOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TywTpMAcSwdcknzdk7wyyNkQRfGmaR7NBnGTykjFdcE=;
	b=ZQ+za+RuqWcx1MUg6E6eFsz3wDNZ0nk9uaE3bRvp2X91u9ltxNEj1IVoOQU4QcI34wLz
	 +dLt5vdIvOe90GYkwZEAKXpN3WETEU9X7RL5M4XCq/3XyHya0Egt144XApOmtgaw9NkxV
	 KB9w32h8k5kqGWh4k6+T9f+2XeZtork6U7RGnq9+2GyY4jqm6NgouSUpxX1mWSWYraJ7y
	 LGaKhaVZG547IKzh/GcAPPjPTKkHRAQSlJ7jcFRJh9+WFbzawHSu6HCyCG8wnSDV6mCgR
	 VfXyxkleHtUw0gB4Uhot8zd2WuYCgJ6w8DYT1xda0i3qU50gf2ujM5BPcmgtMhrPN0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jm2b03oE;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3565B606A31A;
	Wed,  2 Dec 2026 14:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3565B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jm2b03oE
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EZGrq749336;
	Wed, 2 Dec 2026 14:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=TywTpMAcSwdcknzdk7wyyNkQRfGmaR
	7NBnGTykjFdcE=; b=Jm2b03oEQGN0YWSFS+8rsU2nn822bX1uX4vxGCeeB/oQoU
	N+CH4MTSlQC1otIFzCz4yqOMDtTptFVKs1o1zsGO8PNtVdlQ9emKtS3TmVhi0w2q
	1dRALNhWNj0q9olP/yYcJwfBKDdDRrMiyNfnpCX3vC+VSJFbiK3QsFN1f+ssAI51
	vt7Ys+95hTgLaMYhDluK0DnP6XV73/vh5O9frUVn/Rqusg0cIzoan5AfF4NfudVV
	Usr+I6tFTTyJ+d7yq2EZaamIjCP93Mufo/ou71LMN/UUFFu8xLc3uBAC8JiCr6TG
	IyQcQMOpWzxsH31ABEQg/XQaKhgjHoeWqsr/rCbQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkua3hw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:52:07 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYMxt2138650;
	Wed, 2 Dec 2026 14:52:07 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq4dw0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:52:07 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2Eq35Q40698308
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:52:03 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 49B662004B;
	Wed,  2 Dec 2026 14:52:03 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2AC0320043;
	Wed,  2 Dec 2026 14:52:03 +0000 (GMT)
Received: from localhost (unknown [9.111.22.44])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:52:03 +0000 (GMT)
Date: Wed, 2 Dec 2026 15:52:02 +0100
From: Andreas Grapentin <gra@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
Subject: Re: [PATCH] KVM: s390: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
Message-ID: <axAweWQknl75oOQT@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
References: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b103097 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=9LhL3ESmbPmpKSU2rpUA:9 a=CjuIK1q_8ugA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8MbQUgxAMaV4
 DTi6eqFppr9cEyqPQzDv8tomdidRQmuCd1chsWVR7UE2vKiCVVg+GY35HqnlrNCVUCSg6Y5WZI+
 qMu7qwBNpVlZRe6IreAzvM1/I+8TgMyca/eN7IY72yxa04KAvzh8cNARBqLkfHQYP4Xwho3Ttzj
 hMGQtP6YjMyMeB3ptwh/hNLpTVyHk5AEVk5a/62lRTJCmKDtXsBHnwJyIgQEjwW/MGYn/orc2w/
 /OA5Dw5eXzFzBFAl1jaiXK1MpwiiR7vswcTycWD3jw8CujSsea/XVW5Gu8B7zZ3+2RuLtRR7Zz0
 BCG4+2T1v+o4hpemF9JC+TqYVCkLgBbZ0P76QFS7g+p22tq3Ctqslrz/KeqbkZsJ2lL2b2s7ppY
 eYdlCUMjpoPd0jKRgeaLNzTas3QjywRECQhVYp0baJnKEPVUcKEhHDhkt1uEDweX+kAellVKrJe
 ctUl5Ks3jVVuAHDHBJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxK41UAt1ZQch
 3BUHGLZEVMPmwBTQPlVy2Ux3MOFCKT8dzL4tMRO89FO2VMTGjFEvj4zF3Muu6j7JB29crXKV7xn
 BGBkHhWrYXYC9WTEjyWcdmcJXfT4K/w=
X-Proofpoint-ORIG-GUID: d89FNFwi7Cm3V6fGkxGR8J78AUc79VD6
X-Proofpoint-GUID: d89FNFwi7Cm3V6fGkxGR8J78AUc79VD6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On Dec 02 26, Steffen Eiden wrote:
> This fix is a port from Dan's fix to KVM/arm64. See Link.
> 
> When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
> completes it.  So for a read, the next run increments the PC counter
> and copies data from userspace to the destination vcpu register.
> 
> A reset should cancel the MMIO read/write access.  Otherwise the next
> run will copy memory from userspace to the vcpu and increment the PC
> which skips the first instruction.
> 
> Clear vcpu->mmio_needed in kvm_reset_vcpu()
> 
> Fixes: 0630ce34a00d ("KVM: s390: arm64: Implement vCPU IOCTLs")
> Reported-by: Dan Carpenter <dan@pereq.eu>
> Link: https://lore.kernel.org/all/20261130-double_exception_v3-v3-2-864856664b26@pereq.eu
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
> @Dan: I copied the commit message word by word and the fix on our side
> is very similar to the one on KVM/arm64. I hope this is OK for you.
> 
> 	Steffen
> ---
>  arch/s390/kvm/arm64/reset.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
> index e4cdce1dbf9d..45785da3396a 100644
> --- a/arch/s390/kvm/arm64/reset.c
> +++ b/arch/s390/kvm/arm64/reset.c
> @@ -59,6 +59,8 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
>  	if (current->thread.kfpu_flags)
>  		load_vx_regs(vcpu->arch.ctxt.vregs);
>  
> +	vcpu->mmio_needed = false;
> +
>  	if (loaded)
>  		vcpu_load(vcpu);
>  
> 
> 
> 

Reviewed-by: Andreas Grapentin <gra@linux.ibm.com>
