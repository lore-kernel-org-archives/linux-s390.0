Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330453;
	b=Ozl0ns/4d/BHTTLBvxKtSueyZqbKf7Iti7aLbztq5wAynKD/di1yIsyJuPb+jprwMxtM
	 4brwWtZtp0GaGVlqb3HeO5I6cKBjthNuSOdnNIQ40LQP62Ovw9dDmrLdqJzddxHJSA/dY
	 tU1JgMvYtvSUqfcLkvrIiR2pB7nCylugxcctfrijBCsPgPWsDaQI741nCKNyh79sqpAtj
	 +cwsps/gujn3oMmlPnqV02S+O9weQsT7hmAWc6fGy2q/gSyNl6MVyKan0wuIBuYkaKQUq
	 iBdktWzjrNfyDI8B+SjBg66qqlpySELKxbg3qKVRIX5/m+hW5rk3SV03/3gGOIsNyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lFjbSoQfpcXAmw07Wq6+fi7F093GoXTC7PUOVBvZ9HM=;
	b=HipQrFcW9Puc/cq1UxqK23rnr15NSStYpvACkcr+LStNRbp0Fo0te8BKZTDpMbD0+BYU
	 jUeP5HTNeCxBbSt3KF4fqsrS6BEQwnzBNGGCH8/DOSHrmbkx1/KIk7r3xSIPTBiLCyhgH
	 yct9/6A9TLspOtL6Sq4NJ6hIh+ejEEEirDsNRby7eQSQ6njMrg0LS68F+mkoc96QMZ8mI
	 52mKOj7xBMdbS74qeRMzIN0kYFlaG4nM7sGlO5k38+1Vi84fMWJfcXQQLVtnUgup7hq2E
	 WINe1Hb0Cn83NN80vKqvQhyMI6zWgzZYeDWRHpcI9WK+nQjCQBiPmHC2zbskLpMm1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fkTaa+FR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC72606A326;
	Tue, 15 Dec 2026 10:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC72606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fkTaa+FR
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UKpu2245058;
	Tue, 15 Dec 2026 10:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=lFjbSo
	QfpcXAmw07Wq6+fi7F093GoXTC7PUOVBvZ9HM=; b=fkTaa+FRIWiQKhwkd5S6er
	Q+jOlqbOp4lBl1Mw3l3eIUb1vLVHKD/NTThjgjub4Kb3AHIJM1dloL3GhLNftiEW
	frscHp5beFnvpbcsCDEuVx4M5tuYOiu/giF0chSQ2/b+Fo8oeNL76oVwRgf6kDQ3
	+nlpd4z4QxrPiQbdiZPwctVgw+kFawGh+gV0TCz6owvRC2nY2wp7KikW8GZZN8hj
	NjnSVMYzRIw5AxoK6HhHNt86hZB9ybjJVBRyukmKS7pmZcBR1loFz9TCkx5GOl9a
	4EERMTRVfJpnACyIkXx8za3fLqQ7OrPP/nFqojZYFm7XJomZy86T581oRfOSss1A
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfp1q2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 10:27:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8aepE740315;
	Tue, 15 Dec 2026 10:27:30 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtggqwc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 10:27:30 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFART2d60162390
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 10:27:30 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93AE35805A;
	Tue, 15 Dec 2026 10:27:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E9625805F;
	Tue, 15 Dec 2026 10:27:27 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 10:27:26 +0000 (GMT)
