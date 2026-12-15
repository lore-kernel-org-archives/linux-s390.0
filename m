Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336764;
	b=yqE4OhUM67jE8CV5z+gS2z7OUVfk/s9hHLvSSUvHN89T/jTidhyycM125KG+nnWivTQR
	 jb+Q3TNYuqhMlB6TELUT7nS53z3BytdgycoOo/VZNgjPIBtWOzqeSkCLMgz/Xfb+NkoH4
	 KTWYITsiBPX0DV7Bi5Opon1mwacwccim4LuV6zn5swI/qHTANU3nCLWMQAhHR6cc3QoEm
	 lV/ZMnu8JcD1Ijt/FrossEPHoJcZip2NJjZplt/CN2JSoSqp5pdY0ZkIWmNH67Lu7gNOO
	 3OZhOdFTAuT1Oceed+E+JvSP/1n4ykSmb1KMte9O7SfKe+KI1j84mcg6+bFQc56oEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0QAMH8uv9UiTBJwAj69jQB3noFLVGYBWuLSgzgSuqx0=;
	b=sBt4pONn/U6ZTPxBvPve3Ml/LczUD8YYQ/g3MrgayijvWXidlxKXokQLddBHolvEGfne
	 upN6nJcxrqCGybPacgt32Im4ScJvzTJEh3AlA7WQptha11+vq6B4oUAKI/+wToX+8SpdP
	 llA3NO5U3o5SxTr2Eht3LtOe8Y/s3VRhDrOHUNLqbwWxOfHePrBk6EBD6Mgu9fZ4JrXU6
	 60YU8UpNW92OLm04vAQaaQIFz7TrFqEg2cTDzCptDoYmLvj4xP7xsPPOt0nLjtsNp2RLb
	 QYN3+5nXROrH2bgxLl6IqQmoAT0nC8EP9ov4Pz5yZJ1F9xVX/DygY92HAOhM4unZd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M9tc6NPM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C58606A31D;
	Tue, 15 Dec 2026 12:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M9tc6NPM
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UC8S3482993;
	Tue, 15 Dec 2026 12:12:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=0QAMH8uv9UiTBJwAj69jQB3noFLVGYBWuLSgzgSuq
	x0=; b=M9tc6NPMnea7F0WNKGw0DLdhckZjkC7NVMS7SRPAzPm6cjVChQ9/sONz9
	jMJkuc2HGCLjr0hWx6aC+TYDcMSEO0TTALtmL6xaqkFlA5pC8+b5vpMC10+Nqxw9
	NjeREeiQLCOmUeayIymlBWiKEMS2lhBC45sNwJPdTXTb9m2EyFoJpboJmpgKXEd6
	z0eVCpd5VLg3eLeZI+cW/mp/SomS32Mv0F67O5HRoR6PFD7NRV8SpELO6xpe0iaT
	MSZ9oYpbz1YBzu1EwA+54MIBJKbyrHRypfS2b7iQvPOx/wSAMK1VKdjS9aJgULfO
	+oTVEEwJHk4NbbnrN7lfBB4g5bkjA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw73r9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:12:39 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8XXvZ1867390;
	Tue, 15 Dec 2026 12:12:38 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yh0je-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:12:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFCCbQt9044544
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 12:12:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5B1D5805A;
	Tue, 15 Dec 2026 12:12:37 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C19F58056;
	Tue, 15 Dec 2026 12:12:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 12:12:35 +0000 (GMT)
From: Jan Polensky <japo@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        Gary Guo <gary@garyguo.net>, linux-s390@vger.kernel.org,
        rust-for-linux@vger.kernel.org
Subject: [PATCH v2 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
Date: Tue, 15 Dec 2026 13:12:34 +0100
Message-ID: <20261215121234.3878663-1-japo@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b212eb7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=-Ez5TdE009pfIDZhwIIA:9
X-Proofpoint-ORIG-GUID: Nqxqg-g1Dw636ZhAITDaUQrl4u5N6WWL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX3z+fqsjP8vD8
 6wNWeKNkOD0AcV/AvISHXOo4bQGJlaajDMxFjdbswup1Xu721R+dXXwm7Y+NN0Bkgk1ty+AxkLF
 rhCbkA1L9vEI8AXey/SyZ9YOv0+BWho=
X-Proofpoint-GUID: Nqxqg-g1Dw636ZhAITDaUQrl4u5N6WWL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX8k2yUM7ev7bt
 T57Y8eS49gLCnxwR0+wJx4RFp4EOBTnHb/H8vL/F74Z+6faBEG0nY9muxXWjoqHqOBzSuhP1n7Z
 c1xI+TvYYM9TQ/36d2mtuM/3lZXEZMhGaF3pfKDFwHhBQ+xE4UJewBMgJlFyuHLiimMZWBTFGQq
 rOZTh+LVnjyLyPoEhjXlr0D8Nj9n4l/TbRqhp541eao6Y9VhXn5adMdB/jtJ2pnejuqmU8J3y72
 XZKKkGThKh7X6Hh1D+A4F99YXMGilZt+Z5ZE9KrASjlpUCB/p9oHeVyji7RBJHdR0zo2tBQHqwg
 mfwfIZTDp9NFspLMnq7wzYw3kixYCwUGKlJkHhU1VcoT/LIBU6Mj3jQrLIjvq/wQ68MC5Mciwc4
 G99H1Y/H/8pTecsgTy+9f38Vl63xklby615CdqW6/B1FZJTJycqWTIHXb9g/39CnsAWsIp099Qr
 si79mJeocf3BTUJFwqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

Newer rustc releases stabilized backchain support on s390x and reject
-Ctarget-feature=+backchain with

  error: target feature `backchain` cannot be enabled with
  `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead

On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
attribute instead of the generic "frame-pointer" attribute. Older rustc
releases do not do that and still need -Ctarget-feature=+backchain.

Probe for -Ctarget-feature=+backchain and fall back to
-Cforce-frame-pointers=y if rustc rejects it. The target stays
s390x-unknown-none-softfloat, which is required to combine backchain with
-Zpacked-stack.

Signed-off-by: Jan Polensky <japo@linux.ibm.com>
---
 arch/s390/Makefile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/Makefile b/arch/s390/Makefile
index 8b712cd85fcd..3fc524f858ae 100644
--- a/arch/s390/Makefile
+++ b/arch/s390/Makefile
@@ -35,7 +35,8 @@ KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO),-g)
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO_DWARF4), $(call cc-option, -gdwarf-4,))
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_CC_NO_ARRAY_BOUNDS),-Wno-array-bounds)
 
-KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack -Ctarget-feature=+backchain
+KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack
+KBUILD_RUSTFLAGS += $(call rustc-option,-Ctarget-feature=+backchain,-Cforce-frame-pointers=y)
 
 UTS_MACHINE	:= s390x
 STACK_SIZE	:= $(if $(CONFIG_KASAN),65536,$(if $(CONFIG_KMSAN),65536,16384))
-- 
2.53.0

