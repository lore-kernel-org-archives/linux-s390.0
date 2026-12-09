Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826874;
	b=QiF/Dyjy2qsBL2+e4tlfi+75+qSmmylLyV7KQWDcN39kixL8qNlfI4WW5vUz5h52wncL
	 3uo5BD2JbS6P1h4g52z6KF26LUYV3SNslltT2o5aXq7PubSgGj9DepsSmiQ/KnoVpookd
	 pcxrCpePsLMYg0wCvahWvqE6qNCYwHHCqUDEgCrw5B9jNOYjE5PvRASsUrk3uKsaxP5il
	 5lxjgajot0guBRhxmttPjOpuDkmXR/HFb3DoDV2Fu7ZIMjv6JvaSV3EfDbibZY9SFHNiB
	 oc686gbAr6CJqpSt5hy0skmCHtgt3BNVcRtBT9SdxOqdjUf9pY//QIIuaNtqOjor//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DYcuZQeEEia7Nsy/8/QiiANmc0cJiaJEqSEN3HnYmx8=;
	b=RMsa6cf3lhpaTMp05TdOEnfkGuHi3H9yb3KciWhe1R/rZmUsuuSKLnM/U7ZJVMEVbTjk
	 JEjERh2mtH52Pen4Ri93vyb/jFMCifjb0UK2GTxDzbMvkltKJoNocUXeP911m6Yy0woH5
	 svkFtXrd0k2EVD5Q5Zm1ZHPZLqr/n+c9CeYsEhdW+KydLIgOVIsK0QEDeK/aspdw44bAd
	 7fZsv2yzCwFvXpC46cupr+EocpzCtfUMcS7QBySVxBtTFfqRuR0RXmu/l0QqBKesUiHC6
	 DA1muXDystYHBlzvCxE7qKZ6HXhCcuBiNSJQPHcHnksK+/qdpFdUn5Jt0odsXWBz9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eYeGfaei;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B27606A32D;
	Wed,  9 Dec 2026 14:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eYeGfaei
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUSlL3495491;
	Wed, 9 Dec 2026 14:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=DYcuZQ
	eEEia7Nsy/8/QiiANmc0cJiaJEqSEN3HnYmx8=; b=eYeGfaeiMHhSqWAjOYTkKy
	twmOdk243TDfHdO+zirzU5dGaeg8bvW2aJqyKCw2aVCVNZdja9NVWEdE4N6uWE4J
	LH+XTht2Un0ldii58vYJF92MxISxGz7nXIfbT8L6fW2wIlmCQ/oL7U0ekwfJINU6
	JgmsEgVKaC3hPKBMrClVyaUCbyB6XLYN2sEeferbsSFXxeygjFViW/9RRB2HyAdv
	trCSMkYCKL/rz+YLOffGPKzEF/G/G1BOSuCnsUxJSPEHPBUGbV/bDJou0pxaWicP
	BxntmvoAB0R4pCz/RHqBXePTD8sPWthlAGQve0r9wp7h6UlPQHWZY15yryyrxjsA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ug3gp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:34:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYLju2820236;
	Wed, 9 Dec 2026 14:34:30 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285nyu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:34:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EYTTh11797206
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:34:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 55D3858058;
	Wed,  9 Dec 2026 14:34:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D80758064;
	Wed,  9 Dec 2026 14:34:28 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:34:27 +0000 (GMT)
Message-ID: <7ac628b0-90b8-4713-92b6-fa6444fa1172@de.ibm.com>
Date: Wed, 9 Dec 2026 15:34:27 +0100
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
Subject: Re: [PATCH v3 4/5] KVM: s390: Fix _crste_fc1()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
 <20261207170946.56593-5-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261207170946.56593-5-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2JBbdDHUmb5h
 d0Exi8sBwq+jCDQ+cQrMx9LPnZEIMciLRiH+z3j3ln0GV+PyLCZh82fx5isE3BMMVlqtmtimzjL
 NdEcB2rYtY66cGtBzLsujnuKnJ1ZY+1Ahnjd0WjNRp4Cejs0EvxJf17T8/GllQxGhf3PKtSjCNW
 893e4HncQEEO7JFFgM5pRGX8RDE0jkcwjDn74aZEOP8Nsj/0ecbSlAOvPILfVBkoJHoYXB/YVRc
 WcwazL0I5ZH9oR3K7+e+df+s8ZsVu3NEPOjCz7SpfLGmoOcuOqoYU64GhY0DPKDFE9rSWtqgGp4
 6Khfcr47j1NE2YX2i9WBCcmXpuVtQWTD9E8x/e059HKbPe2Zv2QYCehSDPEjgLdtdcv3N+PeHXu
 WNNQrgzTtyj4uhcHOe2AgpcDmYq8ErSFp3+RFDmiQE9f364nWn7J+nEKj0nwpDDInra9WdnYe+8
 oJreuf+C+hM0MRPxD1Q==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1966f6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=OoyCh9vWDXKAOql91zYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: R6qr2yW4fVEH8i5hVaD8yLRskqaqqNG_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXxm32picqQIBB
 fMynqTOk6C2tgzWXtnvhVaIU/NBrSYvtej8OwEajtuVOTgfco74EUfH7BKfuiRqUFVyx2JLTUDC
 hJzx7GOuwKuBBQAKsHEMUC73CfRf+04=
X-Proofpoint-ORIG-GUID: R6qr2yW4fVEH8i5hVaD8yLRskqaqqNG_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> Use the appropriate mask when creating a large region-3 entry (pud).
> 
> This avoids having stray bits in the lower part of the address, which
> can be picked up by other functions and cause wrong addresses to be
> mapped.
> 
> Fixes: 5a74e3d93417 ("KVM: s390: KVM-specific bitfields and helper functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/kvm/gmap/dat.h | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
> index d273956b3eb7..02645ae79ec0 100644
> --- a/arch/s390/kvm/gmap/dat.h
> +++ b/arch/s390/kvm/gmap/dat.h
> @@ -456,7 +456,9 @@ static inline union crste _crste_ucas(kvm_pfn_t pfn)
>    */
>   static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
>   {
> -	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
> +	union crste res = {
> +		.val = PFN_PHYS(pfn) & (tt == TABLE_TYPE_REGION3 ? _REGION3_MASK : _SEGMENT_MASK),
> +	};
>   
>   	res.h.tt = tt;
>   	res.h.p = !dirty;

