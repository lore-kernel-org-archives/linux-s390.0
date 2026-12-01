Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124387;
	b=B4lomypXRtSdUXrZjek8i9j2PwsDX4QovoE5SLxDKQ1CYtkrfpf5b6OA1/t1NFMMnGOB
	 3ygZvuSQPWOYECk/Y77wdHKT3R1Jdx+Z/RxcRR6lIy359dk9eDkE4daHbt/x2t47R0GF0
	 35XZ2kELiRXUtMgvXbUxizpRi04QtzEKjNOGwukEEj2dFszqtImxSDf97PaYem7JJPwVJ
	 fTcjZVqfoyjuAFzusAh5HLB+OpzSEV4C7RhTj3o1j+nPsX/UniwlE6veEtUysUIjNioxw
	 lKbVhrCDNULPxLCJR4pUgG5TUBMG5K8PX674ZFIJTppZXibWobDVOYvXRwsE2q/pf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IlHBrVt1zUgzuM0Bo8mFTFKK9APAl9HXJTpggaaK3mg=;
	b=YVPS/cIb/lafDkESOpwaqG1ml5wYvcgCGgCbiraGd4SRqX9tq3+Zw5VAhRjUA50JKC+6
	 dsEgch/kpr7jqt5fmfNLneh9i2ICU5dZIxzudia5c9XfA819iAo3zHnZ8kMXUnBOs55nG
	 pM78Sko/E3ju0OD6DvaGfEIB2i8AmnLk6e2nrZ1YcEv0YBVQwjz2gU6Vp/e4DJ+kOsrvJ
	 iSGXRpFp5nKRfnECW3NPfcBKbWdzLqKTEHN43DRGRG10oC/vXTbLN//4GlRE3Na1Mt70y
	 VDwSMrcvrTQEn9sw+sAsVH7JtXbkKCNRWOJNOsZySBamFLsrZQJDzUwqbtsSs0v0FHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TJpgQA7C;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EF9606A330;
	Tue,  1 Dec 2026 11:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EF9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TJpgQA7C
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYsCY1729062;
	Tue, 1 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=IlHBrVt1zUgzuM0Bo8mFTFKK9APAl9
	HXJTpggaaK3mg=; b=TJpgQA7CdCNSc8A9qGbV6EB46SyOi/dpkT2cyDbO1bz0FD
	BhRp9I5OwrpjBh9lR3FPV41i/p5DAUjKJTKr04uNPg/o13eMIS4ox416+4NgrSuC
	/SpVEh1kbbXWlvMsIi2GfX7XTrR08AY/V/TQTHhHnIuH3vdsZ0Qq44pZ7y/U1RkZ
	NowZGS0nME9wbk+kuF4T2oA/PQx4t094KUcZsmU+fg4tHuXADpq9YOX6yeXHhO77
	bm/y3dt6MY9wiwsf7dBLPH3dF+3KnGG2n2ojaLDstsYFlDVozcMpX0H8SNZwuXnr
	cj4AVdyADIJwQPfqsvKQFfFxUrFLrWljbj5B5xmw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3vefs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:26:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYSaD2844790;
	Tue, 1 Dec 2026 11:26:23 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5frerx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:26:23 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1BQHGP51446236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 11:26:18 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB97A20040;
	Tue,  1 Dec 2026 11:26:17 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B67D2004B;
	Tue,  1 Dec 2026 11:26:17 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.159.116])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 11:26:17 +0000 (GMT)
Date: Tue, 1 Dec 2026 12:26:15 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v2] s390: add CFI directives for call_on_stack
Message-ID: <98eaacb6-a089-45be-aa4a-de38cd4fb458-agordeev@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX7/GmRlPQT3Am
 3JYIV90+lrfvprb46Ejx0x8Sj9h3+DWPia+Rg3qalIUytrMCsO0jfn6WjJWIE2j3CqrdsW6fFIn
 uVMD3pXU2od2GDT0syoFRlBndWca+6U=
X-Proofpoint-ORIG-GUID: xMat1-mlJHmEM5g0mZFp2C_N5h2YwKrh
X-Proofpoint-GUID: xMat1-mlJHmEM5g0mZFp2C_N5h2YwKrh
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0eaee0 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=17FYL03jAAAA:20
 a=yPCof4ZbAAAA:8 a=NHV7Ha0uC3VOG44dLV0A:9 a=CjuIK1q_8ugA:10
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX/ZkVqB0Rt9Bc
 8TN13jDmEYSHrXpwK1HzIl+2Oc6Hc4pyjiEpj9aZpYvxL9B9HgXBn4dYuVMpWzR8S4QmT2NkiXT
 29ShUHwLPEfA1fE1s7ntQp+1qtfDsZvKvRGlQvfKvbXEtGoB0QWTmbhw7ivfmEMkCDCmQjgrvKC
 k/2rJKKNPYyjfILgFsv8plesCtZfgYBStLyTQPK5QOUDL1ScDxz3eRXXEm0SLpEqdRt6J3wuZUk
 HFZYNqouyps5nlx0kLzrN0xXSRJbz3pd1Q2ronm/n6/R4rlC8RLO+O3uccmilJ+I9uQ1xsfFh3R
 0Ur2LelgLMWMfsvgCsEH4Ir+L6+2fowRw9OdrrGll9lmL5vKHxyShQJ5Bj3nrSf6uZyBxO03X7K
 QpKgSB3Y8Ayv7hbj+L+ptB/n/3FsetM0JjZMalG9mGi4cFparD4Ozjzp1XnVcl4EHU2twXoVr76
 D9uao/uAUz1xKtCLUZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010044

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

Applied, thanks!
