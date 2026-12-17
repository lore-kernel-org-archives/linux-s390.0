Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486453;
	b=c90AdfgurrzobCRoHOMMJQgG5xwS7Uig8R9s+g38uO1pDb2EZ5qCPF0Jm2sHrwCrQawb
	 oEql3wfo+RQi+wUHIIt0qj7AXruc7onaZheoYZ/xM7uXJN5lMnqwvZrpLEjoIIZK2LwtK
	 tEgzG8Z0414ykokXhFfVjRov/MDLSvQ9gycNODbffbyoX22I13lj91EOsuH7cwWx3Ep+k
	 vErnM8xMMd992olzSp+vFX8VKZRYm/ZMagitah4jUktJUzdoZxWqyN/IU3S4fCIeG5Gxq
	 nZAmzQZfd3oBLdmnMHsP5m4lxLypzq91v/yDN20D569WYbCHOa6kOh78ZVjm1rVNUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jClTi09UYo5bauo5G716G4Rj1zbWlurn/9zEFcB18XQ=;
	b=keA+7bd5L81KDMXJ23h6UT/a0Lob2LksGSXNLy0VZVBa0al8lftEr6DSazhqdFC7Eemy
	 N3pWUL2XCWOiXQFQHdgMdMzuaghnD38TMQw5gzEOWPYq2HhlMkLwH8cmp6ODB8VYXjRDh
	 L8s0nsgwUyWh4SW8aCa1kHjFU/y9975X6Fw4CURu/F9OyVw223+K+OunWvyP2pSTK2Yoc
	 x6oVLhP//UPUiVF2zYb23aVBHg1N7bstLJd/HXjdDZk0Lc/5zheExn709lbMgdhRsnYmy
	 Qd+YJD1+InjbcAhKkqAiC2iYiOIlzjDd6neWMfslblerjf4YI5+bbSRezpawGI1oZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=harm5oHs;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62368606A33A
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62368606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=harm5oHs
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so556599eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486452; x=1798091252; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jClTi09UYo5bauo5G716G4Rj1zbWlurn/9zEFcB18XQ=;
        b=harm5oHsHAjwIq/SdOjaKBMqafWBOWoAV+aZoihYo5t1HfBnFw7rDMesNReMlxqy7W
         Fc/h4pSoZ+T/RXELvbLgPbX/iR6wQg33TPBFMqxq+6XhGcxy+wQjiadKYUqF5LqXVKOk
         jaiifBuQNgONBPOR4tsS5lX6p0x/5XIwYtPve9QDu2r+ijbGoUTxQg3jl8/F7qjt+BYc
         k9SlOyh4unDbPaJNPgcQJ81p79xT01Rk/JkV5me8HBMnln99KIC8JX1wrXXOB3aKKC4V
         hSyOhbG6Z+/Cv/MIcohVuAmM+6ipK4qY5wjiY8FgdLe7V1wdi1I8kAmlsVKrEIt57JK2
         8Mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486452; x=1798091252;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jClTi09UYo5bauo5G716G4Rj1zbWlurn/9zEFcB18XQ=;
        b=i9H0GQ+zF2sEu1SWOB3fHbQbZjKVw/tt1rCEmjzahLcXmVEhUkek9Ar+j42Pp1cFNH
         1RP6BQhB6LjiI0MqbSthnIxcAmAOqA796rieJ9KKgiilFpD1ZQNS9O3pIfc850hhX8+P
         +jc/cwVyvkNTSqdUz9W5hThDBjCV63mnnJh4Wl8LYJ6F4OWLA+MIpzR/saz3fB/TM+kx
         QJd6n0gAezlB3R1InDQCzT+KYiUU1Mqywt/mi30ywmBdxzdRyWAtwbc/cz3ua83eT01J
         avhb+CmzdP46iv+a4Wj2R7jvPBGXsegny4xPDGuP3YIF7j+rQ1N14NxRS4l3xuFsSrqG
         DLDA==
X-Forwarded-Encrypted: i=1; AL+hErFULizpCeKmG/fEfZYqFzqKu0oHoAin05xIbA571Kmf3yp2PSiGQfMc3KF/xRrzD7OfvZdCv7Wst4nM@vger.kernel.org
X-Gm-Message-State: AB4q+uEWfQJkKe0Lurr6C4qzFXsBkckk1LRjix4dW50SSM23SDKsuKD3
	0gqu8/KfcLIMS/pVAXUhHYZ/dK2QalIK6gWL7HJZNEm1ewxinHDppoLMGLOQPHMBJZ3eDjp+LRF
	f1gUtNRgq7A==
