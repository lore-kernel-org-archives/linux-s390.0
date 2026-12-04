Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381894;
	b=r6q448RCsLWtuIB1JisoS4xHRaBGXZg0r6IZH2SJPCXQUe6sovm0f5gI7KX1fg5UGK5k
	 /Ol8krZqZAn6vhMeYDa0SAikK69VJTSXQ3mEL3FqcLXjAt0wA41gNHuKGfQl0rcCTi0WU
	 R9WsDXhjasM1UoysK7kAnHTWBGOKhCeimGIeAUajRuv3hyxx04npEriEJylFNZG4j7/L9
	 Z+F7casrKxZGypsGeFVIMZWMjayl7q4sT0lOC64jN7UejZ0bK7Vqoba7CfzDmyCnbxRu6
	 yOpQWYBXDb0KN5W2mM4eJMsAXId72Hi8qLn720GGYYIRnRVYLU/1l4rvzSdcEq62ALw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YkP5dmDweUUdpLo1WCE11H/3Ity1Z2haCEb/ZpBE8Ls=;
	b=Hc3Xv1kI1J7I91UfegUAKqY0Gv6T2o6Nl8e8aIMW0kKACmOySoNsW1up94lycHYLr9s+
	 D4ZnxCnB9zndOA+koRlUa6H9W+Mx0UA5Z/iO97n53ajRqtB4/BZFBW8qQPK4oOZLAcfIb
	 KX6Nk8kVVScVIDArO2qSHMIt+ig0h9/XXld1V3KXriae/jFkD0nyMBiI3g58fdZb4Wzb5
	 gSNyCzOxZygWGViuA1aP5Q5iwle9Sjicli2OLkmosqAk1udvskR9x+Mb8vWeGVPfjORh2
	 28d1gEbkD72pQLqEVbqKW+mhOj19ebskUg8jBK5rbZ1MW6Fc9feI0qFAPiQp/y4081A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a4TTdjkv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AC9606A322;
	Fri,  4 Dec 2026 10:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a4TTdjkv
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZUTj1247576;
	Fri, 4 Dec 2026 10:58:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YkP5dm
	DweUUdpLo1WCE11H/3Ity1Z2haCEb/ZpBE8Ls=; b=a4TTdjkvzxtAGnAGp/pO0p
	N5bxK9z92j2bSuFnMWRJoAVyAVtCOpktu1OMdK8sbOrpA5AOy1jv4BKK5W7wYBcv
	fVlzNbZ67vcqCvzXoBnrkNotmAiBjokQVXVaF4oAf3B8TOd+KsO5l3wk++VUmTb3
	+DNgRLSMe0LhgRFgaLC2XqXQJJelO8zT7b6S6FCaD/QnrLqevLLH7CX8hnznKjV/
	yBO0bgWK7eyr1WoQ7T9bpmfhGnbd7R/o26UURGb2FOrUbsTO3r+AW738QVgK8MOi
	ciHZC1VTXZ83JVQ3p6jwaBBzPQ92CS+z3/L8J9ltQolIGqayjmqYl8aAWKFS5CTQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghh2dg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:58:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4AVntd204454;
	Fri, 4 Dec 2026 10:58:05 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9sv8h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:58:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4Aw44t66191774
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 10:58:05 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DC2915805D;
	Fri,  4 Dec 2026 10:58:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C47158058;
	Fri,  4 Dec 2026 10:58:03 +0000 (GMT)
