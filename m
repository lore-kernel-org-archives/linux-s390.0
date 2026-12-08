Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731111;
	b=0JwpCtIykWOVcm4o1kUr46MgF8I4+Y/CHPsn7CUdX41Qpa6mC6m0RebdwVkd2F2oayrD
	 DMSX832XD3oPbCu2uLUKhVOQfs+ilrVp3qhXeno6m7xVuqyBqjdIieKOSqdWQjnksgivP
	 PM/QUwk76PPjoU9M1KujF4WfupilCBOGaGlA24Mq0aOKwOPohmhjYJWJ1TWABczz0WgpR
	 n8t5J4Ryl6O3KEH8855sjyWOJse7EwZEZoaBOXEMPYWDeDBCC2R/FJevZpTfFVaBfeoK3
	 W9tHDVzU2TKztVXcCay82K06XorKn+X/W6XGMo9MCBnaHIj9O4nuIMfFAh0QEWBnGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dropi+WzEBjvfOJcMgDFWJR/cXJ+aVI8n8we/wXzJkM=;
	b=KuHmy3aLck8VUfjeiotII8sJo4iMqC0RlUJMLTqRG5TVQOxe+gj/kwjlpeiNvJ4vdnFO
	 TeG1OUFTFtUK033CQGlH4bFMhRIybTj29jjOyJI094bEiDaWhDp35SYNsl2ZzQSBDolbI
	 53FNBKtcrE0E23GtttKc3R/gX+/sY653jNR0zRhVbFalU2AJ4sgOtFC/PyhRHa2Nuc79N
	 6iPuwLGJ9ScODOm936tDzfsbRNJtXxto9QK1eCwqY2Ri2yrDSqgnMsStVPiEJ9sjIBFmH
	 CqNEVOcis4fr/bt1kNpHQnQOuDNxBi5zeYFOAMaF31xipvAiO/FpULjHzg9ZHoS4zbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="LUKLS/Rk";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A2B606A31D;
	Tue,  8 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LUKLS/Rk
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BUJHX3640442;
	Tue, 8 Dec 2026 11:58:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dropi+
	WzEBjvfOJcMgDFWJR/cXJ+aVI8n8we/wXzJkM=; b=LUKLS/RkWKeG7adpEFT9jO
	+ocDKGM9UwsmkcBJq6+w+fTDZfiLFPfUWStTZqMi5ICH/E1EuaPO6HgUjgnVS4K2
	vsz3+2bV5iwtU0VuuW8bQsXyjWFLk9oBWQXUlYIca5g7jG+d39OcSYBxxt64m6WZ
	AeLh2FLokaf03clGn33R1avoqrPFysrHPCize04DA3KFwLxIbsCnRrQz3IhnMtMV
	PMOxk6NhHG/i9UBYeK+k21P6a0hBvtiGzC6tLrQEsUtQQD75k/sr3uHq0N4SPL3v
	dkLJKG/wQIPIWvNFXHaYli1Ztk3/37uANgMB9rIFiPDPYcaGirf218BkHz9ss2LA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7k28y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:58:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BYJKe2943364;
	Tue, 8 Dec 2026 11:58:05 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h226e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:58:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Bw4sj60096770
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:58:05 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBAE858058;
	Tue,  8 Dec 2026 11:58:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4794058057;
	Tue,  8 Dec 2026 11:58:00 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 11:58:00 +0000 (GMT)
