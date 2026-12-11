Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995014;
	b=JhrNRsj1I9/dyJMxJHyq5i7q3PMY2SqSb/4HzSrRhyGiy4wwlfI9J7GwXTW/kL1OHiPj
	 aneks8OnypvWs+fb8s0fwqlHHQeKVN6jkN9+tNqTa6hWY2QQSHnvjvPhoEQEfi2at6o3R
	 08Q5ehXhfYUNr1jrsUe63Kpowob378HintpkHU8NDvBn5JVjSDV/MNtSJ8tIO1bxojktX
	 MEC9OIlG6ra3xCcERO5gHuxXgqmenotlIPnj22cUFFCzisvp+Tg+tOB4/G/3904tS77at
	 fCLe8M4byUQkncNRgxMnME51bg9xPou/Y1xw0C1Up+IDW+vHMUypOFdwH9gjzLHtzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o8pNOICoCCUWh/sUZpGlt03NqLD35DZOLEt7Gy7yi9I=;
	b=PsfK+RnCw02SH6cf9BhI5autqr5Aq1GUS8vDag+UyUiDdW3Md8hpS2Rdw04rc1QN64pm
	 nV52dTo2DFKcJ9xCQajzOaGyMk0Z8EVlaQcmvNnA8KGpekdYV5KdxwaMbABypa3J7WAya
	 2mzCbyYgbYYT7lslCSIhty9kMAtfpEWF7WXNeZ54Kugqyg9qqV86+z0RocRjx+pcDyH7J
	 hAZHjh/GG9bHMIWjSPXRYQ1LGWVVsiUoDsjQu63BjlgYFUOpeHSYiOM+lWZ/tAPmX8O6h
	 J+9d6RMbTzHFuvJg2AmUL6DuE+gD0vm8UoSD3jGZFdB0PMRvrXj7VfppQRqpkk18AZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c3pckcNX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B77606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c3pckcNX
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90HeY946824
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=o8pNOICoCCUWh/sUZ
	pGlt03NqLD35DZOLEt7Gy7yi9I=; b=c3pckcNXaU9rTYtqZ6htA4eJFQmtQTXkK
	RHL1I+kRnR4VcfFT8CFRkkwV67/AwPrdCmff3UGaUy0rbwDp+IIcokC6Ni1LEB+h
	DHmcfMoXWO9L7obIML3JxdYJ8qqXc/KFX/PgvgrcpbVlzPgl/yrakR7BPuwnx0VO
	liFYnUWnZaxP0zLeLBLfzD8Zi4sMVQsw7d0VHdo/dU6DKm+oqyJ4xW7ed5nFPdT4
	kUERbmU/FU3wsqW01j4d6iXF5b6BR6UX5dxSCZQhAUECOcA3m6JJ8MTuKgm/IxBr
	XsSR/t3BRuQGXdb9Rvsa/aTLm5N6hi5AUZcWrWpkuYVCuETuBmZSg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71quev7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:48 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nIPO1361340
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:48 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuxy6p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBDGlHN29098688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:16:47 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0FD6158058;
	Fri, 11 Dec 2026 13:16:47 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EBDBC58059;
	Fri, 11 Dec 2026 13:16:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 13:16:45 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH v3 1/2] s390/alternative: Define ALT_INSTR_MAX_LEN
Date: Fri, 11 Dec 2026 14:16:42 +0100
Message-ID: <20261211131643.108858-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211131643.108858-1-hca@linux.ibm.com>
References: <20261211131643.108858-1-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: hOIhF_SjsWzqdpxnl60SSSE2WGbnCj8x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6VPZAvdoCLI8
 xVvW6BZZwKubwlBrnxlFWwlF+Bgv+o9hcaYWU+26q8Dcaq9TTuAy9z1mIdkIwlmGTlzZtFsfEqO
 T236RASGb/lCeYCjF8uR5/Gs4TBeB11EoAbggp2GeAs/3mJxeDWyX/Bw3rcJXOc5i0MCELT9Kh0
 UHHYV1eoUYXL5Rl29To4u3gDwcD99SWHaWyzqAB6mdmvO8blt9W3ox8XybFQ6bu536ywwaI0Tz9
 5AvuPav9DIveQKbpsE24Til+7Xm5x74sh8f64loO4HR4NU7i+SDwIhYPhc1TfcNKTEBlWBXRfwK
 r8ss+ijSmpHPrqOHEhTL1p9ZWOYqlGz1shsYrQwxZOSAzhK8qXYEr4dWJOvyKM6/Bmms16BPmxe
 M4u0RMzZAD6GhkjHywHvB5tTRtZGrFeoUjsqoEnGzUhNEVNtgC0M1WMmdi3NAQPU6GSS72VDDkn
 b8Gai1IhHQYvz4IZIvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX37LnXN37S+ke
 skcoQAxQttuIMy7DCh1C0CtUsE8LvB1BISjU7lC/sZWBbE2oe4Cp6sbUWoFANScy49fJi+s7lFT
 ShnGWTUFIhWcVT1z0S2C81+N8zyIeQg=
