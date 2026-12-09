Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823730;
	b=VPLPyNv0aJI+CkgMOinH+bQR69szeOkuKyZyLf5hLmjrOBkpQe7cg4JW5NFDs7Xp7IXh
	 UTrV6CZd85zoxkYncgsz1Hlf6fstsK+/FreCIjcprMK2NTIMbCnf76PmppA4QLmV3mND9
	 bCW6PG7L9jLEAhd26f01fcIMhofaS6m4i+vfUOxyy0WFQtZu4lTNFvh7w805C1MfA4yPd
	 fT0jnOSQG3dvZq5BHYuyeTxU6G/PCMZ4loaQPnle9ryHIMs4iDjXS8L986OjY6XzF/gfs
	 VhTrNVDBnelW7I8fZTH/8fbsd1P4bUl41E0pBe0puHSUk2t7D3gsg5G19JUQX59v1Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OEfjVJ2NfoX0G8mpdtjWZ+Lta5cRjp2OjJPO8C8UQY8=;
	b=lGwZc6cZFYrrnpNEdX7F2Tllzqn0EEIFlv1fMaz1gkxUakwZ+0qPTGN5tSCdMRaQFHyq
	 15Q6yK/mYifzcn9Kntg2UHb+qhVYxy2+VXsMrBOpFDZXljuOzKCR0fKCHDBzs56g3v//E
	 3b5JCfaXPmButR7bW+K7doGvNiD+nNsNjNOJY96PVJNFwSqxE/b9Sc1rv/seEE3oqG9IF
	 TJAjtosNIc0aDJYwsIh5KFTjU3X0ckAAUjEeZAhiNuW6wbOCE68T8HzMgnIUXkb48jKpc
	 2wxvK1yJwKld3VLpfJ4YbYUoXQAqw5gf0xZtxfbw1FxLA6aPq/QpK/qAYQ3gcdkOjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SbiPwYPO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9102D606A33A;
	Wed,  9 Dec 2026 13:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9102D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SbiPwYPO
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUO4p3503162;
	Wed, 9 Dec 2026 13:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OEfjVJ
	2NfoX0G8mpdtjWZ+Lta5cRjp2OjJPO8C8UQY8=; b=SbiPwYPO4l7wSm4YGTYOFg
	vG6VU49Uzpib3b+E9Xt/iya3NyyuuMDFtoj9bT4yq7kHm4wRJyzrwizmoAeNN4x/
	65dFmhGr8JQFiLdLD9fO1oDb3lcnM0sWiNt8vWA0NdrElnSv390fWqfBwPycqwzQ
	SkUg6Ugnu/LQ90vdfj7vMYSU01zhGl6n/fWTJ4UbzP27XckZQWXGm75iurGQ8gso
	mSMkua0LW8sGC2m2WgDxG9iUqpCAi8HuPG5w2xMCCJz9WY26tEWCKPUtnQK/rNG5
	ALG4rC6j/GOb65E7NdBYLfmIVx5OE70y57RZCF8EEE6T4JD5fYu7SHslAeFZaPkA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab43uja-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:42:07 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYOHm2820249;
	Wed, 9 Dec 2026 13:42:06 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285fu7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:42:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Dg5uS4981674
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:42:05 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34C4558062;
	Wed,  9 Dec 2026 13:42:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6D64258059;
	Wed,  9 Dec 2026 13:42:03 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 13:42:03 +0000 (GMT)
Message-ID: <002c5063-4882-4c79-b201-fa7c456f14b6@linux.ibm.com>
Date: Wed, 9 Dec 2026 14:42:02 +0100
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
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261209134053.231684-1-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX/wu/nWY92B6O
 8m4sJftlA64/cQ2Okga/hMhBr/bRJIdi3cdv3RxJVYKLBivRJptPflFhiEYxjAEu8+W+01jtS/j
 kAPISMBQY8/0DIvnWKFoO7ZfCABvToOMHaEZ5NLTcqhk3AzniQBy2ac8YChL37JGUtjT89M6TOD
 eEr6280XNCBVS4QPCrzkcr0YGXQxbQVirAUu1aBnWDdZzusw+GRbgv5/YCeMQ+Kx4ATYJXajGEh
 SEt0Cgx0fgfvFZq+MWHPyuzyX6B2+vJQoJk3JZydCe7/j4ae2m0yBLPss01PHZTuOBhm/BhwXV/
 ze3Vb6WUhTsfw/rnzRKvFc/rxVFI1QN3hVYgC5v8xt8Urbg9/XKjIWzJwpB/Arie52bhEGFNU1W
 QcWlSCK/liy1jyAD90jiGNRj2pT60Q7t+zXbFwXOcYHmv4KMMRbhE6Fror2I6KvdvDHU4FRonZS
 jnR7bcBGE5eFdpGt08Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8c3U8kgj4zB1
 tjiLAQ7PEQZUc1E3o/KnsnPuQ16aFpeJb/UYcS/WAQ+qB+pHqT1VkZ9a2b690wqMSwgK2NcUgMp
 4Y7gQZIdZN6y7j+VQm3qQgt9KEZZP2s=
X-Proofpoint-GUID: 0AUxt-wY0YWBXr566w-ci_HInyB7GXRN
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b195aaf cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=CgYK-akA_QdAvb_yOusA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0AUxt-wY0YWBXr566w-ci_HInyB7GXRN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

I forgot the cover letter


Fix cpumf_sf corner case

This was detected when doing the arm on s390 support. There is a corner
case with hardware sampling and virtualization exit. This can result in
a wrong sample (normal kernel config) or a kernel crash (debug kernel
with prefix mapped at an address != 0).

Heiko, Alexander, Vasily,

There is a small conflict with
https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git/commit/?h=next&id=467dd748916e3ea16dd7a465c6330004cf27e55d
s390/perf: Recognize SAE guests

so we either run this via the kvms390 tree, wait after the merge window
or communicate the fixup.


