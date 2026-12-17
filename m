Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486427;
	b=NXiZXYG3y7oAFj9SbVg2RPOW1SAFF8RvuGFjWZCnLVEGwIxq3Ew+6h2UcBxdvo1b5SvN
	 zunWcknFgACm4S+nDFMBRZ0OuheOGpC5mqCFAy/FB9ZNsyHdOD/4YTiGifSPBZ0Kb8ODn
	 vnjsBtwLhnG4jjq/y8biTCyfvFWqPdWGKABymTpciiFufS4xoQoVaK6Kn/QvUsLHwVKzP
	 otJpiwIfk33qiuLryIfwcTkZaTswfc9L22SEMhl4o00OtifVgAKCUD/deoxPNqCKEFqZQ
	 9a0ZTmGF8/PZHiqsjqa4ea9DvcCjsvKtIahbDREPbNUEsWOL5R3l8MR/WcYsaO56ORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Sqk9SMXJUu1uSaNmbJ0nO8ipBDTFjkR/lZNPay7t4uI=;
	b=TTJAPeY+2EQhhYrKapPNhqLt09pQMnWAO3JMkeSWXGe5+67SBnS4Uj+gTXD0wRYUpoJQ
	 /PtPX2t/6APXesSQdh0/B7IzXAPOV3+pAKaY7d7F5gV7TcEgoS+55CRVVItlCANC7R9H+
	 jZI54+CKHFYIuqPVhz5WYwwdi4vqRBs+6W6WelK/EdGAxL141JTNGkyR7sOSZ0fHE7waJ
	 1Rq9EURgXlRprpjuECX9x0luLBeZO/AWjiFmHOlgt1OpEdZrLCZ7LooskLZ6NJpB/9k+u
	 jg4heUlNkw5x2fVaVYuIeUq0lonOuhyykJ5XUwJR1crUQNF3QxjW4KsVEF6klv0wc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WA2fP6WV;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE20606A320
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE20606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WA2fP6WV
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so344373eec.0
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486426; x=1798091226; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sqk9SMXJUu1uSaNmbJ0nO8ipBDTFjkR/lZNPay7t4uI=;
        b=WA2fP6WVXC4p+vV1u09aQ4iK3kKqbq6re5ZsnfTpKKyRxIveyDHz18z1IHe6h11KPB
         Psv9GCQFMHM0Kd6yqqQtHcq3hXGS5+PDUQgWwkNduzLFQYHNNwpTp7VQoTAq1Tx7LMko
         0ROef4UXZDUVrkDW2OLbDu2LpRdaw2nvnelZ+gpO5zL635bO2L+t4fd8++gTdhFewT4e
         OI1iZuWMbXpaMt+tgs/hv+FPQCLp7kmpchnbToOt4UG+61VXuey+aqt6H7+8ChxuTz8r
         uANgS+RwdCuTXakWbxqK0f39qESfCILBy6Sot1qOJBHwqCrazmham1UErMDprSRZsxdg
         RBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486426; x=1798091226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqk9SMXJUu1uSaNmbJ0nO8ipBDTFjkR/lZNPay7t4uI=;
        b=geFjc1oM1tKDVAV/XHgCfzW5lAwQfmO38zBRHrDdZd82F48MtPwwnNefWz974P1+FH
         sDRCNruuJ6+TPOl7TSL1akLDFtcn0FJwhysBdRNNA92lQqs9/E9Tax7Bjz8muvqt9fw2
         7fmNa/yeiHXmz8M2pCHv9K11hmWFKvZ4zF272/6gk7QtSjXjg75JvO4BMgfId4pZAuIf
         ribwwLJNCiJw6GtRDj6m5PSvu4VLXmMYotD3cb+qGtddB1UQLtwgx5jUzvL3miXPX8TG
         PCybkfh37NFg5eHMZ81wDPkyYpX0DbG9a1oivrla+o1LjCjMzLiyhrWWSElsZPtWgUbA
         7gvg==
X-Forwarded-Encrypted: i=1; AL+hErFksBO1t2cNGBfgNRXa6Lz6qBOJkfBPkr0PnEc+zaiYM8CBiXeqrQmL1Dpc+eZJz45udboMdFmcN0qG@vger.kernel.org
X-Gm-Message-State: AB4q+uEioZTjZKgzOYhB8H1P+Hl+5pgEjpUXw9n9HV/J7Acewg/PWfRo
	YqWtmn6RqmBw4QDftkadvcMtRbvas9NkyXIB3w7oMYLMLk07lfIVHZMhKqT0yA9GeyxdTydmliD
	fUwx7sNwcsg==
