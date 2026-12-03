Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297995;
	b=RCul0N6hWjUyTmST4ckqruojjm+wGI6BDGpt87DC/ppq9zDXZYfFFpGn0CJ6N2SRwYZ9
	 url/lryknNzIMrG7ZIJO0jX2NZ4BzMe1VHTnllIytY2IRD14/WwE08uMXUas/+6RxILGr
	 fJXvR/Mfq9WSEqHUKyc6rFaLnCRFl9ntb13Lob5FfPhizpJnhp8zLKrajynvqDecBOZ3B
	 pD3h9079GPHpHzSNAZpO1t5+v1PURexC5QCpOauml+OBs3hLlwwu9o2Eoideu64ctWclS
	 wsIb9vAEW55Gjwd8So8K9gerrTINFvLVNhiyP9gtiHw0gh7HW5Tvs2jXNXojDOz5GdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xKY6jLNI33M6TxGEBy5DjbkMQ3GksfDJXMFRtepgHCk=;
	b=CJrhwDq5JPK/OZiRLY9zABcj3bkN4MbNHLUcvbW/WyhQ6bZfuNiY2P7QHEZUyuCkf8WW
	 MljyOjbiBymLscEOgKpxGPs/kFHb7wrUwDV6LB67LPvGMhX3OLmj5MxQNlTz9O2NZLUsb
	 KrudD42U4K1RO/LuyJYLXAoiW7KLpC2LA6jNm8dwmd8+LoMAADzwG1RZn/GMWr4Mi2Vki
	 WfJRZRlES3LglupMo6ANNDZ9rAqcNkRLXTIk3c8cb6AZtcNS1bpMd1THMwrx6lnr5rJRV
	 ih4nvcFBi5fDSTp6AAEsHfK4jiZg6tWSdDxOMOa0qJEbS8Pzl69NPqy/4FMwUT1Q6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a79Ilxnq;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5F6606A322;
	Thu,  3 Dec 2026 11:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a79Ilxnq
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYclq3301691;
	Thu, 3 Dec 2026 11:39:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xKY6jL
	NI33M6TxGEBy5DjbkMQ3GksfDJXMFRtepgHCk=; b=a79Ilxnq5o7l1qSLpBIPBX
	iNLk97MfkidYAyor773bXSZFKoMzpwLNNjGNH/XteLJRg5WtXUkfTLIDNqnY0fU5
	Nv9f4jl5RVxEspHs5Y9pFTBQ5GLDXDgpHCwmjOd1XgtWCG3d7GUGdbyO7p/TjLKH
	TxxolUu8TbpSqq4kAidKf2mUzXg30pMcdfjaslbPtlLwPfWtgA/vIuB+3sV5t6V1
	qCRtjwY1G/9DzTYCeDRWtDHv/DGRdO7/TsvIOS7Z4DBcVuBVyQIav90ZsxrYNEIW
	0FpsS8MdeRDCyYn3j4VTBuqTBvXclKsiZ9MIpYG/WsmvZMBGtMqvcUj3G8Xnn+rA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46q2b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:39:46 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJImA3433194;
	Thu, 3 Dec 2026 11:39:46 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq87kg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:39:46 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3BdgYR52167128
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 11:39:42 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3BE2920043;
	Thu,  3 Dec 2026 11:39:42 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E7F6C20040;
	Thu,  3 Dec 2026 11:39:41 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 11:39:41 +0000 (GMT)
Message-ID: <5fea9fa3-d440-4a24-b322-2488b9c58d8a@linux.ibm.com>
Date: Thu, 3 Dec 2026 12:39:41 +0100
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
Subject: Re: [PATCH 0/2] s390/uvdevice: Fix typos
To: Timo Keller <tkeller@linux.ibm.com>,
        Janosch Frank
 <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, stable@vger.kernel.org
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfXzq4rszpkOTsf
 Roi28hP4Pq8wkMa9u9bkVFTPYfARwd9EczsgGpIbWXMnrtCpWq2fHHpLjbdQe9yErgCNQ68iarx
 eWsCWOLtKGNM0DP64yuQiueuY9Vp7bc=
X-Proofpoint-ORIG-GUID: leyvUGEuwthhRKc-PUXa_Hx20STejPR8
X-Proofpoint-GUID: leyvUGEuwthhRKc-PUXa_Hx20STejPR8
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b115502 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=_qLU6l25BG9bupwblJYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX8bAAFSTWXgLo
 HHWxnB1hrazDaH6nu32CX9wFHnToPomOeQ0GU2IlOuij0SJwuavTwJ10f6rBw2AhZhIrWDxaovG
 Ir3QqB51GNPnf/vOjorLjagH8ib4WznnEc7rlgA/jGyQbcJjvn1qyCM7hwibcjM+l7j9NwrviE1
 8jcokQI2ZM2S9WWHEx3LSnQpWnQoPz3rrKDrSIMWLCqcBL8z4dDV4ZFgl5LcUyK5LCFS/KbVcSf
 KNEYjBEGed6cZGtsbKPPJg8Du22NsPKAbFErJkcmY8qITXWVsd2vT8IeiagG7vdSQvK3qbLRNU/
 NmjkcBIunWuqwZvQpJiB05PFfD0EiYzEWkrBFhelThfqpHtWw292REqsqTHGCCMjDe6+xI1QPUQ
 r2IMg/Qz3MFEMcR16pp6cZdioTLoikQTmFRAJUKcC6eWBo+Q4ahwGxp6Nn/VmMjyudBO4dN4wh7
 Z40Kyz3FUzbBzwpzSpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

Am 03.12.26 um 10:02 schrieb Timo Keller:
> UVIO_SUPP_UDEV_INFO referred to UVIO_IOCTL_UDEV_INFO_NR, which does not
> exist. Rename it to the existing UVIO_IOCTL_UVDEV_INFO_NR.
> 
> UVIO_IOCTL_RETR_SECRET_NR wrongly referred to BIT_UVC_CMD_RETR_ATTEST.
> Rename it to BIT_UVC_CMD_RETR_SECRET.
> 
> Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
> ---
> Timo Keller (2):
>        s390/uvdevice: Fix UVC bit for retrieve secret ioctl
>        s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
> 
>   arch/s390/include/uapi/asm/uvdevice.h | 2 +-
>   drivers/s390/char/uvdevice.c          | 2 +-
>   2 files changed, 2 insertions(+), 2 deletions(-)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-uv-fixes-401cfd30f3a0
Thanks, applied.
