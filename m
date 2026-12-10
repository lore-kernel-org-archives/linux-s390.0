Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921697;
	b=wrFr1+EViN+oiInzq0e/47+Rb93J7EG0cstdHQ2HW6/fni+aoi9VMRyICAreQDzl1JIA
	 i+ER43lbtrgLnpg3VhARszpsdlMyynqx3MalInOyR++DQSg9oPDdHItLGMZpXIwhJmxyf
	 GzYsagwYYX9QffLREYVYam1cqOu/iV5GRidgUWqu+/tIS35UbJGkXyeVL2MV6VgHUdb/k
	 OdAychdxE9KIH/kdX0UpHQbwpyLKYKNcTaswIdlFeZrp9VtY+yTlNpRO3gvuE+mmoPr/b
	 OJcVeMg1T2KL4r7c4z/GU90OtWKmf3BYaEBtd9f1MDUS5VgKf1md6rNPMeGtUF/miCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XoHoLCBVAjQXj3OeaW8BsmTMxssXL5CbYL1vpO8F8MM=;
	b=4qqvmptqSlFbFVimlCvmpmP2OonGOdbS8sn1LZq9GWvgxC4KEIqMU+2UlJMAgwriZ6nY
	 odL0wXf5GY4gDDDw5oJtu8vOkN6REYnQYrlgZqe9f7kvHmHhH8sBYenLORnRLuvfzvQwg
	 ee+dRBzsiJfwP1/aDaSQmjydZ3vOYEazayfBFMhG1ggmDHVYUhVGHosBhvWIZ7mHds2E6
	 wrb2oqjYuPT/mtmHBPbTOKDAK9zw/EQ1DSku86M5r8hoPYjvZTuAotJO2PuG7uSliqnP5
	 50bkZBvX/SCdnEmn+D87w4FRHCAOTGSdl9VwWLrOzJB3YPrKxRkpVndDvWBhRcc7Wow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlLIAPio;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADC4606A329;
	Thu, 10 Dec 2026 16:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlLIAPio
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADqKJh3494977;
	Thu, 10 Dec 2026 16:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=XoHoLCBVAjQXj3Oea
	W8BsmTMxssXL5CbYL1vpO8F8MM=; b=dlLIAPioC88i/PswBisRZXcz9YmrLcKW8
	OneUbt7LNVLPqWIjdG0oO9ptFk5cuFmgNnZC7sINB4FcHQv0rFKno25Gvx3Zw59h
	vX8bwqKWRnTtLw47Q9unSArBCeXCKTgwp+G9o3Nr99rTqZCpS3ZUt5dW+lLvVf+K
	DM6ifR/b2lf7yMsONctAbaNnUwSEsFQ+k4cF4mszctd3+P6k0eu0QWqwS3t7/iAK
	mxT/Ri2xWsxGcd6qVLw0nUY+WYfwYev2AtSHfkb8q+qwGnZ/ZDIPmnpGp60/AVon
	9ER3Ex8dW3aASN5m38qhQkn44SHJ7hY+ncLd6Q1vIOVbOd79f0z2g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qpskd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:42 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGFDoN3523598;
	Thu, 10 Dec 2026 16:54:41 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxutstq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:41 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGseCi17302016
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:40 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E510758067;
	Thu, 10 Dec 2026 16:54:39 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D59FD58065;
	Thu, 10 Dec 2026 16:54:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:36 +0000 (GMT)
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
Subject: [RFC PATCH v1 04/10] unwind_user: Support register rule for SP, FP and RA
Date: Thu, 10 Dec 2026 17:54:25 +0100
Message-ID: <20261210165420.4052566-16-jremus@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: UVk68jn0nr1diR_ADJhbt3S2vjqOblih
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX66Te9DdxTRsu
 xRHmfYL7uF4qY4P/ZlyTU5Yw56ZnVgAtw/7iioQ0CE0veOl01Aknn6xJaaFV7m1vr5T+jhqnCxC
 u3uJoHIal+SOHAPNVQ6l0XKKCX3Kyeo2AEu9m8SV5V9fResTg22O9xS/fmK0TdqwMOU418xjsyX
 JhcAkgUKmbmM4dzD6Mi7otMN7p/fAia9ql89ySqDFUcFv2qkD+wKdUDL999HauDsZp823+u0pHf
 lSOfQDhtNy1LEAQAQlEjVzqB+6Wsi/DffJkA867GEREXdMJvzzam8ML/nrLOSJEmU0pEzLtzRt1
 J1dV0Bw40ZS0+lS/6BvcFVSGkgi0W5K9F4cLeygIQ8O76VfaHmettCueOvNAE8fsYFJ0CutWAUc
 x03GMMfYe/wJayhAw3/XKQgzHBeEkBUkVhbH5/4Mc0lnelm8jhBlRbDS4ZcOj/h1UOT+y/03JfX
 pDkFO8BajzqkyZLJQQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX0ZnkIp9m/pze
 U7i4bWtx7UhxIv+SvFZqFhjbCTpSUnJGUbSQ7htUkldEenUUVD+F+B+BTEfGQll2bQHzV6rh5u8
 bhLJcOAf/dVRIV5d5B75u7LC8jL89ds=
