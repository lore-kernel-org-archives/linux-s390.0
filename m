Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830074;
	b=GoQn8fjCDzVMLHbIkhP5UjktNuWGqB6ukE1Jk31UwhIkEQW6uN2g0MlTX8dUF6RA2mj6
	 7YdEk5LLIXwVIi+q7vS9x1Dlvl3X5E2yOs1zFcs/wLmapf/JH4ZqEY0zxxgjdKrIwdIkE
	 N9Q/J9RDxzs7oDvAopKm+gWkqDWJ3z3mmo3iPC1RWJ4ITMBmPwWQ+cOBwuBpqAnnZR9OB
	 OvGgd3nOGMe0ykZYkffx3O/h52hiY5hsoAXqZ78Rta+JCOHwgTncVneNCObWEKCiAmqtV
	 vonjmYAm0uTSHJIYu5cwm3WpiE5VthJPK9O2etLVk6Rxe2Y/NIhlDvrYcV7ig9AFo0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yaGH16VTscY8olMeKNk1YUi1UqjL+IqBuzW4wdK7Qx0=;
	b=jccU4JfoMn7mHX3MD0rM8TJJdeZ0t93TeOSnC+xeOUid1vTU17OqjyxXHVFvjSK8VOSX
	 0Hb8cwd+aA25sxJH9V5g7Lpyqe9XDBhsQVpG49k/yh4IvBhOcbeIlB2xleYhm7p9Gpet/
	 GDX1i0YUSlSHfEXBAcr0G1B+qvrP282iqvf70pBvUYiorwLfZpF8GMW277wb1VlmiPS9Z
	 YD8/D8cRmDGCvL5x7qVuPXRYAo72y+oKhD+Vs9lRdnzQGiZOQboN090vYutFLYOfu8FeM
	 ySzUuRIzy0e7LHnjmOZ/k6rbHbbrn8P4VIKLKiJWsvlLvZYnIBFe0xnAzZ1o+HSpTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=exvrltZC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8E3606A681
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8E3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=exvrltZC
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUfxt3495359
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=yaGH16VTscY8olMeKNk1YUi1UqjL+I
	qBuzW4wdK7Qx0=; b=exvrltZCu1d+uB8JEh7/g3sfbxaDGFrIBca/meNDepPMtD
	a6aRjQyi7NAB9pB2zVuKtGQ/vrCcQlW0XsKb0FnCxiBA9MfHaUXXQ0lW10j8EcPa
	kWzxakHPKctL49lgPMATLjRcB+A54Q9yihyQBW+2JS++inUhwwUIfNRVsNGBNqrq
	X1NEuntE2rjyM0sPfJdqhETu61W3yDZMiUHvWoviSWBaLBPEvNVbHi3ZK5f79Exj
	Lcia7SygJ2alxkzAyKfYCZ6ErhczW/fK/KQ95Vx/0lyj1uUL/ZlN4NPjPWSEwhHG
	VCiOGj8V0oUf0VkmornMqVSXZrrYk02rRX1L8fuA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgt1p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:27:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FQHOb2500665
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:27:52 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehfa85-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:27:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FRpOY28574378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:27:51 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6484C58057;
	Wed,  9 Dec 2026 15:27:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC12658061;
	Wed,  9 Dec 2026 15:27:49 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:27:49 +0000 (GMT)
Date: Wed, 9 Dec 2026 16:27:47 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 0/4] s390: Few kprobes fixes
Message-ID: <a35fc684-f9bc-474e-8934-f3d07644b411-agordeev@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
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
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: a6cPEV_evU7uCkCf3FkNIv2HUuJgOBEL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX7/RO6jMjcQO1
 54cujgej7sVxMOsHTaXBta9lgNbbYp69hOFccUSKNKW3V/o7pGsQAhij2ODaBTN+wYY2hEd8z7T
 8gwmZoIfI0u76zpa87C1QdFaonDnv3ChrEBpoEoIH8WTxpVGiYgbdb5KsqesdxC30Go2XdRr/gk
 MAgZEa202FsOyjtltd5WTbIuBnSV9ABZMoGsw39geDbRWmOxnKIM9Gfxa79EvWPnndOrZVdl/v0
 B5rFD2oOzr1O61coGbnp08S0zRLuATxlT8ySqOyT5BBiItEpmlhg1NYbEMdvagYaZhZNKS4pDeK
 xGCRQvtrTfFfL98Zd4boTnhx6EVepBpOiMla23gLK3qD5gG208Y1ou26qNh59VpXaIv5s8lC6/f
 aHHN9a8nKWzlsoPS5WKswcXA6JfJwADvsB7I1m7zCzfLgvEuIC08iPSZsmieZtK3Nc0/KJGF09Z
 6M/z+5V3Ah/4Esb7Icw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2b4AL888eF4R
 JlCiNWXzzkRF5zlOiCde2X/ESb4WErlUNlG/I9Gc5oaNt6hHZRTbh9toUhTFJdSY8sHi/UxRL3i
 LFbPOxHUNgJgau7dfScvZ8+J6lDPzAw=
X-Proofpoint-GUID: a6cPEV_evU7uCkCf3FkNIv2HUuJgOBEL
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b197379 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VCWy01QLYyhEBywdeJEA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

On Wed, Dec 09, 2026 at 11:38:29AM +0100, Sven Schnelle wrote:
> Sven Schnelle (4):
>   s390/kprobes: Ignore exceptions from user space
>   s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
>   s390/probes: Blacklist functions to avoid recursion
>   s390/dis: Mark insn_length() __always_inline
> 
>  arch/s390/include/asm/dis.h     |  2 +-
>  arch/s390/include/asm/kprobes.h |  7 +++----
>  arch/s390/kernel/kprobes.c      |  3 +++
>  arch/s390/lib/probes.c          | 21 +++++++++++++--------
>  4 files changed, 20 insertions(+), 13 deletions(-)

Applied, thanks!
