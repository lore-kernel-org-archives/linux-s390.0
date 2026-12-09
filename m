Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834484;
	b=Tz27HqrD++S2o0dRSVP3jxSHz4jUW/tfZyKc3KVIljJrvqwHIJFljkb4fCvePiyH6/+f
	 3I1evXGVArtiDyDjVUWyDGUe4vMJU45vfl8dJrcyG0bm4Rrz2CewN19K1eoY+yToy1Fev
	 ZpFjhJOJ0FzWgms/m2dEEyWFBcwVSZpjo1yUViHjStYNUAzWaIP0EscFd8AXuoTROSI+Y
	 bIsMuXlpMwkDiUf5KWW4XBQKknenrL6Q943lfTbR/BnIwGnxCUeGVj98Nkt3Gan8/QfYg
	 VPEUW7wEyb8OjAgaHywZ3gsFChuwoRox8D1nTSiw7qoBA0jyzqNjnKf1UgJuwyWHyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gf+rCrk3NOt8OTtj76vjmajUXZ7JZ7kGewvp586k+v4=;
	b=4l5iHxBg9HjW6jxKtc/gIXcXpsMG/MIbkAtPac+X9kE+53MEDClC1BiOBUcZSK8dTEIF
	 HWJ1wtpQzpJNatwS2omMDjjmM4aDRSbfro8Qp2vpUvEan6CS9ULSeBHihRtJgOzuiWHjA
	 9t0w5IG6fglCXdI28ZTyFP/NOa2xCvBn+3ae9zErw6lMGBjqifXQHipIRMdGqaLmHYXCl
	 11stpp79sZoT8OLP8JHC1Mov2kIl11u9AV+SsAOG0Ou2dILcfpKkkCwQrq8dNMaqhJgQM
	 txlHxYchIKb2fzkDR1HfHQs53gggwZRHgBZbjBamBxb0rcVrwCrJ5ihoTg1PAp5N8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=itn+X+bR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7B5606A69F
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 16:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7B5606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=itn+X+bR
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUJPk2219683
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gf+rCrk3NOt8OTtj7
	6vjmajUXZ7JZ7kGewvp586k+v4=; b=itn+X+bRiMniuYUi2esQf0Kweei2bzpoQ
	i5Dr24Y/nnzsR4ooD8Z6X2ksNXvsdR7A10xEzYXav79k9r2boFwcXZJghGei9h5s
	KxFaCUqflDMpqedFeT7Bk+wknGYEGQB8zzepsBfUs1hi/NLVdSv1Nl6lFBlxZPAv
	VgNBfR9VLh3PmpL/X1H7rgGSdI5R3Dbpo0IYjfHpe0EFDAptUPB/6UXVQFSObPRt
	Kew87aQdCDz1rVraoy+uBixUGes1ZHLhx0i6x4LZ1V2WJVIQcOrvJ59omS6/2FTx
	7pOC24NCntZtv182NNcUnKNCiOQGo5vHQKJ1kfn3PIA4OXR1jseeA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7sm6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:22 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GV0b23210613
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:21 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2863eh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:21 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9GfKcD4195028
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:41:20 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72C0F5805F;
	Wed,  9 Dec 2026 16:41:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5A3575805A;
	Wed,  9 Dec 2026 16:41:19 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 16:41:19 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH 3/3] s390: Use static call trampolines unconditionally
Date: Wed,  9 Dec 2026 17:41:14 +0100
Message-ID: <20261209164114.2978771-4-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4HTyRQ5ZA/ic
 +UjdKz0ncAw0N+bccDtAdMs8Xkw6aGQKcUpwduT1phoHE6jLsnoMJh9swdNIFqXeKdRkcWYzQaD
 L6yJUiW3YQg706eEocMY26R8CCTggoc/aTNCzhTW9JO6EXaSMzSzdgygTLsJW07/xxws1PeUCqf
 WV+X+of0mUVSd8PEWjJe0Hc6sbW2oWJf+mZ6FPx0Mk/GT7ZOCS/lmk+ma3PawExC50rc4JK7exC
 sCfY3llk2yWLgBtr2jdUp5BIKTvWCjSjW6AI0pf2EClHoJQw00vDFbMTicxYG4MdecQ7WPjAC6C
 N9sIAlmfs0Uahs+r4N1hERKX0/hapc/PqsTlExv37TMTQSr3cDRTzSCkSRkVTaM13TBNF2ikt7Q
 xoNyxEtrhf4+6jgQq9aS75YaRoe1tpSQRegud2c+yiTtpqP4YKmHEJbdcUhUfO+3Us1xA18UrLS
 aqsPTbkDwgRLJbg8SWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX/0VlbSWYgcPI
 /yr4sqdCUep52EruL7bKwLls0kBDhwuY5xFLurJX2aagIe1tMGyuJCN30q8WB5CGZYP+DQVSHe/
 B1X7T1rGDHKkWYeMp1l/x2dryXwjhR4=