X-Proofpoint-GUID: 55u3eZSJ3nyyyFFW9oh7Xb5KgmZvwdcQ
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ad952 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=meVymXHHAAAA:8
 a=PRAKiFLzkJzDaE6x_LoA:9 a=2JgSa4NbpEOStq-L5dxp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100065

The minimal DWARF CFI interpreter parses DW_CFA_register and records
DWARF_CFI_RULE_REGISTER with the source register number in sp_reg,
fp_reg, and ra_reg.  On s390, GCC may emit such rules in leaf functions,
where it saves call-saved GPRs in FPRs (SP, FP, and RA can all be
affected).  Without unwinder support, the walk stops at these frames,
which are often the topmost frame of a sample.

A register rule refers to the value of a register in the interrupted
context.  That value is only known in the topmost frame and in a frame
interrupted by a signal, and only if the architecture provides it.

Let an architecture extend the register state in struct unwind_user_state
by defining ARCH_UNWIND_USER_REGS in the new <asm/unwind_user_types.h>.
By default it comprises SP, FP, and RA, which are tracked across frames.
Any other register is only valid while the new regs_valid flag is set,
which is cleared after each unwind step.  The register state is also
available as struct unwind_user_regs, so that architectures can validate
its layout.

Add the unwind_user_init_regs() architecture hook to populate the
register state from pt_regs when unwinding starts.  The default
populates SP, FP, and RA using the existing hooks and does not set
regs_valid.  Add the unwind_user_get_reg() architecture hook to read
a DWARF register from the register state.  The default stub returns
-EINVAL, so register rules are rejected if the hook is not implemented,
and there is no functional change for existing architectures.

In unwind_user_next_common(), handle UNWIND_USER_REG_REGISTER for SP,
FP, and RA by resolving the value via unwind_user_get_reg() when
state->regs_valid is set.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 MAINTAINERS                             |  1 +
 include/asm-generic/Kbuild              |  1 +
 include/asm-generic/unwind_user_types.h |  5 +++
 include/linux/unwind_user.h             | 48 +++++++++++++++++++++++++
 include/linux/unwind_user_types.h       | 31 ++++++++++++++--
 kernel/unwind/user.c                    | 21 ++++++++---
 6 files changed, 100 insertions(+), 7 deletions(-)
 create mode 100644 include/asm-generic/unwind_user_types.h

