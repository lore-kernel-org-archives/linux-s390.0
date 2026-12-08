Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734476;
	b=SeaRa9I0D15ryxlDxk0VGKiJM//k7zjphLv0YrZZ4K1/rtZ7NM2JQOoS0Da6ABLvkqDY
	 WS4tbZ/26qQVh4IUEFaeSTLbW0brUYEWJj2EtBz1paIYWXHT+3a8VekW4opRzeBNlEtab
	 SZ8+5ee8B4k+I+/zT1tV/2VnbgJL+XSIzV7wM44gdG7o8/lx0TGBhJvkaCvXkMJhZO71J
	 MkxVx3vL0Wry2AgxO15pxG0Xd5fFv5o6cHSzhLdcNqE2k0hTEdv45+cO9ArqNXFvLJ/oO
	 Z8qvTW/5qMHLWmysOv5ZK2JkslVfMFWskx8877YjIJcg1oPauM5xoKCzetXPBKf7crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VcvhjEUmYr9OLC/JVIRVQl3Sg3NdkYf+RQR3m3JmcRA=;
	b=IJhggaVuXAaBMfhglpq7/qd9YLFA4z9x5nLUzsnc4m6DbbzxwaLLBeVBreV0gp2hl7dk
	 SdycntxcUtUxhzpsCB6XQgLpYSll9su7jYsgDhKrwpybblyFNdnNaNDhoo+NHFE/0XHWU
	 aoccAv6BopROYA3Ei6Kn3JnClH5V8RZI/Zqb0e09gMFxb6wxCb4WfNKh4P19Pg5qwiKwQ
	 x5R8puM6k3s8GwnNxB3iX/80ODwHrmCevN1K5U+NUIbpE1ZbQPt1HgHMRD92vmjMKO49/
	 nw1UEHESDeTvsrBlAszybXdL7LZb/wo8T9PpPu5mCIs5XhSXj85iR0zC2MCyg1JSeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oGv0qbV0;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BE9606A338;
	Tue,  8 Dec 2026 12:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BE9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oGv0qbV0
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CV92n3396950;
	Tue, 8 Dec 2026 12:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VcvhjE
	UmYr9OLC/JVIRVQl3Sg3NdkYf+RQR3m3JmcRA=; b=oGv0qbV05M+DEoCTjZ0fng
	rCCtTgLVbZXQaAt223ywcRqoXDFdib5dZEuIimCd0Xs8909HPSRcWuHcLdnusalt
	WzNBgKhx68EKBBmMXnpnF9+kfF6MP+RQr1v7cRH0OtHfvQXv27ouUVEUulDENJnD
	R9QnBAWVN28kCwaVAIukOIAl0J0+PInN5b0VbWI2Bqudn+TxOPKEACvw6Xi0Ll1t
	Ju6arq4GjDAjqZjkjym8HhKsveZc4bz+pZjrgQz+GGcDj4ideiIbOBeNI68ERYhb
	Kzf3GWBlCQRHTHM7xUKZ1H4FeroruwTYaUV5rbChAERgonznH1FQ8r03fU9meuQg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qp4py-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:54:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYG9p3401172;
	Tue, 8 Dec 2026 12:54:32 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtgak-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:54:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8CsVNS25821736
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 12:54:31 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 798AE58058;
	Tue,  8 Dec 2026 12:54:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9982F58066;
	Tue,  8 Dec 2026 12:54:28 +0000 (GMT)
Received: from p-imbrenda (unknown [9.111.37.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with SMTP;
	Tue,  8 Dec 2026 12:54:28 +0000 (GMT)
Date: Tue, 8 Dec 2026 13:53:48 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David
 Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: Re: [PATCH] s390/nmi: Do not forward service-processor damage to
 guests
Message-ID: <20261208135348.13040712@p-imbrenda>
In-Reply-To: <20261208114329.592843-1-borntraeger@linux.ibm.com>
References: <20261208114329.592843-1-borntraeger@linux.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 2dYTkd48LuEuhFMtRvOb9lsyi-UOIaUK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX9vYh6RPrVSH3
 O/qjdqben+w0MvjCZJJVsowNU3o86PnjrDl0IQ4uPPTgHf6rNMCAEHjqL2SPjRbZU+GVQbSrnl3
 mnxNYV/DNQKYfXZGVvUUJgKSxbQnr5oOMhJzmcsDfT3vE+A0qrVkCiuy64zDlaGeuRB+W0n6o9e
 YYnpme+U9DtuAfQfgCIUaZ4eqySpkWKJAaksBpdccGEnrzkgen8gXwgo4MPd0Z/0X64MtYQw0wz
 YWRpE870NWXguDLHi3YigSs9lL3BUT+c1Bzv/kB7DRbkHTeDHDFSxKbVkLR3ofCbC2NBEPO2oof
 q1hi0732qkX4LWPshgFnMjUUeiAFOltH8A1fN2/gBQ3Q041Q4c5LV658M03hVY93qE7bji0INDb
 dgO9S/viSe1qHgEYEAY+4yS7H7bmoqA9HicRq7yPRmSALx3q+Hpl/UttUxBl7tpZ7JNNjCKQzZ0
 5v7xj3cPFww+PDd1Rjw==
X-Proofpoint-ORIG-GUID: 2dYTkd48LuEuhFMtRvOb9lsyi-UOIaUK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX8KX6Gmu8icYg
 ZV2R+s729OveJTGuS313VoR3+dBCXndgMD/z57h6X059W9ID0O+zMxVX2fb9SBRkxpoyYN3S2hm
 dzVFKn8TEeaDbt0kUtJ7c7wRjeOypjA=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17fe09 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=kTJwp7LOlRjr94-EmGEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042

On Tue,  8 Dec 2026 12:43:29 +0100
Christian Borntraeger <borntraeger@linux.ibm.com> wrote:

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

Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

> ---
>  arch/s390/include/asm/nmi.h | 4 +++-
>  arch/s390/kernel/nmi.c      | 7 ++++---
>  2 files changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/s390/include/asm/nmi.h b/arch/s390/include/asm/nmi.h
> index 7919b2b9ac9cc..e03bdca28f106 100644
> --- a/arch/s390/include/asm/nmi.h
> +++ b/arch/s390/include/asm/nmi.h
> @@ -22,6 +22,7 @@
>  #define MCCK_CODE_SYSTEM_DAMAGE		BIT(63)
>  #define MCCK_CODE_EXT_DAMAGE		BIT(63 - 5)
>  #define MCCK_CODE_CP			BIT(63 - 9)
> +#define MCCK_CODE_SP_DAMAGE		BIT(63 - 10)
>  #define MCCK_CODE_CK			BIT(63 - 11)
>  #define MCCK_CODE_STG_ERROR		BIT(63 - 16)
>  #define MCCK_CODE_STG_KEY_ERROR		BIT(63 - 18)
> @@ -34,7 +35,8 @@
>  #define MCCK_CODE_FC_VALID		BIT(63 - 43)
>  #define MCCK_CODE_CPU_TIMER_VALID	BIT(63 - 46)
>  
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

