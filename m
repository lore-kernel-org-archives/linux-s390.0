Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923546;
	b=YA+WF+JGvJM9tUjORplv+mtwq483LhECaQ9SRcaGjvdjqNtnMYOawLa13tCxoRZb1Z+h
	 +lj/XUDK/fIem6QAH3mQu3XPp4ef9ENv3SSxfrSeJ9xiajhD4psHSucTjZXuB7yeuGri+
	 vfIw8suXEbwWtnKI2Yd0AFyJxA1NeyBjtBQmFtmK9n+bq5rP2Rsx5v0WdO+DEL2xnnECU
	 daPjI0Ox7VYtcXXEd5S8q4wDivPyr85hp2LagAd3yadikEfllGSEdSmsFOhRo/EGpWBuk
	 UKotn4Fm8rRyi+naIyJgq5OJLJ0IK/y3kUTswqo8dBv7oI9U9+x7OuN2N6kfZoTDwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sFd2Jnjv/rWWIyNOzFFnLCIRKvyeSGF/q+vGyyNX3yI=;
	b=bHbBS6vj3Bi51zO0VYrlTRn/6aHRiZklmygef/mGS3y+5NST+IuVCya0MWU5s7kBQKBn
	 c8+hzR6kwrF5K2DyzgYUzbipCWXH6UT6fP8hoABgocq7PrN7/cq8JL3I/uYSmKXRW9309
	 3xhS7e9bCD8QIgK1F3Y7sUagZYUpAMugy77RxzJENoVN/MLLMU13ApEnyxnst5vmlEPLc
	 7ajcUzFF2Ie7ZAV0x+ulZv4ZLddNeyY4Ea/s+LSBXy6hGZcv4rJ0Ybh4kg8AmrRH4S/9B
	 Ve7hzu/qOE76c6rZ1ozmGrSib2Acz2gDss4TalJ0wvYH3P1dYr7cGTQIxxnkhcWhWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0yad911;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37FE606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0yad911
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAERXBR3495364
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:25:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=sFd2Jnjv/rWWIyNOzFFnLCIRKvyeSG
	F/q+vGyyNX3yI=; b=J0yad911qVTBos8yZPH9Oq9eOcJWdaJqs7vTtPMKp7xVbm
	WXyyhD9reOY1wQzEKoLLytBfyoiVr4uR6T2Zeiah+PkyOQ4QQm+5sSa+MU7PWnwN
	20q/32BMvZY2cOSaUQ0Zx+MoykBGpFcFm6mAMzgfvmPKhbi8DZbjUm7TiETvKWQ5
	3vsTeciOzLLbI3RPyf+dJCE9vnRvircNYppZI1pgi4u7HBHHwwc5mxtbjCsxUwSH
	hqiigNZURobkmg3RaJQIzGUKghBi67/iEHp8PoZfZlq6FGhqInwxKohCHHmA1W6O
	m2wlzytzwrvXNFsulXCsgmVIu0Rssh7byAy4Wt9g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78upkrs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:25:44 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGNUwe3523612
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:25:44 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuu1dk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:25:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAHPgY324969936
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:25:42 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D226358057;
	Thu, 10 Dec 2026 17:25:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3CBFF58058;
	Thu, 10 Dec 2026 17:25:40 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 17:25:40 +0000 (GMT)
Date: Thu, 10 Dec 2026 18:25:37 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH 0/3] s390: Use static call trampolines unconditionally
Message-ID: <20261210172537.101196Ce5-hca@linux.ibm.com>
References: <20261209164114.2978771-1-hca@linux.ibm.com>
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
In-Reply-To: <20261209164114.2978771-1-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfXwM4BJsr7Zcct
 mPEt3hUZ0wcSijhYKH2DUa6j0O9fVm3fPHHOU2Ct7qRPlBszdjUyoQzZbsql9DtPsZvytf8iyF7
 1Dn4IjnsdWjrzc7oDGnw9dMDUDEEcZV5vEEXxNFtoguUa+tDoWOULWWiDhdp+NyiPbba21O2kiR
 ri2qEnYLvuICrg19OJPfo6DY3h6weDizbuokx8GrVv3jYw/nTzN7AhjPpEsTkaHSYo2VpHY0Txv
 XycTcbU5b8m7+GCdLcxk1QdQohpXbOqJPAaA/+bgrmeHzpzUmxNWoOA6WkKhnYNMG/cS79XyPB6
 z12MTfqBfJsk7uAMUJtZfGSq5oCjUM224byx4UYoWSt7ORxHflafVa8C1dPezjPd6dwbwLX/mdM
 eLj3k1R8/7Ywpwj0chPZCgxX8pwvjbbCrueNeC6EvjmW7qVtTL0u6XxBE5VMzzEIQGSykFxlyJ2
 d8gxrdnS8heWSqbhYrw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1ae098 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=JJmVQmLTu1_Hq90czMkA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: mbIyMX1k0GwF5u4NDs8jzlOOyRC_nVvG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfXzSrmJHb5ASx7
 b8x2soqoL7x68B8LlYij+WA/IagQWVByhLEdNA4IMCkxcus/Gc8DV5/w36k5E0ZXhfdYBbu2Jg9
 t4W0gHKfdFf1zy+XIg042VNIWUaGnPY=
X-Proofpoint-ORIG-GUID: mbIyMX1k0GwF5u4NDs8jzlOOyRC_nVvG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067

On Wed, Dec 09, 2026 at 05:41:11PM +0100, Heiko Carstens wrote:
> Just a small series with a micro optimization that I had on one of my
> branches, which I'd like to send before it is lost:
...
> Heiko Carstens (3):
>   s390: Add _ASM_NOKPROBE macro
>   s390/alternative: Define ALT_INSTR_MAX_LEN
>   s390: Use static call trampolines unconditionally

I'm going to send a v2 which addresses the Sashiko findings - at least
those which appear to be valid / important.
