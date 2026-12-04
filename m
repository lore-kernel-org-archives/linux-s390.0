Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379886;
	b=MLMwunGU+KL/YoVOiYJZgqygOJ24Oxr42xORA6xsF+h9q/Gnt0NSUjAYECfQSfBLrWX4
	 o+MO931746uG7XMUtoRSvm+dj970uV0Eorayc/wrGmcpCv2gmUg6uSG0m2ffXtT/v/o4Z
	 6G2je9r0oq5WtLFqKn/MIvLzF+rlGV/eGEB5IuYHbHHybDluq8jKnDzTUnv8fI7Vnh+cp
	 aqq7Tqb5tTWZh62XO8y2ZqlKhPN/xBHwDjtPnlmHx3aV5G6HhPoZ3b89WEfWRnJCQSWXG
	 TrIahiPRHJWQIdEQvWBJ8ouVuzWXD+oC2nqCfOgw2rJrXV5gNrwBEKNSu5d34WTM7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qs04eWTNbEO2rAVbla0M5kgB4uwPxrvOOV/P+vrV37k=;
	b=KXEPVS8S7VKgVIWFdI5nnPCsplMAXe9GkdvFUfHRnGzZb9vqsOAvzZxhn4YAweFzy4U3
	 WUKiJwce0QSqqxXWg3e7eg4z3HSMYR2xt0+bnK5BkNUTxRK1XAYMJHkjqLGo5eR9gb8w6
	 lZFhHBERxgrlkD5ZnUPMx8ebQzlPa54GeCMI99Keh+UEIqMpn0NnqVsca/lIOgA2WI7LH
	 f0j8GPm+ZaRmtTQywaK0cfOTxa25tryFiGgrzJjs06kKiG4llXjf4rFx02c8L2EJzZyxc
	 jdd9Ml6HGNRSLAtH5z2tE/sBn0UNftkZ+nNxIUU2U2hVQ0WiRqBKrBqqshrK8hoXEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="F/g2JeZ1";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217AF606A322;
	Fri,  4 Dec 2026 10:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F/g2JeZ1
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZQdZ1277273;
	Fri, 4 Dec 2026 10:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Qs04eW
	TNbEO2rAVbla0M5kgB4uwPxrvOOV/P+vrV37k=; b=F/g2JeZ1UUKN51pSz/RPxp
	dC5V2tgu4A/k4zrpwnVKwidv1h+WM1Yz30BBPjX8YF77TDQccatpxbKr/6eww6sD
	VMp49PjkNQFQpGKAWbH7X+Ewmt0snTstrwUqiiAww+e7NaWtsplqIQO8Vj7shDwN
	ebJ4VDOi00A3tm9hFKEyD4FhmNoeqC8l4+gvq9/n62neqwj3PlKrbrcVjKYf96iX
	gQ9s6HD+KM5C92kf0elaOwwByC8keFfnsdtRih+P5DinAEQhq644QTtbt/mha3L8
	FXsTegf1InjkPt9kvC1H1vfPxWnUSuS7aAMLoS/WRV8y2z2FGA4MM5aOGMqW/+fQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg0xak-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:24:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46NwP7610005;
	Fri, 4 Dec 2026 10:24:42 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsj867-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:24:42 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4AOcko31654614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 10:24:38 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E1632004E;
	Fri,  4 Dec 2026 10:24:38 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2600720040;
	Fri,  4 Dec 2026 10:24:38 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 10:24:38 +0000 (GMT)
Message-ID: <d2661a2b-f952-4a4b-a292-4b2227d11686@de.ibm.com>
Date: Fri, 4 Dec 2026 11:24:37 +0100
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
Subject: Re: [PATCH v3 04/12] KVM: s390: Fix dat_entry_walk() with
 DAT_WALK_CONTINUE
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
 <20261203161527.188235-5-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261203161527.188235-5-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: xmrPw13QPFMYMm_iBO6r1Fm3dSh9ff2P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX6iTsehR0kYZf
 /UGnwXBFxBVxhomnLCuHKgfhz0R1JGFegCYyhjV57VBJ7zEtFRiCd7Y1KAJywVWkm41E+21ujKh
 Lne9qEXMd/ZLgez69b5xZxuebjJJVl4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXxRpZPZPaqcyw
 i/EQ/yM1RpQrxpdwX6ksweyWZrI0bUDe047cMHjdQtUUFZcvLWSOtsp0RKlh/bnGEqF1iaNgIRZ
 AzA2jUCE0PmW+tPFZ2mMDRQIx5R1zpsr0r+9rNXVi1t9MwZRR/DIEFAAAzdjCaIRcmLqczQnSpB
 rKVzz7cNvXjHrPxNVw6JY5CKgTdsLtYq0Q1FTaJCR5nGv/r29ZBENOnQnh+Kegs8rYJvhUpG0We
 cAP5+R9eeujf8oV5mSY9FVrAkJTIG6oC6fW91n8PUI5wLl/ZpvFaByBU6GllnQ2h8ITNHrRVoIi
 zAE90s5txfNxtMjpXjIR8kvygJVAeU1MdkKjgLSWJjny4UpgBhSEgxhSyUBFe7t5XHmRfbQdAIT
 sNFyjtA3R0KWHM3fV64eAMYonkrVPfWTpYwOgTGLroev+l7loFG5pNlcsXpYmVOjjBfumNDc5L3
 1TwfodM+C9SopyE9uyQ==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b1294eb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=4CSGWecv5ITB31QX_R4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: xmrPw13QPFMYMm_iBO6r1Fm3dSh9ff2P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040



Am 03.12.26 um 17:15 schrieb Claudio Imbrenda:
> When dat_entry_walk() is called specifying the DAT_WALK_CONTINUE flag,
> the page table walk continues past the specified level, towards ptes.
> 
> If TABLE_TYPE_REGION3 (pud) was specified together with
> DAT_WALK_CONTINUE, but the segment table entry (pmd) is invalid or a
> large entry, the current code will return a failure, instead of the pmd.
> 
> Fix by overriding walk_level with TABLE_TYPE_SEGMENT instead of
> TABLE_TYPE_PAGE_TABLE. The code handling segment table entries (pmd)
> will correctly handle the situation and continue to ptes if needed.
> 
> Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/kvm/gmap/dat.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> index 7a25e41a1423..aee22867309c 100644
> --- a/arch/s390/kvm/gmap/dat.c
> +++ b/arch/s390/kvm/gmap/dat.c
> @@ -425,7 +425,7 @@ int dat_entry_walk(struct kvm_s390_mmu_cache *mc, gfn_t gfn, union asce asce, in
>   			return entry.tok.type == _DAT_TOKEN_PIC ? entry.tok.par : -EFAULT;
>   		if (walk_level == TABLE_TYPE_REGION3 &&
>   		    continue_anyway && !entry.pud.h.fc && !entry.h.i) {
> -			walk_level = TABLE_TYPE_PAGE_TABLE;
> +			walk_level = TABLE_TYPE_SEGMENT;
>   			allocate = false;
>   		}
>   		if (walk_level == TABLE_TYPE_REGION3 || ((leaf || any) && entry.pud.h.fc))

