Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737751;
	b=kAaUEp/IOMMf2Kw5cpILgvzpJMK6/bhHq4sRvirKRznWPXUiHlzMWVKyUS/zpPaTTxmS
	 bICA21dLA7YaAm125VmrgOCrOCl7J+Ck9xb79ZF8dK8tqiZEHFmFeKe5RHYbH9QP1XHBq
	 7RRwPYSRc4sGTXDOvERLbqeFTUk0Tn3ynNYmClALxCfeNXJ4r4kUnZn2QDaDwjzMZQrRr
	 7Nd5M+xFyKTdiuNx0sVh14qxmXRWyABmWvT37Wh945uRzjX7Re1q/OUU/kD9FldR1CjGu
	 mfFS7Ies5FRjWODjZt/uLHCW3xqgsb7HKsDiY3az7mqOWqhFADRwzRDULsVIxITrpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dz8yoEURnd8xXibUFxcoL7tJWvrRvPRc5y9edVO3XZ4=;
	b=cvrR8Sz41vs2D26F2CRtU8t4VMiCUKFAIzjEIJc8UlEhlEoS/6f8WnRvHuBPYxejFwnB
	 C4+h0rX3FkrJUOKlx/sCHzyEd8yRdGE9DVivcl18oqyMk+6HLLwqwUVfm/Ba9zxvak76z
	 uMzKUiZAOmCPy2P7rsYccXNfuTdpckyOaujK2tCvZsjkAESCD6MvO7fI7wNETxJ0jwl0N
	 GxbkC3xky0H7X9PfrcdTbkpVXpojdN/jlTCufAt50qY5qdgJckVP0pRKLlnFG9uF9lz+N
	 y1Q11jytmFEuHKzzdlBGsT3SahPrri4v2sd4M7obqdH/cFwbZehLoL/7rJGBU2alIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A+RBgib2;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A088C606A32D;
	Tue,  8 Dec 2026 13:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A088C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A+RBgib2
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEHa3760257;
	Tue, 8 Dec 2026 13:49:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dz8yoE
	URnd8xXibUFxcoL7tJWvrRvPRc5y9edVO3XZ4=; b=A+RBgib2zbaDP6XbgshnwH
	fMWiYxXV6TVgFCljzEYcFROBwupnsx3/k3Jym4zcexxZLWZgjVIT3KocT+KaRYN7
	pWcgElNNpqe6fIXS6NYLbpL7EQ2NJHaxz/BQUV7XZ9MLCufU69lB7FrxF4oWmQbv
	LAcXPst0JI0bE7zRmhfwJhNes0IFiTyDmd89E/J/CBjfLXx3F+P+0QAEYgt9jTwv
	9LzULF1RMD4YFL3wxcavxllxamTQoIB66Six7sZSodq9D3Iml0Y+Ypq2EoeB0EgF
	2lGkat3t0M1SW++sD0v89bfLViHlv2aCctJWCQb198wzwfSx3JwzB6p3/Xx1n5vA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7keqt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:49:05 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYMXA1043716;
	Tue, 8 Dec 2026 13:49:05 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehafph-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:49:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Dn3IE19726904
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:49:03 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA4BA58058;
	Tue,  8 Dec 2026 13:49:03 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D755558059;
	Tue,  8 Dec 2026 13:49:01 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:49:01 +0000 (GMT)
Message-ID: <e314e132-e9ff-415b-83f3-09ec2d62c921@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:49:01 +0100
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
Subject: Re: [PATCH] KVM: s390: arm64: Make __ctxt_sys_reg not evaluate to
 NULL
To: Andreas Grapentin <gra@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Dan Carpenter <dan@pereq.eu>, Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org
References: <20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX/CEFnJD62WR/
 LKj5POe1FwPlCLw4uh+UbFXDRDB2+Ua8sUAoAPm7kUQfs50zkfNM0ACxolfBRJIX8n/STDLO1Jj
 fvbRbes/mU+LttFoCJPUsu45kSeOAqxmqv0lag5uEkj17efuUIsAcPR1G4X9owt94zspg5INIfS
 FT3Et/aDGHL4jJsv2PqycogmsV2je47SNByLfGdfyCUofb6UvyAETbSRAxcpK7MvKqbGkk8eth/
 LgDEK1NcZKSJmIQCdUdTjqWZR/MLOMN0Nq3pYbZen/j18nqzb0r8ONEteOmAKYHMhgb2AkP1h3A
 kNJSLFHwe/cFl7nLaM+gScnI8MbnEm0BZlcTieHbpRt0yFl4qCFEbIcm//gz7ts9qZQJDecGZV6
 LUdVaNg/NAkX8LEpilobzo5RI9H6247FZgQmdGFgPgK/ZXHVooqp5ZRzKaijFAv9I6MVN2AZDXf
 0h+DjrZUHANM1dKgvwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX0kIn/5N4Z/LY
 AilGIfeUqyvOMIWUykL+QMhI/8YnMBo4w2clMn5fPqsebhfMGI/3jnp5NII5s5A7SAV0wCvspAA
 mUwuWBiaIrB7H4Ck41zFVgWtIi6GIpE=
X-Proofpoint-GUID: gwkuoqOuxY5icShHJ5v2knDghjO_bCxo
X-Proofpoint-ORIG-GUID: gwkuoqOuxY5icShHJ5v2knDghjO_bCxo
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b180ad1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=4pO7WvLnA4W9fHdSqPUA:9 a=QEXdDO2ut3YA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046



Am 07.12.26 um 14:44 schrieb Andreas Grapentin:
> __ctxt_sys_reg evaluates to NULL on s390, which may cause unprotected
> NULL-pointer derefences when the macro is invoked from code that expects
> a valid sysreg context to back it up.
> 
> To avoid runaway memory accesses on arm64-on-s390 KVM before a real
> system register infrastructure is in place, work around this by
> returning a dummy reference to an existing kvm_cpu_context entry instead
> of NULL. This should be safe, since these fields are never used. It is
> also temporary, to be superseded by the introduction of a real system
> register infrastructure.
> 
> Fixes: e6c329180d1d ("KVM: s390: arm64: Introduce host definitions")
> Reported-by: Dan Carpenter <dan@pereq.eu>
> Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>

as a stop gap measure certainly the right thing.


Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>

> ---
> Issue discussion in this thread:
> https://lore.kernel.org/all/20261204-double_exception_v4-v4-3-523921511673@pereq.eu/
> 
> Superseded by patch 18 of this series:
> https://lore.kernel.org/all/20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com/
> ---
>   arch/s390/include/asm/kvm_host_arm64.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
> index 3e69724f17c9..38d508097419 100644
> --- a/arch/s390/include/asm/kvm_host_arm64.h
> +++ b/arch/s390/include/asm/kvm_host_arm64.h
> @@ -28,7 +28,7 @@ enum vcpu_sysreg;
>   #define KVM_IRQCHIP_NUM_PINS 1
>   #define irqchip_in_kernel(_k) false
>   
> -#define __ctxt_sys_reg(ctx, reg) NULL
> +#define __ctxt_sys_reg(ctx, reg) (&(ctx)->spsr_abt)
>   struct kvm_cpu_context {
>   	/*
>   	 * These are just for 32 bit, which we don't have, making them RES0.
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-ctxt_fix-15c0e62ae31c
> 
> Best regards,

