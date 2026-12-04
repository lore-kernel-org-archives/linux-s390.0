Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395311;
	b=w4sxduieNCydJTVg9veIQvKBKALtkvH+8UJlV4FGhB6yzzYPXJU8s+K21YBSYF42W7Gk
	 iEP5RpKjvAF35gUZryYWoJUpFyBW8PRCoaV/rXE90xoBqtEJ8gTPcWB2eNxDIxr/8zgua
	 7qTKxuFLiJ6csebhL+Img1keHN5HDmNqtRaxQEmN82cfbQQunRMGzgV59pjDfSOVdI8h/
	 ZBj5YAv4G7w4ztlUxGtBh6h+FVYLm8lZSAT3eWIy2qujta0lFfcjFwsedlIIBxlB59ckV
	 7rGZGOABY+rhQ4UM48RpUSR7IHAnvnxuJcRB/Q9t37YI8MQoJALWo+3Mw9Ku9XkNF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d7xfsJEP34BswgqS8QvphEGw7wZ1JKKo8xudQQ4kE68=;
	b=dstvjGeCLdI3mzb1Rq8u2BjMc8ENwW4z5bcdLUBeO0ugLsKxmAoSTWiVgdRiFOUcOB0a
	 CVaMOL7QL7C6NWBDtQDFyPv/jODbAwYkOHmAzz3GKth5fpHZjz+GAOFU6qgX/wGOFeMUh
	 koU1znNlnXlgdohkTtMir2+xQeG6zSD3yAVdj7nLasZENflTv+fnut5ZT3CMEDUNbyerI
	 lOzGnhuZSqpwBzTokv+1NI0enSiS+K3DLLnLjDHS6q8PlMyPyXsd/JfUkT0uhAGZ8RwWt
	 a2lDvDcHuTieQJ5ojr0Y9+6D0HXhQ0A1WXjVaWAJ2/olINeebzplaULD96DINzU3XDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Cgm8PzQL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A15606A332
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 14:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A15606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Cgm8PzQL
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYpOa2385447
	for <linux-s390@vger.kernel.org>; Fri, 4 Dec 2026 14:41:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=d7xfsJEP34BswgqS8QvphEGw7wZ1JK
	Ko8xudQQ4kE68=; b=Cgm8PzQLRiYW4Bnr6Up43xAYUr9eSdqlMdHqMI8GR/vPWN
	uhxOxqyItlZm6bA69WJZLNZUQSzd6TWI/2tsr34bJpjMpR2EWUyndn5riivrRWnt
	M6/edgIy6b1j5/ieQph2RCgjyznFmCGaiSKv0bS6GhEwK2jF44sIrsEwpDaJpx+N
	FnEgqfuO7up/vF6x2VWFqpoGHG4r408Uki1O4tlYNc3hop3chwCrzSDo+t6XaqUd
	M1sh+/zzuG7Mv83GexnoTKe2M7p7XHRo2rT3QQu9pzk2ub2dhMhOMsZkTXrIwwPW
	003FbBFM2ZAiEefU+qIbrVFYcyve97yse2BqspUw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgetb92-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 14:41:50 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVT13669981
	for <linux-s390@vger.kernel.org>; Fri, 4 Dec 2026 14:41:49 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6gsn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 14:41:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4Efmvh20710010
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:41:48 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D28C58061;
	Fri,  4 Dec 2026 14:41:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7DDCF5805D;
	Fri,  4 Dec 2026 14:41:46 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 14:41:46 +0000 (GMT)
Date: Fri, 4 Dec 2026 15:41:37 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Mikhail Zaslonko <zaslonko@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH] s390/mm: Skip holes in identity mapping in set_memory()
Message-ID: <fac6df3b-236a-41ea-a50c-95fe197e4931-agordeev@linux.ibm.com>
References: <20261129165327.1188117-1-hca@linux.ibm.com>
 <0daa2309-42fe-4a5c-8a1e-0d50f1b07164@linux.ibm.com>
 <2069634b-edc3-4484-bc7a-e296d5366086@linux.ibm.com>
 <20261203160623.138477B09-hca@linux.ibm.com>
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
In-Reply-To: <20261203160623.138477B09-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXwovXM6f3bire
 GcjzgptFTQlzWMeeH8tT2stWbG5onwqvBXDXHB3hbGH07/Lu1/HgDoR9rittUujUDVuoVbeebcQ
 ilYokL34fwgqag6mpsxTXHLJTlDpVkwUN6pbgsz/ZiYTAk9fHkNHdDh1T0gmCC7Eu3nMHgI3XLE
 diYfqWNQk2a0nK+xNId0793iCBFYdFz/RAgWlS8F1hhav0Uy3AQiIxP5c2stIzrQyHu7u5I2ehV
 HaFJWfE6VDxr90SDlKFh+E4kpRAqyENW5NS4wOyfldszwJQh8rYqSFVVLYOpMjxcb1EGdzgbMQa
 KgBQ+oAUPvLxtkfP2ckhxgKXGuPWYx+8/cz2B1Crp7JtceMps4C5bOMahECKKkvVt+Y+yTffbqk
 hMzILncjYkqqx6F/InKH3ZAJ0ZfoQGzTeeqcRdcqhwvB3QLUqJTSsHbEpfCdQk+JpWREZv+2KJH
 FHPgeuyVdV3ViqvXxZg==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12d12e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=a-hSP9y_lfbOvLjrCZkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: XYeUHoBlqA8ifAsx2FbErY9xmdjYtV8Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX0nqcJEMB9ylv
 yPoBL6J+0De+/QCue6t353w4deEGUdA3aL1d8EFSkvCCZLfg3LRoiT5LA0McGFj5sB7B0V8VFSG
 MrQDoi6ycXZEuBo3ubsIYYgNNHkWmWY=
X-Proofpoint-ORIG-GUID: XYeUHoBlqA8ifAsx2FbErY9xmdjYtV8Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

On Thu, Dec 03, 2026 at 05:06:23PM +0100, Heiko Carstens wrote:
...
> > But I think the Fixes tag should have this commit instead (4634f260683b
> > is not in master):
> >  Fixes: edc1e4b6e265 ("s390/vmem: split pages when debug pagealloc is enabled")
> > 
> > With your patch applied on master the same guest boots fine with
> > debug_pagealloc=on.
> > 
> > Tested-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
> 
> Yes, I thought it wasn't worth to backport it, since nobody is using
> debug_pagealloc, but you have proven me wrong. Alexander, it might
> make sense to add the tags from Mikhail, and adjust the Fixes tag.

Done.
