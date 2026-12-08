Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737329;
	b=oeQjrvI1zyCHhIKSXjhfiJMrQ2Ctg8S3U5DV5fn4m1WJeDjEVGkH/ruZDvaWFXckBOK+
	 zfzAiTYvCbi8hsl0OJrytiM4sIA4Hav5M3CsNcQkqTaTn2O0flMQuhPRXUTTBhcpxAfX8
	 Wn8mCmAh7my1+VidHli+lG0zqfd6vzrtBFcGV62xxjTWxOcn/fkrBPtVO40PGID++w5SU
	 jCjl+2Ri601rh2tW7L7T6RL5/h/ljrpBJCdiJNmQVH+nCRByRqfCeAfDHwr/2rgzs9qA4
	 /fy8SfISNzfLE/ilXJXk7x0dS06yxun62gFeT0qkmT9rH8B8M9dcfkc7wtvR6a1Svqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=etRwlLcPdZPZaxbFFAq+PrbLDyhz4f/O88/VOCkK8Ng=;
	b=vCx+F71y+pwy4lVC0K2CQrUAPvLXq0loqrU9bV9k1UzWjqwtbpr4TspgG3UJFiBr4Nkc
	 2W+/OQ+5d7Q3IUMnM6WST3cSvhQcWjxEOnFQzWF1r4ZMrv2ZW74/5GJOkxgMBT75ERUxD
	 ApsV67IIox9EXa/pjxUC28/wCUY3XbeV3RsUeICzpvyrAi/Eg7I1jujZ7JYH3rSG7yUB4
	 eSFP4V/yFQUFuHmzLQuRlahsH/KRJAtp1vDbDitW0+q9WW8M7tpPFBtaGfX+RNyWW+pVH
	 mzFfRYqbyUIGQlC0Bhjif3DIDUeMJBItnZCvjPVAyau7cycqQJM2RIl4B1MmhycpI/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OqC64N3y;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B8F606A31D;
	Tue,  8 Dec 2026 13:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OqC64N3y
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUDak861423;
	Tue, 8 Dec 2026 13:42:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=etRwlLcPdZPZaxbFFAq+PrbLDyhz4f
	/O88/VOCkK8Ng=; b=OqC64N3y8+QbeddfQPHv5DnInASlmSL5uENXg2X8Vx8IYd
	ESm01VarWk5qAJ4g2+3yRkGNvH4Ka7wHNhpIT2zUB1z2uWVfjkMMJmpkiZmBNjFY
	Tn9mzh96mrqvkc0CZC1HXqjTKLV4DJYuISmCdrbiDHC5/FZlmMbod8JQoIYvD5Mf
	QuiyHjkl9X+JnwKgarPhIh0zaHS8FwbFT/LHg5SFKfMpqqi4zvWmItrgzC8AM4Yb
	GXMLmK1JvlCw2C/r54P6wTwE8LNNGNlNoRD79fnbcSKXNPQoe/0FsmJBMOKuHWQR
	mC3AufvlQqR8mJiK5D0qzAdW3nbPD9Z+klM0FTNQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3xa0n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:42:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYGAn4160034;
	Tue, 8 Dec 2026 13:42:07 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6gg14-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:42:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Dg50J5309370
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:42:05 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EB515805C;
	Tue,  8 Dec 2026 13:42:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9FD415805F;
	Tue,  8 Dec 2026 13:42:03 +0000 (GMT)
Received: from osiris (unknown [9.111.59.197])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 13:42:03 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:42:01 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: Re: [PATCH 10/10] s390/perf: Recognize SAE guests
Message-ID: <20261208134201.15006B05-hca@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-10-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249794@kernel.org>
 <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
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
In-Reply-To: <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX0OVOggV09hNj
 IcMjOuZ1VrIbRHhKCx0zD/eiul1MfCP+Es/CkcNEd1XIUjM5E+h8I0IvnPt8vgJd3hA3awIjghq
 plbVUn04dY/FcvnbevQ/NvgqLHb+j6dDM8H1H+APlHEQsf0hBRgjpFcVT6pz8HAhfGfrGI5y0mU
 93YRyu/kT8dKb+Zra/q/AFfj2ZeTHQfllKe+dRE9FVrUCAOfIBR2aZewhjD+6u5ArOUaKWV8kA/
 m3SJfhs4i1Zr+/d1uBHACx0pHy1n3AS36cfQ9l6uuAUt6+JWQoMeUhhnIdYpbbeTj3F0d9qpiNv
 nyrMSxrisvqZfBT7rw3PahetCMpJAXXhRzpbN2U3jwiQ9pvz3Ihf4ev5/LEKLVvmsaXlkX7+vIH
 khMKCWEaT/zmNjDB2KGt+KaYih/5dxju4z8cU/qA3ucxvOTuQiX8UarLwDW33/+GQbAnXeO5hOp
 Sa5rrzgU9eQeoAwdMEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX8xySOLi98hSe
 BTfowAYCvavuxYwirDTXj9Dwxesslgr7suOIU/HFoQkIJp7pO3Vd0xu8NBuHQo/25lkeTimgy9P
 pXmiKT/55AI3QZzYvDZZyQZW78yBuos=
X-Proofpoint-GUID: wlFIsv5ALqaZfZJYKx8ziYbHOykIEAAq
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b18092f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=MoFOQKb4lPPFHC6BgQ0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: wlFIsv5ALqaZfZJYKx8ziYbHOykIEAAq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Tue, Dec 08, 2026 at 01:25:51PM +0100, Christian Borntraeger wrote:
> Subject: [PATCH] s390/perf: Do not treat cpum_sf sample regs as guest regs
> 
> perf_push_sample() builds a pt_regs from a sample-data entry with only
> the PSW filled in; gprs[15] is zero. If the sampled instruction is
> sie_exit in host kernel mode, perf_prepare_sample() calls
> perf_arch_instruction_pointer(), is_in_guest() returns true and
> instruction_pointer_guest() reads sie_block(regs)->gpsw.addr with
> sie_block() returning NULL. That reads lowcore.per_address, or faults
> if address zero is not mapped.
> 
> perf_arch_misc_flags() already recognizes these regs and returns early.
> Move that check into a helper and let is_in_guest() use it as well.
> Whether a cpum_sf sample is a guest sample is already decided by the
> hardware sample entry; a host sample at sie_exit is host kernel code.

Please shorten this, and remove the LLM noise to the relevant parts.

> Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
> Assisted-by: LLM
> ---
>  arch/s390/kernel/perf_event.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
> index 606750bae508d..fe807ecfdf70a 100644
> --- a/arch/s390/kernel/perf_event.c
> +++ b/arch/s390/kernel/perf_event.c
> @@ -33,9 +33,21 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
>         return (struct kvm_s390_sie_block *)stack->sie_control_block;
>  }
> 
> +/*
> + * pt_regs built by the cpum_sf PMU from a sample-data entry (see
> + * perf_push_sample()) only contain the PSW: gprs[15] is zero and there
> + * is no stack frame to look at. Guest or host is in sde_regs instead.
> + */
> +static bool is_sf_regs(struct pt_regs *regs)
> +{

sf == ? I'm all for short function names, but this is not descriptive.

> +       return regs->int_code == 0x1407 &&
> +              regs->int_parm == CPU_MF_INT_SF_PRA &&
> +              !regs->gprs[15];
> +}

Take the chance and clean up coding style like Andreas did with
previous changes, please. Avoid multiline statement.
