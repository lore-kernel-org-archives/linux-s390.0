Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748404;
	b=AVpIMlzoMg93SYU1Oe5hgD/9QXYEtKlTunvuyXm/hpg6cZNsBLGAFGpH/aHYwfWEAqSd
	 MCTno3uFoexGt8/ERV8am+c4vFBmKF+PpMnZqBa62mFKyAplS0DgbC0HSaw/4vdwrcVVN
	 gn2EE9IXOgqZMJvAtBmtQDTH3EM1us3GuvukilFKvmPUmwj1L1D+aaFXcHouQ2VXT5FZd
	 e2v5Xu9OfrdjIEZm66XKOUpqgTL+ucR1+i7MgrkKm+I5/bqlUbExToGUzqbROsGs+RlaN
	 19JMINx8A1UwojhT9KnHMvyklqj16eHz4HAKdiGghqiCBJFdCuyzia71NsAiEZA2XaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ghtp9vhY9An20WdEVUllE2iPmjMM+afrf4I95x8uDTU=;
	b=SPWkIVqr85wQ7UnCDAbunML6QCUEzgIAXxF5DwcRaVuc/h+j17WvSSJxuoMguB7cewlf
	 ZCUddn3Iyr/Y+oVOo07km0r0oSQibXPzH+EcHCYePltnzh5+tUnbVD+M/natSzY0s3CuQ
	 9KqYXN6LOOz+0GfgqgWqnTZPjkoClHBenIumNo+m93Yv4ENtl6VTvd6U27QmBiYdI0Ufo
	 KH4GMbrV/YJWT0odcd/hqkZUejpFu+1FiNQBkK1eu0kdWXfmIvVWDyzJ9ZTLSkDkbheE9
	 7gtQrK+OTwt+xYVqqhvXqwnI/kZX1qWsln1dMFLlB21JxrUgTjuFXtwsk8L5abVPUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c2GpHGRD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AA0606A688;
	Tue,  8 Dec 2026 16:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AA0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c2GpHGRD
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F07b81304018;
	Tue, 8 Dec 2026 16:46:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ghtp9v
	hY9An20WdEVUllE2iPmjMM+afrf4I95x8uDTU=; b=c2GpHGRD6KHQb5QmGP/6Hc
	Xv7tAc8RwJp3C2LozoJaH4Bf0i2s+pQC5go5m81gowm5Av1XZJ7HeuZ3KqPoCO2V
	xmX4+jm0itSQzp7aLaYbPHPwOrfIxsyLxBC5K1Pt/ErgfZ85e054IkT74OqZ82A9
	xV1AOKqdh3qYfpPybm1YCHbkgT+kfNrxcknWeVWgXwnheIS09oXsCKOy3vsay/SP
	GdDSpCItKJv94b7gVR9w6/Y4pNp0JWGDtIjV3qAwR6W44bxzFf9Zb5Yzf4mDHxbB
	HiF0aXtuC2ck967GBiL7Hy5fDVaFMFkRrEYZeMZ0D+w7RDnH7DY7oOaypOYTHw9g
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43761s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:46:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnLwR113432;
	Tue, 8 Dec 2026 16:46:41 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6h33c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:46:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Gke7e26542828
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 16:46:40 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 22A2858062;
	Tue,  8 Dec 2026 16:46:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 23A795805D;
	Tue,  8 Dec 2026 16:46:38 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 16:46:37 +0000 (GMT)
Message-ID: <ef9e2a4a-6379-417a-bf56-9826ade447e3@linux.ibm.com>
Date: Tue, 8 Dec 2026 17:46:37 +0100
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
Subject: Re: [PATCH v2] s390/nmi: Do not forward service-processor damage to
 guests
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Janosch Frank
 <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
References: <20261208141559.31092-1-borntraeger@linux.ibm.com>
 <20261208145055.15006D90-hca@linux.ibm.com>
 <9f008aec-3dfe-4144-a180-d9f4572521cc@linux.ibm.com>
 <51db5418-6d06-4fa7-850d-02e8bd5d85bc-agordeev@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <51db5418-6d06-4fa7-850d-02e8bd5d85bc-agordeev@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX7dA3ltADod7+
 0WemXsDmVSqecvT9UQQPwxMLUBCl++CWMmACiEHuhlJwGfZpFO9nQTqHLJAkTSw0iTuUxfc2ENA
 reuMJQ1XIzwMZe37sB682mFwI2cxOBL9UqNCtx2tIOD0FS2zyASxVAJ6gdKk92zkUdEk+MV4yCu
 n+iUW+lAmUPTVQbapBCLD86SoTmSI0dkgsSISwWgsKc2tTHjeiPhSYuS/8KWxOqdPbsBrb3GGEl
 OIxnpIWgjqLUwBJMxXu5nMVnAJKt88tGXcd5ztYFvBRklKQg1Ngftk9xTzuW3BciPohHmcKBDrm
 p78K90oV9mtqIV7GZq8Dy/d35G934vJTB2hkvUfrsa97/SyfroghBglQdU2y7hWUfI4H7B8IaQ1
 yXcqM6l+T+/yG9BnRmEAYES7mIK2AUPO/k22iydlYhrKidZfpjuYtcFx+ORJag3YNphVzXruiCv
 raW7OZU+dR6NvFF6bLA==
X-Proofpoint-GUID: zbqoRlABkLiP5XWsO9jEbSQP1_WN25nx
X-Proofpoint-ORIG-GUID: zbqoRlABkLiP5XWsO9jEbSQP1_WN25nx
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b183471 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=wYAQHikI-ZA8HYLhRToA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX6pqKax/wP/6Y
 fKCA1gpNESgZoVtxJKdDI9CGhhpej9qDXQyI5AhjjO7lIjy7dRrwA/ebCCnXmLct9o0X1kBSAXe
 4BE0NH+G953+tgADyTqtNbyYKu/afio=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080058

Am 08.12.26 um 16:29 schrieb Alexander Gordeev:>> This will collide with the machine check work from Andreas. I guess it makes sense to
>> take this via the kvms390 tree.
> 
> I applied it, but yes, let's route it via the kvms390 tree.
> 
> Thanks!

queued for kvms390/next.
