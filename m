Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925874;
	b=NykrEnAIfZIUXJxmQ1kFO4KICnE1tUpSWy8zWYeq61fKXR4vjPCL+ChPGA/759pb7rbC
	 giAFDLT3Eo6GgA7rImMECi0L5mYvLGIn3NzNJ1fl4JyIwPtm+qt2hIkEyA001vcwM05Qi
	 rvwN0KUQSxlwFKkTDotP1xPLpynW3M89Gp9k1fbEat+q7fmx6lBp236rwSKA7RKWS6jXo
	 36M733BkZRFrVAPppXuUabyF7qG6T5u4YB8Tw87ShyPR8U9N91AVdc49VhlvTdO98WEHp
	 gJLExgkDwsPv1i4XTBtylePFzhJ/X6s/Q9xhyBmwA79/A5VZxEW1BOoWlg4yitDN0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PZRaSiKWqwCZkEUvKRWO7YzZ61ZhLMnW+oTHu5tLFDk=;
	b=JkEJOmgLYQU2emPLWXkuPmQwZlsHjhXfz3MKLIz0CJDy9cJajM/5jmiYVKRjdUmRd+g6
	 ajDYx5husGYfDEIyALk1ozVN8iCH3rowlKwvrWXb90FWJcZz6WSOXvzElgotZx7LXSUzu
	 YIVEEQcwiS1Xiruev11GHKPWA+8yscHmFNgEjAp1r0QhdEAMKLaw/DGhWqB4UvxbSnZU4
	 1dnrYQk1nemXcFc+G2w2zeETxaruVyRni66BmxyWI9OqfWuBuE7nK/192qwc5FrWStohf
	 nT6StU06LlJ+801E7itUtYvq9FaI01VYCxdSF4NHWFBEp1gT33L1LgoKcTdEUYrP24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="EO/KOxud";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A633F606A334;
	Thu, 10 Dec 2026 18:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A633F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EO/KOxud
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCmw73502885;
	Thu, 10 Dec 2026 18:04:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=PZRaSi
	KWqwCZkEUvKRWO7YzZ61ZhLMnW+oTHu5tLFDk=; b=EO/KOxudPFsnagvGUjKNIj
	F1VSOz/ItCEI8vfP7uS5cvdgQ1WHmprsS6a2OQOjU/YRZWyPeUVb+Tzr2Xm981G9
	b+hrsf0dLVHrDOymfu0Pvgj1jTrQh9vO8F4m1m+vnjDCEomaAT8HlkRI7TSOmUkW
	5Spbht7yNH+0p0cUN8kDeaf2+h4rECcIXFDOWoFTJ/7zn/FHaLVjKAYvLPXt5DZ4
	gHeupderwG0Nk66XN5jsWqhOC8E1qqR1bfPRbkgqWh3GQXxg12sAfRmNX7FXinNY
	Sl5TuMolWB81ywG4ykGi97ZnwIHkAb8WqNw44bEQGA1lCL4RHxuXMYWaLiegyN4A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4aqq5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 18:04:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFC3VT2876903;
	Thu, 10 Dec 2026 18:04:29 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxhms8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 18:04:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAI4R6U19858024
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 18:04:27 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 474935805F;
	Thu, 10 Dec 2026 18:04:27 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7185058051;
	Thu, 10 Dec 2026 18:04:25 +0000 (GMT)