Message-ID: <762892c1-48d2-47f9-a0f9-2bf7fc36347b@linux.ibm.com>
Date: Tue, 15 Dec 2026 11:27:26 +0100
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
Subject: Re: [PATCH v3 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-1-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 7XrrLtqyiGhUqawvHvrzym9FvJ1pr49U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX8nmF64kY8rjP
 E51i+KWbI3DjAZnPDeiA5gsB3MqNdXn4Crt3kNmtfAlpjzt6CJtT4NhuV28WHwkoqrqe+OR7wN8
 JaQJrylscTUd3Zniic2lZf25PXfGrL4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfXyW/CGUZ+FiIB
 VDZr4VvdUW0YsOt0evzlUEPC8DmKggeKwH3Ijzcogz+TV4UPHt4JJy6Aof022J0R7Oj4ceW9/84
 vhUimCT6/xxDP1KW//rZfhwdUbABrpBh11GCPWBYo2oFpdbMp+ruVCpPKTtFqDdYVuVYUNd2xhb
 wD/bAlZUbouAjtLkRyklOTB/Zg1gIVtjhrls5p4htiby8baYpzswmQ8Vmazxdol3DOZ28BT5af8
 RDG2KXgjwNUBjXEZLF8aG9sNgehLTSZu51N+45cEwn0w13aDQwQLG0ZJUlz1lETS45PBs7Zz8ZH
 qkc0fL8leVNFJpOTW/V0GwOsixOvVhh9YAzb32p0gapBLACXRiod9pQPUUg8yQ82p0b8VEO0uSg
 Iw8QGNDmG9+yJmZa6mnKzdLXIKFu7N8y0e2zBeiEonKjxd/zPUCA/NILLB692ggKWnSjXCc5A34
 V7oK2iPAivKaTlo2l6Q==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b211613 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=WOd6IB-1ZnB6tbjqziUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7XrrLtqyiGhUqawvHvrzym9FvJ1pr49U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150039

Am 11.12.26 um 19:39 schrieb Jason J. Herne:
> This is a bugfix series to address problems found during ai lead code review.
> Its focus is primarily reset & data security related.
> 
> Summary of patches:
> - Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
>    through to guests so we don't risk leaking sensitive leftover data.
> - Patch 2: Re-filter queues when a guest is attached to avoid passing unreset
>    queues.
> - Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
>    infinite hangs if resets fail to complete (rare or impossible).
> - Patch 4: Hold a private page reference on unconfirmed resets to satisfy
>    VFIO DMA unmapping while preventing page reuse/corruption by hardware.
> - Patch 5: Reject guest requests to mess with interrupts for queues the guest
>    does not own.
> - Patch 6: Clear dangling matrix_mdev references and clean up AQIC resources
>    for filtered queues during adapter/domain unassignment.
> - Patch 7: Fix resource handling and state tracking for rejected or
>    non-NORMAL AQIC enable requests.
> 
> Changelog:
> v3:
> - Patch 2: Changed Fixes tags to be more accurate
> - Patch 3: Refactored apq_reset_check() loop order:
>      - Check for successful reset completion immediately after TAPQ.
>      - Check for timeout before re-issuing a ZAPQ on -EAGAIN or deferred resets.
> - Patch 4:
>      - Fixed missing parameter to vfio_ap_irq_disable() in
>        vfio_ap_irq_enable
>      - vfio_ap_irq_disable() updated to leak nib on unconfirmed reset, this
>        needed vfio_ap_wait_for_irqclear() to return status.
>      - A new Fixes tag added to cover new work
> v2:
> - Added two new patches. #2, #5
> - Patch 1: Changed Fixes tags to be more accurate
> - Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated path to avoid
>    potential adversarial guest from causing host memory leaks
> 
> 
> Jason J. Herne (7):
>    s390/vfio-ap: Prevent passing unreset queues
>    s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>    s390/vfio-ap: bound the wait for queue reset verification
>    s390/vfio-ap: Hold a private NIB page reference when a reset is
>      unconfirmed
>    s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
>      APCB
>    s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
>    s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
> 
>   drivers/s390/crypto/vfio_ap_ops.c     | 268 ++++++++++++++++++++------
>   drivers/s390/crypto/vfio_ap_private.h |   2 +
>   2 files changed, 206 insertions(+), 64 deletions(-)
> 


Jason,

1,2,5 and 6 seems ok, 3 and 4 need work and 7 depends on 4. Would it
make sense to pick only those 4 for now?
