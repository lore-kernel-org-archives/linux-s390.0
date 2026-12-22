Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956252;
	b=fRBLSGatElJLMyCW3j8vUU7ptLmw59FxZKLMDIPTQIZurTeeCFfuqBx33pYRfP5lUgiZ
	 jpieRy0CukpLIK5xi2iajZe/CDfhzQQj9scLGGaWgRTgRew3cdu84DuaKtDNqvIxTnQaK
	 JALJ0RbENhQrubk9EGwaEaF6FoC/gfQ66StiIrfmHeimx7J79ZYlBaVloSHOpSUL2ECqI
	 SYsPgb1q+v4nbmQ7zRHgG5fo1cv0ACmivbKheI3ovPDqxqz5R5PHmfu6Pki+MHzxwqX/t
	 Ojim87zfls+jTFBQMWsmbg6J8cNbB4ilh/5P8vO+ImT8iMaMP1u5MnlaFSXfjtgg6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0WznaEzcTFlpMZSnrINETXwNbSlFXN09DvExNPF+ALc=;
	b=IuICzLDFaD7V/PLs89toKuuX137kZpAItIGBVICHadpX5M/y66OaPeO6JDRUxhNjVI43
	 YnpK7t6aTx/OJZDbDaAOVNKn7BFopuzOqZeLh6ZodVOOtYvqOaj8ihYQUd1JHqwjJe/Z0
	 7w17fTcbYmNKhoOS9+B9XHwTGFFshlWdt3D/3d6In6lkgJfE4DiiW+Dldebr7aa+UpLFj
	 53PP4lLZBUPKyWZnbYqH18SrIwvvNFCg9R2gUjS4q9p7QZcxbQa4UaulsEu3iATf6oTpl
	 L3DgUmiHpiXx2eVppDr0CqluurRmyO02IHzUM/cFKYYVO9CkDgBI9PPEwMGWM3UsUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="B6E/8HT0";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB37606A31A;
	Tue, 22 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B6E/8HT0
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEUITJ702714;
	Tue, 22 Dec 2026 16:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=0WznaEzcTFlpMZSnrINETXwNbSlFXN
	09DvExNPF+ALc=; b=B6E/8HT0QiO6iJHzFu0mShp5GY1tTjbrWYNxmEH167bHwt
	MBcuJz/jZbImY2ijHrSxBrB+IeTo/xNY42csWquHJHkimDKvID328eiNhvwt5egW
	n3u3v075SqoY6SKbD8c4BqMdgf42V+nfxIQl9uNwEB4Qv3tJGwxyptt6jdNKilcM
	wzHgnd72QxwUCfa/918lGHmLrjz830WPAQOFLQosbbGH2vqDzhoNC34y3gfaQgZc
	2aItsdFP6YYOt2zP1YBy5cBRhvcAzugpERMR5vA1iW4rWTFjhKo/yk2IbisGBxKx
	wiEfmkBd8pQB3OrzSs8eRnLJGAlE0SW1C3T3yWjw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefk1g4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 16:17:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMIKC3955663;
	Tue, 22 Dec 2026 16:17:30 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg15nh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 16:17:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMGHTuv30605876
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 16:17:29 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0336858055;
	Tue, 22 Dec 2026 16:17:29 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A03D75804B;
	Tue, 22 Dec 2026 16:17:26 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.151.247])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue, 22 Dec 2026 16:17:26 +0000 (GMT)
Date: Tue, 22 Dec 2026 17:17:23 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: "Jason J. Herne" <jjherne@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
Subject: Re: [PATCH v5 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
Message-ID: <e1b802ce-37c8-468d-b7d9-b5a282e40b71-agordeev@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-3-jjherne@linux.ibm.com>
 <sashiko-outbox-283279@kernel.org>
 <8dbc6a78-c23e-452b-94a7-b11f54e2cf98@linux.ibm.com>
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
In-Reply-To: <8dbc6a78-c23e-452b-94a7-b11f54e2cf98@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2aa29b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=_zktLtGPTbP3E2KA:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=iH2RMaR43AeriA1ynLkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: FF9XzZfuaLLhOYUj-uF_4j5XKnc29Ed9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfXx29jXe9eSX0P
 gHerU03DwwnEUe5mWSymFtKxdCoKd30qSy0xex8mAXlTqTJ4ua1BC/8SA+FDfPSQLHwsUqcGfdy
 h8j3etp4zIxGGr3ujLARMOEFXMB2bGscrPlXATp9lLd921iew5RckElrwJhoqlPIyN7arYz0qjS
 +EQxoXH6fOHel2DOkRn816sk7dC/rRIqT4tMYBwxl67GVDNxSlG6IxbNYcghwo+LHVnwXpSzzIg
 IKWuSEt0N7zcOGOOUdRTzW1y5CBjcSQZ5eucfi7/DrAp8pGV1hZgkst18v77T6oyTHRbH9xzENZ
 0X+MVgaOvO9xQy0PaxJeTi0OATKYKImbMajylkOQHR1cxV4uspOeIjtFxNKdNN+F+LsrrCuCkQK
 SZORBCDwaSQdzsAWoLMVoNi4HAoGY5dzpIy8X4d19AJ0cmS9WG82a4tlMyA+J9ZNOwHC+EAo/XE
 ZsSlsxCHAR6ruYyzxug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfX1RYp50oJrhAI
 rv/g0VOppXtd9s05/YAKt/8KPuGWDRoSTD1K0s1SIcRnThtV54y0EGh3hy6ZuvlY98Tug4p/LOS
 CgftoVvU3fD3prmtIjWNzv8CpDQyhlE=
X-Proofpoint-GUID: FF9XzZfuaLLhOYUj-uF_4j5XKnc29Ed9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220047

On Tue, Dec 22, 2026 at 09:41:13AM -0500, Jason J. Herne wrote:
> `70aeefe574cb` is the better Fixes tag. Changed for v6.
> 
> Christian & Alex, if you guys are reading, this is the only change for v6. I
> can either send a v6, or if you are ready, you can take v5 and update the
> fixes tag. Let me know what you prefer :)

Updated.
