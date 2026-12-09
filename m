Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804907;
	b=dF8RMgjCybZhA1aGWcvucRGU3pPBeibGnVShRGpZKrN4e1VkZ4GAQB90+Vwjrv6JsRMF
	 WvvUG9cLtUixLqa/i8pc/U/DM+/Pq1KPufsdjDIRagk0ozwGT/UmhMsAL7b+FWZeddrzM
	 6o84fj+K4eDKdNSHyL/beXpfagMS9KLk4NWeEf0Q/aKrTZ51JRTQAV0ifAen4o5H2gCA8
	 lTkrciybApIPAQ8mffAaioD2npVpIGTYSt+/ivq4/t+MGPT4WnqIqLyHsyjugCrBxA5dJ
	 hTdEAPfNX+98ja+3hxGLSDRFtq1LTckgjTq9zCLHDIw4ot6wcUYTP+XsIBqK6FRGAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iY+CbTsn2Xlk6d5s5O2xySOX7k7GCKu+DsqE3yIAIGE=;
	b=VhOyfvqLebm2oCanvCJ4ohh6JAChO0oqopDR639lButabPMQEiKFFDardKy/f+FClr+3
	 ulNr11TKswMjbuzm0xL4vZQ1+CmkZQk6g6oARLSw4ASU8buRg/i7vToFIQWTx/OJY9Dit
	 rJVgj453s6tveeTvqcSAow+nQK0jtwiZ5bLGNN3TyDZOcOsppc5zh8glaugK6DK/T/R19
	 Vx0mNz/hI3GDnQ3NJ7TEUx5IHd9m06V4QSUMiPaLF6yS5JreuzdGP5+Y8BN+tPsdlnEuj
	 +ZSjL7bS204ifhl5Ct5Z9CquxErWtUkVB5mR3D4jZ4yJh01eHqA2P520/U2++Ua6GcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pk0rVmO5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84291606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84291606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pk0rVmO5
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980JLu3334626
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:28:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iY+CbT
	sn2Xlk6d5s5O2xySOX7k7GCKu+DsqE3yIAIGE=; b=pk0rVmO5A0In696y4j2k2Y
	aSA+pkcJC5aPqVHg3QGoxrfiJZiByKq5YkkF1fh8+8oWIbXVHTNjqJQqDVPO7tTu
	xBfGppAXDPlUgB0rNJH1F3+KS3u5qOn3ygxzQvgFgfsjGPNrKL0Nzem1SPGDLW2E
	XE/rE2Nvyxc9GqnK1bZacLu4X1Fus4UUGhwupwnqnlMc9I/1/obxj/4STq3Zrevh
	dWA8NasH2DsXeY5n9hTuCrMzyQbVLbcHL0MImTZS6noUzxlt87r3/HdRekUwejew
	mxM6Dp/JObKhAzeD4s50FRvoschMlgQiBBxnzCJwvbrKBKgWx7BJDCj9v7g0sU8Q
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43apqv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:28:25 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Yp1x2619267
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:28:24 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee284g13-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:28:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B98SNXD30802436
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:28:23 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7350B5805B;
	Wed,  9 Dec 2026 08:28:23 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B91F58059;
	Wed,  9 Dec 2026 08:28:22 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 08:28:22 +0000 (GMT)
Message-ID: <5cdb0ec6-5058-4dcc-a704-d23a016bdb0d@linux.ibm.com>
Date: Wed, 9 Dec 2026 09:28:21 +0100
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
Subject: Re: [PATCH 1/4] s390/kprobes: Ignore per events from user space
To: Sven Schnelle <svens@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
References: <20261209080247.2906800-1-svens@linux.ibm.com>
 <20261209080247.2906800-2-svens@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261209080247.2906800-2-svens@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX5VSZ69tr2DdY
 uFSJHuR2mjfoqTdHZo6jdTBP+xbId3k9AOl/MQJSv1fWMv/EcB/bE/81gd/NedQGgno9zoJ2RQ4
 b/NHwTSymq9k3NqVvTf7LI7xH7a/yDtN0lxGdEF9fvfamZ9dU10viZFIqnYZGyR8yvPDhWIqU/X
 e0JZMSIP2OCGRNA+vqrAZpPwCNFHC7JYe6vx5D5FrmyqqJSer0Bs5q8abuot1i0hptYERVUnNiv
 dMkgQJQZANhS/YcLZgD70CQNwWxPuSAyp8W0wQ59bXBnpfx8QE/HjbmtX233WkdjvOHiuaTX2em
 JQgqa2D2ICxRFUyJKU0A2+S9/INH92qekizYr+kH9VbWYMC0fjFq5u0QOMnCQ/Mfz1lQFkddcfM
 BoaQVhw0OGMN0OifhV8RZDLCEnAHBDSMkmQJif+AOBEoXYn3OBvqAcDwf/3WWD+y/4s+FoVJRV0
 LnXklKsaBlZGIymnj3w==
X-Proofpoint-GUID: vNSGMmZavq6a-oT1CbEKwMgWJOgBnLaQ
X-Proofpoint-ORIG-GUID: vNSGMmZavq6a-oT1CbEKwMgWJOgBnLaQ
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b191129 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=4HcAw1fXW-Ecp1nVx88A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX6GaYoPFp34A3
 ASbwM5WoeL9+hajlkNm3tP2D5UCj9I93LMlYTP+U2HMFFhrI+aHcbP0zVaJg3/pOi1lm5/v/SCF
 XDvid54/cKQ7HFoNC6BfFTWG8CvLmtc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028



Am 09.12.26 um 09:02 schrieb Sven Schnelle:
> In case user space executes opcode 0x0002 from an address that matches
> a kernel kprobe, the kprobe exception handler assumes that this
> exception was caused by a kprobe in the kernel. Add the missing
> user_mode() check to fix this.
> 
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

Cc: stable ?



> ---
>   arch/s390/kernel/kprobes.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
> index e806b124e4ba..b30d4c6a00f1 100644
> --- a/arch/s390/kernel/kprobes.c
> +++ b/arch/s390/kernel/kprobes.c
> @@ -460,6 +460,9 @@ int kprobe_exceptions_notify(struct notifier_block *self,
>   	struct pt_regs *regs = args->regs;
>   	int ret = NOTIFY_DONE;
>   
> +	if (user_mode(regs))
> +		return NOTIFY_DONE;
> +
>   	if (regs->psw.mask & (PSW_MASK_IO | PSW_MASK_EXT))
>   		local_irq_disable();
>   

