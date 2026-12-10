Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923664;
	b=i15jhP+Fcq6+TmIflq0D9uytIehdfDeUwPZjAxzgnPj00H8jXd1m/qJ0k0L/fYfocwJL
	 8Td87kxRLpeU0WQKefCoQqqZj9d6PRgvAaF0ccSTcLMGL/lufghzyYXCvcoZz4wLdFRjO
	 fMjhbg15zVE5XWLosbOq5zhdc2lvpvbF7NY1bIeJONcZxhI5RfD0prDBcAEplwTbaFiP3
	 Toj/XHEizlexAL0ZcV5GY3LgKgCzfU9oZGpgADzNrtOwNpE4VrM0/jKu8sInEw2rFu9uy
	 vwHH6olIp5JSjiMyG4zkKXWMx2D8AOR8gERAJedcS6ryCZ2zp7n7aNzwR4vS8M+qqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o8pNOICoCCUWh/sUZpGlt03NqLD35DZOLEt7Gy7yi9I=;
	b=Lq6yaEtEmCnvNEMekfRpXlAFawHooci9ZA7BDeYxjsvbcgFoj0bu5+doOmMkJEjPP1+V
	 /QnioueUOWNeEz99u6DKP3YdHqOIOxnNZOVuBPWqofraYLyunbg27r7yU9SF5LIYMPpD4
	 d16RM1IVvJSY0rVkqM6hddOQzxVwddRpGVHwL8zKOhlAyHZmt8Nv9nB8PMaSu/yiOc1e/
	 eOor0jm/b+hlTqS7S/mGrNSCphtWcIz23umdHic3Xj5cEIAlIjDovupoZpX3gHY0V7RH6
	 YXmT0nPMiP+r2n/+NOx5xWLgbBjasrqKnBh1VL4m1WPAG70Sa9nLLLZj4zr2JH9KXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dHLKEY4o;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC74606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dHLKEY4o
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADFMaH3495358
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=o8pNOICoCCUWh/sUZ
	pGlt03NqLD35DZOLEt7Gy7yi9I=; b=dHLKEY4orsy1l3U5ReAMSr/NFILoiFYbw
	TZe9AFUS8V/z945eYHDVEGarIz66+ECH3+3ngFidNnfXv1EglMIIxR0hm+CJId0e
	fSqRgXvpf8ZqgMypso5OYtsLMys/9YHe6zkcPNMZXUME/jZ7N+dk9ZP3gBjiRT1h
	vdp/wvw1NneEdTGZ+RisJCmP1FCB2+gZSS0bBZH5jnaLu1EXcOueGUbHyBw7TD8D
	KVoMwYxf3LgFZxyqAHZZb3RDoGENgdQtiNyeBZIqOx/kOQ3IYAX1DXngkcgLjTdD
	KgPwQGWyCBUF7nr0Zf0kQWsSbTG7d6NakHlVvN3CTQwx1dbjIwJRw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qq24f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:42 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGB73w655957
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:42 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84ra19-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAHRdFO19202586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:27:39 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9119058054;
	Thu, 10 Dec 2026 17:27:39 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 446415805A;
	Thu, 10 Dec 2026 17:27:38 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 17:27:38 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH v2 1/2] s390/alternative: Define ALT_INSTR_MAX_LEN
Date: Thu, 10 Dec 2026 18:27:34 +0100
Message-ID: <20261210172735.355391-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210172735.355391-1-hca@linux.ibm.com>
References: <20261210172735.355391-1-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: EfyYQp5HPsrn6CTcioFgQT0KRVotnFdH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX6gK7/MOFgJS9
 WURsDpthKjdT4WrKO7TjdDTej3Wnescrc1X4AuWReLeAss9zDEiwU1kZZKvTMkk9osf5T0g5gDJ
 CnMtNvuzgMpvC3N60jnb27eyZTn1ZWpawlUiqjIY0nQIYN2E3gl+DnN0IR6qM1aZq8DQ/vP5nMJ
 5aR1RCMS9gVwT0ItKlMuJB6fMR/V1KEVW+MOgXthdckk8+7MM2J9Nto8epko6gJRr4IzYDKB3y8
 89qRHv8qRJF9TKrM9Fvo+6fddk5tUwqBh45NUk5Ku2bI3tzohKJrgMRkB2wd5EKaG48hXrM+zD7
 jpHWBkNLTvAPOShuI7GiPlbRajV7OQdnyxxLJNP/z1ZpNhLDNdJjRNkbFNAbEGfN1VNuJWn53Eh
 rFxIJ8d/jr8zVxFkgkOT5KpAjZCj8VOKQYP3E+9BdtlwR4RaJTpayqKbmBLfqwrVHKfsWxmEGvf
 4M0ecj8c8N2/p0evaUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfXymtncprMp12s
 dWqsIMaLlGegjCL7rgLzyXreVt3Ec3/fE06PjCRWe82fdNi3SOmFreTLAwXVtRPY7BrfYeZoCBn
 kNJC801zbezx2itwALmywAgqhitINPk=
X-Proofpoint-GUID: EfyYQp5HPsrn6CTcioFgQT0KRVotnFdH
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ae10e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=vZ5s7cKhAAAA:8
 a=QIxby0dbu0RsyiUX4OQA:9 a=WfmVMqrgnnUGLONijafx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100067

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

