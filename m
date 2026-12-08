Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737837;
	b=czI3UZcpng9IkNXDbxVh2QU0GU+/4tIwmykp/FVwFrzvlzpYIewoMY/3KibeW5hKjHpb
	 0X7JLl2T62lrAIzGDMUIPilsP4SceMO+HjguATIyhHXdKYGhSY602VZN8Ud1M3WsZgpwA
	 E4BNxCl+QcjpCsTNbJ9cN6nWIzS/5puouGgW1XBpa7F74pzTTc19J+MF38gMhKgEq6cM2
	 yJFsQAJqZTFwx0knF2hcbBE9Xa07EYEbOSSWzYWJbFudFBtqNQHIqUseWU/CjH6b+Y9Ye
	 UsELfogUGHtz0so1FHdtNuKOWwh8/Kmpph0OV1cXZeK0/0hW7bXVq47MZLPEu/NpZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JzxnhRUXmsSedcqqKf3KcUE66Su51LRlj0VT+cP+xpM=;
	b=1ATR+2gWP3gVBVDT1XkEUnRVBXNTtYYa7cmgL1Zi3b2+oDk4bviSIokE4ElY0F6VsKaf
	 nlSNDHeGSnyp9YgiyndURaP20uYxiEPN/gfn0OvoULW1ror1GwChMcyVn90AOiqakyIOd
	 DAG2vrLOAioJGF8PhW2TpPdwRAXLhZm+8yJVmaZK3Zi1qP3QTEu8ZbtnltyIualwRB3Kk
	 0wax0joTrr3/4nj30FDEyPAEtQvqpgSupVJQ92CvQi2P910KCSxanqASZ7AYgw70dHIwJ
	 EX1Z1e4tDWpjv8IFx1Q8tMzGDegK/v1D63kwNpP+FOvZQG6YVEdCFTiJZxfKZwfLVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="HkfhW/ha";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B336606A32D;
	Tue,  8 Dec 2026 13:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B336606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HkfhW/ha
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUDW13394947;
	Tue, 8 Dec 2026 13:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=JzxnhRUXmsSedcqqKf3KcUE66Su51L
	Rlj0VT+cP+xpM=; b=HkfhW/hahC12eOOxpOcSkJnNmNydkRbpuk7dXfsmr9MFWR
	R+sE11IuhuBR9Yx22yndglwNABglzZMPtHhYjJzZIDWFjbxL9Gi/TOupVK6BF9iW
	PF1woTtBjKjQlmkWZTXr3FLMTvQbwzzUSvRpgi6B0z3QWBC8t5JpF0BLD/oDunvL
	Ls+oGq+QAsrCswjS2mz6uzpLSyT/CmV3iQSs6l9iomgToizMWo0TBmH1oiqSDG5r
	kcQ3Otg3pRmur6jUo/tE1Swb42RbFie0UhLVyALUVDacQGw8wY+ycoOIQeM4XfPW
	1cx5PyYIyFjGPpjtRerbyCE9CDzT1+ImE0AfE5DA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpbww-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:50:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYG8C4160037;
	Tue, 8 Dec 2026 13:50:10 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6ggu2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:50:10 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Do82Q67043752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:50:09 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C926758056;
	Tue,  8 Dec 2026 13:50:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E5FD558062;
	Tue,  8 Dec 2026 13:50:06 +0000 (GMT)
Received: from osiris (unknown [9.111.59.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 13:50:06 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:50:04 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: Re: [PATCH] s390/nmi: Do not forward service-processor damage to
 guests
Message-ID: <20261208135004.15006Cba-hca@linux.ibm.com>
References: <20261208114329.592843-1-borntraeger@linux.ibm.com>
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
In-Reply-To: <20261208114329.592843-1-borntraeger@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TjXRjc9g4Uow1IFT6OmaByTYPtfkMl-y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX6LcTYTkMyScn
 H6ZcAjXKfqmjhGDWzNpO+0qLl9EDoRjw/ZKPKYezAa9p/PVqOw/Lai4ScnFutHE1t6oBj21Khqe
 4JQ1lq5mb8wsL5xkymm4l7htXBzXNqvf3e8GXZrawE6ejaoEmi/UWaYVYN1JX+R7s6pRe0xWyN/
 9F5ex8tWecYFbWrOu2HkK+p2QgBLTnZKdTpqWvOEO7YCNjIAd3af7L7WY+CO09Bko7EGAA7Fj1D
 cjfWBElhVBoCcfvwnxYZdWHOuUeeeF63xanE6S0iq5uWGXVcmHcI/kvfGHn4R8QhO8fJe+pa1/9
 yWSoRsRBnmTTbqG+J+inztpAI6nDScdPBRp17XomPzGGwHoQWfKVBR/3UroFSJ1Oc5kgwr2vC5P
 796MlJPFOU6dDKKqBPNxE2214r44lZlUQUri1OuIoqVBIgIBVRikAH0+HCrSXmDbK5JGMos/s2f
 uM/a0Dxfah1F9O2MKgg==
X-Proofpoint-ORIG-GUID: TjXRjc9g4Uow1IFT6OmaByTYPtfkMl-y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX5Sa8v3bmOsez
 aSoMqM41eADAa8jkYTMoQnuH5BWcGfoC8e77G2PkiWTSZkmK0eJZNopSAtgsJZcqSGYHcVuF38J
 CPVZ/AmzZ6j1wIFOhb9EOVNMyijayJ4=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b180b13 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=3_C_robNWlGpgH15b5EA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Tue, Dec 08, 2026 at 12:43:29PM +0100, Christian Borntraeger wrote:
> Service-processor damage (SP, bit 10) can be made pending at all CPUs in
> the configuration and refers to the machine's service processor. A guest
> cannot do anything useful with that. The host already handles them or
> implements the virtual service processor for its guests.
> 
> While at it, update the comment so that it also lists channel-subsystem
> damage, which was added to MCCK_CODE_NO_GUEST by
> commit 546dde823a36 ("KVM: s390: Fix memory corruption by not reinjecting CK machine checks").
> 
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
...
> -#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK)
> +#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK | \
> +				 MCCK_CODE_SP_DAMAGE)
>  
>  #ifndef __ASSEMBLER__
>  
> diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
> index 56a15edc65d71..a734054d043a3 100644
> --- a/arch/s390/kernel/nmi.c
> +++ b/arch/s390/kernel/nmi.c
> @@ -479,9 +479,10 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
>  	}
>  
>  	/*
> -	 * If there are only Channel Report Pending and External Damage
> -	 * machine checks, they will not be reinjected into the guest
> -	 * because they refer to host conditions only.
> +	 * If there are only Channel Report Pending, External Damage, Channel
> +	 * Subsystem Damage or Service-Processor Damage machine checks, they
> +	 * will not be reinjected into the guest because they refer to host
> +	 * conditions only.
>  	 */
>  	mcck_dam_code = (mci.val & MCIC_SUBCLASS_MASK);
>  	if (test_cpu_flag(CIF_MCCK_GUEST) &&

I would appreciate if you could move the comment which describes each
single machine check right above the MCCK_CODE_NO_GUEST define, and
instead add a more generic comment here, while at it.

Explicitly naming each machine check here, which is far away from the
define, is probably the reason why this went out of sync.
