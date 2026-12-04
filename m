Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378318;
	b=r3xqrUBCQtGjVD3UxTpKe+cDMrzq8j8+E9wY2Im5UbL/vKiYpEnZ0vu9uS3SVESI2SEQ
	 CUuIm6qT6ny8B/XL2hb9h2/ZwvFUmKrUE/9lFI+yv+IShxOOLMFKC4NUlfUT73z0JkNQT
	 D8fDesmEse14c63ygg4YeyD2Ug2qqpkkzZ4zIwjDHkXwEdzacCBARibZwX16fVKkQ+81m
	 1x+GZXVBXQrB3oTQsxY7sQbM7ZVVZmJEOnfi6UsfXQaTfGsXUxjn7iXwVbNf3PygAousb
	 f4wdduZAnL+O2bYB503N9zpkKTbeZuiAyrsjY76ORXs3LHotCtBkA74whFRAkpPBnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fME7qV+/WUAjGJ48WVDO+dcnHXBweuEw9Xyf6Gpfd/w=;
	b=rCg0gioliXYrXMllR17TUJMDsBuQO+FJ5nbY7mTrJKiPXEv9tCTyai3ycooaZmU2pa2B
	 z0Y3r0tRXRyLNgk+QiK/lDbTCRr59YC6Fx2NH76fBZb1RrysNawLz+jW7b8GE7pzkXrtJ
	 IbjFH94n0oIJhr3wkgxyug57hzf5IkkUIoDxaPFjcM/Kl++yLW39+HOdTuY9yXbbEoU0P
	 QXM5gW78q45u7G1hUHasdZHYoDtJM5k+FctiQL/3ET+RicrcND89heODZFnlr209G1c6S
	 N3Kg3vtEFJVy2errSDN+FgZ8LRSLHt/371YReF6/D2gv95b/dVu6PJGyuCaDgM93DIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ZZKqkY/x";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835D5606A322
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 09:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZZKqkY/x
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ajQI1249462
	for <linux-s390@vger.kernel.org>; Fri, 4 Dec 2026 09:58:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fME7qV
	+/WUAjGJ48WVDO+dcnHXBweuEw9Xyf6Gpfd/w=; b=ZZKqkY/xPGcW9gYsuYTEJ5
	YXWXzwPrHF9SAV1liOdnZLVnwttt5mKr8iW2EmMFtYJerR9yagThzqD6t3jw4Vce
	6GiFXvexa09N7la0FbAT/MQuWE6GbvUFwC/JMQc7zhM2voBpXuWwrJcNJuoQBYIx
	aAFQD20gft6tMeVclS2UWBCRZlgjmpf3rFH60e0rZ733CjII2mkgNBS12jRgE1Tz
	Z+VMX47bEojiuq3BTOSVWdUOMQZzAeg6CHpC1Z1iO6QDWvIqFd4C5xNcLRvjm0s5
	8UMBfc1j0WEonQU5wGd6njZ+nLL8p5r1ak9ctHN/fWVglyqPYiigeN7zPhz/fjRg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghgtb3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 09:58:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46Kjp41249668
	for <linux-s390@vger.kernel.org>; Fri, 4 Dec 2026 09:58:35 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1mpkm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 09:58:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49wZGe30671498
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <linux-s390@vger.kernel.org>; Fri, 4 Dec 2026 09:58:35 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 36DE058064
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 09:58:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E1F858063
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 09:58:35 +0000 (GMT)
Received: from [9.61.151.48] (unknown [9.61.151.48])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 09:58:34 +0000 (GMT)
Message-ID: <1d34e114-dcf5-4c00-9170-69b4a88e3148@linux.ibm.com>
Date: Fri, 4 Dec 2026 04:58:34 -0500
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
Subject: Re: [PATCH] s390/vfio-ap: Unregister the debug area on init failure
To: linux-s390@vger.kernel.org
References: <20261203161237.1025099-1-haoxiang_li2024@163.com>
 <6fcbafbb-995e-4623-9cdd-c6378039101a@linux.ibm.com>
 <7fac4b90.1b9b.1a23ecffab0.Coremail.haoxiang_li2024@163.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <7fac4b90.1b9b.1a23ecffab0.Coremail.haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Fc-XUdEHATSuuhA_wi0IEMI46hQbLMAK
X-Proofpoint-GUID: Fc-XUdEHATSuuhA_wi0IEMI46hQbLMAK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX3zrFZGfSUgHR
 DyjDl5b04uKHvymjkEB5hjL4M6Qj148tXXQB8jMBy2fQCgQEm37QMZTsxJYoXFDnemK23STivy+
 quchCcTFnhZckm08MKzslR13OwwI3NT4U4h91tJAQDFlaqWXMQq+GP22s3OH6vpEBPVw5YvwO1i
 UXYJ/2D1W25k37FTTpICOM07dcqvcZ2v9c0nMEZizzy+RYlnTiNcNmYIsUyyCmzNdtxRASkvg2g
 87Vg13ptNcrC1HNshrTlU40FM3O94jIDpJLmTHNype4Qyo8RIay2NTVZHtbSrZJSHQGQrDM539f
 FKgGfNDkl21MSay99LCS7dmPjFwvtYvgxBS4ut78DxX8hhL7c4qNc+S37y7o/d+RkXSdcid8Luj
 GENfSEl7H46oK+AbUAiCBHcC4qEUltpourUcvmm90CMXnT76KHbiLU4McHgIKAek+kimjAntMPs
 wP5idxA+8z17BE/DnYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX8IM47iqtGaFi
 +KZUCM+elSV6fCRCuxaqZY9bW63Q1u4yP8SffHkfE8QjyHuUv+7Cw5/2fifSeqwWTB6/L3qwIZN
 e3g2rMPKKRampDEF451R7Chnc5k2Png=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b128ecc cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=AYFNjT0I_tE4tksp2LcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040038



On 12/3/26 9:09 PM, Haoxiang Li wrote:
> 
> Hi,
> At 2026-12-04 01:06:21, "Anthony Krowiak" <akrowiak@linux.ibm.com> wrote:
>>
>> Why not just move the vfio_ap_dbf_info_init() call to the end of the
>> function? That would eliminate the need for the goto's
>>
> 
> Thanks for the suggestion!
> 
> Moving vfio_ap_dbf_info_init() to the end would work. But since
> vfio_ap_dbf_info_init() can itself fail, we would still need to unwind
> the previously acquired resources. I don't think this would
> simplify the error handling much.

The previously acquired resources in the original code are unwound
at the point of failure, so the only change to the code would
be moving the vfio_ap_dbf_info_init() to the end. It's not a big
deal and if you choose to keep the patch as-is, I am fine with
that.

> 
> Best Regards,
> Haoxiang Li

