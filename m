Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118636;
	b=uskCvVljycs++HYgDs9Wi0oDf8g+waxBSa7yzisGPDBGFy3rPiwqU9400149l9CEuibP
	 1FBBfU0ssD+SEcfd/BcMJ6PEckx/XN3sxJsmUmI7h/NMmIQh8+mZnOt9wvel3KytCHzDd
	 TJw2/cnNMJ7JMNYGAHOmJEAWFkPMXDAEzc6gaYTrv8POnyRQRSHJbk5qsZiLgqU9usme/
	 tyrUqS8fIpPsofxpGpTLoCmvqq2boDK8GnG/G6ZY/dbZ2+OMiBj74GwGCZJJIiQxWNFwX
	 wMqibt4iV409FMs2Uy5XutF7vmTMJmQqTNoDFbqKwQ1w0XjpxYUQcdoJGv84+5wO6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XbP6DHMe6PdhBeDe8tIwFoGt5wkk7VQoI+w72CuMNi4=;
	b=X57LTBgmuUS+lNqmVXBzuwM0DFsxieajXHxK0gOfQ4sQ15G3RT44d+h9W79czQM4qG4n
	 YlpXSYwSe8BepmG+K8OwC2a3/mnb0WL3MMfVJuU0sP4KeS5/hx/yZOcQHzTXQc0QHPwzI
	 s9BN23gh9wJZDuCVJIq3YgEaJzZXtW3Pw30M3z+fz5w8tJZeRTw68RJNtl8dcqAVNDYUr
	 Q99h1SiR+FsgM2XjaXc98CFAzwd1lPxNk0D1zgk9TiQFRxPqG4eZO0eHoM68vR+CQZFTa
	 CA9kFf6OKVUFWKHSJIVAuEeezxvPqFcNo490yErbdZQSNqTCqmVDdlvSGyLzZ0pt4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PfXv8goY;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D9A606A339;
	Tue,  1 Dec 2026 09:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D9A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PfXv8goY
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12YofF639612;
	Tue, 1 Dec 2026 09:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=XbP6DHMe6PdhBeDe8tIwFoGt5wkk7V
	QoI+w72CuMNi4=; b=PfXv8goYy+iyO/UmDBnOaxtQKxc6sbPKNOw9tUdcCgTvPp
	EP8o9ojABnBUgozs0dJIyAIPU86OH/apy2HRKU0pRxLvFJgB8hx1ZcBrWhdyS977
	r2lWNU3j7IRIWYZvfAUhoiCrx5KgiksF5hq0ppjawyYy6195pyjyfsYWUKYOs8ZH
	FaJaPx8RW+c458Bi1xEk73K/etO157YXYVt2bR27oBe6G4Ezo4vlMbdO5pzWi5Ml
	zesL97uhh+x7gUQePaVSy9dRHaaGn43SSfrqfuwwd//z1S5tx4ci4ob7uA512QXl
	WaGF2YG56Lx6dg0SO/O/OKKKGAZM4iyIVCo8jHLw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku3fuh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:50:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17qa6G3950095;
	Tue, 1 Dec 2026 09:50:31 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bgggf18-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:50:31 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B19oSm344892516
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 09:50:28 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 301E020040;
	Tue,  1 Dec 2026 09:50:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B21BD2004B;
	Tue,  1 Dec 2026 09:50:27 +0000 (GMT)
Received: from osiris (unknown [9.111.42.74])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 09:50:27 +0000 (GMT)
Date: Tue, 1 Dec 2026 10:50:26 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v2] s390: add CFI directives for call_on_stack
Message-ID: <20261201095026.26945A86-hca@linux.ibm.com>
References: <20261130214633.170560-1-stephen.s.brennan@oracle.com>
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
In-Reply-To: <20261130214633.170560-1-stephen.s.brennan@oracle.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0e9868 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=17FYL03jAAAA:20
 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=NHV7Ha0uC3VOG44dLV0A:9 a=CjuIK1q_8ugA:10
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXwyNJyFzl/A9X
 CA/Z5pNgCVNG0yOvyr3xrgxWl7CI/MvXp72N1IrZUiLvbAD3oamg5u5dfWb0jdxcDgNJkn1hFzT
 aV+clP5+gjoVDyw8ZZ2j9KCpZdsjW2y0ED5iUWSUzWqvCg0XIq1QR0ZH8mkOorqV1tFoQW+KtEk
 lPfhll/bynCHDhi0i6MfVkds6Jcu3fJywtY+hcW8RrfPAEmTgB04JxSuODNrvBrthZ9mEaG1wOV
 Qc1JDXrNwvlLcpaS0GJSf9MoKkXp1rJHkx5JWsf3MJQG2p8mcpoxwQO1Lgq+hQEyw/Nm2hQRVmj
 erig5OqnkSSo7KVbHAW0IpkVWQa2TdzWI4h7MdQ2G1uBs7Eg+caJKsB0I/GNRCrkwYJaXAhCabb
 XBxfW3uutvRor155tPsMZmUQgyk9LD2zfr+9frhnNWdg1b1u9gdKE7aUc/zzTSHlHi6yz9Hgv45
 Ny21+AGHwVgaoV8X4eA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4pm+o7pMN2XO
 sfyP/yOYl/gqabY3ymBcTPtB74z0VQPN6R+yeOWXLMKK45QBGaKkSEYLa/St1jDLqSGChB89KhM
 Xek8fR572cSC5zKFio9m3X9csUtyk5A=
X-Proofpoint-ORIG-GUID: SQ-EbmuS9s2CE2Tw8dJakEn_khY0O5oh
X-Proofpoint-GUID: SQ-EbmuS9s2CE2Tw8dJakEn_khY0O5oh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

On Mon, Nov 30, 2026 at 01:46:28PM -0800, Stephen Brennan wrote:
> When debugging s390 on drgn, we experience two issues. First, when a
> panic is triggered on CPU 0, drgn is unable to unwind past a stack
> switching event[1,2]. Second, drgn is unable to unwind through an
> interrupt exception frame.
> 
> It turns out that the reason for both is the generated call_on_stack()
> assembly. It modifies %r15 (the stack pointer) without any CFI
> directives describing this change. Thus, the compiler-generated CFI is
> wrong, and drgn tries to unwind using rules based on the wrong SP value.
> 
> To resolve this, use a callee-saved register to store the CFA before the
> call. Then, emit a CFI directive describing the change. So long as DWARF
> CFI is used to unwind all leaf functions, the register value should be
> recoverable, so unwinders will be able to use it to determine the CFA
> and continue to the new stack.
> 
> I've tested this only in a QEMU VM using drgn's vmtest framework.
> With the patch, drgn is able to unwind through two stack changes: the
> change to the IRQ stack, and the change to the CPU0 nodat_stack during a
> panic on CPU 0.
> 
> [1]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/vmtest/enter_kdump.py#L69-L74
> [2]: https://github.com/osandov/drgn/blob/97b613c23bd4d100a61b3b06fb1b5097fcef9f61/tests/linux_kernel/vmcore/test_vmcore.py#L19-L25
> 
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> ---
>  arch/s390/include/asm/stacktrace.h | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)

Reviewed-by: Heiko Carstens <hca@linux.ibm.com>

Up to Alexander to pick this up - will be routed via s390.

Thanks a lot!
