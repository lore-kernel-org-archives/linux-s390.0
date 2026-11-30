Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031833;
	b=WAwg6/fXZbeJDdxl8EJMuM2duYxgcN20c/EqWAudL65Wn9jSuuRrsT3JS99pBYhlgk0j
	 Q1aVYBmhX5C/vPj4q3LPs1uBP2mMqE2Mw5hZxiK6jc2e1QOnx4o7uHQVZIWndvCmBi29r
	 g3GUakNw2H88iysJ2IF/mU/COzIMSRLRhhaxG7b2D0ycm/vVmx3ZiWY+FBOEbXfyvDEFQ
	 FbFznB1Ar3KAl+4DVlV7QQcYM0N2DTJjk8htif85tLblIS+Ue9r/dht28PEMU3/7AzJ5j
	 NCPQeWy95EwP1wd+j7uvRt2SZ4OuUNM1RuuysTOB/xPIW4Xw8ZLyJLyfGQ3UqsEAHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W6KCEb4Dp8O2zvyr1SLmo5tSczdH9ywxVO00aCqfByw=;
	b=5cM9nSN1O2kEx+SHNx4TxkNZ6qKu77NpodZFlzQl9LLLxzDxS7JI6r4pMkFlX/wgkvMH
	 MygThk56qwOIgJadiz7ytwH5lx4m0lNgHKByu0UhG8HoplREOMfvV76942UODr+aZT6hS
	 vHSGoWygs/t0Q/CDHcZHRKXd+Dm7Hm75yM6xSpK5PTm1RauQM4VPms5uxTiiAav0jRyoo
	 uCGSnGV0IJePklrnlxEnNFx3G9RJuaMX+7La17unYaERzkYz6xdhAHn0FNxeVlM2UJuxS
	 0LE/zfgNkazCCbwH2IRI9w32cLH3GYFKAZfsVFmTIj7OelpCfgmIR4s+SjJgQd36J+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="SkLixCb/";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AC1606A31C;
	Mon, 30 Nov 2026 09:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AC1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SkLixCb/
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YaVZ1538265;
	Mon, 30 Nov 2026 09:43:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=W6KCEb
	4Dp8O2zvyr1SLmo5tSczdH9ywxVO00aCqfByw=; b=SkLixCb/pd6+otU2fhq3v7
	3J8DU1bFv6H4Q2R59usR0HTVuPMBgIxcD7etUwq3+JSRSR/yud7k8LZfG5LRFTrk
	QunAPVQCETWYZd2XaI8MS48lvS6sZ5nz59ySb1p9F3QhC9fDxW7vOGwKcZAHrXSS
	smnV0RsskIRRokByZwugw8Q/8uQDCTerw2MNKKSnml2TyCOIXjqo6b/6cxLBjgG/
	iacSJnyIFWK9cXKd9p6bbbeN6mMyyGz9ajvsR0bAaVP7zXzDHmwh7RpMdO89s0ac
	Gv4XLfBOjufC6xfN3gdfctlw5D4TInEBzgI2jthuMAf/K24BX6e35oYAE54Kcijw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchewds-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:43:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YGHq1216034;
	Mon, 30 Nov 2026 09:43:40 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jvchm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:43:40 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU9haEu48234770
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 09:43:36 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7DD2020043;
	Mon, 30 Nov 2026 09:43:36 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 43E7A20040;
	Mon, 30 Nov 2026 09:43:36 +0000 (GMT)
Received: from [9.87.147.119] (unknown [9.87.147.119])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 09:43:36 +0000 (GMT)
Message-ID: <801c4cd5-3b90-4a7b-9acd-64d0ef9ca574@linux.ibm.com>
Date: Mon, 30 Nov 2026 10:43:35 +0100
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
Subject: Re: [PATCH v1 06/12] KVM: s390: Fix soft-dirty handling in
 _gmap_link()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261127150411.221072-1-imbrenda@linux.ibm.com>
 <20261127150411.221072-7-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Janosch Frank <frankja@linux.ibm.com>
Autocrypt: addr=frankja@linux.ibm.com; keydata=
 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