X-Received: from dycrm18.prod.google.com ([2002:a05:693c:2a12:b0:38a:6edf:5fc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d97:b0:386:a8a1:9855
 with SMTP id 5a478bee46e88-38a7221518emr952988eec.1.1797486451018; Wed, 16
 Dec 2026 21:47:31 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:27 -0800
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
Message-ID: <20261217054630.1711222-13-irogers@google.com>
Subject: [RFC PATCH v6 12/15] s390: unwind_user: Add lazy FPU save and Spectre
 v1 guard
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

Refine the s390 Minimal DWARF CFI user unwinder in two ways:

1. Defer saving user FPU registers lazily:
   Most user callchains never evaluate an FPR DW_CFA_register rule.
   Track whether state->fprs was populated via a new fprs_valid flag in
   ARCH_UNWIND_USER_REGS: unwind_user_init_regs() only copies GPRs and
   clears fprs_valid, while unwind_user_get_reg() calls
   save_user_fpu_regs() on demand if a DWARF FPR (16..31) is actually
   requested for the topmost frame.  unwind_user_sigreturn() copies the
   validated gprs and fprs arrays from _sigregs directly into state and
   sets state->fprs_valid = true (avoiding zero-initializing regs on
   every non-signal frame or copying uninitialized struct padding) so
   signal-interrupted frames read the saved signal context rather than
   the signal handler's live FPU state.

2. Harden unwind_user_get_reg() GPR indexing against Spectre v1:
   The DWARF register number passed to unwind_user_get_reg() originates
   from untrusted user .eh_frame bytecode (u8, 0..255). Clamp @regnum
   with array_index_nospec(regnum, ARRAY_SIZE(state->gprs)) before
   indexing state->gprs[] so speculative execution past the bounds check
   cannot read past the end of state->gprs[] (the FPR path already masks
   bits 0..3 into 0..15).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/include/asm/unwind_user.h       | 34 +++++++++++++++--------
 arch/s390/include/asm/unwind_user_types.h | 10 +++++--
 arch/s390/kernel/signal.c                 |  5 ++--
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
index f172b988396f..94e81a92dce3 100644
--- a/arch/s390/include/asm/unwind_user.h
+++ b/arch/s390/include/asm/unwind_user.h
@@ -7,8 +7,8 @@
 #include <linux/array_size.h>
 #include <linux/build_bug.h>
 #include <linux/errno.h>
+#include <linux/nospec.h>
 #include <linux/sched.h>
-#include <linux/sched/task_stack.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/unwind_dwarf_cfi.h>
@@ -41,19 +41,15 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
  *
  * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
  * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
- * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
- * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
- * functions.
+ * CFI may define the CFA relative to r11.  FPRs are saved lazily in
+ * unwind_user_get_reg() only when a leaf function actually references an FPR
+ * via DW_CFA_register.
  */
 static inline void unwind_user_init_regs(struct unwind_user_state *state,
 					 struct pt_regs *regs)
 {
-	int i;
-
 	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
-	save_user_fpu_regs();
-	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
-		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->fprs_valid = false;
 	state->sp_valid = true;
 	state->ra_valid = true;
 	state->regs_valid = true;
@@ -94,14 +90,21 @@ static inline bool unwind_user_cfi_arch(unsigned int ws,
  * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
  *
  * Resolves register rules in the topmost frame and in a frame interrupted by
- * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions; for the
+ * topmost frame, user FPU state is flushed lazily on first FPR lookup.
  *
  * Return: 0 on success, or -EINVAL for an unsupported register number.
  */
 static inline int unwind_user_get_reg(struct unwind_user_state *state,
 				      unsigned long *val, unsigned int regnum)
 {
-	if (regnum <= 15) {
+	if (regnum < ARRAY_SIZE(state->gprs)) {
+		/*
+		 * @regnum originates from untrusted user .eh_frame bytecode;
+		 * clamp it before indexing @state->gprs to prevent Spectre v1
+		 * speculative out-of-bounds reads.
+		 */
+		regnum = array_index_nospec(regnum, ARRAY_SIZE(state->gprs));
 		*val = state->gprs[regnum];
 		return 0;
 	}
@@ -111,12 +114,19 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 		/*
 		 * Convert the DWARF FPR number (16..31) to the FPR number
 		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 * The explicit bitmasks keep @fpr unconditionally in 0..15
+		 * even under speculation.
 		 */
 		fpr  = (regnum & 3) << 1;
 		fpr |= (regnum & 4) >> 2;
 		fpr |= (regnum & 8);
 
-		*val = state->fprs[fpr];
+		if (state->fprs_valid) {
+			*val = state->fprs[fpr];
+		} else {
+			save_user_fpu_regs();
+			*val = current->thread.ufpu.vxrs[fpr].high;
+		}
 		return 0;
 	}
 	return -EINVAL;
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
index f9bbc5446142..7238624e58c4 100644
--- a/arch/s390/include/asm/unwind_user_types.h
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -2,13 +2,18 @@
 #ifndef _ASM_S390_UNWIND_USER_TYPES_H
 #define _ASM_S390_UNWIND_USER_TYPES_H
 
+#include <linux/types.h>
+
 /*
  * Register state of the interrupted context: All GPRs and FPRs, to resolve
  * register rules, such as CFA in r1 with stack clash protection, or call-saved
  * GPRs saved in other GPRs or in FPRs in leaf functions.
  *
  * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
- * are in hardware order, i.e. not in DWARF register order.
+ * are in hardware order, i.e. not in DWARF register order.  @fprs_valid is
+ * false for the topmost frame so user FPU state is only saved lazily if an
+ * FPR register rule is actually evaluated, and true after signal-frame
+ * recovery where @fprs was copied from user _sigregs.
  */
 #define ARCH_UNWIND_USER_REGS				\
 	union {						\
@@ -21,6 +26,7 @@
 			unsigned long sp;		\
 		};					\
 	};						\
-	unsigned long fprs[16];
+	unsigned long fprs[16];				\
+	bool fprs_valid;
 
 #endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index f01dac397239..51c3e6ccaf0b 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -531,7 +531,6 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 
 	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
 	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
-	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
 	if (get_user(ip, &sr->regs.psw.addr) ||
 	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
 	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
@@ -541,7 +540,9 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 		goto bad_sigframe;
 
 	state->ip = ip;
-	state->regs = regs;
+	memcpy(state->gprs, regs.gprs, sizeof(regs.gprs));
+	memcpy(state->fprs, regs.fprs, sizeof(regs.fprs));
+	state->fprs_valid = true;
 	state->ra_valid = true;
 	state->sp_valid = true;
 	state->regs_valid = true;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

