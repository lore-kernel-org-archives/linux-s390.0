Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812732;
	b=tLVR7cy/ocvZrmXkrLNshrwGg3c67oFjGH+QjFJvgJIodSL3sOVMCQiAiaKYBikmwjP2
	 66AUXdVEcdHssrbaJ53Ni0tz5wh+j/kh/97rzbRGnrSL3RU9FUXOtMqBl/QwSjHvGZkZc
	 6/onMqeH5tDg/3vi/pTr+Zg1n8UsJr1DPqpBEK+09FiI5CB7J112lFEby7L6S/1yaMT9s
	 NwDWij6fAKF7TSgtqEWu6slVvupUAlhcc+j57jFwpyDlQv2eRfR91FIxE71W2ZWdAA30P
	 3wxtBto8m4OyXp2YjlfKQ8FCwUpX8qTl66Hfyiy09o0qnK44/dRMfBGQT99opqoKd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9QwvmruyUADmPKiLmWmBjSnXqpoOpumgkZ9+4NTa35U=;
	b=nIeF6iSx3sh/maoAvE7qabbC9Gbs7pCMMf5DZITA6UBijOxPNqZPAOsLbDBfPkQBR3Py
	 cU0a+8xQ7wMogKTmhOSZQVYC9iA1qBxhCIgeQtbOSF6/4/uf58b2X+lV2RrQ0oijni2Hi
	 nG9jmt7K3OzkeSly6IDMQAruNFdqva8S0GCUHMfNrm1ZJ7QZc3a4/INoKBKt5xCMvUV6v
	 2WSW3oN5Q5SbZMpLHHwra+77EpB8cmYY2SNdk2l8OGZ9wMNpcJgij0kO2wu47vZWAT4JQ
	 ZoGjCo7Gga4o/RCerpE0G3RaSssr04QowO2Qg1/zQ6ZYgE7e0ABt3qZALWXpUicJFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wmx8tZPe;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BF3606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wmx8tZPe
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUBsJ3645453
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=9QwvmruyUADmPKiLm
	WmBjSnXqpoOpumgkZ9+4NTa35U=; b=Wmx8tZPePSASzaSE6vnwzWITVKo4vFMyz
	XzkzzpOJoOzHXiF6E+Bc9r9TYNBKOzi/8aijbEmqM6wx+SVbzMhQCGfAtULyfz/n
	wfEx8DMXfg3agzrSXt3JEVCq9wU9V97Wxx/PDNXHV8eJeMOfgrwHN/d0nrvA74bi
	mIHysnhGF/6noclVg8tpvYeM2YxcO2VrmW/kNKvmULr66L+a5fPxq1RGIwWALmkY
	yIt8tl8Ie/YM2YuqlyBuAo9LS7HPi3L1Qk9kBcxyz8wNhIfDVkZj0cuKu3MuH/gN
	/L3nNPrr8bJu/7MEIJZmTWoRWfsuwGxOWXbicFKUn98MFSWWm4X3A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43b84j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYOg32820249
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee284xws-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Acm2a66978188
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:38:49 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A869B58079;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BDD258051;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 469F3161387; Wed, 09 Dec 2026 11:38:47 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v2 1/4] s390/kprobes: Ignore exceptions from user space
Date: Wed,  9 Dec 2026 11:38:30 +0100
Message-ID: <20261209103833.3954749-2-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX7t8MUjPHBQ9i
 LBH+d8GS1vBdYpL1THQqbc8EuKe2d3yMrWA36n1B2IAoqTSRJcp3OtNhPl3Q8J9JtE39yHPp0ck
 ajTGRu+bnNZjm5eHDXasu4SXP8qU0pNu/3YDcivjObZ7KLNo0XboXKl9p9kGT6YE6u7/qgPEElQ
 vGdy7kCpnMQ11wxhK9DrOJvNqx65y0Isy7XgSOH3G9XDlW87wB20qHn6e4ifMFcBRTzy37+Hi/l
 ipC4UJ87ZFGT2xGXYznO0BMeH6Qbt4np4306P9GT44SM47tyBjKucHQ3sboJRlie3OxmTlhJBKa
 +1VY/Azuz5jWR0rEe7e95nhjOmCx+WIfxxGGdXkYVZMIVtibO/l1ZShknc09DZRPSIj3uMxPKY7
 XR5nNq+wKmU0TI4DhnQ7Hlt52qojjHl1rdD8cOaN47o+7WDLd51fz+LmcIQb0neDYZHj8pseQGg
 7FvREsvrZ+89HGl/t6Q==
X-Proofpoint-GUID: FNWIwdDc19n4Afr0EnNmJRatJUWuWQ05
X-Proofpoint-ORIG-GUID: FNWIwdDc19n4Afr0EnNmJRatJUWuWQ05
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b192fbb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=8jvNfbTp_3ToBoMemLQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0UV9FlQ/KjQO
 vJ6m5CnKnQihe2tbtBQD0MjTfCb0rE/iOjV9vN0PhfiEHG8nxcufYxiTMWGdfZ/DlSu09PMuatf
 z8U/fkH5P9iGpIrACFILxbuC1Sd2a4c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

In case user space executes opcode 0x0002 from an address that matches
a kernel kprobe, the kprobe exception handler assumes that this
exception was caused by a kprobe in the kernel. Add the missing
user_mode() check to fix this.

Fixes: 2a0a5b2299b9 ("s390/uprobes: architecture backend for uprobes")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/kernel/kprobes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index e806b124e4ba..b30d4c6a00f1 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -460,6 +460,9 @@ int kprobe_exceptions_notify(struct notifier_block *self,
 	struct pt_regs *regs = args->regs;
 	int ret = NOTIFY_DONE;
 
+	if (user_mode(regs))
+		return NOTIFY_DONE;
+
 	if (regs->psw.mask & (PSW_MASK_IO | PSW_MASK_EXT))
 		local_irq_disable();
 
-- 
2.53.0

