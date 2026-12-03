Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298924;
	b=tNFdrGfClPCqOg18c3YFB14PjZkIXlprBYSX2uHdEEwbvYVaijePAqV9X9UHfv+a6jOt
	 auMr94N2m2vn73oFGUJpyjyZTh8ygop6u7brW02JyDUMVtweFEqXrLcK3IoG356e0xs/S
	 SpXBVJXncbLSEupK/jDkcjhHwiBkOI9l8kvjUdz1to5JSDNA4k5RnQTDjFecfkzh8gKX2
	 hzDX8qVQEotCrmw8JzkdeOXYkb6psbJ5LQoPLem56MdMnvZSp471kSKEnUojYDEgdyTz/
	 +Yck3UC4gxSdZWBWvVKJ2iY65iDxkYHjMDiaEfkKgnEmIhvMV8zuQFCJ0PhxKfIjJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ujSv5X/CTN5UWpMfgvp80B7ouG+J0wS0BQIEfbsvXNI=;
	b=McOUhx25jiiV9v48GxLb8KQfaIE/zDBnlCbadRq7ri/aeP9tGPlP81ahGCXf4GmZlUpB
	 LowiP5wK62J1TTOs7SVa5ik+ZV/6UWngP7WBqmtQeHezCOQVCH4eKW/8ic7v1UZGRlfpm
	 jiDZeqsZX5rgMmXEm1Z//Td6WJPT/WRZMWZR+Br/KSF0rrxfOyD4VmE8sz6yHnggjHsXr
	 7NzMeCFG2izkGC2FGbS9kT8AND/M965mjp7LS3vdSsqG1cKrMEmyOcomk7CspGKhxHmpX
	 XWSZrIgEKmxB4WdKyKi+Mkkgr011XPeW6jwgtbHxoyHPrI9+f0f/eaKxQ4A0MkDZSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYs8pBq+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9D3606A32C
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 11:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9D3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYs8pBq+
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYcoW3301691
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 11:55:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ujSv5X
	/CTN5UWpMfgvp80B7ouG+J0wS0BQIEfbsvXNI=; b=BYs8pBq+BB8umlhvxpbvnB
	DsEZ84V32xortnwJNqZGBat5FRlafIiyKajpCrkesVAVWTzS9etwcAStHkmX4cpf
	75ZuFy8lyYpFbyuXgZh5uKHZE/AZvjV8neSKz9ejGkzwja+BZGAElS0sEslTGMzX
	+rZznquMyHAJ4oQtE4XTUnnzFo/d0La8X9384QaQ6Nkxu8vTpKWQVsTxd7jGt2L6
	0aa8y2tnOt72NckxawN4oxD1q7hm220tbdLVnM0iyvgKEH34SsYuu+K/1lg3jcre
	oeBJ4s6ewv6TRVXfv1BJ0gFQh0z2HpXcjlHJbzZBURzT3+t4X9Ftk8Cs4wjhuSbg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46ryh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 11:55:22 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJIBb1784726
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 11:55:21 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa1420-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 11:55:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3BtK7W46662036
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 11:55:20 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6A81158062;
	Thu,  3 Dec 2026 11:55:20 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6FF4458052;
	Thu,  3 Dec 2026 11:55:19 +0000 (GMT)
Received: from [9.68.13.112] (unknown [9.68.13.112])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 11:55:19 +0000 (GMT)
Message-ID: <0daa2309-42fe-4a5c-8a1e-0d50f1b07164@linux.ibm.com>
Date: Thu, 3 Dec 2026 12:55:17 +0100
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
Subject: Re: [PATCH] s390/mm: Skip holes in identity mapping in set_memory()
To: Heiko Carstens <hca@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
References: <20261129165327.1188117-1-hca@linux.ibm.com>
Content-Language: en-US
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
In-Reply-To: <20261129165327.1188117-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX2SxFUF6f7osI
 oTKBcGenGEHImqGR7nQ5z2uCJh9HC3Z0oUN0jypzDPcK3c+utB8U229R5Gy8W2MGx8ztrv81T6p
 VzpiP6rGAO+M3zdnvGLYuzEVGuqSAh8=
X-Proofpoint-ORIG-GUID: SgXAIub8Hbp8WFI7EXeR9t1NgfV2jC7e
X-Proofpoint-GUID: SgXAIub8Hbp8WFI7EXeR9t1NgfV2jC7e
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1158aa cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=rkKt0ftWfXwdH2FRpcYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX95fdgpgzZTwo
 U3wNdZsgnENz/l4bOcwiEg4B6AkFmtnXc2hxpDompyZXqkgGV2SHJtT+jdKSzl569Bskof7fp+l
 vhUD4z1P8l4WzPPrJ42N3C8SZBMI84a10y/fMtwXtow3lCbcnJGzE/CTMMujZRNUfpkHetenC0W
 TlARENlOT8uJV1Ntf8ZHyavRt2/IYk7lqiBH6pzGyIPiAyA8UFo3DD4fywQnCPCTzt0E++DvDsm
 TFYZ06nMVDSmL0QFypDrkQbxp0RXXoddHGmq5tImk8LtXIY7j3kLyMo50t6P0Gu660C0ZLN3dHG
 Ti0DF+UUt594BDhTrFRBKRMepC/65NAjLUJKalC3rcOqZKmsf+wbzOYiWH7P/NXxu5cc7z1s5XN
 TDWyWh/3c6/AGNX4be0agN3rQtNdk2U7IE4B9PFvtOPt8huVzx3MRcmuSKXlxfPMLLfWp8gmfIo
 u29XH1wdAPd01xmgJJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046



On 29-Nov-26 17:53, Heiko Carstens wrote:
> With debug_pagealloc=on, vmem_map_init() panics with "Failed to set
> kernel mapping permissions" if the identity mapping contains holes, e.g.
> standby memory. __set_memory_4k() is called for [0, ident_map_size),
> which may include holes, and change_page_attr() returns -EINVAL for the
> first empty page table entry, which was silently ignored before [1].
> 
> Fix this by skipping empty entries if the range is within the identity
> mapping, similar to x86.
> 
> Note: the fixes tag points to the commit which reveals this bug, but it
> exists since much longer. Nobody noticed so far, since hardly anybody
> uses debug_pagealloc, and also hardly anybody has configurations with
> holes within the identity mapping.
> 
> Fixes: 4634f260683b ("s390/mm: Add error handling to vmem_map_init()") [1]
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/mm/pageattr.c | 53 +++++++++++++++++++++++++++++++----------
>  1 file changed, 41 insertions(+), 12 deletions(-)

Hello Heiko,

it seems I was fixing the same issue within my crashkernel CMA series for s390:
a kdump kernel that uses the CMA memory of the crashed kernel always has a
hole in its identity mapping, so the series depends on this fix.
I used the approach that splits each memory range separately in vmem_map_init().
But this approach seems better. I will drop my fix from crashkernel CMA v2
series and refer to this one.

Acked-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
