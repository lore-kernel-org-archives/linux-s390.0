Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803477;
	b=mG1d772TjRiovPYxlQTmpRYM2QRbHukH06scZVPkskL+uq/ixmafr4Xqdqeid12U/6JR
	 hOvM04N/MTCa+xZau0457ZAzt5S10L/R/Kfl/R4rXHFwYLmfI4SOmj6GnfkD3VxESw16C
	 p6zo301gPHocVuLQgyOW38/5BQ+50s19pW5hIuFG4P/jwgFCpBgejv4dGXc8D9dfE2j8h
	 /+QrNEJx8rYDkGUbh6JrhtZ+K3Sj9JZLDmgfQxif8wCKkNBOzI91mJuxxPdKs8w18DOMq
	 UgTZJze2HaStVkrGgdj5RJh4CoGa+aAaBqYjlnkHMrYSQSgyIbFKgH75KYM92KsVNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E+Zl09y4RpU2EFdWenyP2pa2LdVBaTWhM2Um/iZPra0=;
	b=ZBHEqtAcceJpBjfTMubtXKJ6GFWNRGs3DzJdJo3l5cSL/CLkt8wFaP5Rb39kwIxr0I73
	 SKDN2AJlIt3pSMM0yLRDoDY8P0z9f6PS5wPGm2ehkz6Tw3SZUUqEyOOnsSdeY1kPK2+Rl
	 b/wZ8V9oZOeJOfE8pQ1enhRxCQISlWPuHCDZFqpfTlroGFm7OZhakuuajW8eE2yV9oW60
	 wpeSBjFz4xog+8E1McL6s53aYMhGZoznre3KIpzujDzUD1AQVPpG5peqgx2xlBTlZ7gfB
	 W64/Y7QppEa1XkLk5A5ZKIwQpuOKtdQvOSB2+tW6D/xSyfJhvxfurir1olot+JxmGMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pr8MDoEe;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC50606A334
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC50606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pr8MDoEe
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980DiV1532820
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=E+Zl09y4RpU2EFdWe
	nyP2pa2LdVBaTWhM2Um/iZPra0=; b=pr8MDoEeN7savN3Zhn1LqyBV8L/erVlke
	UoE2QyaCK8KPi61kTOGcRUhgEzUsqw2i509R2HiPyxruYZB/pQzpMFubfOutIOnT
	lK9yOW7xQ6ySGBbG8GTIU3pTBJ01gRa3DB5XJQoJ9flgbz74adLbQzYUc8FcFE/x
	zskM1RM3qc8RsxxukWpK2ti4MCOiuV29T4Dv7qHwQjfHgbx/l8PW2Bvr8p1s9jSg
	jm7s4MJ6ro0hjbzfQQwdMJRmhm7hT5AOT/mmTyOleGcs3+BwR0jjB0Od3/Tjfv7X
	Q481lJu0//+ffEibFFiZXB9/uWlrnDZ/DrMocmb8XM78qYL9BX0Lg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qthrv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Ypi82300031
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehdvvc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B984XmJ21496424
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:04:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 461BB58056;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 19ABE58052;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id D17FC16140D; Wed, 09 Dec 2026 09:04:31 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH 4/4] s390/dis: Mark insn_length() __always_inline
Date: Wed,  9 Dec 2026 09:02:47 +0100
Message-ID: <20261209080247.2906800-5-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209080247.2906800-1-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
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
X-Proofpoint-GUID: X2-i-mIIKLrztc8ggBdE6Jow0fvwv6mL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXykdWnS9zxy56
 RCPBd/GKSQ1S0DIaKI/7fYowddy0E8Y1X8a9sOP5O9jGFARj9+CoTcbklpaL8KrFOB1MDGiMYEH
 PKrflbyiwRHsJb9kPhMrSieO09XquhTslFHh8miBCCbqvKhZj7k5wAfaXtxoT7ttjNwUaF9yQYG
 n0V+SgMiZsXLDJn3LJgxZxtXrF/c/5/S3p3pfliYPExnc8LoFkfXvH9cdyJNoEshBjGpebj+qOU
 lmqVPCJmm3O12KFFZ77n9sJ59zX8ktW0H4gevqEmrbbkv+IMniWGNctkHyYFYyk7SHzQhKJGx5t
 fPRS+De1Vy71UrShywoAUcDYALeD4aVF9ZI8u3reJboiDQJOyeN/VtXX3Zyrp3DSOIzV0K9YNaL
 MIUWNISkeVAVrHAl8qhyLL6b4iQOPqKqXq3BsbC/eKNNYPsxI8Kt9oIQ/ZITFfLTBbdrySdaaLD
 fGf/46Tuya0U0oyWIcA==
X-Proofpoint-ORIG-GUID: X2-i-mIIKLrztc8ggBdE6Jow0fvwv6mL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXxmAs/epVihQR
 +5o8xGkIK5adJjEvCbfiQQdYopGmZ/sMfrV8lwJBt9ssRcgBly6KwXCo0WJBKLRbMSlO+Haj0KC
 hFLqSgG40ZYd7v+aXltE2XeooSpfNT4=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b190b93 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=OgfRK7G7-KEz5lUBdcgA:9
 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

insn_length() is used during kprobes single stepping. To avoid
recursion, mark it __always_inline.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/include/asm/dis.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/dis.h b/arch/s390/include/asm/dis.h
index c18ed6091914..3118ea7f8337 100644
--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }
-- 
2.53.0