X-Proofpoint-GUID: hOIhF_SjsWzqdpxnl60SSSE2WGbnCj8x
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1bf7c1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=vZ5s7cKhAAAA:8
 a=QIxby0dbu0RsyiUX4OQA:9 a=WfmVMqrgnnUGLONijafx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

Define ALT_INSTR_MAX_LEN as 32, which is slightly more than the length
of the longest existing alternative, and enforce it at assembly time.

This allows to use fixed size buffers when alternatives are modified
before patching, which a subsequent patch needs.

Use it for alternative_dump() as well, and fix the loop guard so that
the last byte of a maximum-length alternative is not omitted from the
output.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/alternative.h | 6 +++++-
 arch/s390/kernel/alternative.c      | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/s390/include/asm/alternative.h b/arch/s390/include/asm/alternative.h
index 1c56480def9e..448397991b11 100644
--- a/arch/s390/include/asm/alternative.h
+++ b/arch/s390/include/asm/alternative.h
@@ -51,6 +51,8 @@
 					 ALT_TYPE_SPEC << ALT_TYPE_SHIFT	| \
 					 (facility) << ALT_DATA_SHIFT)
 
+#define ALT_INSTR_MAX_LEN		32
+
 #ifndef __ASSEMBLER__
 
 #include <linux/types.h>
@@ -122,7 +124,8 @@ static inline void apply_alternatives(struct alt_instr *start, struct alt_instr
 	"\t.byte " oldinstr_len "\n"		/* instruction len */	\
 	"\t.org . - (" oldinstr_len ") & 1\n"				\
 	"\t.org . - (" oldinstr_len ") + (" altinstr_len(num) ")\n"	\
-	"\t.org . - (" altinstr_len(num) ") + (" oldinstr_len ")\n"
+	"\t.org . - (" altinstr_len(num) ") + (" oldinstr_len ")\n"	\
+	"\t.org . + (" oldinstr_len " > " __stringify(ALT_INSTR_MAX_LEN) ")\n"
 
 #define ALTINSTR_REPLACEMENT(altinstr, num)	/* replacement */	\
 	b_altinstr(num)":\n\t" altinstr "\n" e_altinstr(num) ":\n"
@@ -199,6 +202,7 @@ static inline void apply_alternatives(struct alt_instr *start, struct alt_instr
 	.org	. - ( \orig_end - \orig_start ) & 1
 	.org	. - ( \orig_end - \orig_start ) + ( \alt_end - \alt_start )
 	.org	. - ( \alt_end - \alt_start ) + ( \orig_end - \orig_start )
+	.org	. + ((\orig_end - \orig_start) > ALT_INSTR_MAX_LEN)
 .endm
 
 /*
diff --git a/arch/s390/kernel/alternative.c b/arch/s390/kernel/alternative.c
index 8efd2165692b..8d1271abdaa1 100644
--- a/arch/s390/kernel/alternative.c
+++ b/arch/s390/kernel/alternative.c
@@ -35,14 +35,14 @@ static struct alt_debug __bootdata_preserved(alt_debug);
 
 static void alternative_dump(u8 *old, u8 *new, unsigned int len, unsigned int type, unsigned int data)
 {
-	char oinsn[33], ninsn[33];
+	char oinsn[2 * ALT_INSTR_MAX_LEN + 1], ninsn[2 * ALT_INSTR_MAX_LEN + 1];
 	unsigned long kptr;
 	unsigned int pos;
 
-	for (pos = 0; pos < len && 2 * pos < sizeof(oinsn) - 3; pos++)
+	for (pos = 0; pos < len && 2 * pos < sizeof(oinsn) - 2; pos++)
 		hex_byte_pack(&oinsn[2 * pos], old[pos]);
 	oinsn[2 * pos] = 0;
-	for (pos = 0; pos < len && 2 * pos < sizeof(ninsn) - 3; pos++)
+	for (pos = 0; pos < len && 2 * pos < sizeof(ninsn) - 2; pos++)
 		hex_byte_pack(&ninsn[2 * pos], new[pos]);
 	ninsn[2 * pos] = 0;
 	kptr = (unsigned long)__kernel_va(old);
-- 
2.53.0

