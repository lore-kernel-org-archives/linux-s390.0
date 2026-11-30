Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024196;
	b=bEmzYNoH3CTX01ZG5giK61M9w4wKpvtsbTIeFdhhE2HTwmQgCDr+mJxcQPFvdQS8GLPp
	 5QOhZUDn1Gl5xZ2wwpZsNmDHlDsS4P6i2VMxRiSeLHIqijTR4ZAkMJnMzyedvSDbLSe22
	 toZJWJLt39IdxwaklHG4qtZj/MQ4t12iRSCwSzLAk8B31U6xUo+1d0srgqZyMQJa5fkHO
	 uzKqIa4lzqcqQqeDKREFFyUdAf48+04b3cGACp7Cnn+UwJUN3JT6vhVWGCD27tDNv85c4
	 LAQBntdeU6kEpMNQ8TkfUWjVlOozDo6+73gq0SJQ6jCj74qxp1y7uxiN+c71miey7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UOnr0SXSFk8fbJixBZJxWFjvX+fgqkKG68G80Bm+oYA=;
	b=sf0AX2SSQcxSsVcPT15jenk83Nt1tHnJo0iwXZFnvsO9oU/NWAv9RA3ej3PE7qRhGX7H
	 DLiRkTVIlLXnekaNMznZrpHl5BKVRatTxHe6jCEtoVOi2rdFVkifKJ445ObAVlDwyWxKh
	 oTX+b4Yf+9awxYZKEfFr8K6xEtQJIxUlk5EeXlBcgEGiNaMBOmWEm6gYGiJE5y9nWQyNt
	 GYajXnFd5v6JQu+ubY5/bzPumtRFWhoZ+ztlCe+JjtjtXJj7Me8MRThY1GweN+rnwYec9
	 3c+bE137dq6ihN3Na+XLInLRv5AVKDsP1bXlZqy2jEzVSgsDPdtb4fVY5XFxpW4SxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fOQDuU2f;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FB6606A33B
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fOQDuU2f
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5YZKF690743
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:36:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=UOnr0SXSFk8fbJixBZJxWFjvX+fgqk
	KG68G80Bm+oYA=; b=fOQDuU2fu6jALRZVpg1THAFsEc/LqP0hcGS9U4R+042Zb1
	nPf7Q2sornOzlxQv2DT8AhpNScA7nP4HJxp5V2y/nBMxsfjPiZ4ARPDprJf4sUDH
	rafAwbjur6blQAqY47/r7SWI4NTwfq1zjcteVyyu2QQ+LhMk97JXaGqbYajE+X8b
	HQPK0RjgjmU2JBEAf7o21H0mcka680EeSKpZamnEZK+Gyio84xWjjsQ90/EbZUNR
	e3fv3jAkmLcL1PKuJ74+hrEpFgYm04gpkIA6bvB4MXGDs1wtm2K7KRjO7mOTmsIJ
	LDrbhExqZFs1jsou4Uma2QU7NiItYOLku2LKQD1w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsxq4x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:36:35 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JStT943616
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:36:34 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jv0xh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:36:34 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU7aU2k50987388
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 07:36:30 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34CE02004F;
	Mon, 30 Nov 2026 07:36:30 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0CCA2004E;
	Mon, 30 Nov 2026 07:36:29 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 07:36:29 +0000 (GMT)
Date: Mon, 30 Nov 2026 08:36:28 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Alexander Egorenkov <egorenar@linux.ibm.com>
Cc: oberpar@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v8 0/5] s390/sclp: Misc fixes
Message-ID: <20261130073628.446638Abe-agordeev@linux.ibm.com>
References: <20261110113047.238367-1-egorenar@linux.ibm.com>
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
In-Reply-To: <20261110113047.238367-1-egorenar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 8jqYxaPc-9IAr2c9HHHRY9ArMEBscAhR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX4RAv9zMuEr4C
 ZuAjJN4FgyIQSFgflonRgG8lBEKJNLk6W4sdUSfqsNqWc19VN0WxCxyHHIWNIavO7jNkLjZx7L/
 1VMrMQrfxzZ11g/025Y4b75/Q+GYYcFrqRg2W4f0Ru42L+r9Lieg0Zc/NIX2ygq296KTrMKbdrg
 bxwxj6fTktLCVOuSSHxC6zC+nhT9jyAUBc9yJq9FJ/lkv2fs53PVKjnTAnIepxB1pPb86UkZWCP
 nnRHbB+wIvczm8w4UWRYB0w9Y2D2aj5Lq4hQDA2E+So10P4LS7XxegjkvLBSJEUdWZDr5Bvgjg8
 6Kniuy9M1IWgdW5iicXUD+P3fLrlvRsKsQzBTdMhbZmwkmPocZn9dvE6FahZaLyoQkSCp6M2nwx
 XbNw6+9n2w5i/Ko4JN8xKt9EiZGwHFapKTTxoPYbwYs3OQ8TWrmLoyKBHJLF1Z4oj0BHq5PWTiE
 e6s8diYo2d3pndsyMFg==
X-Proofpoint-GUID: 8jqYxaPc-9IAr2c9HHHRY9ArMEBscAhR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX0AOnQXpu3+7q
 KXDercwUuFmA8AY5HzEvjfJ3Zlge/02a5FqrFGxmMKVlGVF3W4Maocmdr4FxQn/ovk5Jf1e5aJX
 sHBd6dcMxf7g99a1F2CcpJ9p78ZKwA8=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d2783 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=hOWaLU7U0stGxc6ynU4A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300030

On Tue, Nov 10, 2026 at 12:30:42PM +0100, Alexander Egorenkov wrote:
> This series consists of several fixes for the s390 SCLP driver.
...

Hi Alexander,

> Alexander Egorenkov (5):
>   s390/sclp: Make parsing of received event buffers more robust
>   s390/sclp: Introduce macro sclp_gds_for_each()
>   s390/sclp_tty: Make use of sclp_gds_for_each()
>   s390/sclp_ocf: Fix computation of length of GDS values
>   s390/sclp: Ensure no callback gets called after sclp_unregister()
>     returns
> 
>  drivers/s390/char/sclp.c     | 43 +++++++++++++++++++++++++++---------
>  drivers/s390/char/sclp.h     | 22 +++++++++++++-----
>  drivers/s390/char/sclp_ocf.c |  4 ++--
>  drivers/s390/char/sclp_tty.c | 21 ++++++++----------
>  4 files changed, 60 insertions(+), 30 deletions(-)

Could you please fix checkpatch CHECKs in patches 2 and 4
and also align backslashes '\' similarily to other macros
in patch 2?

Thanks!
