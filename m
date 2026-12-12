Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063241;
	b=yAzuN9AibdyetsXuO6AJm9GJL6YhzYINrRqhLbcoxpv34/cMmJqZCCj0yV7GVxk2eTaw
	 oivhjhgUMvcGctTKrRyKabd1lEWp1BtNuh2dXn2AvD0uHcwjR0If0oPCIsqGwNQA1bSLg
	 sPpJztA5EQ9ly5l0p59+nkU6sE8vGOsy8MMklqgQiaPpO4WmgW4Lp2Z1ejsZF0vn1M0nf
	 pcwVeoYmeQodCQEYdqkxcag/uGFi3Crq5MkZog+NYCtETFrO7xCZ8pb4PbgdD77AQyiMT
	 y/KPUWO0MTXBVaGsyyWCWLucsQsovGItfBW67DbwWXHsWQnPpagS8VqjCHffaFljP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KCD/Se8cihdosgonF4Ufk4j07F2wIUItArNZ+GOJoms=;
	b=dzaCiT932Hx7XBqcz5TBaaqEFkY1jrZwUTiSUsYjJCjgLbs5RBtuN1T0KseOHU4eosY/
	 8DHyQBSEEx6Im9QYQ069ygJPHFZgDJ4fMytFDdDoK/QjbyB4bMVQADNhzqvFezNXvm4Wy
	 4D4RUDi7zNRoGtIUiy4dtmTD4KIWvSp6aPKza+9TuyowXl3ygFoz5y9IA42LTYPk3de9Z
	 HKNla3K20er39+m8aUCEo6fVtpeWGIroNkTwQp6NltkdlKiPuLC9jn1n+p9dL73774zd/
	 /cVCv3ERL45cX4gFE+t/8XRYQkWQL48DDqCHrj8wT6lWHCtLpzAPo6TT+GA6KYSIMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EkeIqs37;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430ED606A31A;
	Sat, 12 Dec 2026 08:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EkeIqs37
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC7g1tA3626254;
	Sat, 12 Dec 2026 08:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=KCD/Se8cihdosgonF4Ufk4j07F2wIU
	ItArNZ+GOJoms=; b=EkeIqs37i1HRL/QAWsRWTqVGEbR3WRSRB154IgsKWBrGgL
	w1MYqKkeYzYVW0KJGPd5SJ5sBfbdTFKSnnrZ69NfrqUhRR0DQ7eRtOwZe3h/cMNh
	Xd+H8lB35pazk/0jM9hnZXDwg4e2u6JOnEIzDlSQo7x6EpTnpdoym/8QuIJLCclK
	tE3Z6nLG09uv0QSsH3s1Ajj/mtL816plPEcd8aRk502xVqm+DvHfvpuoTWB5ee6J
	zOV76DfYhikghoGIK5gczqwdwOoI03f7GUXyckHbVqCQ/9W6JotlWZEijedleFbV
	tFUYGeawnI8apsuwa23/adkx8E1Pkjxc0XMhmg2g==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfvrdar-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 08:13:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC4tgbi1571370;
	Sat, 12 Dec 2026 08:13:58 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgynw8d15-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 08:13:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BC8Dv8m20120224
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 08:13:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0A2C858056;
	Sat, 12 Dec 2026 08:13:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F4F45805A;
	Sat, 12 Dec 2026 08:13:55 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.77.111])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Sat, 12 Dec 2026 08:13:55 +0000 (GMT)
Date: Sat, 12 Dec 2026 09:13:53 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: hca@linux.ibm.com, gor@linux.ibm.com, borntraeger@linux.ibm.com,
        svens@linux.ibm.com, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] s390/boot: cleanup dead machine_kexec_reloc.c
Message-ID: <7b65803c-9099-43d4-aae1-b7cafcbb43ba-agordeev@linux.ibm.com>
References: <20261202215523.2183975-1-julianbraha@gmail.com>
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
In-Reply-To: <20261202215523.2183975-1-julianbraha@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1d0248 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=H83Kt1v8VbX_Vu1LMaIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: e4ZH7sYRk6Z77dkqv5XIWbgT9UG7wv-I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAzMSBTYWx0ZWRfXyqmfYW5ZHvBe
 X3KlpjKu+ThP3+MHo+u7QaexT6pKE5Khi5MB0ZJtXOgsJruJxd8dz/Ne3T9Jgg/YbfXqcqMzz8P
 ktURnp9j3Klyo5gz69/tUixsk1gKkx4=
X-Proofpoint-GUID: 4bYd65SVdK0lZ1H3PoIdAMBGcUdHJVcp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAzMSBTYWx0ZWRfX9zU/u032iKIN
 dzNQusG/Km8AfqHm7+RGa5c34rPjWh5tzaOoEbmXhm3UC0/SP8sbtp7Otxw+e7XRRz5IUQGStFc
 GctHH8CmppHtSiqer2XtdvG7cNqo2B7xGx45GmzDTlq8o9FgK2QXuwtaCENpVI2kHHCsHs2yUfo
 epO0ONQ2LEfoqEpVB3075jGqufIpWnJ3E7BLXTYkoEV8Wh0ajCaMi1tcfvlWFDT5NzWK1yqVqyw
 XK7cgR0gYqsk+QIHUKIkJTYSsAAxIg+fRdNQzox2FMGL8Achboum3iygyXYbZTCZNJIXCiCJ7yV
 t3YXvoBQWNsWpu3PUk0kUmWLY8Iahfyw1mo/gL6wJu/0C//ypaNVpkYSE9RzYiJu7gCrg6TvR7P
 W6kraBvZHThzCSCGIgR91ZNceTn6LWO+I7u9mwW6wGLtYtqvnmgLa2MY6hKLU1ibA+MJor0KwiW
 k9TZwDqMh41rqGm25fA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120031

On Wed, Dec 02, 2026 at 09:55:23PM +0000, Julian Braha wrote:
> Commit 00cda11d3b2e ("s390: Compile kernel with -fPIC and link with
> -no-pie") removed the only Makefile rule to build
> arch/s390/boot/machine_kexec_reloc.o but missed the
> arch/s390/boot/machine_kexec_reloc.c file.
> 
> Let's remove this dead code.
> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  arch/s390/boot/machine_kexec_reloc.c | 2 --
>  1 file changed, 2 deletions(-)
>  delete mode 100644 arch/s390/boot/machine_kexec_reloc.c
> 
> diff --git a/arch/s390/boot/machine_kexec_reloc.c b/arch/s390/boot/machine_kexec_reloc.c
> deleted file mode 100644
> index b7a5d0f72097..000000000000
> --- a/arch/s390/boot/machine_kexec_reloc.c
> +++ /dev/null
> @@ -1,2 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -#include "../kernel/machine_kexec_reloc.c"

Applied, thanks!