X-Proofpoint-GUID: iFvgNDT4KokP27pFwDi0fD-4wiOkqRjP
X-Proofpoint-ORIG-GUID: iFvgNDT4KokP27pFwDi0fD-4wiOkqRjP
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1984b2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=D_zQECX7Q52xUq9jxJYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

Static call trampolines are currently only used when kCFI is enabled,
and always call the target indirectly via a literal.

Select HAVE_STATIC_CALL unconditionally and, on machines with the
sequential-instruction-fetching facility (facility 85), patch the
leading nop of the trampoline to a direct jg to the target during boot.
Without the facility the trampoline keeps calling the target indirectly
via a literal.

Changing the target does not require stop_machine(): without
facility 85 only the literal is updated, with facility 85 only the
displacement of jg.

Since jg is pc-relative, add an alternative type which adjusts the
displacement when copying the instruction.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig                   |  2 +-
 arch/s390/boot/alternative.c        | 16 +++++++-
 arch/s390/include/asm/alternative.h |  5 +++
 arch/s390/include/asm/static_call.h | 59 ++++++++++++++++++++++++++++-
 arch/s390/kernel/alternative.c      | 16 ++++++--
 arch/s390/kernel/static_call.c      | 22 +++++++----
 6 files changed, 106 insertions(+), 14 deletions(-)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 2cfd7e60e200..3a9e29439d6c 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -264,7 +264,7 @@ config S390
 	select HAVE_SETUP_PER_CPU_AREA
 	select HAVE_SOFTIRQ_ON_OWN_STACK
 	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
-	select HAVE_STATIC_CALL if CFI
+	select HAVE_STATIC_CALL
 	select HAVE_SYSCALL_TRACEPOINTS
 	select HAVE_VIRT_CPU_ACCOUNTING
 	select HAVE_VIRT_CPU_ACCOUNTING_IDLE
diff --git a/arch/s390/boot/alternative.c b/arch/s390/boot/alternative.c
index 77e8bad560c5..fd390abfcf5b 100644
--- a/arch/s390/boot/alternative.c
+++ b/arch/s390/boot/alternative.c
@@ -15,6 +15,10 @@ static void alt_debug_all(int type)
 		for (i = 0; i < ARRAY_SIZE(alt_debug.facilities); i++)
 			alt_debug.facilities[i] = -1UL;
 		break;
+	case ALT_TYPE_STATIC_CALL:
+		for (i = 0; i < ARRAY_SIZE(alt_debug.static_calls); i++)
+			alt_debug.static_calls[i] = -1UL;
+		break;
 	case ALT_TYPE_FEATURE:
 		for (i = 0; i < ARRAY_SIZE(alt_debug.mfeatures); i++)
 			alt_debug.mfeatures[i] = -1UL;
@@ -34,6 +38,12 @@ static void alt_debug_modify(int type, unsigned int nr, bool clear)
 		else
 			__set_facility(nr, alt_debug.facilities);
 		break;
+	case ALT_TYPE_STATIC_CALL:
+		if (clear)
+			__clear_facility(nr, alt_debug.static_calls);
+		else
+			__set_facility(nr, alt_debug.static_calls);
+		break;
 	case ALT_TYPE_FEATURE:
 		if (clear)
 			__clear_machine_feature(nr, alt_debug.mfeatures);
@@ -50,7 +60,9 @@ static char *alt_debug_parse(int type, char *str)
 	bool clear;
 	int i;
 
