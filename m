Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921707;
	b=URljsoGtEmm9jgxjAp3Ssvg1VMLyxFwhpNaQ/wr2NruIzndtrlDfyuBlxViYU/QbyesL
	 elmRGkmoMhxfhdDsfo4nmp6NkfNfXMbcf1VGW1CYJEyqQn/uODBgRmKArF2rsHFaM54ZI
	 QEYAZwYvVRaxSx/rasxi7Z5MUB8p1WE01JKdImDJBa54dFvaEzPtTHZl7FtdkEP9Ho8Da
	 GqJPIs4hpuprqwvezNjk+HOAU50V79RJSOVFBdUbb7kh0QLIZnbOxctsl+1/vfLXidz7C
	 RvSw6CdUfijeo7ntlMHH+byjOPC4XxhIUlKXNagq3ZZZRaN1bxIDvHRIEK2z6/ib8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+X7Crgz6maCkwtk6Vj1KgPIas1pZp/JjDu9OgMZ+IGI=;
	b=PXioInno/lCqsvqibJAgUe4alXdD50WgfnJ27ciju/9rsaFmYhCK+M1xcrG0/189nGlE
	 LQIB31BKI8Nup9iWcHIWrdgpn7zJVQhJiPZLd1n3UQ/vSd52YAI9jL3u9BPxTud88YFHI
	 oJba94kaLFgjjV6+Ib4CpXdIvUvz+G2yIxSJcGyr87wSSiNvxLucrJ0alizLfNW7fGd0D
	 /CPEo+2VEiZseIw6uL5E5Clgp7cYTNgxZzceKSma3dKHdmu3HWSZs4ov2iwKqJLWUZXBJ
	 R/qyPyGlQ4WPIjJ109szRqbeJ0mscqpKXzrv1DV9Rh9V22CBhFp1p2zBSrR753UnxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YWeUreDk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4305C606A31D;
	Thu, 10 Dec 2026 16:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4305C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YWeUreDk
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE2uW92219604;
	Thu, 10 Dec 2026 16:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+X7Crgz6maCkwtk6V
	j1KgPIas1pZp/JjDu9OgMZ+IGI=; b=YWeUreDk1pRif0VVZ+rF9ua5r0+GidxWV
	57RpZNF3pOLbFdwi8uECw8BgT7S4neZ2ILYASwMY7r23BRf5H3jt6asfdrDNEU8C
	26/mf8CYr1p7UjKVAqekHBvCMV5uPAgkLSAEFQ2M2OheRQIb5f/5XOcicSX0f8jo
	VZ3dcbh8hotNT13ZH9ZvAxbHIGrZiRz+329NLBjLvQ1xVGSYDB4lGE2Lj7iM25qW
	oBync26qSvjX6trtI/NfUf2/AU1XOtUdERuc8ULs4UFaeU0AvD7yTP7tCSPphaBZ
	Ul2QHlFYs4Po+fxvDqY9nmRQ2kDjhj1URruwYVjYWgNoq4gi+01vA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y6kh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEE2XT146039;
	Thu, 10 Dec 2026 16:54:52 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj1fps-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:52 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsoHp43188550
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:50 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 19D595805D;
	Thu, 10 Dec 2026 16:54:50 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F371958056;
	Thu, 10 Dec 2026 16:54:46 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:46 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>, Josh Poimboeuf <jpoimboe@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: Jens Remus <jremus@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        Dylan Hatch <dylanbhatch@google.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>, Weinan Liu <wnliu@google.com>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Arnd Bergmann <arnd@arndb.de>, Indu Bhagat <ibhagatgnu@gmail.com>