Received: from [9.61.151.48] (unknown [9.61.151.48])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 10:58:03 +0000 (GMT)
Message-ID: <83a029ef-02fb-4fad-9c6a-298002563095@linux.ibm.com>
Date: Fri, 4 Dec 2026 05:58:03 -0500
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
Subject: Re: [PATCH v3 04/11] s390/vfio: Allow untainted use of
 driver_override
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Danilo Krummrich <dakr@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alex Williamson <alex@shazbot.org>, Eric Farman <farman@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Halil Pasic <pasic@linux.ibm.com>,
        Vineeth Vijayan <vneethv@linux.ibm.com>,
        Peter Oberparleiter <oberpar@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Jason Herne <jjherne@linux.ibm.com>,
        Harald Freudenberger <freude@linux.ibm.com>,
        Holger Dengler <dengler@linux.ibm.com>, linux-s390@vger.kernel.org,
        kvm@vger.kernel.org
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <f6fb038f12e6177b2442814738995ac83a9e7fc5.1796376468.git.u.kleine-koenig@baylibre.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <f6fb038f12e6177b2442814738995ac83a9e7fc5.1796376468.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: NihLGjBwQg5svwGKxWr3ndOsMIDqGjMO
X-Proofpoint-GUID: NihLGjBwQg5svwGKxWr3ndOsMIDqGjMO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXx+rKStjcvG7B
 na4q3dv3/vhvozWu+iCxFlfWiaZhjDy8nHFYIe24j/XQ1BpaI4UNNPp4Oom99iM0UTK773fSH+Z
 691lKc7XOSVFH0r3kqiOZy2HRHKf3Tv8cegGR0UxjdTExc7HI8VTvVnCF2HBJDEt7L6qpj4UBCv
 eAVaUWS8CT1m45+Op2xgApnjmbvRoWz5zgFSlTOJVYcR6UPCV8nXGKNBXBbrg95ZYYDe/Qqq0eo
 aglRIsRkd0jdKdU7oDxYwdIrvRPccMA+GkRucYspax2xqfBDFNtTPO5wjllvpgThLCTpzFceaaR
 mP8G1HX1/wFK+5jj9Jhg8o70EGsqTXkdY958HnwzsHCseF6iFXulwvCtt1gc1Z2ZRx9vOMVXvG3
 XIS/UdCG/jWXXhShxHzLQVryKmKtHQnpui57azBUEXkKafYzvY0mNByTu8fUnFnBYO4eNfDO+zX
 mpKu3EvRmdE9nDhR3jA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX6vAHr0tUKFb7
 9Bm+9HWJ1LJfxCAsT/BewWHtx2VRqbaeUGv0cEf7HV2KviIG8UE8WN7nFAag67s7QYaVJDQNKjy
 zpYGXRxTMuCg82lBBYfiFxstHcPTs3g=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b129cbe cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=r1p2_3pzAAAA:8
 a=VnNF1IyMAAAA:8 a=IpJZQVW2AAAA:8 a=alLuVDgOS0EScJs3eBIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=r_pkcD-q9-ctt7trBg_g:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042



On 12/4/26 5:47 AM, Uwe Kleine-König wrote:
> From: Alex Williamson <alex@shazbot.org>
> 
> The vfio_ap and vfio_ccw drivers bind devices through driver_override.
> With the introduction of the support_driver_override flag in the core
> driver struct, it's now required for drivers to declare themselves as
> driver_override compatible, otherwise driver_override bindings will be
> denied or generate a kernel taint.
> 
> Set the support_driver_override flag on the vfio_ap and vfio_ccw driver
> structs.
> 
> Signed-off-by: Alex Williamson <alex@shazbot.org>
> Acked-by: Harald Freudenberger <freude@linux.ibm.com>
> Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Signed-off-by: Peter Oberparleiter <oberpar@linux.ibm.com>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> ---
>   drivers/s390/cio/vfio_ccw_drv.c   | 1 +
>   drivers/s390/crypto/vfio_ap_drv.c | 1 +
>   2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/s390/cio/vfio_ccw_drv.c b/drivers/s390/cio/vfio_ccw_drv.c
> index 7546bd137e4e..77765cde87f7 100644
> --- a/drivers/s390/cio/vfio_ccw_drv.c
> +++ b/drivers/s390/cio/vfio_ccw_drv.c
> @@ -375,6 +375,7 @@ static struct css_driver vfio_ccw_sch_driver = {
>   	.drv = {
>   		.name = "vfio_ccw",
>   		.owner = THIS_MODULE,
> +		.support_driver_override = true,
>   	},
>   	.subchannel_type = vfio_ccw_sch_ids,
>   	.irq = vfio_ccw_sch_irq,
> diff --git a/drivers/s390/crypto/vfio_ap_drv.c b/drivers/s390/crypto/vfio_ap_drv.c
> index 8e69ed286bb9..2d47dc643269 100644
> --- a/drivers/s390/crypto/vfio_ap_drv.c
> +++ b/drivers/s390/crypto/vfio_ap_drv.c
> @@ -62,6 +62,7 @@ static struct ap_driver vfio_ap_drv = {
>   	.on_config_changed = vfio_ap_on_cfg_changed,
>   	.on_scan_complete = vfio_ap_on_scan_complete,
>   	.ids = ap_queue_ids,
> +	.driver.support_driver_override = true,

Acked-by: Anthony Krowiak <akrowiak@linux.ibm.com>

>   };
>   
>   static void vfio_ap_matrix_dev_release(struct device *dev)

