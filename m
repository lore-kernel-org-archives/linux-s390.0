Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743770;
	b=vF3vl62YZJvydZFCODBlxsJFKw9ErthCdXFGEVhjdytd0CMnggoSNl8CBgQV+5u23Ivt
	 X8BaP6533ORroqN/zeeQBOKBUS1yODW6uDpIDMgMYdJwFnWO+D3pU37FZpQhU4wm8y9it
	 3esuajYnLrvOnVhnIxkI78VDmcWClGPwJGYGZYM6u2L0B5aZ2sONmmBpK1WXT5d95BHwK
	 4yYv6XxnlyRCHik0VpuxvB8wgOX9nQ/rkWPAjuk12bBhbcms9k1YUGWOdHVOv7YZRflLK
	 6aalTgzJtAqNna+YArr2QQpHGt9C7yRZ7fEIiZ5B68SM+3nv6xj/OKepTcaSDmLpGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qHxXsYPzsi2wn6LS9KOBwrJX0qO9YKYFucrTGS+Y7Mo=;
	b=pBcPyum8jjRczLWI7Lz4HH4NvOE8F6GgQedX9MYAr+JqivsrpCPqP1oe3djxdSIrgEVw
	 e66lUDDk++e2nkozoVVAJycY3USItbYZ1Oga72yx8k+8m7cv0RsCwXPNLbo5oCmSciqhI
	 3tWV8QtfXfTTjz2L7JBDneRGlE7SJjaemUGdV0a4UH+JqhUPuEsRE9mQYZyaxQpcU3fuq
	 /Buv9MhCnzefAbwkKZd8ceELkO4XVoYWnUilzpT9fRd58V6etqXXSiLEqnSv+yNVufdM9
	 vRInZmWG488Izb/+B7J6l+Ra/VA5O+VjmxlSOcreX7XSHGWutK/KKU4X+c+3+6LUZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IrpIS3fN;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DAC606A32D;
	Tue,  8 Dec 2026 15:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IrpIS3fN
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0HMt4066473;
	Tue, 8 Dec 2026 15:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=qHxXsYPzsi2wn6LS9KOBwrJX0qO9YK
	YFucrTGS+Y7Mo=; b=IrpIS3fNPvd4j5FFjpuvEYPjcnDqeeRBplBhg9thJy5z+g
	y1knE7M64zRYGCA+XrEKH+oJ4qpOsbyB2pC+hSjJxjEsnt2HXKe8Ez7GkPP4nj6X
	ccWH9tc4a0tZRnI8Svq+7gHMoRXJQMUe8FBasb1m4oWxeUpwOO+6cktTyxfPcnZJ
	qGu12l63khyD3uKG7ynRlTAAwJbv7/bw9eKF+yMt66nHShWXbmeFD9HR3nWd6e2I
	SEWZ4Hv5ifpeU5iO9zIvcfhXv/d2PrqpbeD5EvGeWErbg2CJfK3hwPU74a6Y6MbV
	t1dpjxzEm2EgvHcX9yECAcoC6iIPryHGFSCnbEkA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7kutd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:29:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnM3c1512386;
	Tue, 8 Dec 2026 15:29:26 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee281bar-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:29:26 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FTPjs17039966
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:29:25 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACA175804B;
	Tue,  8 Dec 2026 15:29:25 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E06C458063;
	Tue,  8 Dec 2026 15:29:21 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.70.159])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 15:29:21 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:29:18 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: Re: [PATCH v2] s390/nmi: Do not forward service-processor damage to
 guests
Message-ID: <51db5418-6d06-4fa7-850d-02e8bd5d85bc-agordeev@linux.ibm.com>
References: <20261208141559.31092-1-borntraeger@linux.ibm.com>
 <20261208145055.15006D90-hca@linux.ibm.com>
 <9f008aec-3dfe-4144-a180-d9f4572521cc@linux.ibm.com>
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
In-Reply-To: <9f008aec-3dfe-4144-a180-d9f4572521cc@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX1pWGrNnCNwMM
 TYJ2PesL6zMN0nbvr5TNeVyvPqpIumm61K4RRRPwX0CBdny/75MLJ1nb+rK3ry5n4/N3fexD42i
 wVLVS5FEo8elFSgKqP6/yHieYjHk1bH2UEnT4EUsxrkkP+GkZ3VJkudaYh9VJyUe+FbUmSImyt/
 IvIB/rbxP/WJyC9WX99bjB2asOLa2/ZnMSD1v8piMGPV9KUHzgiOrdxjFJCaA0RujiyT/pF1kc0
 +DvJDmAlOLE4Tv4pPF7WU4B1dP9T61W7x1TrwjBwmH3X9jSknplxQqvSfpJVaRVFP7X6WXZjDRx
 pinP12TftteQOOk52nXJ0QRo6gN7M0oecu1jCdJAv+7n5g1cjYYbPx2EiczLQjZ/OohgrHXAp0f
 9F7GmrmzAMG/nfQuLW16qwH2674O5MB97/61kqBlmxB+js88hV7Mz3R1ZasVwFa1GntJytditfm
 AmhmM3m04EpufPdeGMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX4AfajevYcpRi
 DymT7YZ6gbXkr2KusF3x8/tQozLYbveuX5MT+j6cxDhuShxsOJGoJdMBO//kDzLxcyP+sl/S8nq
 655T0LWz097w5abdBKQ4LYuhTt8jwWo=
X-Proofpoint-GUID: G8pF_Eu97mtOPqvLzenI5y6Fbm6s-jRL
X-Proofpoint-ORIG-GUID: G8pF_Eu97mtOPqvLzenI5y6Fbm6s-jRL
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b182257 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pvHh0_n4avUKYxfo9WEA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052

> This will collide with the machine check work from Andreas. I guess it makes sense to
> take this via the kvms390 tree.

I applied it, but yes, let's route it via the kvms390 tree.

Thanks!