Subject: [RFC PATCH v1 07/10] s390: unwind_user: Support Minimal DWARF CFI user unwinding
Date: Thu, 10 Dec 2026 17:54:28 +0100
Message-ID: <20261210165420.4052566-19-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165420.4052566-12-jremus@linux.ibm.com>
References: <20261210165420.4052566-12-jremus@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX8tWbRw0rWB08
 32FcSSW2Q0Q2WokGLUUWVx7BnLJAsy3Wv2vusrD1xxsBz8IKk+Hzbc00hYcsNB6SBWGxuBZBuav
 jUUv56WpHicGZKPun9lVpOi26atIXMDchbL5fhU1lHrwROgAxkHk7bU4YiyIBEbLJcV6hIHJhDI
 UpDCb4485Mzz7Qa4bz8rGEvU7MOXGaR/4Tr+uJmhen0MMEJ/bKetXsIoEydFV2u7/HEStJo1Ko6
 yIs75BlMfi72e39MWuerJK4VSpVvNJOEeUBNus8OuugUCgTVxReo0KqRAUrZ8sXsat8QV0Zqt41
 8+lJaAlliAQ8lo80W/UHbrAChl3Pgll9WkhBfm9AUusntbFlTtMvosrJ62m9a/uc6sV3gLFdxTl
 EYByh2PojW+y9GsLPYpX1afecJCVoCRUdsJOx3W8bOkkVddOvGdET6+dh9HLR4sL9gEquOsGOSL
 sWS1QBPNChb1dQq5biQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXzVgnAMd5bNdU
 xwxet6t9B7utaKCu8+lvqABEiueMIbQoSv2QGnnsFG0R0hdmtCt68HWjCId3wwasNlusBY1wdBV
 4bhoQMGCC6KkiodGSa6yh5y0bhiZ7dY=
X-Proofpoint-GUID: AXLH7zKPwC2_9iVpqWH2wyb8DG3ZsBMr
X-Proofpoint-ORIG-GUID: gPkC8SCyJ-UCZp5QSlYb7Dws9nFPaeTx
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ad95d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=OgwASOxWd6n60lg3RQ4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

Select HAVE_UNWIND_USER_CFI and provide the s390 hooks required by the
generic DWARF CFI based user space unwinder:

- unwind_user_word_size(): Always 8.  s390 has no 32-bit compat support.

- unwind_user_cfi_arch(): The ABI defines the CFA as caller's SP plus
  160 bytes (size of the caller-provided register save area).  Compilers
  emit no rule for SP (r15).  Use r15 as designated SP, r11 as preferred
  FP, r14 as designated RA, and an SP value offset of -160 from the CFA.

- ARCH_UNWIND_USER_REGS: Provide all GPRs and FPRs as register state of
  the interrupted context.  SP (r15), preferred FP (r11), and RA (r14)
  alias their GPR.  This allows to resolve register rules and a CFA based
  on any GPR, which GCC emits for stack clash protection, and register
  rules for FPRs, as GCC saves call-saved GPRs in FPRs in leaf functions.

- unwind_user_init_regs(): Copy the GPRs and FPRs of the interrupted
  context.  This also provides r15 as SP, r11 as FP, and r14 as RA.  The
  FPRs are the high half of the corresponding vector registers, which
  requires saving the user FPU state.  HAVE_UNWIND_USER_FP is not
  selected, but CFI may define the CFA relative to r11 as preferred FP.

- unwind_user_get_reg(): Resolve DW_CFA_register rules from the register
  state.  Support GPRs (DWARF registers 0..15) and FPRs (16..31).  DWARF
  FPR numbers are not in hardware order, so convert them.

Implement unwind_user_sigreturn() to unwind signal frames.  A signal
frame is recognized by the IP pointing at "svc __NR_sigreturn" or
"svc __NR_rt_sigreturn" and not by a vDSO symbol address.  That also
covers SA_RESTORER stubs in user space.  The interrupted PSW address
as IP and the GPRs, including r15 as SP, r11 as preferred FP, and r14
as RA, as well as the FPRs are taken from the _sigregs in the signal
frame.  The IP and SP alignment is validated, as is the saved IP.
Unless on the alternate signal stack, the saved SP must not be below
the signal frame.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 arch/s390/Kconfig                         |   1 +
 arch/s390/include/asm/unwind_user.h       | 132 ++++++++++++++++++++++
 arch/s390/include/asm/unwind_user_types.h |  26 +++++
 arch/s390/kernel/signal.c                 |  78 +++++++++++++
 4 files changed, 237 insertions(+)
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7138d923d86f..e5c4ca498be2 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -257,6 +257,7 @@ config S390
 	select HAVE_SOFTIRQ_ON_OWN_STACK
 	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI
 	select HAVE_VIRT_CPU_ACCOUNTING
 	select HAVE_VIRT_CPU_ACCOUNTING_IDLE
 	select HOTPLUG_SMT
diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
new file mode 100644
index 000000000000..d861226cc88d
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user.h
@@ -0,0 +1,132 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_H
+#define _ASM_S390_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/array_size.h>
+#include <linux/build_bug.h>
+#include <linux/errno.h>
+#include <linux/sched.h>
+#include <linux/sched/task_stack.h>
+#include <linux/stddef.h>
+#include <linux/string.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/fpu.h>
+#include <asm/ptrace.h>
+
+static_assert(offsetof(struct unwind_user_regs, fp) ==
+	      offsetof(struct unwind_user_regs, gprs[11]));
+static_assert(offsetof(struct unwind_user_regs, ra) ==
+	      offsetof(struct unwind_user_regs, gprs[14]));
+static_assert(offsetof(struct unwind_user_regs, sp) ==
+	      offsetof(struct unwind_user_regs, gprs[15]));
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on s390
+ * @regs: User-mode register state.
+ *
+ * Return: Always 8. 32-bit compat is no longer supported on s390.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	return 8;
+}
+
+/**
+ * unwind_user_init_regs() - Populate the register state from @regs
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state.
+ *
+ * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
+ * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
+ * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
+ * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
+ * functions.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	int i;
+
+	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
+	save_user_fpu_regs();
+	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
+		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->sp_valid = true;
+	state->ra_valid = true;
+	state->regs_valid = true;
+}
+
+#define unwind_user_init_regs unwind_user_init_regs
+
+/**
+ * unwind_user_cfi_arch() - Populate s390 64-bit (s390x) DWARF register numbers
+ * @ws: User word size in bytes (8).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * On s390, the CFA is defined as the SP at the call site plus 160 (size of
+ * the register save area).  Compilers emits no rule for SP (r15), hence the
+ * SP offset of -160 from the CFA.
+ *
+ * Return: true if @ws is 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws != 8)
+		return false;
+	*arch = (struct dwarf_cfi_arch){
+		.ws	= 8,
+		.sp_reg	= 15,	/* r15 (SP) */
+		.fp_reg	= 11,	/* r11 (preferred FP) */
+		.ra_reg	= 14,	/* r14 (RA) */
+		.sp_off	= -160,	/* caller SP = CFA - 160 */
+	};
+	return true;
+}
+
+/**
+ * unwind_user_get_reg() - Fetch a user register by DWARF register number
+ * @state: Current user unwind state.
+ * @val: Output register value.
+ * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
+ *
+ * Resolves register rules in the topmost frame and in a frame interrupted by
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ *
+ * Return: 0 on success, or -EINVAL for an unsupported register number.
+ */
+static inline int unwind_user_get_reg(struct unwind_user_state *state,
+				      unsigned long *val, unsigned int regnum)
+{
+	if (regnum <= 15) {
+		*val = state->gprs[regnum];
+		return 0;
+	}
+	if (regnum <= 31) {
+		unsigned int fpr;
+
+		/*
+		 * Convert the DWARF FPR number (16..31) to the FPR number
+		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 */
+		fpr  = (regnum & 3) << 1;
+		fpr |= (regnum & 4) >> 2;
+		fpr |= (regnum & 8);
+
+		*val = state->fprs[fpr];
+		return 0;
+	}
+	return -EINVAL;
+}
+
+#define unwind_user_get_reg unwind_user_get_reg
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#endif /* CONFIG_UNWIND_USER */
+
+#endif /* _ASM_S390_UNWIND_USER_H */
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
new file mode 100644
index 000000000000..f9bbc5446142
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_TYPES_H
+#define _ASM_S390_UNWIND_USER_TYPES_H
+
+/*
+ * Register state of the interrupted context: All GPRs and FPRs, to resolve
+ * register rules, such as CFA in r1 with stack clash protection, or call-saved
+ * GPRs saved in other GPRs or in FPRs in leaf functions.
+ *
+ * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
+ * are in hardware order, i.e. not in DWARF register order.
+ */
+#define ARCH_UNWIND_USER_REGS				\
+	union {						\
+		unsigned long gprs[16];			\
+		struct {				\
+			unsigned long __gprs0[11];	\
+			unsigned long fp;		\
+			unsigned long __gprs12[2];	\
+			unsigned long ra;		\
+			unsigned long sp;		\
+		};					\
+	};						\
+	unsigned long fprs[16];
+
+#endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index 70094d533866..5445fd55ad31 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/sched.h>
+#include <linux/sched/signal.h>
 #include <linux/sched/task_stack.h>
 #include <linux/rseq.h>
 #include <linux/mm.h>
