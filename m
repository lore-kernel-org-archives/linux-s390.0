Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835305;
	b=UM375S6CIJq5yEuwYej/q0tRARvCG96XMpBaU9eGpxf6X5kJ2VjrUDcUN+zr9NMU01t+
	 vM+Rk5SImCYpFMvak1nzf6I4CPJ476VGEK7YXFmByRv3fDtk+c5EmHqRenknSqkxWxk/S
	 bojqnfmqJBNMFQXNxJoKCbg98DTg7SbH4VTKDZayxDtfWIzNaGqvbIfSq+XeJal+VNzU9
	 5lv1Wb2sczm4pZe8zxt/kUMt2JEhUVCgVGbHaShN8EKAkhMUBdMNPVHglIrVdEaxgwCCW
	 RORVVR+ODvtylCz5D/OTVnNBgkwgnBygN2letQDWM4VeY6Z1fdg+fI1xZpwbC1Gg5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KhSDmhMQGaH19MC6uenIn0G7Yto7O537rbJgRMxOm4Q=;
	b=QRSO0cFV1bHJDDZ4OT/00gyN7y6xKay9QW8kOSsqIUGjsA0+vTETyB5g7NJmjU1pXG1f
	 YwwGAMQH53/FudZnT2BSB5kJAILcY4urdDktnNyf5RliqtWPvPO9J8UlKqq7E3zQZlaH/
	 LL+pk1hBLKjWQQSLkeQ9xgXYrH+OVob5qrVdSItZyAl7H6Bk7Wci62f7a+yIg3CGYexfS
	 FIYNZnJZWDjx5oHQx5sp1v1JNpMQVEwfXuKXgaE/nGuX3dyXR8p+sLXB5WoNMtR+lHPP5
	 lQacKxpGLHqzLl+kgdYvUBeDGK53zP+iv8rLtSGgMmboAot9sG57aWymQ/rdiKCAqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J1N3Uc14;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BBD606A31D;
	Wed,  9 Dec 2026 16:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J1N3Uc14
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUbBn3495337;
	Wed, 9 Dec 2026 16:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=KhSDmhMQGaH19MC6uenIn0G7Yto7O5
	37rbJgRMxOm4Q=; b=J1N3Uc14VgMY+S2bl2EXLU3Ee2x838QPbATZ9txyUgwebF
	n6jLmHOpJ0MsaAjnN4z6EKtZVCYnveP+1bL1Kh71K6mmzvR3NUdOt1rXfWMxC9bB
	OffpjUuHzp7fOB1v9zjINcwWjSbU4RlxPKceJTbB0gzj+C52/9lxKXva1CPrXYJq
	5+T8O+pJsNE8E/bRGLHhLlvqWEddsQU55OOp1UqPJznFyRGb5Q5+R+fR5EkRhFdF
	Ru8uOaJhVvWjBHJUc7cIQCzwR2Vp2ZtP9fhjTr3RGL214sWB7FNs5dVJ3v9HTtfZ
	KVkcXNCbzYHhn4jZOxJNKmydym/w9MXdq5DK/Mzw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qh9f5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 16:54:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GV1kh1803976;
	Wed, 9 Dec 2026 16:54:58 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6np7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 16:54:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9GsvHq11469814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:54:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1B1535805F;
	Wed,  9 Dec 2026 16:54:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A5D75805A;
	Wed,  9 Dec 2026 16:54:54 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 16:54:54 +0000 (GMT)
Date: Wed, 9 Dec 2026 17:54:51 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
Message-ID: <20261209165451.12367Bda-hca@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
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
In-Reply-To: <20261209134053.231684-1-borntraeger@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: z8oRspgClTcmozef2DkvJVOdknaQdwEo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXwnybKOLakOWQ
 B2daHqqy30JlaAJtQHZrCNIKFdMRoMx5G4xwUcPXXnDoow2vXYDAefmKamWNfsyEnSx+4Ka3mhQ
 Oa6/6opphpvZFcEi0SYPbBNQH1U7qCvlzf0eezfsSj2SXh86LTT3koSxrwhPYkSpRH0kfU6JewO
 I/pqGlOnm85XCp/80Mlnix/C4LH7jxI2ScHv8WkUA3AEzLevvYfV+aKpA0k6D8l7dlq+Z/g1TYq
 cPMYr/FJxMnLkrg7/gps5lrkl1wgG4gAVWFAxmioWP8BnVqGcau5l4leExOMje1kEwVYDL8U/08
 MTwrpxdd2az31evn2JUhgMcoq6eco+eZWIb+VmSMBY2Jlz7vYsA/Mn7RyGnqgK/m9PFKeZhL13r
 snaiLQxM4ayVhplMSc/Cj6wqhMKVY4WXxIu70kkUws1OS+Rx2NshW6DIagBzAmBjFuHK0bHxCrs
 qLrCX5oEG/G1Rp1A3xA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX2mnL2pSTHl+B
 isYx/fdhlXTO6uY10sGoHE5IbGi72DhW6ralsm5e56/ZHyj0Zf6DZqMPRBENm9Rw5bEKFmHBBLK
 skC7fDuvNP9Cz6BozM0oajS+mhnCy4E=
X-Proofpoint-GUID: z8oRspgClTcmozef2DkvJVOdknaQdwEo
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1987e3 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=7X80H_S7dE_hnGNwEDMA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

On Wed, Dec 09, 2026 at 02:40:53PM +0100, Christian Borntraeger wrote:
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
> ---
>  arch/s390/kernel/perf_event.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)

Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