Message-ID: <c3aeb99f-cbc8-4762-b048-350e626c7c6d@linux.ibm.com>
Date: Tue, 8 Dec 2026 12:57:59 +0100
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
Subject: Re: [PATCH 03/10] KVM: s390: Share mcck_volatile_info between KVMs
To: Andreas Grapentin <gra@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-3-a8387ee8a380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-3-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX/Xua011C0sQY
 QCKIXIfODgHLC4VnY1sxybG/Sw/crDyWfe0/xg3TGslG7wNwbtHpHx0bxtVU6IYVI9f9TnsKn+K
 QajrR90LFvgET9XmOMDuyHKdjLj2rx52J6S6ku68XckIpMubgcEGQFceaWH5Vrj8N9vYbVRqxLx
 QOph/ayNz6q610CQhMQ0I/FH/TI3MTLc8n1ZZYRDaKfAzlr99672zJD7GQ4bpp3U4mSchQYd/CT
 cXigeVloOSrX6CGa1TVexvr/8h7QxgIROU3CaovaYEZQOiZybdEDJX0rRywZgtBvKNEV98PH5H8
 NxlI/963+3W0uAb/d6wsJuLp3x6AmwxCXG0xFH9C2UJlOWfIlDy3PTA4m+v/kOlAo1h2f9U/EWD
 Z+qIMTT5/ckRi8ARoyF/oGWYJJ2PTZCpZkEiBAs9Q6C40ztWWH/Kv5/TliVsihmknZXHGqcZxe8
 5fZRyBu1Efel7Rvw3Vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX7wsju4yqnsoE
 kk63KGDRrCuoeR4JWIi+ED8qpbL2igeldN68y38wAuBGVnYBapjuiXRBB2fDgPso5a+MH/SKANV
 oKXJnEfr2MDY6o8gH4itOGiD7r7URhI=
X-Proofpoint-GUID: tDX5dWoKC4oe7jDjJDouTKeO3Gz85qU2
X-Proofpoint-ORIG-GUID: XnGhqtY8L61Nc_Rl3N3IrIgPdLOTWvYF
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17f0cf cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=sfr9ulzW_mjNI1ineb4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
> From: Steffen Eiden <seiden@linux.ibm.com>
> 
> Move mcck_volatile_info from asm/kvm_host_s390_types.h to
> asm/kvm_host_types.h such that both KVMs can use the machine check
> information to be able to handle machine checks while the CPU is in the
> guest mode.
> 
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/include/asm/kvm_host_s390_types.h | 14 --------------
>   arch/s390/include/asm/kvm_host_types.h      | 14 ++++++++++++++
>   2 files changed, 14 insertions(+), 14 deletions(-)
> 
> diff --git a/arch/s390/include/asm/kvm_host_s390_types.h b/arch/s390/include/asm/kvm_host_s390_types.h
> index 9e348a530421..d7a5eecf0444 100644
> --- a/arch/s390/include/asm/kvm_host_s390_types.h
> +++ b/arch/s390/include/asm/kvm_host_s390_types.h
> @@ -88,20 +88,6 @@ struct esca_block {
>   	struct esca_entry cpu[KVM_S390_ESCA_CPU_SLOTS];
>   };
>   
> -/*
> - * This struct is used to store some machine check info from lowcore
> - * for machine checks that happen while the guest is running.
> - * This info in host's lowcore might be overwritten by a second machine
> - * check from host when host is in the machine check's high-level handling.
> - * The size is 24 bytes.
> - */
> -struct mcck_volatile_info {
> -	__u64 mcic;
> -	__u64 failing_storage_address;
> -	__u32 ext_damage_code;
> -	__u32 reserved;
> -};
> -
>   #define CR0_INITIAL_MASK (CR0_UNUSED_56 | CR0_INTERRUPT_KEY_SUBMASK | \
>   			  CR0_MEASUREMENT_ALERT_SUBMASK)
>   #define CR14_INITIAL_MASK (CR14_UNUSED_32 | CR14_UNUSED_33 | \
> diff --git a/arch/s390/include/asm/kvm_host_types.h b/arch/s390/include/asm/kvm_host_types.h
> index d308739ebcf5..4cb7c35f11d4 100644
> --- a/arch/s390/include/asm/kvm_host_types.h
> +++ b/arch/s390/include/asm/kvm_host_types.h
> @@ -3,6 +3,20 @@
>   #ifndef ASM_KVM_HOST_TYPES_H
>   #define ASM_KVM_HOST_TYPES_H
>   
> +#include <linux/types.h>
> +
> +/*
> + * Stores machine check info from the lowcore for machine checks that occur
> + * while a guest is running. The lowcore fields may be overwritten by a
> + * subsequent host machine check before high-level handling runs.
> + */
> +struct mcck_volatile_info {
> +	__u64 mcic;
> +	__u64 failing_storage_address;
> +	__u32 ext_damage_code;
> +	__u32 reserved;
> +};
> +
>   #ifdef KVM_S390_ARM64
>   #include <asm/kvm_host_arm64_types.h>
>   #else
> 