@@ -28,6 +29,7 @@
 #include <linux/binfmts.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/ucontext.h>
 #include <asm/vdso-symbols.h>
 #include <asm/access-regs.h>
@@ -470,3 +472,79 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 	/* If there's no signal to deliver, put the saved sigmask back. */
 	restore_saved_sigmask();
 }
+
+#ifdef CONFIG_UNWIND_USER
+
+#define S390_SVC_OPCODE			0x0a
+#define S390_INSN_SVC_SIGRETURN		((S390_SVC_OPCODE << 8) | __NR_sigreturn)
+#define S390_INSN_SVC_RT_SIGRETURN	((S390_SVC_OPCODE << 8) | __NR_rt_sigreturn)
+
+/**
+ * unwind_user_sigreturn() - Unwind an s390 signal frame
+ * @state: Current user unwind state.
+ *
+ * A signal frame has the IP pointing at svc __NR_sigreturn or
+ * svc __NR_rt_sigreturn, either in the vDSO or in a SA_RESTORER stub in user
+ * space, and the SP pointing at the signal frame. Recover the interrupted
+ * IP, all GPRs, including SP (r15), FP (r11) and RA (r14), and all FPRs from
+ * the frame's _sigregs, so that interrupted leaf functions, which may have
+ * register rules for GPRs and FPRs, and alternate signal stacks unwind
+ * accurately.
+ *
+ * Return: true if @state was at a sigreturn trampoline and advanced to the
+ * interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	const _sigregs __user *sr;
+	struct unwind_user_regs regs;
+	unsigned long ip;
+	unsigned short insn;
+
+	if (!state->sp_valid)
+		return false;
+	/* The ABI requires the IP to be 2-byte and the SP 8-byte aligned */
+	if ((state->ip & 1) || (state->sp & 7))
+		return false;
+	if (get_user(insn, (unsigned short __user *)state->ip))
+		return false;
+
+	switch (insn) {
+	case S390_INSN_SVC_SIGRETURN:
+		sr = &((struct sigframe __user *)state->sp)->sregs;
+		break;
+	case S390_INSN_SVC_RT_SIGRETURN:
+		sr = &((struct rt_sigframe __user *)state->sp)->uc.uc_mcontext;
+		break;
+	default:
+		return false;
+	}
+
+	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
+	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
+	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
+	if (get_user(ip, &sr->regs.psw.addr) ||
+	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
+	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
+		return false;
+
+	if (!ip || (ip & 1) || (regs.sp & 7))
+		return false;
+	/*
+	 * The signal frame is below the interrupted SP, unless it was set up
+	 * on an alternate signal stack.
+	 */
+	if (!on_sig_stack(state->sp) && regs.sp < state->sp)
+		return false;
+
+	state->ip = ip;
+	state->regs = regs;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->regs_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+
+#endif /* CONFIG_UNWIND_USER */
-- 
2.53.0

