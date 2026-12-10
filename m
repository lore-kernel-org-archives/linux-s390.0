Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923665;
	b=kix0JYtre+tPHejphMbyTvjyIDGFTsDgPYCu7nqCwaMKcbg/Zbi7H6EM45MdS1TVjdKi
	 LEwl0mNtrQalL1KFcVXwXgMha++nNdZqnggu+X+3mLeguEbuuxxxRmlLa9IExroqJk91J
	 oTrHSMsuJfp5MKg/lZ6PpE3oOIPjgokSkXsmkPyyoh9ZW33ULlb0uSHhA1YgMVx5c3NMD
	 q6yJvGEMlupD+bnCWf8e1RE6nTxJbxAr/x90Lr/xFoOwKtJwap9loBqioPL1l/9nns6Ew
	 KQosIOPxWORXH89r4sakNxtGey4Kz5SMWxc2cbdO+T6VmSY9DDTRAz4cf+4/XVoyXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923665;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AKVlwj0UiSjvzg7tcm1QJ0vHUDfTzKwIjjgTmazJmj0=;
	b=VOfOiFkW5n3n3i8SA8oc3/qIVMDV0AUIzw7hfmOphPGm9c5kDdpZvucUD+Rb3qUS8sDL
	 Nde28W32ZU1wD3bLfFy7/klfTzo6R1WcbYTpIa4UMoQ7IWIsHA+xfX60gtk3uWFH713jW
	 vTaEQUB/Dn3abmwR/PbDyG4jfC3/s+vsig/kl/X4CmZYrxa9OMIe0+/e3d3aSyF9ZyPHR
	 htdg1KYcPhmwGUm1J0dbNGzrDj12cc7E3VyhWyo1eZyBbEVBZIK0HYAoESAYFTWvNGzRI
	 GCLagRp80tHe74CPRGWzQ3g9IuNbOonIFJVPcdhlET/QQzf9gsBLTlV9Gyq/ioHR/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XS5X78Yn;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F390606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F390606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XS5X78Yn
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHE9xU073578
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=AKVlwj0UiSjvzg7tc
	m1QJ0vHUDfTzKwIjjgTmazJmj0=; b=XS5X78Ynu/R0EhgkN0HkACis8PxHp1ECB
	FS7tNcwzN7ttHNkDhMaNzLNFvz8yEgKTzLVaH3fEI1BxQ9ekXNteXZbNxJYLuYtz
	bCCgXzRXZx385YjHgLWdiuQYPxOQTVaBnYplyMmiIXhFmTP1zXSKK42Y4Eu8LN2F
	x0PxnoelMpSUW1sawURveOObFZd6mRJ+PPeav4drdugq3v9jv3hIlcxiGSVNzZYe
	GBxn+rmZ2cM6TX2L/4ka4+zlLW5GTgRQEw+hLiHbB/LdRXu9kYJTM03mHDQOtyhG
	9wcIwF6fk88vovDbwbWV7qjBWmfgZ2SD1AXeuqf/yQvcsRLYqCdgw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43jqbd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAF59DK2876931
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:43 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxhgwb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:43 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAHRffM53608898
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:27:41 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 416E15805A;
	Thu, 10 Dec 2026 17:27:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEEE458054;
	Thu, 10 Dec 2026 17:27:39 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 17:27:39 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH v2 2/2] s390: Use static call trampolines unconditionally
Date: Thu, 10 Dec 2026 18:27:35 +0100
Message-ID: <20261210172735.355391-3-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX+0oSuxdYP6Lx
 IT/iGnDc2vceXcUnaae7yq7RJS7uw/midxKi1TstC+kHHD7M6nXc9tYQJuwY7H9bcKsD8Di97NK
 kpiVEHOEj/n85q9/ASpkpGEzz11VMOgpkyNOLX7UZIuGORR/ssK8hp4GZyzLDbUmKSLK9DaBVfT
 roNC5q0R3gy1VQ0wXTdwJ3m1FqRosF4FMJSZHD29MlVbVyVee0HjtHA5ImQrp9nnP/R49QC8MhH
 Yz9z78GV62JkseqkEE6Gwiapop+Gq1yc14IlMYtNiZ2gOri7Lvt/bl9WVpq8ifUZ8Yp6L77RWrX
 DaqySdjt7UGxgHam0y1LHzZCN/SozvEcteEtTVXAP3EqsvT3YpsDEnU0jwqzxy1N3xUBkgq7Nbv
 tBIfFeKMdQKTUctRBo8uQL66SlOun2PulvSeVFMNnXeWzl4aTF/h70/2Kq8DoHtvL0aVft71jG0
 oAjuUaJAPrk7POhjIcQ==
