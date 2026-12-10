Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903164;
	b=EUYydu3sP2EyFDpVO6D3b63LDhRTs0wHW+7zksOspZAMKvCtzl4PBBMj04CKyz6B5MfQ
	 u4UWecwuPCN5Hr8SQBiZFLHfMVFf4C9IqG4ZUPoFHgbeZug33JwMA8hEn0UK09IOW3xBI
	 cnTZB2NazaMdwNwNbh0NBQFXqjNYuoepus3w6+6mDQcOjw89yg7TH0lcamgI4ZQ/Utc39
	 Mos1cW4qCi/5C2Ggrqz1w1jc33OCi3Wmpm1Cd3+yrJUofnLTSazM9NXYd5mLgNMI2ioR+
	 YXfn1+2Q76Z/DwTiK7Tvg7tkZZRAvfTQX0remoHF4y4yHZTHQqeRHBCVkwjpC+xJ1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SYQf1vcjEWBOtkVpaUfn9f2/68UArOw93TWnitSG03w=;
	b=DU7PtvFlbwO41JeczgCRnByNn5FoZkPsr5bgFX2doKSJQbWi0ZVdHdAgk1s3INvWc/p5
	 ug03r+97rQKnEuiVzolLrhzcU5rjnDZowRKoEzu7DMRALmV941lLSlIYXiWIqmI0igGP6
	 65PJntB5Xrpn8HdbO9kiKegomDbfofoAvVBv2huRk5W52OJV82GBISpEO5abObtiNi+a3
	 U6dLhy0Wc7loxxmlJht0g+LB6LwWlxP2/ihimCyHFzYsORKJkkJTXhqTBIqWrWiQ9j8kF
	 yTTBK8Oq+f+UVK8xCGEmLHG/UYq5oYXf/eOkHVsOatUo259c4pcF9Gc4gZHNcTQFjmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GaVa1cQ4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B3606A31A;
	Thu, 10 Dec 2026 11:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GaVa1cQ4
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MW6QG3495536;
	Thu, 10 Dec 2026 11:46:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=SYQf1vcjEWBOtkVpaUfn9f2/68UArO
	w93TWnitSG03w=; b=GaVa1cQ4olyIiyX6/YW9BRJJU/D3x4DsCQoJEUzMsYMox9
	hMrWC4kESMDcE4o30j1PgH35Dspt3kGnNwaeq+n0d+/qp38kUBp6S7li/wTS8wSN
	h75tu2jWJUVIDeLE5ySAi5LgmQM+i5ej5l2U5+xQthX5R5OxvX8txnWrNGRu19BO
	xLNb1/EKh0yOCx8VuWBB3+PesIejOPqgsWYKTOImuVkTEUB0+ERK38tXlWx2WoNv
	zcZXrRy/9f8E6IkFZny+e5e2+Mkb2NO7+74OacIK52bKpUUkht2PPMcZ/Jgloa4n
	Mrg/0eHN6FzhY1SJLRoMUS0hXh/pjMRoFrkWLFbQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78umytv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:46:02 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnYkV2876917;
	Thu, 10 Dec 2026 11:46:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxg4wg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:46:01 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABj66x7799366
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:45:06 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 512DD58066;
	Thu, 10 Dec 2026 11:45:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBA125806B;
	Thu, 10 Dec 2026 11:45:56 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.134.87])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 11:45:56 +0000 (GMT)
Date: Thu, 10 Dec 2026 12:45:53 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Harald Freudenberger <freude@linux.ibm.com>,
        Holger Dengler <dengler@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] s390/zcrypt: Put the opened zcdn device in
 zcrypt_release()
Message-ID: <0bcf741f-3843-4ed1-9f62-ecd3e76f30f6-agordeev@linux.ibm.com>
References: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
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
In-Reply-To: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX5ld55BZPxlBl
 cHp3BsR1DI70ASiGDk5zrR+weWrA/vVzMWGtGNu5msJo0ci/L1dkC1i3xxs2abFOWfrAdg4mIn0
 NZHHF/wfvrEeJuvdV2nkBy8awn0l+aRdxZSGTHt2/obepJ6GZhiUdzhIvfphxpjoxt9VomJPbgZ
 9IM8TWV+uvAQ84t3f6X0+MYXTrDkJcVH0vGNkGiObdWPW+7mO3oD6g321zBXUD/1U+LMWCEbCmD
 spSIclQC0w6l4N3v+e3H/lpL96YrEfSh/YUcSvlG2KiA/ea3e45u1I6VUztmdIai+oF03BOp/4X
 NHmhhrRe2kn1HbfYIU0Jz9Vp1qCcN+lBqUnWfy3eIY4fbGZBre/VxF4X/x28D5uUdzWWwd+rFLQ
 ECLxjnxBj8HpXRCMcijgNvUiUg7VyeAvX2wZ7t1gOV30Es5xOD1a5w6A1AcfTNnM1sroN354g46
 Sc4jP3hyxplHg5vbFdQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a90fa cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=Yv8lApKBv2zc6Usy_AsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: zD2AjRjsaYX8uT2iod0D2TFlhKjTFMYK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8EUcbcOJU7vR
 kI47NhTzNX7y7cx2jgQhUX4c7mMxVrY4VuaYHuQWuzHrYl39RmKLH46UIp5/6/QafZ6LIgA79GO
 +wwINMlItOqKdjivgC1qbtt+lKC9TEg=
X-Proofpoint-ORIG-GUID: Xp3Zu5cKWmfQJMchgW2tPK4g48x8BoAQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On Thu, Dec 03, 2026 at 02:27:50PM +0800, Yige Jiang wrote:
> zcrypt_open() keeps the device reference returned by
> find_zcdndev_by_devt() and stores a pointer to that device's permissions
> in filp->private_data. zcrypt_release() instead looks the device up
> again by its devt and drops two references on the result.
> 
> If the original zcdn device is destroyed while the file is open, the
> lookup can find no device or a new device using the same minor. The
> original reference then leaks. In the latter case the replacement
> device also loses a reference it never handed out, which can cause
> use-after-free when it is subsequently destroyed.
> 
> Recover the originally opened device from filp->private_data and put
> only that device. The global ap_perms pointer identifies files for
> which zcrypt_open() took no zcdn reference.
> 
> Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
...
>  drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
>  1 file changed, 7 insertions(+), 10 deletions(-)

Applied, thanks!
