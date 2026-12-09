Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830462;
	b=yVc0Iu01joune5aBL+1mQdalKhrWAFjU+H2iiYQ0IRPCowfRHC3ENIZctgtlvQSab+0B
	 ruZZjbwI450tw43RcBFrHIy2WOm+OUUqsfRvohZP17Ry5VgaZjJRr+G1vqZV6MZXJTg1M
	 9PEUq/L9gflT0N/iTtHn/JFF76f25Sy8LXyKf0Kr8L01vJR3MeqyyVuYYj3H+OkOdDUNH
	 uyLfv8etJJE1gl+5mpiYmBnAyLnDR7JKt5OQ/1bxUjG7HpxRuXCpUOzUg49XpCkO9JqtG
	 VzLc/AwL/3ij/hlloniAswvfNHfiHH5XbiW1B0M1wvQl93IHWhU9p3o5SgVs+1GrGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mfvZcF/0I0ua03GOuKPgH4KHbeogYNknmzk+W2XjpZE=;
	b=bd1pxlvNIzIBRfA6Znm1kq2yDTUVa0cIGJtBTRcY6sPyP4uxra2TqX4KCua+Xu2g5Mad
	 MVi4coDwkpmTfjtfIywDIvHNUz2sIXAdp3IzgTaF6H8o+iRg4348PsmbJ4XG5v4TxKr+W
	 Ndhr4fDt3FS7T14Dem+63P59oXWXo5VGSmPRB7XIEXi7mvp1kK1njk4ATlDs2eAkRse4S
	 BmVF7Vu/T17tenF6mG7m2uaq/lGDEZ+gwroNUjnSkiLe3e8FWE5A2LlNJyKkAYqs3Ltil
	 8UdAXbLlSmGOayJ38m+Lahw0mOhQUgeMEwwx9lfFP3wc4MqIl4tnR5A8JzOVSFGkhsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cxTuK3yy;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7E4606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cxTuK3yy
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUK923495017
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=mfvZcF/0I0ua03GOuKPgH4KHbeogYN
	knmzk+W2XjpZE=; b=cxTuK3yy/mkk7cM43TCA4QdOuJz3qUgkMX8G6opK6F+7zt
	pKwZN/b5rxkSxI47jrV4x0ei69CHfeNja40Er7ja8hSWLWh3vMEZavBAdPm0RYxP
	D/SySm1/KZyVx8rNS7pS5REVHJ65bdhRqjY0RCNe5W4fc956DeRY4fI4UALtXEeG
	ZrBRk9aC0KyJH04yAalRsY18tEWoNI5ajJ0MqOO2uYnkQiZwcEb4gpHlCvlOG/FT
	YvxIFeXm46fgxs7Ss+CVvk5FCGFEmHCaeT7ekAVSfWvqKEajXmyPKcF7DYmahp4k
	DHXWWLdvdaVhGlONObwgS6pAyki02iUd3JUkS0IQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgud4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:34:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FG5J5264961
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:34:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84k87v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:34:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FYIsS24052284
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:34:19 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DCEA458051;
	Wed,  9 Dec 2026 15:34:18 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E4D6E5805E;
	Wed,  9 Dec 2026 15:34:17 +0000 (GMT)
Received: from tuxmaker.linux.ibm.com (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:34:17 +0000 (GMT)
From: Sven Schnelle <svens@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 0/4] s390: Few kprobes fixes
In-Reply-To: <a35fc684-f9bc-474e-8934-f3d07644b411-agordeev@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
	<a35fc684-f9bc-474e-8934-f3d07644b411-agordeev@linux.ibm.com>
Date: Wed, 09 Dec 2026 16:34:16 +0100
Message-ID: <yt9do6auv56v.fsf@linux.ibm.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: p3xNm_zgtGhSPbM3_QrMs4gnpFkLLBeU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8sEFR9/akCrn
 OkDnS3X3hFlHXoqcYqwe3LiXXd9c5kHNu+LmyqIMuo9aJGtH5TtcboGLPmBBjrRXeShtuCQR8RN
 OalBvXzhI8b8/jF+2NX6+aQD2WK5+x3gNIxae+U4d7tVo4mwaQxu+X6Vciz+4mXX6utVeEtydZy
 Uiy2MfRNa4FuZC2hyBCDgWycMP2KLY//GmnYvvL82N+wDlYMqMupU1GwqAjpA8kf0ap15D6Xw0F
 H8MHqNFj4LPEDFpLojwH+t23HeUoklaum8yYlh4MEzW5JffYmaD+Im5YWmCgve6t2pRa0D+Q0gy
 Hlt/t0FmucHhrmip6DMkXKAeXDgDJNkUeeYJy8n1sDOeY7c1WmjuAVWZ4Q3AV8ZhrR93K1gDbds
 9AszI06I6KCKw/VFeMGcatsQRrEv1M3woB+e+jn+7b5nXMZb4Mqmg+2Ckkeqxl7B0lAhhZNftt2
 cbEIvTg2ShWYhSxL23g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX9tHWGPiVcf4/
 dGVsSe5gtdUpYPkuzhjI9EhPCQxCeHbx23kIL5TiAt3ZHke30Z9i7+rZ3JAk5xTC+9Weisn0kMK
 Sr60Pu9Q7dffTRVyT0AuGT19uGxpiHA=
X-Proofpoint-GUID: p3xNm_zgtGhSPbM3_QrMs4gnpFkLLBeU
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1974fc cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=CYdqYu2CGg9R7FpcfpwA:9
 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

Alexander Gordeev <agordeev@linux.ibm.com> writes:

> On Wed, Dec 09, 2026 at 11:38:29AM +0100, Sven Schnelle wrote:
>> Sven Schnelle (4):
>>   s390/kprobes: Ignore exceptions from user space
>>   s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
>>   s390/probes: Blacklist functions to avoid recursion
>>   s390/dis: Mark insn_length() __always_inline
>> 
>>  arch/s390/include/asm/dis.h     |  2 +-
>>  arch/s390/include/asm/kprobes.h |  7 +++----
>>  arch/s390/kernel/kprobes.c      |  3 +++
>>  arch/s390/lib/probes.c          | 21 +++++++++++++--------
>>  4 files changed, 20 insertions(+), 13 deletions(-)
>
> Applied, thanks!

Thanks. I just sent v3 around before this mail arrived, just ignore it.
No changes in v3 besides the missing Reviewed-by and the Acked-by from Heiko.