X-Proofpoint-GUID: 882z1rr3cO2mDWIv-snCgw2WxOudoGt4
X-Proofpoint-ORIG-GUID: 882z1rr3cO2mDWIv-snCgw2WxOudoGt4
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1ae110 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=n3medS-Ynv8zG1h1If0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfXxcUisxRCyYEc
 2AjOHfBxDGL7FiOEQQmUlz2P8ZSG+cLNrP8fyekx7ep3PSQpxDrndIg76UhZNl8UbJXZZGq/Yak
 TIaK9mV0m2KUhaHY5tUkf9iAozZ/Wbo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067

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

A kprobe on the jg instruction within the trampoline executes a copy
of the instruction with the displacement taken when the probe was
registered. Changing the static call target afterwards would leave the
probe branching to the old target. Add the .static_call.text sections
of the kernel and of modules to the kprobes blacklist to prevent this.

Without thunk-extern the expoline thunks generated by the compiler are
not available to modules. Therefore let the trampoline contain its own
thunk in that case instead of branching to __s390_indirect_jump_r1.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig                   |  2 +-
 arch/s390/boot/alternative.c        | 16 ++++-
 arch/s390/include/asm/alternative.h |  5 ++
 arch/s390/include/asm/module.h      |  4 ++
 arch/s390/include/asm/sections.h    |  1 +
 arch/s390/include/asm/static_call.h | 90 +++++++++++++++++++++++++++--
 arch/s390/kernel/alternative.c      | 16 ++++-
 arch/s390/kernel/kprobes.c          | 23 ++++++++
 arch/s390/kernel/module.c           |  5 ++
 arch/s390/kernel/static_call.c      | 31 +++++++---
 10 files changed, 173 insertions(+), 20 deletions(-)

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
diff --git a/arch/s390/include/asm/module.h b/arch/s390/include/asm/module.h
index 916ab59e458a..263adca88f9a 100644
--- a/arch/s390/include/asm/module.h
+++ b/arch/s390/include/asm/module.h
@@ -36,6 +36,10 @@ struct mod_arch_specific {
 	/* Next unused ftrace hotpatch trampoline slot. */
 	struct ftrace_hotpatch_trampoline *next_trampoline;
 #endif /* CONFIG_FUNCTION_TRACER */
+	/* Start of static call trampoline section. */
+	void *static_call_text_start;
+	/* End of static call trampoline section. */
+	void *static_call_text_end;
 };
 
 static inline const Elf_Shdr *find_section(const Elf_Ehdr *hdr,
diff --git a/arch/s390/include/asm/sections.h b/arch/s390/include/asm/sections.h
index 0486e6ef62bf..97ac48ce40fa 100644
--- a/arch/s390/include/asm/sections.h
+++ b/arch/s390/include/asm/sections.h
@@ -25,5 +25,6 @@
 
 extern char *__samode31, *__eamode31;
 extern char *__stext_amode31, *__etext_amode31;
+extern char __static_call_text_start[], __static_call_text_end[];
 
 #endif
diff --git a/arch/s390/include/asm/static_call.h b/arch/s390/include/asm/static_call.h
index 6e196cd18240..75f0802805a2 100644
--- a/arch/s390/include/asm/static_call.h
+++ b/arch/s390/include/asm/static_call.h
@@ -2,21 +2,84 @@
 #ifndef _ASM_S390_STATIC_CALL_H
 #define _ASM_S390_STATIC_CALL_H
 
+#include <linux/string.h>
+#include <linux/types.h>
+#include <asm/alternative.h>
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
+
+#ifdef CONFIG_EXPOLINE_EXTERN
+
 #define __STATIC_CALL_BR_EX_R1						\
 	"557:	jg	__s390_indirect_jump_r1\n"			\
 	"	.pushsection .s390_indirect_branches,\"a\",@progbits\n"	\
 	"	.long	557b-.\n"					\
 	"	.popsection\n"
-#else
-#define __STATIC_CALL_BR_EX_R1	"	br	%r1\n"
-#endif
+
+#else /* CONFIG_EXPOLINE_EXTERN */
+
+/*
+ * Without thunk-extern the compiler generated thunks are not available
+ * to modules. Use a local thunk which is part of the trampoline.
+ */
+#define __STATIC_CALL_BR_EX_R1						\
+	"557:	jg	2f\n"						\
+	"	.pushsection .s390_indirect_branches,\"a\",@progbits\n"	\
+	"	.long	557b-.\n"					\
+	"	.popsection\n"						\
+	"2:	exrl	0,3f\n"						\
+	"	j	.\n"						\
+	"3:	br	%r1\n"
+
+#endif /* CONFIG_EXPOLINE_EXTERN */
+
+#else /* CC_USING_EXPOLINE */
+
+#define __STATIC_CALL_BR_EX_R1			\
+	"	br	%r1\n"
+
+#endif /* CC_USING_EXPOLINE */
 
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
@@ -27,8 +90,8 @@
 	    "1:	.quad	" target "\n"					\
 	    "	.popsection\n")
 
