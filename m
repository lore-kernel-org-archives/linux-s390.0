Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908884;
	b=2QxMCd0h+qyn+vZ4sOpxuu+bmSF+VRCY44hNNZkWcG5BsEKBBKN4zXyW+mdqkaOB0QFr
	 pBrAcytY4l1e5c8dXwy133JnUwSxIwhEdeoir51/rSGbUSjR61pQSmFJAQn4EsLcGNi8p
	 jbpwgfD4OlEl8y8IrVhIgHm8WIw0zcSl0G1BdFo/YsjDwlqJYW47PUgNB5AfJiua6oEMi
	 XJG9sAGfe8C/MxEv3bQzF5+1FBTrWWWtqQzkFaKWAzAyIAS5nx1TaZUM5s3QqXfHra6qO
	 jxxIzEA47k2RfJ1kuWNjFpRPLTVwJjOA8Dgr/Zk9xokuoPnatndSmBT8ebjaq9XHDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Bzr2YIr+HmPls+yDJzqum+6TSR9TqYsWsOqtvE21qKE=;
	b=BOG7euxl/1tTq/NK3XCUTDny1TL4w9zYvj8V/vx6N6RxoaegwMSnEgJmCXgtH4aPluYr
	 V3Ny2/x8ZUcYebSbPpj3x8m18uOMxu9pVZwJRoJBo4DYqofzqnClHb5X4tKLuNVqrefkQ
	 L16jSNVzD2zLTyCwL6Kuihv2Ww+lvPCzdLBHyZhz3AdRtkxkaA81WxgZay9nOCTp0dLui
	 5oWfEZ9MPFX8zOjClb/ry70JPGeKOSaHHXbb3lao5t0xaRjBLkJlm8vDpBQubhnBfbQhb
	 CayHaARob39RAR8sZtNkZlQzKPiftL5Sj1Fb57uXWhMN71DWX2bD0fnxrmFGdY81bjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAj1eSN8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6225D606A31A;
	Thu, 10 Dec 2026 13:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6225D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAj1eSN8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LpZ8a2219622;
	Thu, 10 Dec 2026 13:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Bzr2YI
	r+HmPls+yDJzqum+6TSR9TqYsWsOqtvE21qKE=; b=GAj1eSN8Np13XWgR5Az4g2
	wBatC8qh+BF+9IzzJSDlCVo7ZLcMOqUXb9mnTPI6T6Mv5Z8BCGOxiUhKXffC0dcT
	igkSSZLrYEfSvyzk9HnL7G+O+a2gXUDc3638R8zYhkHrVoSsXQhBbIsM0/ZtMrwx
	pZicjWm2+MP8BHMujaWSmerRnF/rwvHeHRicFmqwTIjNNhwfdyaXhGFPbEtxygCm
	qoTJOgMfXHi/r08zMu9ZK4Xcj/BRXlMHz8mOU2QfaGBUGiyjA9nSqYOLrSk2r29u
	mYJm2RMcSaPNdh+7n0A+3HsSMzry4yMI0PsLf2Jzdh5RH9Hnh0Thj1OPBnLI833Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7x7ba-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:21:21 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACGOap3523621;
	Thu, 10 Dec 2026 13:21:20 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxut10j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:21:20 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADKQ4Q26018440
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:20:26 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 352F65805C;
	Thu, 10 Dec 2026 13:21:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F19358054;
	Thu, 10 Dec 2026 13:21:17 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:21:17 +0000 (GMT)
Message-ID: <4d84b591-4932-4b12-9947-4413dc96b2d7@de.ibm.com>
Date: Thu, 10 Dec 2026 14:21:16 +0100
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
Subject: Re: [PATCH v1 1/1] KVM: s390: Enable 1M pages by default
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210125841.173806-1-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210125841.173806-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX+X0dtW93n/h2
 yRK2ixwovKttt/yMY3DamZ6ZzYPhsuKEoqbo7IM4E35di9+ShRNwDuOV93gpLglEQ1IKIId3xaQ
 Zld4YwnJSEKK0oIYjgTbRYgCiQmgcDv2jHafPDwuhcHUkfmyy/xje07OsWCwfe6O73liD7DQKyj
 9JsuLM2lUiE7mx07vjpFCGEgLCAewfdl3D+XFN1M6mXSrjGQf21z+bqBOYHhHxGOYjzfj24/LdM
 AfB/sPoACEZatEKiQFdZXtkJSZ2ZPftiPhKklqh2HMFm/8Kx6+ER+4v15Hrw1CuEa3/5AT+Fqf4
 S3minXxtAfJUsboZqO4bVsYK9gK4XWFshspizDTRRMHI+vbe4HFD/iDFuJeF1SNF3o455KJ6TMk
 V/7qNbA6AOn5WBIwUQ32MnM3g2FgjNNcE4yODsmweKaLk+dSubdXZJSpZpWaosevhE37kiyRSDW
 Eux5ap1iRpSKntRAJ4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfXzuH7RJSW00vG
 bNpwZBSkuihgpgT/MCIObLCGNpcSfXhDBHkOzgJBH1U2bqWXKiYh2DLCAOHPY9AdPL/XrFa64Sb
 a312zpOFTZPJ0kdWQYuaf8/8kPrzCkc=
X-Proofpoint-GUID: 7IXqG7ttpuGtRZ3Ojj9HdDdtupWRFyw8
X-Proofpoint-ORIG-GUID: 7IXqG7ttpuGtRZ3Ojj9HdDdtupWRFyw8
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1aa751 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=5uqVOZusAv4ek4C7huYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100051

Am 10.12.26 um 13:58 schrieb Claudio Imbrenda:
> When userspace uses hugepages (e.g. hugetlbfs or THP), use hugepages
> for the guest mapping by default. Until now the hpage parameter had to
> be set manually when loading kvm.
> 
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>

will schedule for next (7.5)

> ---
>   arch/s390/kvm/s390/s390.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
> index 9900a1a1c148..09632d31d81b 100644
> --- a/arch/s390/kvm/s390/s390.c
> +++ b/arch/s390/kvm/s390/s390.c
> @@ -212,7 +212,7 @@ module_param(nested, int, S_IRUGO);
>   MODULE_PARM_DESC(nested, "Nested virtualization support");
>   
>   /* allow 1m huge page guest backing */
> -static int hpage;
> +static int hpage = 1;
>   module_param(hpage, int, 0444);
>   MODULE_PARM_DESC(hpage, "1m huge page backing support");
>   

