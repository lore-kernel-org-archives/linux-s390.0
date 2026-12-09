Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814292;
	b=PV/nF7A05fC0FwAVAAcgOq+r4dXfJNPsr4pubSYZ/Noy03V/+5E6D6NXKi1/RCmX/Qad
	 ZWgSB1f9Ytnljb5X4RmYgJzhL/x+UQIBzzVCdkXfOSvORZkFf8ZUI7NdM4u8dHVPDl1Us
	 EzGkowXlp5YzNdAkmupUPj69akd3VX778vgF5Q6mmRSyku3HZB7aE/tPuOGc1tdBJpEZs
	 5IH5yZS9bu6ZjayhN13g8cPzWRgok7Sg88KKXPAMTYkAlAGd4OAnlVZCFxNTPFCNFtcMM
	 MnbocoMhpefphsSAvgXERcJgNFc7jWFeRe7YoblndiRdW3LboQ0Ar7Uwg8Qm35gs6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh066JAkX6UNfyqg/6+wdi7GLI094NoQhBes3DwMtSs=;
	b=ZzGknOBbDwDHnDAqOkLfaSXFbwA5YhJM+bJfJOJUi2d39I/eTmX4Bxm5V1098cARFLsu
	 +wpIhRm/nKmLjtzWfeoSoDzTTS7uSPsYQehDIoXjmdGHk4E3E/nu+9/Lf7dNoLFZn1pwy
	 PU0xe222hDcTrNvk2RY1nOr0kA757GZ2t9y9G6aK5SRLJBH5qJJsgXxCnBcolNiZu/+/Z
	 N+v7XipylqWRIYeDuQgDhbr/gZ6ffCZUXjMGTUiOr08dlXSLDzxmowmIwAjYBRYLg8YiI
	 9VHRvT+AROKAgQ2MQLuO9sDzb0TPhebhA6s3tyww8EZktkI5KuBSRiOA9dD4Ivxl5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PO7Ky5Ly;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B158B606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B158B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PO7Ky5Ly
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUAWH3502868
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 11:04:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=lh066JAkX6UNfyqg/6+wdi7GLI094N
	oQhBes3DwMtSs=; b=PO7Ky5LySk8BUwg0UVcZLF4jOLkMbrx0kfAEBkLyk0zqwE
	AWathLDTqb99NIM26MhoKiZbBlaVvMFhKEO7eF74XJoYN13cZ+ESduh/xVYWgGhj
	J8OorYtpHz3sgSJ83PFndAdeKFvOO5hwRJhnwdR/yLeEm9+18ApDA98GPJ9Uq2H1
	iZjS/3TqY2wWXD3GpCwunCYS+LFKAru+lOLy11K9G8heNAUsXpOFLiM2qgHXQCHp
	dPgo+VYsXQugO8dUAr786mcj63OZ+11+nqljVdhslhwnp2CoTqsVn/L9jzRn3gAf
	poix3oW6PUzPd3IRc53VaxIA4fw//h2JZKywqQXQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab438vk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 11:04:50 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYHC7264956
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 11:04:50 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84jd60-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 11:04:50 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9B3tXd197318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 11:03:55 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A330581CE;
	Wed,  9 Dec 2026 11:04:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F63C581CB;
	Wed,  9 Dec 2026 11:04:47 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 11:04:46 +0000 (GMT)
Date: Wed, 9 Dec 2026 12:04:44 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, borntraeger@linux.ibm.com,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 0/4] s390: Few kprobes fixes
Message-ID: <20261209110444.12367Ac6-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX00IPe/wBXND3
 nOO/n6fiCt4wGvpTNwOp60vSzFjO3L1UDbNuSRvwX+vSc8Lnu3q9vTtog2TqabTrsPnBpbRDICK
 k3YLO2F7HdxfymsvGusruFP1cSaZ/YTqJC704S+6L27j9l6a5Ny1f2L0nqu6TW9ZUClUNr8PW+9
 a8+V8VYGnOzCKQR2OUdhz/6+d2OKuD+afR+ksgxYDTlTX9SCeLrrwIqh5fwyqSqo+vAqfgWuO2F
 uWr3JXJU1V+EVvkroU6y//KY2/w595PDOC9+NaM8L8VaUXyFOHxB21WjtOQo0TP0f6V7x3QZktO
 LNV9zDP75Z5HsxXGVTpONJqCLFAM/McE3/Wx25GcRJfpHw6ifwOaYPiqRdxiC3JaXahjef/ci0f
 WZ/vNrzesAlsuWpK/nULNCJgAJJXPDqa9R39qu0nVlF61lBlBoxQ0r0IbdzjTPso7eiGVGbFCYC
 Mo3RJ42n83OuE5YUq1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfXw82vtrtxShIf
 6Pyhtl4wqLjKYsb5n/hQRBvR8ghRw+b+hZtp9cRxke/3xs1gF6SXat97AQT+oNkLGz7vINDKx0c
 JMKnW9qMlzjONGjCu6CxRvd/tGiO844=
X-Proofpoint-GUID: HhPQlO8-P6zR5qg9C-8LcPat50esbX2s
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1935d2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VCWy01QLYyhEBywdeJEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: HhPQlO8-P6zR5qg9C-8LcPat50esbX2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090040

On Wed, Dec 09, 2026 at 11:38:29AM +0100, Sven Schnelle wrote:
> Hi,
> 
> this patchset fixes a few AI findings in kprobes on s390. Mostly
> recursion problems, except for the first one.
> 
> Changes in v2:
> - add fixes tags to commits
> - add Cc: stable
> - change subject of "Ignore per events from user space" patch

  - Ignored Christian's Reviewed-by tag for the first patch :)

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

Acked-by: Heiko Carstens <hca@linux.ibm.com>

For the whole series.