-	limit = type == ALT_TYPE_FACILITY ? MAX_FACILITY_BIT : MAX_MFEATURE_BIT;
+	limit = MAX_MFEATURE_BIT;
+	if (type == ALT_TYPE_FACILITY || type == ALT_TYPE_STATIC_CALL)
+		limit = MAX_FACILITY_BIT;
 	if (*str == ':') {
 		str++;
 	} else {
@@ -114,6 +126,7 @@ void alt_debug_setup(char *str)
 
 	if (!str) {
 		alt_debug_all(ALT_TYPE_FACILITY);
+		alt_debug_all(ALT_TYPE_STATIC_CALL);
 		alt_debug_all(ALT_TYPE_FEATURE);
 		alt_debug_all(ALT_TYPE_SPEC);
 		return;
@@ -125,6 +138,7 @@ void alt_debug_setup(char *str)
 		str = endp;
 		switch (type) {
 		case ALT_TYPE_FACILITY:
+		case ALT_TYPE_STATIC_CALL:
 		case ALT_TYPE_FEATURE:
 			str = alt_debug_parse(type, str);
 			break;
diff --git a/arch/s390/include/asm/alternative.h b/arch/s390/include/asm/alternative.h
index 448397991b11..37a69455e0bc 100644
--- a/arch/s390/include/asm/alternative.h
+++ b/arch/s390/include/asm/alternative.h
@@ -34,6 +34,7 @@
 #define ALT_TYPE_FACILITY	0
 #define ALT_TYPE_FEATURE	1
 #define ALT_TYPE_SPEC		2
+#define ALT_TYPE_STATIC_CALL	3
 
 #define ALT_DATA_SHIFT		0
 #define ALT_TYPE_SHIFT		20
@@ -51,6 +52,10 @@
 					 ALT_TYPE_SPEC << ALT_TYPE_SHIFT	| \
 					 (facility) << ALT_DATA_SHIFT)
 
+#define ALT_STATIC_CALL(facility)	(ALT_CTX_EARLY << ALT_CTX_SHIFT		| \
+					 ALT_TYPE_STATIC_CALL << ALT_TYPE_SHIFT	| \
+					 (facility) << ALT_DATA_SHIFT)
+
 #define ALT_INSTR_MAX_LEN		32
 
 #ifndef __ASSEMBLER__
diff --git a/arch/s390/include/asm/static_call.h b/arch/s390/include/asm/static_call.h
index 6e196cd18240..6484a58903ff 100644
--- a/arch/s390/include/asm/static_call.h
+++ b/arch/s390/include/asm/static_call.h
@@ -2,6 +2,43 @@
 #ifndef _ASM_S390_STATIC_CALL_H
 #define _ASM_S390_STATIC_CALL_H
 
+#include <linux/string.h>
+#include <linux/types.h>
+#include <asm/alternative.h>
+#include <asm/asm.h>
+
+/*
+ * The static call trampoline allows changing the call target without
+ * stopping all other CPUs. Modifying instructions while other CPUs execute
+ * them is only allowed with the sequential-instruction-fetching facility
+ * (facility 85). Therefore:
+ *
+ * Without facility 85 the trampoline stays in indirect form. If the static
+ * call target changes, only the .rodata literal holding the target address
+ * is overwritten.
+ *
+ * With facility 85 the leading brcl nop is patched at boot to a jg to the
+ * target, using the alternatives mechanism. The indirect code behind it is
+ * then never executed. jg is pc-relative, so a special alternative type
+ * adjusts its displacement while copying it. If the static call target
+ * changes, the displacement of jg is updated.
+ *
+ *   Indirect form:		      Direct form:
+ *
+ *   brcl  0,.	   <-- nop	      jg    <target>
+ *   lgrl  %r1,1f		      lgrl  %r1,1f	<-- never executed
+ *   br	   %r1			      br    %r1		<-- never executed
+ *
+ * With expolines br is an expoline thunk branch, which is patched back to
+ * a plain br if expolines are not in use:
+ *
+ *   Indirect form:		      Direct form:
+ *
+ *   brcl  0,.			      jg    <target>
+ *   lgrl  %r1,1f		      lgrl  %r1,1f
+ *   jg	   __s390_indirect_jump_r1    jg    __s390_indirect_jump_r1
+ */
+
 #ifdef CC_USING_EXPOLINE
 #define __STATIC_CALL_BR_EX_R1						\
 	"557:	jg	__s390_indirect_jump_r1\n"			\
@@ -14,13 +51,18 @@
 
 #define __ARCH_DEFINE_STATIC_CALL_TRAMP(name, target)			\
 	asm("	.pushsection .static_call.text, \"ax\"\n"		\
-	    "	.balign	4\n"						\
+	    "	.balign	8\n"						\
 	    "	.globl	" name "\n"					\
 	    name ":\n"							\
+	    ALTERNATIVE("	brcl	0,.",				\
+			"	jg	" target,			\
+			ALT_STATIC_CALL(85))				\
 	    "	lgrl	%r1,1f\n"					\
 	    __STATIC_CALL_BR_EX_R1					\
 	    "	.type	" name ", @function\n"				\
 	    "	.size	" name ", . - " name "\n"			\
+	    /* jg is patched at runtime - no kprobe */			\
+	    _ASM_NOKPROBE(name)						\
 	    "	.popsection\n"						\
 	    "	.pushsection .rodata, \"a\"\n"				\
 	    "	.balign	8\n"						\
@@ -36,4 +78,19 @@
 #define ARCH_DEFINE_STATIC_CALL_RET0_TRAMP(name)			\
 	ARCH_DEFINE_STATIC_CALL_TRAMP(name, __static_call_return0)
 
+struct insn_ril {
+	u16	opc;
+	s32	ri2;
+} __packed;
+
+static inline void static_call_alt_fixup(void *buffer, const void *new, u8 len, const void *old)
+{
+	struct insn_ril *insn = buffer;
+	const void *target;
+
+	memcpy(buffer, new, len);
+	target = new + (s64)insn->ri2 * 2;
+	insn->ri2 = (target - old) >> 1;
+}
+
 #endif /* _ASM_S390_STATIC_CALL_H */
diff --git a/arch/s390/kernel/alternative.c b/arch/s390/kernel/alternative.c
index 8d1271abdaa1..4fdfd353220b 100644
--- a/arch/s390/kernel/alternative.c
+++ b/arch/s390/kernel/alternative.c
@@ -14,6 +14,7 @@
 #include <asm/facility.h>
 #include <asm/sections.h>
 #include <asm/machine.h>
+#include <asm/static_call.h>
 
 #ifndef a_debug
 #define a_debug		pr_debug
@@ -27,6 +28,7 @@ unsigned long __bootdata_preserved(machine_features[1]);
 
 struct alt_debug {
 	unsigned long facilities[MAX_FACILITY_BIT / BITS_PER_LONG];
+	unsigned long static_calls[MAX_FACILITY_BIT / BITS_PER_LONG];
 	unsigned long mfeatures[MAX_MFEATURE_BIT / BITS_PER_LONG];
 	int spec;
 };
@@ -51,10 +53,10 @@ static void alternative_dump(u8 *old, u8 *new, unsigned int len, unsigned int ty
 
 void __apply_alternatives(struct alt_instr *start, struct alt_instr *end, unsigned int ctx)
 {
+	u8 *old, *new, buffer[ALT_INSTR_MAX_LEN];
 	struct alt_debug *d;
 	struct alt_instr *a;
 	bool debug, replace;
-	u8 *old, *new;
 
 #ifndef __DECOMPRESSOR
 	guard(mutex)(&text_mutex);
@@ -67,6 +69,8 @@ void __apply_alternatives(struct alt_instr *start, struct alt_instr *end, unsign
 	for (a = start; a < end; a++) {
 		if (!(a->ctx & ctx))
 			continue;
+		old = (u8 *)&a->instr_offset + a->instr_offset;
+		new = (u8 *)&a->repl_offset + a->repl_offset;
 		switch (a->type) {
 		case ALT_TYPE_FACILITY:
 			replace = test_facility(a->data);
@@ -80,14 +84,20 @@ void __apply_alternatives(struct alt_instr *start, struct alt_instr *end, unsign
 			replace = nobp_enabled();
 			debug = d->spec;
 			break;
+		case ALT_TYPE_STATIC_CALL:
+			replace = test_facility(a->data);
+			debug = __test_facility(a->data, d->static_calls);
+			if (replace) {
+				static_call_alt_fixup(buffer, new, a->instrlen, old);
+				new = buffer;
+			}
+			break;
 		default:
 			replace = false;
 			debug = false;
 		}
 		if (!replace)
 			continue;
-		old = (u8 *)&a->instr_offset + a->instr_offset;
-		new = (u8 *)&a->repl_offset + a->repl_offset;
 		if (debug)
 			alternative_dump(old, new, a->instrlen, a->type, a->data);
 		s390_kernel_write(old, new, a->instrlen);
diff --git a/arch/s390/kernel/static_call.c b/arch/s390/kernel/static_call.c
index eee3592def7b..f6298afdbe46 100644
--- a/arch/s390/kernel/static_call.c
+++ b/arch/s390/kernel/static_call.c
@@ -2,23 +2,29 @@
 
 #include <linux/text-patching.h>
 #include <linux/static_call.h>
+#include <linux/cpufeature.h>
 #include <linux/memory.h>
 #include <asm/uaccess.h>
 
-struct insn_ril {
-	u16	opc;
-	s32	ri2;
-} __packed;
-
 void arch_static_call_transform(void *site, void *tramp, void *func, bool tail)
 {
-	struct insn_ril *insn = tramp;
+	struct insn_ril insn, *lgrl;
 	void *literal;
 
 	guard(mutex)(&text_mutex);
-	literal = tramp + insn->ri2 * 2;
 	if (!func)
 		func = __static_call_return0;
-	s390_kernel_write(literal, &func, sizeof(func));
+	if (!cpu_has_seq_insn()) {
+		/* lgrl follows brcl nop, its operand locates the literal. */
+		lgrl = tramp + sizeof(struct insn_ril);
+		literal = (void *)lgrl + (s64)lgrl->ri2 * 2;
+		s390_kernel_write(literal, &func, sizeof(func));
+	} else {
+		/* jg is within an aligned doubleword: atomic update. */
+		insn = *(struct insn_ril *)tramp;
+		insn.ri2 = ((char *)func - (char *)tramp) >> 1;
+		s390_kernel_write(tramp, &insn, sizeof(insn));
+	}
+	text_poke_sync();
 }
 EXPORT_SYMBOL_GPL(arch_static_call_transform);
-- 
2.53.0

