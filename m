Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834481;
	b=lUoegZ8CKZUnwmP8vYOBuOEkeMR+OL1k89XSCTjsllAKCov0Vf7/tj20LH0btqzlU8H6
	 K+Jidtw5micj44XEaTc1ZrsUNmKtTEpLr1+vtyVS2jYK/gTuQgtJZvT9Cn5PE8ZeTP426
	 ahsjRcZZNJA5kPTx79ksr0asW3Ud/PLOqFadXuvoCmBUoWlbdYnPdd2Ehg/CsY7XIkOZM
	 u/VFCOvDn0j+9TOCdfW/yfwlHC983nfDMk2yeSQQOzMu4WiQ9uYYVFBvR7I8x1Ie4AxF7
	 CMqzyanFZVvRJK41SN8lCQB8FWUltFJKlM+4yetq9bct2L8AYPh8snr0AtSSKa0UyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pw2uKzyQ0cuu4wrt8B1GaFY2c2Bmmpkru1I24KPquoE=;
	b=DSlkF0+KVjuR70wnbmHs5L4N36z7FQfh6mY8Pk4Xo230M2b7i1NSCeFT07M2MPreh/dz
	 GAFxy4f2C8+3xmYrS/LKdnG0rRDBEt62i69IZ7VwluvoLz7BAFCzCbzwcJhU2h0oiW96H
	 qdVPvUXp/8IVNh+5lUpjyHlIw9w6BsiMMV8oHgPJGlXEy0ijy8csakM079XAGdlsRZafr
	 /0y+LWVRxaEzVvOdLBfJw2DY9OfwnDo3ucmw7h6PO48xo+Vz0dGjBwA+KzNf5ZN5NNYge
	 nz+HDmVsjwaQfMBxp5icQl+IjMtJYDu0Dh+BP14qcW+UgHi7MJdD/zovdv1JMQDQ0Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RVCTYB6P;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE91B606A6AE
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 16:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE91B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RVCTYB6P
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUHF43495348
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Pw2uKzyQ0cuu4wrt8
	B1GaFY2c2Bmmpkru1I24KPquoE=; b=RVCTYB6Pz8mcoCMHfiDd1YcmIeBTGaft8
	wj6Ag5gV5s6UQNc3eqS6y4BfU5XqZ0KZPqLh4bHNZZJ7HMqtiVzCkmjAWeE2ywbC
	dkvO0GtMR3j+BYjBsRzQ/WJ/uFTF+hO6/N6UAtqTGvaSMUV90ROSIzpxQ3TIqG4G
	qGU/5OFUBkLdohgRdjQACVpHCYESiLifFhZ/+s6o6YO4C6zC5mIPXUQ7nmEpDC/V
	C7igda8eRKBFyE67VbxnOiXhR8SYZRncjFclxyG5vVp1F5CSTNGPzL9CxuRyBLhR
	9JT7bPSn2ps/vkcJEhvPB1AHyBNA7dxhwblH7/OK2sCq7LXz0dpyQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ugrh5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GUvQa2892923
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:19 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehfhxj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9GfHuP8323924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:41:18 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B40F05805F;
	Wed,  9 Dec 2026 16:41:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9175158062;
	Wed,  9 Dec 2026 16:41:16 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 16:41:16 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH 1/3] s390: Add _ASM_NOKPROBE macro
Date: Wed,  9 Dec 2026 17:41:12 +0100
Message-ID: <20261209164114.2978771-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209164114.2978771-1-hca@linux.ibm.com>
References: <20261209164114.2978771-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX0yj33fO5eAyi
 N0+37MDLybi3CJikqykdXEH9PE/dsbUR39eFqsoEEf7/R5jUvnsqRbuon2zyy3dgk0M4dPRZvEG
 XpWwXwTOl7NBDyb2d5N9XvkWDnoM3QsdiM1F6EHqEoQzWR4NVdn0O9CCMzcEXBxGYmvz6r/vMvV
 pEa9WlmicH4Jged0mhwNeQMRSHKUll58fnMQZw1aNVrNJo8xa+BprKinhtsrM31YNQ6KZLsy4xV
 Y5/1MBdZnMyA+ugWIZsNlsWF7hOQEd4KtZ/3rVCLsF3MF/DeSZM01IWYboi/l5JVCvTyAneyhkS
 BcQKavKDlDJzFLRjNCXXgf9KWUWPABgZnsOFh25RXHqqaiSOg3R2+OLEzPmos2z1JbXxslwKEpn
 pfZpL1Vn8lpUjGbxQVGctfT3SxoY8H9HWBEq9WGcKHV9vyqAmMzJt1coPu3NDGfUGOGw/Jxsae7
 WrXZMmeXw2gbQqsbNJg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1984af cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=toSjThEFMIqUWOsuP1oA:9
X-Proofpoint-GUID: iBmP9iommPC5QeXX0Gv_SRCqQUFtaoSq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX3f059c7M40a7
 6bZuntA+fJCzGsr3DF+kmevAE/eoFJdwDjSoMnU63BJXJj3J5Za4MVUJFNuWutHQqIcjgSMRa1r
 K32BYKlQZ0O6ZEFcvEdYDxvNK8Dt8XM=
X-Proofpoint-ORIG-GUID: iBmP9iommPC5QeXX0Gv_SRCqQUFtaoSq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

Add _ASM_NOKPROBE() to blacklist symbols defined in inline assemblies or
assembler files for kprobes, where NOKPROBE_SYMBOL() cannot be used. This
is needed by a subsequent patch for code which is patched at runtime.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/asm.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/s390/include/asm/asm.h b/arch/s390/include/asm/asm.h
index 510901c2a5f9..b485006e48cf 100644
--- a/arch/s390/include/asm/asm.h
+++ b/arch/s390/include/asm/asm.h
@@ -3,6 +3,22 @@
 #define _ASM_S390_ASM_H
 
 #include <linux/stringify.h>
+#include <asm/asm-const.h>
+
+/*
+ * Annotate a symbol as being unsuitable for kprobes. Usable from inline
+ * assemblies and from assembler files, where the symbol is not covered by
+ * NOKPROBE_SYMBOL().
+ */
+#ifdef CONFIG_KPROBES
+#define _ASM_NOKPROBE(entry)						\
+	stringify_in_c(.pushsection _kprobe_blacklist, "aw";)		\
+	stringify_in_c(.balign 8;)					\
+	stringify_in_c(.quad entry;)					\
+	stringify_in_c(.popsection;)
+#else
+#define _ASM_NOKPROBE(entry)
+#endif
 
 /*
  * Helper macros to be used for flag output operand handling.
-- 
2.53.0