X-Received: from dlad25.prod.google.com ([2002:a05:701b:2219:b0:1b3:a015:cfb2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b14f:20b0:160:a80f:3ed2
 with SMTP id a92af1059eb24-1bc07d5d402mr697294c88.10.1797486425391; Wed, 16
 Dec 2026 21:47:05 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:21 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-7-irogers@google.com>
Subject: [RFC PATCH v6 06/15] x86: unwind_user: Support Minimal DWARF CFI user unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
(%esp=4, %ebp=5, %eip=8) user tasks, and select HAVE_UNWIND_USER_CFI on
X86_64.

Also implement ARCH_UNWIND_USER_REGS (retaining a pointer to the
interrupted pt_regs without copying all GPRs into unwind_user_state),
unwind_user_init_regs(), and unwind_user_get_reg() for both x86-64
(DWARF registers 0..15) and IA-32 compat (DWARF registers 0..7, handling
the swapped ecx/edx numbering) so scratch-register CFA definitions and
DW_CFA_register rules (such as OpenSSL/BoringSSL perlasm leaf routines
and DRAP prologues) resolve on the topmost frame.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/x86/Kconfig                         |   1 +
 arch/x86/include/asm/unwind_user.h       |  66 +++++++++++++
 arch/x86/include/asm/unwind_user_types.h |  19 ++++
 arch/x86/kernel/stacktrace.c             | 114 +++++++++++++++++++++++
 4 files changed, 200 insertions(+)
 create mode 100644 arch/x86/include/asm/unwind_user_types.h

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..750aa61fec34 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -300,6 +300,7 @@ config X86
 	select HAVE_SYSCALL_TRACEPOINTS
 	select HAVE_UACCESS_VALIDATION		if HAVE_OBJTOOL
 	select HAVE_UNSTABLE_SCHED_CLOCK
+	select HAVE_UNWIND_USER_CFI		if X86_64
 	select HAVE_UNWIND_USER_FP		if X86_64
 	select HAVE_USER_RETURN_NOTIFIER
 	select VDSO_GETRANDOM			if X86_64
diff --git a/arch/x86/include/asm/unwind_user.h b/arch/x86/include/asm/unwind_user.h
index 165f5e250168..6505ff3dba74 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -4,6 +4,9 @@
 
 #ifdef CONFIG_UNWIND_USER
 
+#include <linux/errno.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
 #include <asm/ptrace.h>
 #include <asm/uprobes.h>
 
@@ -15,6 +18,69 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
 	return user_64bit_mode(regs) ? 8 : 4;
 }
 
+/**
+ * unwind_user_cfi_arch() - Populate x86/x86-64 DWARF register numbers
+ * @ws: User word size in bytes (8 for x86-64, 4 for i386).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 8,
+			.sp_reg	= 7,	/* %rsp */
+			.fp_reg	= 6,	/* %rbp */
+			.ra_reg	= 16,	/* %rip */
+		};
+		return true;
+	}
+	if (ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 4,
+			.sp_reg	= 4,	/* %esp */
+			.fp_reg	= 5,	/* %ebp */
+			.ra_reg	= 8,	/* %eip */
+		};
+		return true;
+	}
+	return false;
+}
+
+/**
+ * unwind_user_init_regs() - Populate x86 user unwind register state from @regs
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state of the interrupted frame.
+ *
+ * Records @regs on @state and sets @state->regs_valid so
+ * unwind_user_get_reg() can resolve DWARF scratch-register CFA and register
+ * rules on the topmost frame. Masks @state->sp and @state->fp to 32 bits when
+ * @state->ws == 4, matching unwind_user_get_reg(), so a 64-bit task running
+ * in a 32-bit user code segment with non-zero upper bits in sp/bp does not
+ * trip add_user_off() 32-bit range checks.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	state->sp = user_stack_pointer(regs);
+	state->fp = frame_pointer(regs);
+	if (state->ws == 4) {
+		state->sp = (u32)state->sp;
+		state->fp = (u32)state->fp;
+	}
+	state->sp_valid = true;
+	state->ra_valid = false;
+	state->pt_regs = regs;
+	state->regs_valid = true;
+}
+#define unwind_user_init_regs unwind_user_init_regs
+
+int unwind_user_get_reg(struct unwind_user_state *state,
+			unsigned long *val, unsigned int regnum);
+#define unwind_user_get_reg unwind_user_get_reg
+
 #endif /* CONFIG_UNWIND_USER */
 
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
diff --git a/arch/x86/include/asm/unwind_user_types.h b/arch/x86/include/asm/unwind_user_types.h
new file mode 100644
index 000000000000..c13bf3caece2
--- /dev/null
+++ b/arch/x86/include/asm/unwind_user_types.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_X86_UNWIND_USER_TYPES_H
+#define _ASM_X86_UNWIND_USER_TYPES_H
+
+struct pt_regs;
+
+/*
+ * Retain a pointer to the interrupted user pt_regs so unwind_user_get_reg()
+ * can resolve scratch-register CFA definitions and DW_CFA_register rules on
+ * the topmost frame (e.g. OpenSSL/BoringSSL perlasm leaf routines or DRAP
+ * prologues) without copying all GPRs into struct unwind_user_state.
+ */
+#define ARCH_UNWIND_USER_REGS			\
+	unsigned long		sp;		\
+	unsigned long		fp;		\
+	unsigned long		ra;		\
+	const struct pt_regs	*pt_regs;
+
+#endif /* _ASM_X86_UNWIND_USER_TYPES_H */
diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c
index 9412ac4ddf46..345b81d7ff88 100644
--- a/arch/x86/kernel/stacktrace.c
+++ b/arch/x86/kernel/stacktrace.c
@@ -9,6 +9,7 @@
 #include <linux/stacktrace.h>
 #include <linux/export.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/stacktrace.h>
 #include <asm/unwind.h>
 
