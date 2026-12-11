Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977949;
	b=iOGzu72Rk/PQFy+V97FvXy23NAkkSjge8+3BDeIUJlBDKIYibTmGVy4fh/yGno/vHL50
	 hUegBQWK/gBrlwhH9WdPk4GE79fxVCZAj6YiY67bEudpHe31xl8iWgtzFixfHt48YmZw1
	 H27TAF+czkmmlhy/rDTwFj1A7VP4kvwihlrqsB6Z2qlOdIPHCNlNgf7uMkG6aX2yYq5Xb
	 gIxmDpubAAiyJWOn94/MbUy0Un2ApqC5N1EX+CloPPYDD+/RxBjwKGDis3U1uDhnKIIye
	 nQYstMeQv3NdaL1ZO332SBJg9wzB30KIa3oDhX16NLONvATYQF6v6m6BaiaAU165INQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d6w5jJwJXz445LCGGpN6yS0YKec0gYA1KpXTP/S9x2Q=;
	b=qzynwG9el5XuYESl/lBOov7ZToeCwKVeaRa5rZcSuyOoom+2a/glTWj35QrbsbLzUUIq
	 4vVJAr2jQvbmtZn7QegXkvqNStEW/d28fIBKCb++ldU0ROI16Jd27MaEMVI2uo6AnZTZu
	 OHWE6RRpMlDVs+jIcJJe9mBGQNOgfDx+mYRbovxDtOd16q6cczMrtWNpWDsX1SXCKbWtM
	 n/na3+jPpOPBolDGPBg1wATaSHWkmQvjI0tlfcaVBcfQqj5rmF5dPluUPGkfVMol0eFuZ
	 JLqT37nxLPyjSPJvzkxtjx2M96kjXITDF1noGY9TcEmJNzTqevbQ8XIjFfPKjzkQuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="NBZQW/Kv";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60A3606A31D;
	Fri, 11 Dec 2026 08:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NBZQW/Kv
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB7g4pM767320;
	Fri, 11 Dec 2026 08:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=d6w5jJ
	wJXz445LCGGpN6yS0YKec0gYA1KpXTP/S9x2Q=; b=NBZQW/KvCxQ1++wWtDNKzR
	sc5G3b0w05wCrvJH56m4z5Vd+NAcI1bzZW9JjA+uPA4oBsVhBIBp9QTpTKgRmvih
	5NRaxqPl6jWlS2sGGDm0FAtfjPM9TTW1Spk3agims8jUtwotWF57LHxsiRW+R7Hi
	YaYMMZmZvs9z7mhTXWbwZdeD/ZnFzr/mU6WUS0vDuPGH/BiNwmrt24Wuhc9xeDHh
	nCIlSTiMbzT+rCh6D20vcKLwOW2mqFDubLqvwgeR9snYSosKiEL/El2lsEK7kvWX
	jFS/4LyPRJ1LGqkrnQJTTCcFP/VQ5lFcQpcvkJ9bwdQIzIYxkcRF8WxItsZc7okw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4e6b7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 08:32:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB54J7S023165;
	Fri, 11 Dec 2026 08:32:26 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhec0mn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 08:32:26 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BB8WP2b33489468
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 08:32:25 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEC6D58058;
	Fri, 11 Dec 2026 08:32:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBE335805D;
	Fri, 11 Dec 2026 08:32:22 +0000 (GMT)
Received: from [9.111.23.87] (unknown [9.111.23.87])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 08:32:22 +0000 (GMT)
Message-ID: <039a6da7-7754-49df-812c-23daf56c67c0@de.ibm.com>
Date: Fri, 11 Dec 2026 09:32:21 +0100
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
Subject: Re: [PATCH v1 3/7] KVM: s390: Return proper error if
 kvm_s390_fixup_prefix() fails
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-4-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210165233.277957-4-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX6Y8ejWayu0gZ
 Qzi5B/sEJKzKT/4DUO+FbQdKbEZXr3OrD9XJc1bommw800U3StQmLfMnb1t4HZZVfGPhdRAOey1
 WcEKckjFsNl23V839R1RAzkJQvIaBezY07AerjCw1h71G7SRAEGeuYwbnuCDBIKOX3QbEJFAem2
 waJHO/KqrHH14HWpWHK+CNe8QON35o9C7Cj5oDDI0MNeCu6b5FZJ7vYAnQ07NdO9QoXJNF6r1kz
 nk4ZGRwZ6CxFyNAxO/GD1p+o3thy2up7PFAI2lPvUNvRJCJ3RTAq01YGmwZxzf4TaN+9C6W+iF/
 03fVXsv14Q2yvxsrQSO2HQcGsbyJuututCKzoH4KKyT8i77f5Umpd1T5SmKJ54dSHksGEdYGsbq
 83tGFgneW/QZPxarirWuSn3AkJwF/nP+krZH20W20O/ywbAkirjNqj4AFLGWYYfqEnfQsyEgVl+
 iVc3773daJZ3F7KVEGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX250WBY/T4MvL
 sHFM2jlFf/GBXbHoQ29DNszs94tlEen4WhqJUWFdzcm9499yEbnc+rneIsBGe6YFd6wSbl9cPPU
 cLNPd6rOI6BHXBPt4E5D+OWCWXzFnwU=
X-Proofpoint-GUID: pjtFy1Sv4G6_h9a7xIvKJ1W6b8z4P_aU
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1bb51a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=U-eplGlDchTp4cn-ZZEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: pjtFy1Sv4G6_h9a7xIvKJ1W6b8z4P_aU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033



Am 10.12.26 um 17:52 schrieb Claudio Imbrenda:
> If kvm_s390_fixup_prefix() fails with a PIC code (positive value), do
> not leak it to userspace. Instead, return -EFAULT.
> 
> This will probably kill the guest, but it's the only reasonable thing
> to do if the prefix cannot be mapped, since the CPU can't run anymore.
> 
> Such an error is only possible if userspace does unwise things with its
> memory mappings and/or memslots.
> 
> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

patches 2,3,4 are belonging together so we could split this out into a
separate prefix page corner and error case series. But this patch is certainly
fine as a standalone patch.

> ---
>   arch/s390/kvm/s390/s390.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
> index dcb4446301a2..a18a40631a8f 100644
> --- a/arch/s390/kvm/s390/s390.c
> +++ b/arch/s390/kvm/s390/s390.c
> @@ -4349,7 +4349,7 @@ static int kvm_s390_handle_requests(struct kvm_vcpu *vcpu)
>   		rc = kvm_s390_fixup_prefix(vcpu);
>   		if (rc) {
>   			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
> -			return rc;
> +			return rc > 0 ? -EFAULT : rc;
>   		}
>   		goto retry;
>   	}

