Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715193;
	b=0reDA8W95SdDAMdBgpW8JZd5KUiYhaP0yqZhi8WWBlVSqlhgsBtvGseSBD++BBV2j2N5
	 +DRKcPVxtmJj7gAdiibCP38S7xmdZWgaw9lmKgKtULW1IUcM2QkAFTFTzKBsEpSX1JQuB
	 pO1hsfQCZ4OfpDqBFkXJ3FoPwE0/JWBhcwhuHZ25Lp8hVl0LBUxQG3zbDgYPU7ssQpM/U
	 U8/Z7WBjXoFh2wMdEABFJ6t94QWSrwc1tC/xUkcSaoXIF1NIu5PZvB95arDquqEvS3kKY
	 bNk4el2UaGc47/ppx+NEi9guwSluy7KO0rPPD4oc1+MJYWrcmO4/x/oWWO9NHMX+x1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3OEWQKSV/xondMKUHdoEDPOMMdqVnFcn8Q87cQpTRDQ=;
	b=cEn72J0PNDIK09pu4TpJVL3k0/+iyAmZ75BYU8I92W6TUP8/KFfKdwqp1Vs66AiW3P/q
	 S6xnoI6jnt27ZO0GquWfA/WbWhG0A10Gh2/DeOiseuPvHweKIrqzfHcn9DeuHDIe9NX+t
	 DNh/mLy/jbYV+wzyS9aXL3CAugB8FmGFTp2AsRGj0PyM4eKzYCSRA3wcpRdvvakE/1lQR
	 DERErdljlbOcDOr5D3LFudE6rI6nAByYe2DSmcNVTsPvN8WhZFwrcuChUIgcu2D9SyS9N
	 B4puvqznmiTtHrhBJWIllfuRalCh+JnfKIgozRPwBI7vgMcNv95J2CetV/pOnbMSs3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j7ytjqFI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916AD606A31D;
	Tue,  8 Dec 2026 07:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j7ytjqFI
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B806T2T3557475;
	Tue, 8 Dec 2026 07:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=3OEWQKSV/xondMKUHdoEDPOMMdqVnF
	cn8Q87cQpTRDQ=; b=j7ytjqFIYSuB6uOq7Lp1E3CBDa/i7LQofm18lWzRNEhsoF
	DKDa2EdEr5afWi2ptx1JSSNbr0hNWwPJR5lCpCj7dubwhl3gHIL6Gl0H5wqJGO/t
	014Oj9TBpDNu93tKPZph6/uIHvyHakqVFXV9vA66qd2Ra7M4WaJ+rLOho9AeHdrC
	1axCY+Qq+qFltZ1LqqQG61ygZduSOqUmybz6Hbj7pbdxqTZCkuXbBiJ+iCfVSUhu
	Z5wEUzDfyFeHM+sJyE9BrQYZi9itcae2jwzAIy7+yQKEIlbZ0zZWz/7dQqbixoc7
	bNP+Mfs2gmIlS6jQeSe9z7o7oRZ/j2By+36a2OgA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9qpu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83FGTJ1872875;
	Tue, 8 Dec 2026 07:33:04 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h19bu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:04 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87X3og29360606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:33:03 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D2F258093;
	Tue,  8 Dec 2026 07:33:03 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 882405808E;
	Tue,  8 Dec 2026 07:33:00 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 07:33:00 +0000 (GMT)
Date: Tue, 8 Dec 2026 08:32:57 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 11/15] s390: Distinguish hardware and software PTEs
Message-ID: <39aaba01-6fdd-4db8-84d9-cc6ba0f16a20-agordeev@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
 <20261207191607.40922Dde-hca@linux.ibm.com>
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
In-Reply-To: <20261207191607.40922Dde-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: cD7BMN88lsf8YQoSQT-6Tjhxk8P5UAJ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX2W79Y76g4hre
 aGcNvlmXirLTuZWM5LFg1nzK0iPqReFoVah2qrRdqPcUFqhwfd7ysDAUz6rfoAa0CY2pGo3BaM2
 YZcsUmGju0BIWwwXoih8u29g8/T77kE53/zixXdl2GVccipgpl+fGV/k9z0zQutFgkba0rJbs6k
 HA1lj/N4nCap0quO4E4V6Vs2u72IVc68nrTTgSaW9S4jUI8/YpWSI5CJQetH8tfkbzT96Jl+iuk
 al3403qQmT6vqFi7Av+X3Y3wINJVf/WGq90mLg4tKiHhvDBr94cHlTp5j4aHRT1goKSW2KzWMQP
 bMfYJglr7ALnOB5lqsuAeJKKnuPl0HCUxGhkCdXyEtleEteXxIe21S8K96trHBVlmGHe/+e6SY/
 lDjCNdH7bKzundCnM5ijwVyEguSNzIOLIDKGtGWwqfuE3zfkwlokSPu3LpoxOwrubfUb4rZw+sZ
 ip+tZrqnqDpFJAUSz+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX6S5FLQlxFYCW
 QmoqaApaUglPmcg0+3CNj+A7fNKPp8y51KFBCOcbBJYJT/QK8+B++c1CqVlvAcgnznKp+LF+w+5
 3HB8FvYpQpIjQde8RH/gvjiDgl5vDjU=
X-Proofpoint-GUID: q2gMDo3tC9DCcnV_EdoSq2lmE5RBQKC_
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17b2b1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=p6ryhPgxBP0pvG4n2YIA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080026

On Mon, Dec 07, 2026 at 08:16:07PM +0100, Heiko Carstens wrote:
...
> > -static inline void set_pte(pte_t *ptep, pte_t pte)
> > +static inline void set_pte(hw_pte_t *ptep, pte_t pte)
> >  {
> > +	hw_pte_t hwpte = (hw_pte_t) { (pte) };
> > +
> >  	if (pte_present(pte))
> >  		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> > -	WRITE_ONCE(*ptep, pte);
> > +	WRITE_ONCE(*ptep, hwpte);
> >  }

Sorry I forget to notice about this one. With the bug fixed
it looks like this now:

static inline void __set_pte(hw_pte_t *ptep, pte_t pte)
{
	hw_pte_t hwpte;
	
	if (pte_present(pte))
		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
	hwpte = (hw_pte_t) { (pte) };
	WRITE_ONCE(*ptep, hwpte);
}

> This looks odd to me: with this we end up with a hw_pte_t on the stack
> (and it is the only one tree-wide). Shouldn't this rather be something
> like this:
> 
> static inline void set_pte(hw_pte_t *ptep, pte_t pte)
> {
> 	if (pte_present(pte))
> 		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> 	WRITE_ONCE(ptep->__pte, pte);
> }
> 
> ...which would avoid that? I guess this sort of layering violation
> should be ok for the only primitive which actually does write to
> hw_pte_t pointer.

You are likely right. I guess one can not assume that hwpte always
ends up in a register.

Thanks!