diff --git a/MAINTAINERS b/MAINTAINERS
index dac13a324543..edb5d0267b7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29298,6 +29298,7 @@ M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
 F:	arch/*/include/asm/unwind_user*.h
+F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
diff --git a/include/asm-generic/Kbuild b/include/asm-generic/Kbuild
index b7a388bef6ea..25088bf67ad4 100644
--- a/include/asm-generic/Kbuild
+++ b/include/asm-generic/Kbuild
@@ -62,6 +62,7 @@ mandatory-y += topology.h
 mandatory-y += trace_clock.h
 mandatory-y += uaccess.h
 mandatory-y += unwind_user.h
+mandatory-y += unwind_user_types.h
 mandatory-y += vdso/clocksource.h
 mandatory-y += vdso/vsyscall.h
 mandatory-y += vermagic.h
diff --git a/include/asm-generic/unwind_user_types.h b/include/asm-generic/unwind_user_types.h
new file mode 100644
index 000000000000..f568b82e52cd
--- /dev/null
+++ b/include/asm-generic/unwind_user_types.h
@@ -0,0 +1,5 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_GENERIC_UNWIND_USER_TYPES_H
+#define _ASM_GENERIC_UNWIND_USER_TYPES_H
+
+#endif /* _ASM_GENERIC_UNWIND_USER_TYPES_H */
diff --git a/include/linux/unwind_user.h b/include/linux/unwind_user.h
index 5a05182825a5..8f3878d88014 100644
--- a/include/linux/unwind_user.h
+++ b/include/linux/unwind_user.h
@@ -83,6 +83,54 @@ static inline bool unwind_user_link_register(struct pt_regs *regs,
 #define unwind_user_link_register unwind_user_link_register
 #endif
 
+#ifndef unwind_user_init_regs
+/**
+ * unwind_user_init_regs() - Default initialization of the register state
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state.
+ *
+ * Populate @state->sp, @state->fp, and, if the architecture has a link
+ * register, @state->ra from @regs, and set @state->sp_valid and
+ * @state->ra_valid accordingly.
+ *
+ * An architecture that defines ARCH_UNWIND_USER_REGS to provide more than the
+ * default registers must override this to populate all of them and to set
+ * @state->regs_valid.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	state->sp = user_stack_pointer(regs);
+	state->sp_valid = true;
+	state->fp = unwind_user_frame_pointer(regs);
+	state->ra_valid = unwind_user_link_register(regs, &state->ra);
+}
+
+#define unwind_user_init_regs unwind_user_init_regs
+#endif
+
+#ifndef unwind_user_get_reg
+/**
+ * unwind_user_get_reg() - Default stub for architectures without register rules
+ * @state: Current user unwind state.
+ * @val: Output register value.
+ * @regnum: DWARF register number.
+ *
+ * Used to resolve register rules in a frame whose register state is valid
+ * (@state->regs_valid), e.g. on s390 where GPRs may be saved in FPRs in leaf
+ * functions.
+ *
+ * Return: -EINVAL on architectures that do not support register rules.
+ */
+static inline int unwind_user_get_reg(struct unwind_user_state *state,
+				      unsigned long *val, unsigned int regnum)
+{
+	return -EINVAL;
+}
+
+#define unwind_user_get_reg unwind_user_get_reg
+#endif
+
 #ifndef unwind_user_strip_pac
 /**
  * unwind_user_strip_pac() - Default no-op PAC stripping helper
diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index f14a18068c4b..243fa4af0815 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -2,7 +2,9 @@
 #ifndef _LINUX_UNWIND_USER_TYPES_H
 #define _LINUX_UNWIND_USER_TYPES_H
 
+#include <linux/stddef.h>
 #include <linux/types.h>
+#include <asm/unwind_user_types.h>
 
 /**
  * enum unwind_user_type_bits - Priority bit indices for user-space unwinders
@@ -132,9 +134,30 @@ struct unwind_user_cfi_cache {
 
 #define UNWIND_USER_MAX_SIGNALS	4U
 
+/**
+ * ARCH_UNWIND_USER_REGS - Member declarations of &struct unwind_user_regs
+ *
+ * An architecture may define this in <asm/unwind_user_types.h> to extend the
+ * register state, e.g. to provide all registers an unwind rule can refer to.
+ * Must include @sp, @fp, and @ra, which the generic code accesses, and which
+ * may alias other members.
+ *
+ * The register state is populated by unwind_user_init_regs() and, in a frame
+ * interrupted by a signal, by unwind_user_sigreturn().
+ */
+#ifndef ARCH_UNWIND_USER_REGS
+#define ARCH_UNWIND_USER_REGS		\
+	unsigned long sp;		\
+	unsigned long fp;		\
+	unsigned long ra;
+#endif
+
 /**
  * struct unwind_user_state - Iteration state for a user-space stack walk
  * @ip: Current frame's user instruction pointer.
+ * @regs: Register state of the current frame (&struct unwind_user_regs).  Only
+ *        @sp, @fp, and @ra are tracked across frames.  Any other register
+ *        is only valid while @regs_valid is true.
  * @sp: Current frame's user stack pointer.
  * @fp: Current frame's user frame pointer.
  * @ra: Link register value for leaf/topmost frames when @ra_valid is true.
@@ -148,6 +171,9 @@ struct unwind_user_cfi_cache {
  * @sp_valid: True if @sp holds the exact stack pointer of the current frame;
  *            false after an architectural FP step that only establishes a lower
  *            bound on the caller's SP.
+ * @regs_valid: True if all registers of @regs hold their values at the time
+ *              the current frame was interrupted, i.e. for the topmost frame
+ *              and for a frame interrupted by a signal.
  * @signal: True if the current frame was entered from a signal trampoline, so
  *          @ip points directly at the interrupted instruction rather than
  *          immediately after a call instruction.
@@ -156,9 +182,7 @@ struct unwind_user_cfi_cache {
  */
 struct unwind_user_state {
 	unsigned long				ip;
-	unsigned long				sp;
-	unsigned long				fp;
-	unsigned long				ra;
+	struct_group_tagged(unwind_user_regs, regs, ARCH_UNWIND_USER_REGS);
 	unsigned int				ws;
 	enum unwind_user_type			current_type;
 	unsigned int				available_types;
@@ -167,6 +191,7 @@ struct unwind_user_state {
 	unsigned int				nr_signals;
 	bool					ra_valid;
 	bool					sp_valid;
+	bool					regs_valid;
 	bool					signal;
 	bool					topmost;
 	bool					done;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 444370cd4259..255b8c60ac7e 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -111,6 +111,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		if (get_user_word(&sp, state->fp, frame->sp_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &sp, frame->sp_reg))
+			return -EINVAL;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -150,6 +155,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		if (get_user_word(&ra, state->fp, frame->ra_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &ra, frame->ra_reg))
+			return -EINVAL;
+		break;
 	case UNWIND_USER_REG_UNDEFINED:
 		state->done = true;
 		return -ENOENT;
@@ -181,6 +191,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    get_user_word(&fp, state->sp, frame->fp_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &fp, frame->fp_reg))
+			return -EINVAL;
+		break;
 	case UNWIND_USER_REG_UNDEFINED:
 		fp = 0;
 		break;
@@ -195,6 +210,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		state->nr_signals++;
 	state->signal = signal;
 	state->ra_valid = false;
+	state->regs_valid = false;
 	state->topmost = false;
 	return 0;
 }
@@ -321,15 +337,12 @@ static int unwind_user_start(struct unwind_user_state *state)
 		state->available_types |= UNWIND_USER_TYPE_FP;
 
 	state->ip = instruction_pointer(regs);
-	state->sp = user_stack_pointer(regs);
-	state->fp = unwind_user_frame_pointer(regs);
-	state->ra_valid = unwind_user_link_register(regs, &state->ra);
 	state->ws = unwind_user_word_size(regs);
 	if (!state->ws) {
 		state->done = true;
 		return -EINVAL;
 	}
-	state->sp_valid = true;
+	unwind_user_init_regs(state, regs);
 	state->topmost = true;
 
 	return 0;
-- 
2.53.0

