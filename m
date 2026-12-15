Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347192;
	b=L6OT8UkRpSU8tpInToSMsSZxpzjslAKPIFXy9oKfeZxMM39Rm0QxgoXq1DIn7jL/4vPd
	 ycdnxzjFnDL7StWEyBgkqxnBihfc4PYd1nbFrjhV/NCRGBes0kQ4RuVXPtBqKNhAeNGU9
	 EbTf1IRSuoOrQZtGLEvWUD83ns5Lrq+JIxVTpkajbgBnYKqxX35sFtDJTMSviv8YCkpWP
	 HE656O7UlBaSUQI19SrfboZ4niyTP9wqn8KNe8ll+pAZWGgbrbxKJVdxnbJ24/jsJqduK
	 FsLZJUVYhFYr9+8UMRWC46etBcghol1ovXQz3bNNKPjnzlygrNkAK9eS7SXCXQyvsTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KlQslheEb/4CI5mPctFgloLt3UQwQq0lT1eT0u1a1tU=;
	b=AJvUc/z3OrMRJP3x9wRg8VkHTv976yI4RXTw5jgA5rHj6mux8HJyKWTlaqasS8EZO78Z
	 uqdCHJg/44YZgAu7wBl9lTUBwjwm3goD0adLc/6mBUJOouBQlZzFl4k1H1cMNZdD6Ct7Z
	 IbU2LRXh8YLSE0wwAT8kmx7apGXKLMBk/h4M7w1YlqcvfqUfvGvK+4sfINWUTa9//xsEG
	 ti4HPbc2BnJHWfOhXWW5lGVy/ilfoGkwsqkhsE3cPYnGXPCGK3QvAXVojNsaWwgHrr297
	 1kod1+hz31PS3oqaDFBuJ0lekCPKi3M6uhmXxzsz1mdmFi/faEJauQohdNw54Ueef1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZgR3R51x;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E80606A337;
	Tue, 15 Dec 2026 15:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E80606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZgR3R51x
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0FUN604891;
	Tue, 15 Dec 2026 15:06:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=KlQslh
	eEb/4CI5mPctFgloLt3UQwQq0lT1eT0u1a1tU=; b=ZgR3R51xqjhTQqpyR0yBa/
	AzCAMOs6xPvCJDzNGPgWWPwdBYqvhR1vnUXYodSFkCYAaztOiRFCY2hCjtjxhdDk
	L9aJVItM3/dmtmHzg89OeF+MdIht/1VnKBp2wfRob+/goGGst2ew2TOcUUI8i4ua
	PYp2U/Wp4VX7GLr9Oj2JhNqjfzEUNke2kl5u7Lq/B/7q6g1d8Rbd3wjYsESSGw+J
	GSV5V6MRF96ob5FB9OTQKqKc39UIeAjC10c4oaXK3Fw/FakR6v+Q+SbYlzoIsSgO
	5AcuzcUN3D5N5uvUEzBtuMNqw9vFPK3l8eHDIJf7KkwZ5jOr6Dd8XKQfm+cAtyBg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw82fj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:06:30 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4f1k3615213;
	Tue, 15 Dec 2026 15:06:29 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h1una-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:06:29 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFF6Raf63570408
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:06:27 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 396985805E;
	Tue, 15 Dec 2026 15:06:27 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 31ED358045;
	Tue, 15 Dec 2026 15:06:26 +0000 (GMT)
Received: from [9.61.48.250] (unknown [9.61.48.250])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:06:26 +0000 (GMT)
Message-ID: <3cd63fc3-fade-40c5-b791-2ca212ee772a@linux.ibm.com>
Date: Tue, 15 Dec 2026 10:06:25 -0500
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
Subject: Re: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: "Jason J. Herne" <jjherne@linux.ibm.com>, sashiko-reviews@lists.linux.dev,
        linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-5-jjherne@linux.ibm.com>
 <sashiko-outbox-264467@kernel.org>
 <1da9a6bb-9b21-4baf-be7d-a6d18a9972c2@linux.ibm.com>
From: Matthew Rosato <mjrosato@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <1da9a6bb-9b21-4baf-be7d-a6d18a9972c2@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b215776 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=pWi8DQ0vJmBH9ZHm6jwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: j3kStm99Fq6R0N20ZLKYBG7QUmzPZa5h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwK8leBbo2F9j
 B9uNOBGpKCiFFdk7PQzjPeHyYlNGthiD5Ir7oD5B/DQW1y9DOC+Ooz48nfSZmI0tRRHIRrXx5DX
 XlAwj6eAMDCKE+/12LIpDAi9tiPNHwg=
X-Proofpoint-GUID: j3kStm99Fq6R0N20ZLKYBG7QUmzPZa5h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1Fy9fWzLzzNS
 7thclECP1jeGf/iKsNUZwbVtIceGovlVF/892MVKFhQmwKwFefWVZ+gHRgZh5x7KAal11glyp13
 ocu6RFpmwVlGs7Le/uYPh5PYM/QkkRVBXv1E7NUeo5R2YKYFwm1KN3SEDjqeHZuhypRbW6W5q9e
 luCMT2lpMkdeJ7Q9G+vM6yEb3NtvlSfJ4O8GUnmjPbzqzphS5Xfma8PGOth4n+/iDZptZDs0mlY
 YHbsLpCDKObsbCkW7GP0CP6uJXw35iyq8ig0uqYl0SP/Zr10D74LoqAxoB1wQl9f/H3CmBl/EO0
 vMbZol2H/xFeQYBrv4SUUX03KCPiPlNKSxOZuUDY8e12s3XJY+LsG9lfRPmoEUOjbfm15n7nG5o
 im4VjtGdikHBX28D6lOiX3sLngId9cFHeMyzO8cWDcMjv8JCb2+zsvS7xpqsTojNn74f/ckJhp7
 7AZc6z3boPtKoSGhKpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059


>> [Severity: High]
>> Can unprivileged VFIO userspace still leak unbounded host memory and
>> bypass
>> RLIMIT_MEMLOCK via VFIO_IOMMU_UNMAP_DMA and VFIO_DEVICE_RESET?
>>
>> vfio_ap_leak_aqic_resources() takes a permanent reference on the whole
>> backing folio (including 1MB or 2GB huge pages) and immediately calls
>> vfio_unpin_pages(), which refunds RLIMIT_MEMLOCK in
>> vfio_unpin_page_external().  Because KVM only intercepts PQAP(AQIC)
>> and not
>> PQAP(RAPQ) or PQAP(ZAPQ), a guest vCPU can keep the queue busy or
>> resetting
>> across the ~100ms retry window in unmap_iova() -> vfio_ap_irq_disable(q,
>> true), or across the 2-second timeout in apq_reset_check() during
>> VFIO_DEVICE_RESET.
>>
>> Neither path clears the queue from shadow_apcb or the guest APCB, so a
>> non-root VMM can map a new folio, re-enable AQIC, and repeat until
>> host RAM
>> is exhausted.  While earlier discussion noted this as deferred to
>> follow-up
>> work, both paths remain reachable without elevated capabilities, and
>> VFIO_DEVICE_RESET is not subject to the VFIO DMA-unmap unpin requirement.
>>
>> [ ... ]
>>
> 
> Addressed in my reply to Sashiko's V2 comments.
> 
Looking back at that comment, I agree doing it elegantly could be
complicated, but I wonder if a simple "quick" fix would be to put a sane
upper-limit on how many times we let this leak occur before we simply
stop allowing VFIO to acquire new resources at all for the mdev?  That
allows room for the error to occur naturally but could put guardrails on
runaway userspace?


