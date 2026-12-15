Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344626;
	b=Q6SSE1mC2KewOby5pnSd5fduCb91G6sMUOvXxeXx4pZmQkA0eZc5gFtY9+AVCBDKqC6e
	 9hnTvM+jPzKFna94ZZwwkLdlVlc6zovO5CiKzI8CRcK7yMm2MscR1ywvSbT8mrpIg6ATR
	 6LbaF62K7+x+kRfECC2o0M40gscDhrYKB6jV3rt600Lnu/AMsJgeR9mfIcLv556ycXAiA
	 QkLccKp6T++9qv4vjLRyCiV4CMpzt77gbJGm/KhlJODS5CoR79SvTZPGQtTGOXIREgGKe
	 mhMtnEEE8sTZ16XhcHfyj66C041RZYfAJQbmVSaZtOjephQ5j2pX8Vp184+5Vk6ifFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7YuRfaSoMgMLqigcmTD9Vim/x4H6xiGaUrc6eXntsxA=;
	b=q0LT0xU6ZrugcQl1rpdfXz3sky6rxOFbQDMfAoGsN/a5AWtnTCsoyAU4vlAAngbw0RGS
	 ix/dri7kRSHv0bEH1TY8i3rvQx6Kl6Ub2W6X/HC1YZ8uQQ1QxtMSamYM1ykA1lSG+10jj
	 FgP2swdBAyt2A+Gb5b+HCziueQAdtwUwj5nfI/JSORcE42wlsDgX3a6xJ+fMn9fBMuX8J
	 ihAN5c9wB7lrp/rhRIvloRndGAp9LoQTRCfBTubBPjZX8r5xQ8dB+wDmUzohl5d3EB5me
	 VDj2z4GKOg1/TK25sAtQZW7S6jwUpaxq2JVh5bjNMI6GvLhfwVWXjxwCoo/nGhBy/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LnrO4Qpj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AD2606A31F;
	Tue, 15 Dec 2026 14:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LnrO4Qpj
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0RrT665152;
	Tue, 15 Dec 2026 14:23:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=7YuRfaSoMgMLqigcmTD9Vim/x4H6xiGaUrc6eXnts
	xA=; b=LnrO4Qpj3YoXbp89EH5Ci13QhskbaZq4pZfqYt5j3u9XXYdNBk3g5tJmd
	8aXm02yHS6ZFRS3kAdI4LHSjemyCXUMsPTnOEQ4DW/23VFLyds23JLOdPaO1pSpa
	3QA9jTaVPE2EYTek04weuI1VW4+Ht2vECz1bqkE4W+nzljbo3CbaApfuPcm1Vkdu
	G64e7G+PP/gdpYPb5Mt1pKmaREIdaGet6mC963WeeLNtHhbIR7kUgX29EKURQUZe
	uv8DdqQDqnx8Mf4HfasHa4GS/3eAwu5wr61vhHW1DI1lr508NdVSt1DH+yL5YET8
	e0WnRbQJR2Oak9qdDgYvMAA7CKVBQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmf6nj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:23:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE8Zfk2581861;
	Tue, 15 Dec 2026 14:23:39 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725r1kd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:23:39 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFENbTr58458600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:23:38 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A87FA58059;
	Tue, 15 Dec 2026 14:23:37 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6529558065;
	Tue, 15 Dec 2026 14:23:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:23:36 +0000 (GMT)
From: Jan Polensky <japo@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        Gary Guo <gary@garyguo.net>, linux-s390@vger.kernel.org,
        rust-for-linux@vger.kernel.org
Subject: [PATCH v3 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
Date: Tue, 15 Dec 2026 15:23:20 +0100
Message-ID: <20261215142320.104843-1-japo@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b214d6c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=-Ez5TdE009pfIDZhwIIA:9
X-Proofpoint-ORIG-GUID: HbPZZ7j_PSq0dqGtikJF__uBdhkNTyTb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3pu6NgfYgcWf
 GFefXiloyetGdVKPtNQGlfU80XdmiPrTLGy3O6rUzIjC2uA1my4HFlqDo6vTaLPb0lJ0zlWXiyf
 t4FGmkH0e/7zGiNJ8n8KIEzskPfXso8=
X-Proofpoint-GUID: HbPZZ7j_PSq0dqGtikJF__uBdhkNTyTb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+q2wThqQQ3sJ
 ufs4c2gA9wyRWNh0INxDBD+zFgyoDeRNQuKq6PqJsXD4/kw8m+Om7/vR3nxSaSLyKpvFrjtJuQv
 0Zv1yJDFuCphfKdPDCjYzo9oAIkzhdHB8w2Mi3mhvLRNCLWIaaFrQGNjmnOyQkXWTsURwd0m0Ch
 VONuqLBh6QvhP7zbCAdkv3M5FKF9KJCzUifqV7i6+DIw7w4ODdhc45mDxFpigJrgRZXzmo+D+m9
 4BBiowAt0K0ifSmziCy285o/tfvAO1bFoy8Obt4GKihb1xXEWBjt77pyxq4D1Ji1IcX9bvz8mFc
 so83niI23NrXe4ssq4V7GFXASUnJlR5PvBCwzTSljN3lLZYK+CcI1mDGjMNW1cr23vtIqnwhKuc
 0gGguCZ+2mbgX+egCSwNGesX0JUHDmxRm/42W/0J2JMrFwdaVA4Iu/Wl49952EJkDqlAO+ZEdPU
 M9Fbef/Z/huRhhiclFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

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
Changes since v2:
- Guard KBUILD_RUSTFLAGS with ifdef CONFIG_RUST to avoid probing rustc on
non-Rust builds (reported by Sashiko)

Changes since v1:
- Keep backwards compatibility with rustc < 1.102 using rustc-option probe
(suggested by Gary, confirmed by Heiko)

 arch/s390/Makefile | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/s390/Makefile b/arch/s390/Makefile
index 8b712cd85fcd..5097c65df5c9 100644
--- a/arch/s390/Makefile
+++ b/arch/s390/Makefile
@@ -35,7 +35,10 @@ KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO),-g)
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO_DWARF4), $(call cc-option, -gdwarf-4,))
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_CC_NO_ARRAY_BOUNDS),-Wno-array-bounds)

-KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack -Ctarget-feature=+backchain
+ifdef CONFIG_RUST
+KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack
+KBUILD_RUSTFLAGS += $(call rustc-option,-Ctarget-feature=+backchain,-Cforce-frame-pointers=y)
+endif

 UTS_MACHINE	:= s390x
 STACK_SIZE	:= $(if $(CONFIG_KASAN),65536,$(if $(CONFIG_KMSAN),65536,16384))
--
2.55.0

