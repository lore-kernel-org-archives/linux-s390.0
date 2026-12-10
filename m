Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903102;
	b=vKjXZoAnlUXMOO2nwHm/mHMdKso0dQvnuyU0/zVQUe+mmuTGEFbsLHinLx6PlYkWGnWp
	 QKUdT8n0+cI4XMGFJb/4ftnk8BKRxy7sasmrsKo0TqBXm6yUR/bjOH2PUUem8hz102p+k
	 3hjQ8PFmxWNtJQ7mqYju2alYKq0JvKzYVJBs4cmT6JRXhVBkxu/iVznhOd9pJoKcq7IPc
	 PMDGmVrBVRJKP/z74MJI3b1BfzKmSaL1JurCL9ZenzMhEM5WqndE0Ra+/m0FejUYe7NUb
	 rnCrDkFe8HgrBCt/EovESJGJNsCahN8cx0cHcDsNO2Vij7kG/DRqZs2eTRlMyliKiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vSksMkbWEZTYOvvmaQwMtEA+0CVOuyWPnWseevIcUW4=;
	b=OLEni1GwnqGD14osqvTfpyXFlhXCzOyxZpQtEW4If7r3taeO9/ksQb+BRWQRRrPgXsgA
	 yMEelcNP1Al/qTCW/AITrJCKGmq1ic1epSAFoxF8a8Q1ZzP8YhN7eoLbMs7Ovud/bNopC
	 UiTSEQKvzm8sZka78Uj6YO5KpQn2EANdWHHZDtPu4sepFO62us1k26D9iVyI0YTw2C7AA
	 qa1NRH3wWSGiMAPU7mQJqrYQRXs/GHBdMDteMLv+JgoGVnvUCPb76I1lWtHL6sASFA0T3
	 +dpESKAV1Mq2qog6JyKQ5SIC0ULrE8N89HHzYs9L7DQdxg+VIsodOUYm+qZFv/NMeLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EeEDPMsk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911BE606A327;
	Thu, 10 Dec 2026 11:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EeEDPMsk
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6HSM5073578;
	Thu, 10 Dec 2026 11:44:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=vSksMk
	bWEZTYOvvmaQwMtEA+0CVOuyWPnWseevIcUW4=; b=EeEDPMsk+02eH8gbShSZ/G
	K5FcO12arf2wnLz7KX+Ut2nqQ7vr6GumnGPH0xIiCwHhwlnoDsNyZ/wawCffFCUE
	oRseIHc0McTPtn24b0UxXoPcvOxP/akE408xi5Rwrs2csjWoRIX7dwUNrQS4TQSs
	dwlXIaydDcAvHBNH5DSR07RvVaojT8s+o6DEZ9O9lSH32UPcyHmlHri6C4KZ/OoQ
	g7iwSPdF8esbw8+dRI6Mi7/gaH0MZEGpsLAI9nD4YhC4XUApkpZqizZncN+mSUpN
	jRq7bQXon7sK8e64OOiUw8g8VeBpMBeFgWxxgxY6wDWdIdWjzQFhfVizeJTkOv1A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43h1yf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:44:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Atdn1052946;
	Thu, 10 Dec 2026 11:44:58 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6djh1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:44:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABiue233817124
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:44:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B99225808F;
	Thu, 10 Dec 2026 11:44:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C75D5805A;
	Thu, 10 Dec 2026 11:44:54 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:44:53 +0000 (GMT)
Message-ID: <c97783cc-cb7a-48ff-b8a3-f826462b6fba@linux.ibm.com>
Date: Thu, 10 Dec 2026 12:44:53 +0100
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
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261209134053.231684-1-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXxHYpUYtwaRdK
 ySpQ8xcqG4g4oD7+zht7W2kpJLoOU59fI1j9X4v9FrfqLHdCcY4bDQI0KYCpRiv38fkPYbRvyaI
 MJlaXaxWHO8V3/SYKF74iSXf9J3L0TLCmskkpPvAQRtbX9cmLN4ixKUtSrW5zX9mpbGNGPC0Ezg
 FeC1akhFAY5q6Onbw30JfBBpHxdpqwT0FImepnl6X/jA4j8Psm1xms3hLVyk5rTfdyt6xDVhk4c
 1Q9YntP9cM9VIU38DtVCsfZpO4jmbYypQDCuNTN30ctgZsqbhKw3YRyAhDinl6fgY1RApw6aZHH
 ev8uWZ3bq7GDBRQtL9Phnk/gVFksVnpWHfvAJ8fT+GPNLuwapXRGUO2TQ45SEEtwm/odCjXh8Ld
 VTQMfXCHvLwcBPFLToSPT7JJWmkPSWK0gUhVeTKL1/cNlyEJQeepipcgv1m4obvfcDhZhH5CzK4
 5zi1BC93cMPyG06Jn4Q==
X-Proofpoint-GUID: hCw_fPA1J-MQYba-neQMDLtVXS1QOvwj
X-Proofpoint-ORIG-GUID: hCw_fPA1J-MQYba-neQMDLtVXS1QOvwj
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a90bb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=GVMGmNGSclB6_103o4UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXyF3isxIMMpSd
 O00PmO5fb8JJ43knb+a3vu9LVg2pwqzfdieDEUIX5gLq0OKZ8Fn+XfW8JM+bVUwspaMzDIVud/b
 POSfsXMlfNfRXyNAE/RC2t8YQ87Aa8s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

Am 09.12.26 um 14:40 schrieb Christian Borntraeger:
> Hardware sampling creates a fake pt_regs structure for hardware samples.
> Those samples only contain the PSW and interrupt information, registers
> like r15 are 0. The code does not use the sde_regs->in_guest information
> and, therefore, a host sample at sie_exit is considered a guest sample
> and perf_arch_instruction_pointer uses r15 to find the sie_block, which
> is now a NULL pointer. This will either dereference lowcore memory or
> for debug kernels crash.
> 
> Reuse the perf_arch_misc_flags() detection logic of hardware samples
> to detect that case.
> 
> Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
> Reviewed-by: Hendrik Brueckner <brueckner@linux.ibm.com>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

applied.

> ---
>   arch/s390/kernel/perf_event.c | 22 ++++++++++++++--------
>   1 file changed, 14 insertions(+), 8 deletions(-)
> 