In-Reply-To: <20261127150411.221072-7-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXxF1n12ut/ozF
 AWHo7KBAirkOzgMSuXtZA5tlubZy1clseFVp36Gr0FCY9emwS44Ivd8MDlfJFK2La8NFKy3u6Sw
 x3XoG+bDO4vk81JZG5wjydKsv73xrVludnTYuUxV1DFqptQWuxImDK+mnyeeWMOd6o6Myzfyzvn
 W6CZ/laIuNEccB07Awfc4AKdNrlmUZ99vHRBDDM3wIIfh+o4CG2FvUijScT7WFc88TQ3k3pZi7d
 n9FaOhjkTMtuVkT9J6z2v5bg8W1xkmTILBn7AfYNwqy7UH8qDLqvFNUEk7nXbLYfIm78KRGStgY
 85rOdrftjjOslxYUp4naSejTES9KO9bSVAoD901mXepD5FbpPy4j/x7STnPnwCPpUqp9p4DBlVd
 ol1CJ2+PD16biZhHUIMFMO6pyGPlIL96ABIqCYcym+8+z7rMYvu3lMyXTHuPByp94c/EcoOXq9s
 JWC+Nq6HcyF+6cOJlNQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d454d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=tKhEPRw2z_HYBz24ayQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 2xjArYX6c4ii3oxlK19p-qDSWzzRuiOZ
X-Proofpoint-GUID: 2xjArYX6c4ii3oxlK19p-qDSWzzRuiOZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX5HiY9tW8n53F
 gc+m9HgqnRTVo0ovUpx7Ous7AQZVwCFN1Nb60+YjEtfh30LqIUkK01PDJpOaWc6lu08Msmtwwa1
 yCxNx3qPC6vaknsDsyx3P1od9Kd1x54=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/27/26 4:04 PM, Claudio Imbrenda wrote:
> When resolving a fault in the slow path, via _gmap_link(), the
> soft-dirty bit of the old entry is used for the new entry, overwriting
> whatever value it had.
> 
> If the new entry would have set the soft-dirty bit, it is overwritten
> with the old value, potentially losing the soft-dirty status.
> 
> Fix by ORing the soft-dirty bit in the new entries with the old one. This
> way a soft-dirty entry stays soft-dirty, but a previously clean page
> can become soft-dirty.
> 
> Also fix improper check of the old crste. Use crste_none() instead of
> the improper open coded comparison to _CRSTE_EMPTY(oldval.h.tt).
> 
> Fixes: 94fd9b16cc67 ("KVM: s390: KVM page table management functions: lifecycle management")
> Fixes: 45921d0212d4 ("KVM: s390: Fix gmap_link()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Janosch Frank <frankja@linux.ibm.com>

> ---
>   arch/s390/kvm/gmap/gmap.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
> index c7af1ad9f7c1..31669a5c51cc 100644
> --- a/arch/s390/kvm/gmap/gmap.c
> +++ b/arch/s390/kvm/gmap/gmap.c
> @@ -825,7 +825,7 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
>   		pgste = pgste_get_lock(f->ptep);
>   		oldpte = *f->ptep;
>   		newpte = _pte(f->pfn, f->writable, f->write_attempt | oldpte.s.d, !f->page);
> -		newpte.s.sd = oldpte.s.sd;
> +		newpte.s.sd |= oldpte.s.sd;
>   		oldpte.s.sd = 0;
>   		if (oldpte.val == _PTE_EMPTY.val || oldpte.h.pfra == f->pfn) {
>   			pgste = gmap_ptep_xchg(gmap, f->ptep, newpte, pgste, f->gfn);
> @@ -841,8 +841,8 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
>   			newval = _crste_fc1(f->pfn, oldval.h.tt, f->writable,
>   					    f->write_attempt | oldval.s.fc1.d);
>   			newval.s.fc1.s = !f->page;
> -			newval.s.fc1.sd = oldval.s.fc1.sd;
> -			if (oldval.val != _CRSTE_EMPTY(oldval.h.tt).val &&
> +			newval.s.fc1.sd |= oldval.s.fc1.sd;
> +			if (!crste_none(oldval) &&
>   			    crste_origin_large(oldval) != crste_origin_large(newval))
>   				return -EAGAIN;
>   			f->crste_region3 = is_pud(newval);