@@ -127,3 +128,116 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 	}
 }
 
+#ifdef CONFIG_UNWIND_USER
+/**
+ * unwind_user_get_reg() - Fetch an x86/x86-64 user GPR by DWARF register number
+ * @state: Current user unwind state (must have @state->regs_valid set).
+ * @val: Output register value (masked to 32 bits for 32-bit IA-32 user tasks).
+ * @regnum: DWARF register number (0..15 for x86-64, 0..7 for IA-32).
+ *
+ * Resolves DWARF scratch-register CFA definitions (e.g. OpenSSL/BoringSSL
+ * perlasm prologues/epilogues or DRAP setup) and DW_CFA_register rules on
+ * the topmost frame from the interrupted task's &struct pt_regs. Note that
+ * DWARF register numbers 1 and 2 are swapped between x86-64 (1=%rdx, 2=%rcx)
+ * and IA-32 (1=%ecx, 2=%edx).
+ *
+ * Return: 0 on success, or -EINVAL if @state has no valid pt_regs or @regnum
+ * is unsupported for @state->ws.
+ */
+int unwind_user_get_reg(struct unwind_user_state *state,
+			unsigned long *val, unsigned int regnum)
+{
+	const struct pt_regs *regs = state->pt_regs;
+
+	if (!state->regs_valid || !regs)
+		return -EINVAL;
+
+#ifdef CONFIG_X86_64
+	if (state->ws == 8) {
+		switch (regnum) {
+		case 0:
+			*val = regs->ax;
+			return 0;
+		case 1:
+			*val = regs->dx;
+			return 0;
+		case 2:
+			*val = regs->cx;
+			return 0;
+		case 3:
+			*val = regs->bx;
+			return 0;
+		case 4:
+			*val = regs->si;
+			return 0;
+		case 5:
+			*val = regs->di;
+			return 0;
+		case 6:
+			*val = regs->bp;
+			return 0;
+		case 7:
+			*val = regs->sp;
+			return 0;
+		case 8:
+			*val = regs->r8;
+			return 0;
+		case 9:
+			*val = regs->r9;
+			return 0;
+		case 10:
+			*val = regs->r10;
+			return 0;
+		case 11:
+			*val = regs->r11;
+			return 0;
+		case 12:
+			*val = regs->r12;
+			return 0;
+		case 13:
+			*val = regs->r13;
+			return 0;
+		case 14:
+			*val = regs->r14;
+			return 0;
+		case 15:
+			*val = regs->r15;
+			return 0;
+		default:
+			return -EINVAL;
+		}
+	}
+#endif
+	if (state->ws == 4) {
+		switch (regnum) {
+		case 0:
+			*val = (u32)regs->ax;
+			return 0;
+		case 1:
+			*val = (u32)regs->cx;
+			return 0;
+		case 2:
+			*val = (u32)regs->dx;
+			return 0;
+		case 3:
+			*val = (u32)regs->bx;
+			return 0;
+		case 4:
+			*val = (u32)regs->sp;
+			return 0;
+		case 5:
+			*val = (u32)regs->bp;
+			return 0;
+		case 6:
+			*val = (u32)regs->si;
+			return 0;
+		case 7:
+			*val = (u32)regs->di;
+			return 0;
+		default:
+			return -EINVAL;
+		}
+	}
+	return -EINVAL;
+}
+#endif /* CONFIG_UNWIND_USER */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

