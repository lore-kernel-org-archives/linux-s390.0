Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669268;
	b=y1JKKiBtO2dKNvyImImFGdjdZkVhr6ZQeklacz4ukHBG3cABlmaBNlbCSoGTrwbLU0qW
	 mpJL4Qon6RXGCEjq3aTIFf/9X2nb5AQSxuP7BStNWPNQ1aAzlKP6cJSdB6W+VTvPGTNEC
	 LyVqTxOQqAaFsoyir1OI/+T1ivkl1+sqLJo9r81ToqOEg/hPSdzEtuQxIvwgDH4PeLjpF
	 MgHTKs2QVRegbY7HkSXGmKKL+HfBiqgeyMh8yqghcSCJSuE/+au7FoH60pMl7h8O3V3/p
	 /Rxnw8yQcw23KlGKdqbDJ7J0yb+GQk7mOAEcgGWw2kuoB36J+QSnctZawbMkXUD9mYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6PX67MDfjlkplPnudH5hHsLHpmeV6HwSPMd45DdllSY=;
	b=uFxYb2PoDc//iY2pMfn390oUw7FU9Q03HS7DKkeioBDHzG+AZazXWTr/t2k08Qn9kax9
	 dsuK2I+VMrIWwT53vYc2yTy4MrwI091jknnMBS8Rh7oMtxyGzLsS+sN2ixtL6B1w0DDE3
	 Pgi1sqxoz7iIpgR/XNwUN9icVwiwXIDTyxv47wM2dimKbLvC01gLuhwUvC453xncRTNQr
	 kEAhkMrO5XBjTSRfxXy6cKVrzuirw61dkknbUfyKGzG2yiyBgpvnhZ77WHG9UqBEDpg9B
	 6Q5rbT0KOr0jAOQCoOIPW1sTd0ewMdAlap1u3Njgw6IEY9w79JcFcNDra4IUfrL6uww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nkgcBzwZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7D0606A31D;
	Mon,  7 Dec 2026 18:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nkgcBzwZ
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUonk1381665;
	Mon, 7 Dec 2026 18:47:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=6PX67MDfjlkplPnudH5hHsLHpmeV6H
	wSPMd45DdllSY=; b=nkgcBzwZTyEbj9IZHih5EH1TAer1iX2ZquYwk44/hbMY4M
	mxgmqwFfzBVr6B5ELBP4MnYUYjqiClkWq6Mp4TfGUTu4K7FXWqSNzbSmOjFfQNJ4
	b0Pu19dy4z5EFpyPghPfwFUaKqS+tBkkVDeYkoP3Pi63iWpXos2P8BpRi70tZZTs
	lsHVAUZWC39HiDCm7FwIa0oqQDjW3RXfuEGrxIypFB4R6lfNdHplK6rgnNkIMPC4
	sgncmLguHGun776MF/C1Dw2T3ZblWA9po2GDlW58SK1T0+Ueq9kTalAphHJughLx
	Di65sszIkMdI+EKJNceEXAkEdakwvRYR+ColXliQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ffqm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 18:47:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYIKx2048621;
	Mon, 7 Dec 2026 18:47:46 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavptkg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 18:47:46 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Ilivw12517924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 18:47:45 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C7F1158072;
	Mon,  7 Dec 2026 18:47:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 972965806A;
	Mon,  7 Dec 2026 18:47:43 +0000 (GMT)
Received: from osiris (unknown [9.111.68.44])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 18:47:43 +0000 (GMT)
Date: Mon, 7 Dec 2026 19:47:41 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>
Subject: Re: [PATCH v8 11/15] s390: Distinguish hardware and software PTEs
Message-ID: <20261207184741.40922C26-hca@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
 <sashiko-outbox-162958@kernel.org>
 <39e41d74-c4d5-49ca-8dd7-01e292eadb5c-agordeev@linux.ibm.com>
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
In-Reply-To: <39e41d74-c4d5-49ca-8dd7-01e292eadb5c-agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MyBTYWx0ZWRfX67xyy2ZW8E8Y
 4O6QoZDtTbhJf9fbnQUMmfFicGnIq9wDofJxcAGxeG94IhoX871mSXEuWQ5EVsetr83zJ072mpv
 QXCHDC55P1TkN+wOrvV7foqIByH4s431U/FN77QOTtXzkOQJy3bT6m1rv5o1p5XY9tOOOW3dg38
 4ChhLhSbAkBVNqC2cSqCBK3aB+t324Alt3ftx/MY8EMd+vCQYussLEYzXcVkA+3IhKzW9YOSSOA
 uhO0Yxtp42wbwt8Fj+mYu8vmgmT7LQTu82ac6X4/ys7IPZGHAu7zCHLN1wJqg2a7a5rdRz/a1oA
 B4jhr9rGmx4aiX5hX/AjbZjKFuUO82VLpZ6AE6Fm7yAgkDdPoNJwBm7Tqa80EA+vOHVEKUX48uJ
 SC2YK3ZeFTlVslBO3CYwrosNBdMTieewPxHjndFqVMRn5E3fz3T5wMHz3T7r+8fKnREDsp27ux+
 dUUEmJsgRZCdecHJxZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MyBTYWx0ZWRfX4cMdf27kjOJQ
 z9Rc7+9rHAD6pApO/6Vo0XQmQ+FVq+B1wrV234HWeVerkbvZGfOl8LiX2ShUWnfsG0hFSzZ+X02
 Nyp+fa8gVPDMyQSLx7WHkdXnB/ABHNo=
X-Proofpoint-GUID: 7ynGzxG-lvo4ATmvoi2eDgeR7uNZufKr
X-Proofpoint-ORIG-GUID: 7ynGzxG-lvo4ATmvoi2eDgeR7uNZufKr
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16ff52 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=5PBP-AevZdbNt9_CGpgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070063

On Wed, Oct 07, 2026 at 02:01:39PM +0200, Alexander Gordeev wrote:
> On Wed, Oct 07, 2026 at 11:57:13AM +0000, sashiko-bot@kernel.org wrote:
> > s390: Distinguish hardware and software PTEs
> > 
> > This commit introduces the hw_pte_t type for hardware PTEs on s390,
> > distinguishing them from software PTEs which continue to use the pte_t type.
> > It updates various memory management functions and callbacks to enforce this
> > type separation, similar to ARM64. It also enables the ARCH_HAS_HW_PTE_T
> > configuration for the architecture.
> > 
> > > diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
> > > index e882663a58e77..c47264f3abf21 100644
> > > --- a/arch/s390/include/asm/pgtable.h
> > > +++ b/arch/s390/include/asm/pgtable.h
> > 
> > [ ... ]
> > 
> > > @@ -978,17 +978,19 @@ static inline void set_pmd(pmd_t *pmdp, pmd_t pmd)
> > >  	WRITE_ONCE(*pmdp, pmd);
> > >  }
> > >  
> > > -static inline void set_pte(pte_t *ptep, pte_t pte)
> > > +static inline void set_pte(hw_pte_t *ptep, pte_t pte)
> > >  {
> > > +	hw_pte_t hwpte = (hw_pte_t) { (pte) };
> > > +
> > >  	if (pte_present(pte))
> > >  		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> > > -	WRITE_ONCE(*ptep, pte);
> > > +	WRITE_ONCE(*ptep, hwpte);
> > 
> > [Severity: High]
> > Does this discard the _PAGE_UNUSED bit clearance?
> 
> Yes, obviously. Sadly, not to me ;(

Hm, I had a similar bug where set_pte() surprisingly changed the to be
written pte. Imho we should remove that again, and open-code (clear
the bit) at those places where needed.