-#define ARCH_DEFINE_STATIC_CALL_TRAMP(name, func)			\
-	__ARCH_DEFINE_STATIC_CALL_TRAMP(STATIC_CALL_TRAMP_STR(name), #func)
+#define ARCH_DEFINE_STATIC_CALL_TRAMP(name, target)			\
+	__ARCH_DEFINE_STATIC_CALL_TRAMP(STATIC_CALL_TRAMP_STR(name), #target)
 
 #define ARCH_DEFINE_STATIC_CALL_NULL_TRAMP(name)			\
 	ARCH_DEFINE_STATIC_CALL_TRAMP(name, __static_call_return0)
@@ -36,4 +99,19 @@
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
index 8d1271abdaa1..1208cf3e4024 100644
--- a/arch/s390/kernel/alternative.c
+++ b/arch/s390/kernel/alternative.c
@@ -14,6 +14,7 @@
 #include <asm/facility.h>
 #include <asm/sections.h>
 #include <asm/machine.h>
+#include <asm/static_call.h>
 
 #ifndef a_debug
 #define a_debug		pr_debug
@@ -28,6 +29,7 @@ unsigned long __bootdata_preserved(machine_features[1]);
 struct alt_debug {
 	unsigned long facilities[MAX_FACILITY_BIT / BITS_PER_LONG];
 	unsigned long mfeatures[MAX_MFEATURE_BIT / BITS_PER_LONG];
+	unsigned long static_calls[MAX_FACILITY_BIT / BITS_PER_LONG];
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
diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index 9bfff628c9bf..7d7cf8d07e89 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -498,6 +498,29 @@ int __init arch_init_kprobes(void)
 	return 0;
 }
 
+static __always_inline bool within(unsigned long addr, const void *start, const void *end)
+{
+	return addr >= (unsigned long)start && addr < (unsigned long)end;
+}
+
+bool arch_within_kprobe_blacklist(unsigned long addr)
+{
+	struct module *mod;
+
+	if (within(addr, __kprobes_text_start, __kprobes_text_end))
+		return true;
+	if (within(addr, __static_call_text_start, __static_call_text_end))
+		return true;
+	if (!IS_ENABLED(CONFIG_MODULES))
+		return false;
+	guard(rcu)();
+	mod = __module_text_address(addr);
+	if (!mod)
+		return false;
+	return within(addr, mod->arch.static_call_text_start, mod->arch.static_call_text_end);
+}
+NOKPROBE_SYMBOL(arch_within_kprobe_blacklist);
+
 int __init arch_populate_kprobe_blacklist(void)
 {
 	return kprobe_add_area_blacklist((unsigned long)__irqentry_text_start,
diff --git a/arch/s390/kernel/module.c b/arch/s390/kernel/module.c
index 8538d8b53a32..c5d86a251e44 100644
--- a/arch/s390/kernel/module.c
+++ b/arch/s390/kernel/module.c
@@ -522,6 +522,11 @@ int module_finalize(const Elf_Ehdr *hdr,
 		aseg = (void *) s->sh_addr;
 		secname = secstrings + s->sh_name;
 
+		if (!strcmp(".static_call.text", secname)) {
+			me->arch.static_call_text_start = aseg;
+			me->arch.static_call_text_end = aseg + s->sh_size;
+		}
+
 		if (!strcmp(".altinstructions", secname))
 			/* patch .altinstructions */
 			apply_alternatives(aseg, aseg + s->sh_size);
diff --git a/arch/s390/kernel/static_call.c b/arch/s390/kernel/static_call.c
index eee3592def7b..c6e5ca2866b5 100644
--- a/arch/s390/kernel/static_call.c
+++ b/arch/s390/kernel/static_call.c
@@ -2,23 +2,36 @@
 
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
+	s32 ri2;
 
-	guard(mutex)(&text_mutex);
-	literal = tramp + insn->ri2 * 2;
 	if (!func)
 		func = __static_call_return0;
-	s390_kernel_write(literal, &func, sizeof(func));
+	scoped_guard(mutex, &text_mutex) {
+		if (!cpu_has_seq_insn()) {
+			/* lgrl follows brcl nop, its operand locates the literal. */
+			lgrl = tramp + sizeof(struct insn_ril);
+			literal = (void *)lgrl + (s64)lgrl->ri2 * 2;
+			if (*(void **)literal == func)
+				return;
+			s390_kernel_write(literal, &func, sizeof(func));
+		} else {
+			/* jg is within an aligned doubleword: atomic update. */
+			insn = *(struct insn_ril *)tramp;
+			ri2 = (func - tramp) >> 1;
+			if (insn.ri2 == ri2)
+				return;
+			insn.ri2 = ri2;
+			s390_kernel_write(tramp, &insn, sizeof(insn));
+		}
+	}
+	text_poke_sync();
 }
 EXPORT_SYMBOL_GPL(arch_static_call_transform);
-- 
2.53.0

