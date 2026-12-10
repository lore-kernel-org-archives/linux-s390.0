Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911190;
	b=vLri++BgRAF61HR1yfCU0Z5sK6uDB59yoO0jPX6zq1rrGTrPQ7tJE3I8MkW5SAfC/uOS
	 kFZuxxx5qwM/V1M7F6yGXO02wPtD1w0S5KP+Gzd6x4jZhCX8NnldZjxtDSmvgAQOUMVPS
	 w91EDbNaGJg92D67SryjSHlqZXQms7oGzYdAOuopJ/sRFmnrKhmfoaWGAsEGPmAg37csF
	 Ae6posvtZC/MlZxIr6vbDoxsCBEaQYE3hQ8UfNfesSMTMGxvi1Wac41bNutHDgbGY5pwH
	 tCm9bqQ9KWW5RzIB6wqAdQV+PQ0r0F88KWWrfdLyvj3G0f/wT88n1yCj4BCiPmpodAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ur601oNRcAQ9QB3uKKeF63zUmXHxFxQOcWbkgg7ej1M=;
	b=3pDf+0FHE3vBE/YKM8pgm7ejx5DAqzsEdv4F4pjnSvpKWM5xY8MXVyay83A/rCXke3AR
	 YTZZguW+xFNhrUXxE6qIX9RBRiUvB9E7OhGjNuCCn3DimGHa7SGUuA7uf/Y9D4MwbjsNs
	 zT2XHBWOPDw4WWZjE0pNm3lgst9FmjOb+9Eqd+cYyywuYWje2Ht68dCKTcnMGC70tyeea
	 Do0LPBlYqyNaFk0zEbaJ1coEWFu/AXdMsLOg4VRknaP57ptjzV5aBB7Ac+CERSWRnP0Fu
	 fKN2+5XZY+H7zl067i7T6xKAx9vPwCxLSZRNmzvAeJNLmq404eX09t+aRYENMYnxA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="peX/48F4";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7E0606A31D;
	Thu, 10 Dec 2026 13:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=peX/48F4
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACg59m1844960;
	Thu, 10 Dec 2026 13:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ur601o
	NRcAQ9QB3uKKeF63zUmXHxFxQOcWbkgg7ej1M=; b=peX/48F49MN/sLWheKM5YD
	MKba2dAww5wd+SZYBaS2kVt2xTFqVkHI3MoDO3xXKngRkjMiRTizFNxCrxkZqvW3
	cuLddSNjv1g4+6POLxXGgRMbYnEoRS39vWURQ7cc5Nkij50cj+scmRFhYUe7AIgy
	dTREW/cuS/pDOm+u/ywIhZFFG65TBRHpQpY64JqmXMxyFXUdl5PQr9W9OyzSSZUs
	rNslc8nlqyH573UUhqUlC1oq7TKPFlMt0NL1J0deG3lYoiTRQXcWK0m6PdNYpEWk
	2ag7vNwfZx2B4dePRFA69tXQ6Ki290ySS0Yd7suDkPWkZETMOifRjLk/lZKzHZFA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r1g4v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:59:48 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACFgwR1052789;
	Thu, 10 Dec 2026 13:59:47 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6e103-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:59:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADxjvn22807182
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:59:46 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 94A645805D;
	Thu, 10 Dec 2026 13:59:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 884135805A;
	Thu, 10 Dec 2026 13:59:43 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:59:43 +0000 (GMT)
Message-ID: <c0fbc644-7db8-4cc0-a423-b697fc4176de@de.ibm.com>
Date: Thu, 10 Dec 2026 14:59:42 +0100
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
Subject: Re: [PATCH v1 1/1] KVM: s390: Fix stale comments
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210131129.179894-1-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210131129.179894-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: O4Keo8Wm6yBk97rjWR5mQ5oat3Mfn5R_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX3ktxjRTGucRA
 felr0ySE5Yo5szckqWkJibzimGdej7SB4H9ux9+gNtT2mK7ceP8OKr8nixuIddq7vOFZGpZdG/Y
 Sfj5MPKW7+njH5MEWvpETd9vvg6Ca3/t3j1PplaDQh0oZTDPzHWI7UYd3ZUVNKje+I4vr1OV+As
 WXWB6o11K+Q7BvUL+SuvmcxFK727K9dxgAI4tz+Ng9NAB5i5teeeZLzuhAQW/eMXy6UW/LgHQXN
 mNjVpTzhMASwrkRE7xG77W4H83kTPc3KI+r4SIwprxbczea51j0GWYnspktMuFACn61Ex77TYds
 KkMWH7ITM77HUnZdVigefofbglHrKdYCcXH66GTZ4BFVsKr1op3PIdY29OU6Isq4hDBucuUziAj
 jnQq7iWPCMdqPqY3OvwXg7UrL08oFzAr3Ekzw/EzMMed88l9c27Y4CE3ZRTFIjo21e5m8fGtKap
 JMwPgl2t0LknhCC6U0w==
X-Proofpoint-ORIG-GUID: O4Keo8Wm6yBk97rjWR5mQ5oat3Mfn5R_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzlafUoA+9fE5
 SFUzERzTLBWLEcJ6iH58Ifmmqx3kn0oW/VHcsIQrLTA6dkQktFoz2rBabtH77mQebXn2el8UTZl
 T1vbUfSqcSieCBLx5cxZYR2QRyTNYh8=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1ab054 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=nveTyhWbJWUoEESh3VwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055



Am 10.12.26 um 14:11 schrieb Claudio Imbrenda:
> Fix some stale comments related to the CMM flag.
> 
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>

queued for 7.5
> ---
>   arch/s390/kvm/gmap/dat.c  | 2 +-
>   arch/s390/kvm/s390/s390.c | 2 +-
>   2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> index 7a25e41a1423..d27175eaa84c 100644
> --- a/arch/s390/kvm/gmap/dat.c
> +++ b/arch/s390/kvm/gmap/dat.c
> @@ -1299,7 +1299,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
>    *
>    * This function sets the CMMA attributes for the given pages. If the input
>    * buffer has zero length, no action is taken, otherwise the attributes are
> - * set and the mm->context.uses_cmm flag is set.
> + * set.
>    *
>    * Each byte in @bits contains new values for bits 32-39 of the PGSTE.
>    * Currently, only the fields NT and US are applied.
> diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
> index 09632d31d81b..40b70db2ca10 100644
> --- a/arch/s390/kvm/s390/s390.c
> +++ b/arch/s390/kvm/s390/s390.c
> @@ -2317,7 +2317,7 @@ static int kvm_s390_get_cmma_bits(struct kvm *kvm,
>   /*
>    * This function sets the CMMA attributes for the given pages. If the input
>    * buffer has zero length, no action is taken, otherwise the attributes are
> - * set and the mm->context.uses_cmm flag is set.
> + * set and the GMAP_FLAG_USES_CMM flag is set in kvm->arch.gmap->flags.
>    */
>   static int kvm_s390_set_cmma_bits(struct kvm *kvm,
>   				  const struct kvm_s390_cmma_log *args)