Received: from [9.111.37.74] (unknown [9.111.37.74])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 18:04:25 +0000 (GMT)
Message-ID: <ef1291d6-833f-43db-b696-414480afda96@de.ibm.com>
Date: Thu, 10 Dec 2026 19:04:24 +0100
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
Subject: Re: [PATCH v1 2/7] KVM: s390: Prevent removing memslots containing
 prefixes
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-3-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210165233.277957-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3fyJ1MB1Lgoy
 lJcKcGUU1WQ+jx2TMS6nteWNH3ha7cUxdLR88hPqjLis3jH78uwbLsqWZqpY7J6zVvxQsrQfxSG
 2lN6LuIDi8L0WzTt+4V9YQeFb66jXjRag/PXAUBn+R8yni8W7jf6Vld44TIhgkEKBeeBu/3wvrG
 UBaTIG/Mud33xK/mvEN9Qjt5Jgf5jjcBjYwgJLUWAaekzdrGWWak/q2ttk62H8Yyb/cU1oAUY/f
 XTJMs5KrACOmQQMQ5MVEdeYOAAx7P4C9QfN5T0vpSTg5iyii3rncolv+wnqSHcej6MtWXE3rlfV
 UOXDqGDUbEsZIVufXgar0nzglkWqI/5+V6JI5QaRsK/OetA7xNOGHU3sJ4vWKl05eujlRs96jYA
 zVzdVK+SK1pPiG2MxjH8aTxUeAFmURbOtnjXmjF4odK3YOAVAemD5pICICkWvESfSsRDXbaozii
 ZyTR0tnabQh93yEcb5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6xn6/vkBPrsh
 ozzIyJfN2eZTrvcWYTvuL5tQpLkUWKTjqu/8JzfxbKwz+tm3MYJXrEtph0QUGk8S7GGCIhyaj6l
 1e3pz+YnkXcT9TOxp5Hx74H7njlGRPM=
X-Proofpoint-GUID: q2k-VpmmcDk7RBeStp6qBJwgtaNzqKre
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1ae9ae cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=KSqOYien8Y69lpiCQkEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: q2k-VpmmcDk7RBeStp6qBJwgtaNzqKre
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071



Am 10.12.26 um 17:52 schrieb Claudio Imbrenda:
> If a memslot contains the prefix of a vCPU, it should not be removed,
> as the vCPU won't be able to run anymore, and the VM will crash.
> 
> Since most guests will set the prefix only once during the lifetime of
> a vCPU, this check is enough to catch most erroneous attempts at
> removing memslots containing prefixes.
> 
> The check is not perfect, and races are still possible, but extremely
> unlikely. A memslot containing a prefix can only be removed if either
> the guest or userspace do questionable things; any guest crashes or
> hangs in those cases are deserved.
> 
> Fixes: b0c632db637d ("KVM: s390: arch backend for the kvm kernel module")
> Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

not sure about that. If a VMM wants to gracefully remove memslots on shutdown
it will no longer work. What about VMMs and testcases that create and
destroy multiple VMs in one binary?

> ---
>   arch/s390/kvm/gmap/kvm_mmu.c | 25 +++++++++++++++++++++++++
>   1 file changed, 25 insertions(+)
> 
> diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
> index cea38de7dcb1..0abddebdec39 100644
> --- a/arch/s390/kvm/gmap/kvm_mmu.c
> +++ b/arch/s390/kvm/gmap/kvm_mmu.c
> @@ -46,6 +46,14 @@ int s390_kvm_mmu_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log)
>   	return r;
>   }
>   
> +static inline bool is_gfn_still_in_memslot(const struct kvm_memory_slot *oldslot,
> +					   struct kvm_memory_slot *newslot, gfn_t gfn)
> +{
> +	if (!is_gfn_in_memslot(oldslot, gfn))
> +		return true;
> +	return newslot ? is_gfn_in_memslot(newslot, gfn) : false;
> +}
> +
>   int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
>   				       const struct kvm_memory_slot *old,
>   				       struct kvm_memory_slot *new,
> @@ -61,6 +69,23 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
>   	if (kvm_s390_pv_get_handle(kvm))
>   		return -EINVAL;
>   
> +#if KVM_S390_MANAGES_S390_GUEST
> +	if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
> +		struct kvm_vcpu *vcpu;
> +		gfn_t prefix_gfn;
> +		unsigned long i;
> +
> +		kvm_for_each_vcpu(i, vcpu, kvm) {
> +			prefix_gfn = gpa_to_gfn(kvm_s390_get_prefix(vcpu));
> +
> +			if (!is_gfn_still_in_memslot(old, new, prefix_gfn))
> +				return -EINVAL;
> +			if (!is_gfn_still_in_memslot(old, new, prefix_gfn + 1))
> +				return -EINVAL;
> +		}
> +	}
> +#endif /* KVM_S390_MANAGES_S390_GUEST */
> +
>   	if (change != KVM_MR_DELETE && change != KVM_MR_FLAGS_ONLY) {
>   		/*
>   		 * A few sanity checks. The memory in userland is ok to be

