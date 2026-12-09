Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834482;
	b=zbbsWMwUODtgdJepzkEHj14W0ViyOpG7N01C7AFMPcrgWlH1xgAA3dMWqZsoBFZz8SXH
	 rwnfpJm4kZJuntThfqKifBXS6dRZ0ng4wQPZgdy5+zDW0+s2HV1aQP1ITuMflDG3WStRl
	 G1fkW6nNzPQugmzEL3xbbcspMB80wXV7KzUpWk/b9qZPxoQzHIO72ExJTVF1reF0B12s9
	 XtuKtfloYAH16ZAlfOCaURAtiB/VXleOpKRnQ3qPm1FNy+uqLhsZnmHKwI4au2HnS7V24
	 zznQGu/TiyqzLxvKWPHhTjN0ZstLNcd0L1TDKwwXtEIm+x6ENhc65XqkA5utVi8Xcnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GZjYhsAU6f3wMeH4km4awFEh+bqcx110U/rqreFuvG0=;
	b=lDC0iuqDhIdvzSaBXBtZg6eOFCYKFMRi+xrC0gBfVh0ioMucUVuQOxWh/hcRVrXA/sRx
	 gk6zRVF7T1nCEiZRw/8HzCmsnDsdB0QhE2AasZTFjFs0RO3Rr/4E/s4T5MPyQU/rLlMd3
	 C199mG8HdZgHtyIkdJNmD03zi0DFfFjoox0NPDnyWQmTH6DTvIRr0hzkRP0DiKMQLaKLa
	 X9k2Jez528SDIOqcx3RLK/iycqyIhTNgwDaEbr2B0/SLU25q3qZhutk8kgEfPYM2NIkM2
	 qwbs3gftw2batGzFfAEj8z2MlXuOFolIXnP1ZWA54b501Re4kzmEKpSxgYVpZqOIlSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=agsXcrBR;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20621606A32F
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 16:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20621606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=agsXcrBR
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AU9xj1844339
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GZjYhsAU6f3wMeH4k
	m4awFEh+bqcx110U/rqreFuvG0=; b=agsXcrBRLc+3l67YDWmDSBmQhhqJUepIM
	yCsKuZTM5tpnu2tpe0QhHu7+WiBYL3dpuEBkDzQG5g8Nf38TWxSRhWfqUpLt8+/F
	RsJJdv+vpMEvjNA5MxDqlYXcTde2YgYay9Oc4YWR4HGbrYBPwh1meTCr61HrJpoj
	E+yy706XsD4f8zU+eCQypj0kbOlobMexWfHOZvl6yoQjZlsdJJsalkFs8C3fVnAC
	7/15VxTo/xnKRprE3xTIX0/Ph7aZLBO96VGyx+H7xE5Q5VqSkS0Lyu+LyOI2K6Zs
	hTdQWqCixhUwwjHXsOPuvRJeLdwfJz7JlSUrfrtrgoqYVELMzKrDA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qvmhb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GYVhC1052832
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:20 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6a4yq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9GfJYt16450122
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:41:19 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1931C5805F;
	Wed,  9 Dec 2026 16:41:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 007925805A;
	Wed,  9 Dec 2026 16:41:18 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 16:41:17 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH 2/3] s390/alternative: Define ALT_INSTR_MAX_LEN
Date: Wed,  9 Dec 2026 17:41:13 +0100
Message-ID: <20261209164114.2978771-3-hca@linux.ibm.com>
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
X-Proofpoint-GUID: tMKvUEy7FVsCNaaAkAuPPSLpQzIwcAx1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX7aAHGKR2ElVy
 w6gKeIzew1sc/U8542p++8FhCoHPFGiYbOxlHEDAwcUwfJ2L/iwYTAErM2MAFQK2zG81VQLWQUg
 HghGwrMDkzn0zcXDt/WFTgi0XysjtywQtK+qTlo43vhfOhOraobIspQRNlB6eTjCFEvyPhq0fgJ
 LVEZID3l8aNLWFWexc0zJVGWyM2qNGSaXlMs4lz+1dI3nsn9+aFd/ZyGNwnBIcQCb/yLT6yAroc
 LRrZECPy+qlur5msbQRj0QAJf26b+snEFNM2+jetfskON7lJqSQQPTAWATwOnY2AicPH/p77FJX
 pn3M3lMIFy/rNOEgOyBEIsY4NbrkftbMsj0yK6WN+kN11vENoVLirLl1k6EqxVIf4VysL/E+psL
 wilWMbBXq3JUVjT+ElrEqHzxvQVF2gwD7uvdvwwR0q6RlV7fdHGAhUHA6I+LMW3yXfj/pmiSDAM
 YEU13+96rqLhX5NUWdA==
X-Proofpoint-ORIG-GUID: tMKvUEy7FVsCNaaAkAuPPSLpQzIwcAx1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX+++TzewuP59L
 pdEaVY5umHms54cH3+DnqCTthBseAnfpfss1BZFM3esMsfXQhOtNwkrvYhGWwXNMw2MhoWib77M
 8TfAik+tFwr7QQ5We1eTbCW5srS2VsM=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1984b1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=vZ5s7cKhAAAA:8
 a=QIxby0dbu0RsyiUX4OQA:9 a=WfmVMqrgnnUGLONijafx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

Define ALT_INSTR_MAX_LEN as 32, which is slightly more than the length of
the longest existing alternative, and enforce it at assembly time.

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

