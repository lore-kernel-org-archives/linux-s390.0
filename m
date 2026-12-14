Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291434;
	b=N3SCXPWILKCRvt5UVmlrbs8R04e3BmJbS02zKn4grwFUq4vHeKjW+9iYxyYgA6a3uZh/
	 zLtVX7Na7uJG9p5fPDivszAGyxFte+BS7HlG4rmW9Q0W+/Aypxt0gVDqgDrt+qhL5uHvo
	 uVVyP5QT1COP09cMvWCB3v/lc2pzsJsYgUFzkLbxp0Qe3vTaxww6sZ2+tzrjKZaqOg6rH
	 rPp84buIOi/MHWjfgxgEksV/tC3va3CyIMEX+bdY51bYLSI3sJoTrs5REvgFQ/HZ2DwtB
	 QOVYuVCpMyojnNcmDTpAvQSdlwJARWaf7pl699fN0alhvsxvtNPSQP9pxxkGtaR8OYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PxB2zj2D0UiZoc8a7mpnS+fRXp9zXWNywkScvRx5Isg=;
	b=IXO+qgUSPgRlgBMkrPbsTt5Pf5YJjYRJcn7xxm5kP3wO6Xk6OTouqjyQvVHtE/Fl/4Is
	 ZMEMwXYN6Q28PI3XuxxOPlliqthe98oSC+qOPIxXW7X1zm7V8EvODpwzqFrY9F3xHju7g
	 EJgb4aAQeADNqbLxXj4hOtos5I5LXp2DybB0UomqaCXpvH0CABr7cuJRUnKmSrFVb3Nco
	 Aq2gapMX8V40HfxyI9qdwLj3qBNsMqL9PIkoxSqCqRFQSoMOStZptb61GC+kmKajlc7Ft
	 NK7y56SlimytvY3NwjuscbCrlq6mEWuXFfi4zoF025luRbhR638fFc20z5bEfGTaKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f65UL74h;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65E060A261F
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65E060A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f65UL74h
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c6895551aso213704eaf.1
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291432; x=1797896232; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxB2zj2D0UiZoc8a7mpnS+fRXp9zXWNywkScvRx5Isg=;
        b=f65UL74hpr+q2agRpelZGLP255J7JcwLuh5XR0y1hDJ0ndTICsoZSsewDLaVxKbDJ6
         rlAgKKv/osgkj3YxLi8gu09a4mEfGYJHV6PuEWPb/JECisHYc1wXytTX1k64sY6EtFge
         BWeP9YGnlMkL0i53DI2LEWrNU9eyBfTDDk+5fq5EyhZKNZEXMQBkjarJD/+OuLB5uWST
         YtodCVTwmYqYJyfoS9e5S9Qeg6qM/Qcz8DmCpfZwNcXzTivntiO4eHs18lFL3Vnjrl8L
         dvBYbm3wdgalYOF+2oOCNx9DO769wirtFlL6OjLMUpQ7x5GLcd3cRA4tPxZXUBtPCfwR
         6QuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291432; x=1797896232;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PxB2zj2D0UiZoc8a7mpnS+fRXp9zXWNywkScvRx5Isg=;
        b=ExU00FU7bgPgFswsh4I2hQ/W78h/uVpPcausH0tp8ojeX9luyNZM6+8E0BjXbtZGfK
         c13Joh9lb3OX1oVQViJ6o/WON74duO4a8na5XLKpIJy5295y8UkPVPYmNTSwxZ1BLfVn
         nRaNc9XLF44RtmW//z6teLeI/zxXNEfj18xdUH3DsOk2hcyLrNFXfAmqVgTwmOwWY1vN
         BHV69Vbh3kuCJURIfwIejwwJFiGdO4RTd31LZEtuDgoEfehiIxSTcj+SiBVSph+EHdp5
         e+kcLOoIQMgFNIoupbbESZTX+TltopVUrF4EllEmlpoVJFRX/4yYgWjqRqOWQ4ZTv+tl
         jwZw==
X-Forwarded-Encrypted: i=1; AL+hErH9KvtqJGY81PgMWHdt5Jupw7RHMH7lVv0AwuZFyOpFQIvDjEk9s2iWDforN6hOA8AYwT2pm5eYN2L/@vger.kernel.org
X-Gm-Message-State: APuU4Z/RXn1l+xbMxqoQj4N+IEQyo52hYUzR+CJN0wzqp6N7Ju63lO0r
	MGfz2b6eXXU1DuereFbhBcP9/RVimFcVVrF7h+Gbp4Nzi5weZ/i/GkjWuv43/6C4LmmqSQmhqf0
	Qg8osOxsBXQ==
X-Received: from oocjc7.prod.google.com ([2002:a05:6820:a787:b0:71a:ef5f:73d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:16a4:b0:71c:2189:a83
 with SMTP id 006d021491bc7-71c62364c0dmr7793163eaf.31.1797291431599; Mon, 14
 Dec 2026 15:37:11 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:25 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-13-irogers@google.com>
Subject: [RFC PATCH v4 12/15] selftests/perf_events: Add Minimal DWARF CFI
 deferred user unwind test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a multi-architecture kselftest (unwind_user_cfi) under
tools/testing/selftests/perf_events/ exercising deferred user-space
callchain unwinding (PERF_RECORD_CALLCHAIN_DEFERRED) compiled with
-O2 -fomit-frame-pointer -fasynchronous-unwind-tables across:
 1. Standard SP-based frames with the architectural frame-pointer
    register (%rbp / x29 / s0) explicitly clobbered
 2. Dynamic alloca() VLA FP-based frames (DW_CFA_def_cfa_register)
 3. 64-byte stack-realigned frames (DRAP on x86-64)
 4. Shrink-wrapped early-return functions (remember_state/restore_state)
 5. Anonymous RX JIT-style frame-pointer stubs lacking .eh_frame_hdr
    (including a >16-byte AArch64 frame testing state->sp_valid across
    FP -> CFI transitions), exercising per-frame CFI -> FP -> CFI -> FP
    -> CFI fallback and negative VMA caching in find_user_eh_frame_hdr()
 6. Signal-interrupted canonical PLT stubs lacking .eh_frame FDEs (as
    emitted by ld.lld), exercising signal trampoline unwinding and
    unwind_user_cfi_plt_frame() recovery back to an FP-clobbered caller

Define __always_inline locally, clear Thumb bit 0 on __arm__ in
caller_return_ip(), read data_head without 64-bit libatomic helpers,
preserve errno across cleanup on setup errors, and inspect
PERF_RECORD_SAMPLE records for PERF_CONTEXT_USER_DEFERRED so the test
only skips when the kernel lacks CONFIG_UNWIND_USER and fails if deferred
delivery was promised without emitting PERF_RECORD_CALLCHAIN_DEFERRED.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   4 +-
 .../selftests/perf_events/unwind_user_cfi.c   | 735 ++++++++++++++++++
 3 files changed, 739 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/unwind_user_cfi.c

diff --git a/tools/testing/selftests/perf_events/.gitignore b/tools/testing/selftests/perf_events/.gitignore
index 4931b3b6bbd3..4567b6563646 100644
--- a/tools/testing/selftests/perf_events/.gitignore
+++ b/tools/testing/selftests/perf_events/.gitignore
@@ -3,3 +3,4 @@ sigtrap_threads
 remove_on_exec
 watermark_signal
 mmap
+unwind_user_cfi
diff --git a/tools/testing/selftests/perf_events/Makefile b/tools/testing/selftests/perf_events/Makefile
index 2e5d85770dfe..6a3a774544e8 100644
--- a/tools/testing/selftests/perf_events/Makefile
+++ b/tools/testing/selftests/perf_events/Makefile
@@ -2,5 +2,7 @@
 CFLAGS += -Wl,-no-as-needed -Wall $(KHDR_INCLUDES)
 LDFLAGS += -lpthread
 
-TEST_GEN_PROGS := sigtrap_threads remove_on_exec watermark_signal mmap
+TEST_GEN_PROGS := sigtrap_threads remove_on_exec watermark_signal mmap unwind_user_cfi
 include ../lib.mk
+
+$(OUTPUT)/unwind_user_cfi: CFLAGS += $(TOOLS_INCLUDES) -O2 -fomit-frame-pointer -fasynchronous-unwind-tables
diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
new file mode 100644
index 000000000000..0a6ccdf29683
--- /dev/null
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -0,0 +1,735 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * unwind_user_cfi.c - Multi-arch selftest for Minimal DWARF CFI user unwinding.
+ *
+ * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
+ * accurately walks user callchains compiled with -fomit-frame-pointer across:
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *      explicitly clobbered to defeat FP unwinding
+ *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
+ *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
+ *   4. Multi-return shrink-wrapped epilogue functions (remember/restore_state)
+ *   5. Anonymous RX JIT-style frame-pointer stubs lacking .eh_frame_hdr,
+ *      verifying per-frame CFI -> FP -> CFI -> FP -> CFI hybrid fallback and
+ *      negative VMA caching in find_user_eh_frame_hdr()
+ *   6. Signal-interrupted canonical PLT stubs lacking .eh_frame FDEs
+ *      (as emitted by ld.lld), verifying unwind_user_cfi_plt_frame() recovery
+ *      across signal trampoline -> PLT stub -> FP-clobbered caller -> main
+ */
+
+#define _GNU_SOURCE
+#include <alloca.h>
+#include <endian.h>
+#include <errno.h>
+#include <inttypes.h>
+#include <link.h>
+#include <linux/perf_event.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "../kselftest.h"
+
+#undef __always_inline
+#define __always_inline	inline __attribute__((always_inline))
+#define noinline	__attribute__((noinline))
+#if __has_attribute(noclone)
+#define __noclone	__attribute__((noclone))
+#else
+#define __noclone
+#endif
+#define __aligned(x)	__attribute__((aligned(x)))
+
+struct perf_record_sample_cc {
+	struct perf_event_header header;
+	uint64_t ip;
+	uint64_t nr;
+	uint64_t ips[];
+};
+
+struct perf_record_deferred {
+	struct perf_event_header header;
+	uint64_t cookie;
+	uint64_t nr;
+	uint64_t ips[];
+};
+
+/*
+ * Tiny architecture-specific machine-code stubs for:
+ *   int jit_stub(int (*fn)(int), int arg);
+ *
+ * Mapped into an anonymous PROT_READ | PROT_EXEC VMA without an ELF header or
+ * PT_GNU_EH_FRAME segment. Each stub establishes a standard architectural
+ * frame-pointer record before calling fn(arg), forcing unwind_user_next() to
+ * fall back from UNWIND_USER_TYPE_CFI to UNWIND_USER_TYPE_FP on the JIT frames
+ * and resume UNWIND_USER_TYPE_CFI on the surrounding -fomit-frame-pointer C
+ * frames.
+ */
+#if defined(__x86_64__)
+#define HAVE_JIT_FP_STUB 1
+static const uint8_t jit_stub_code[] = {
+	0xf3, 0x0f, 0x1e, 0xfa,		/* endbr64 */
+	0x55,				/* push   %rbp */
+	0x48, 0x89, 0xe5,		/* mov    %rsp, %rbp */
+	0x48, 0x89, 0xf8,		/* mov    %rdi, %rax */
+	0x89, 0xf7,			/* mov    %esi, %edi */
+	0xff, 0xd0,			/* call   *%rax */
+	0x5d,				/* pop    %rbp */
+	0xc3,				/* ret */
+};
+#elif defined(__i386__)
+#define HAVE_JIT_FP_STUB 1
+static const uint8_t jit_stub_code[] = {
+	0xf3, 0x0f, 0x1e, 0xfb,		/* endbr32 */
+	0x55,				/* push   %ebp */
+	0x89, 0xe5,			/* mov    %esp, %ebp */
+	0x83, 0xec, 0x04,		/* sub    $4, %esp */
+	0xff, 0x75, 0x0c,		/* pushl  12(%ebp) */
+	0xff, 0x55, 0x08,		/* call   *8(%ebp) */
+	0x83, 0xc4, 0x08,		/* add    $8, %esp */
+	0x5d,				/* pop    %ebp */
+	0xc3,				/* ret */
+};
+#elif defined(__aarch64__)
+#define HAVE_JIT_FP_STUB 1
+#define HAVE_JIT_FP_STUB_LE32 1
+/*
+ * Allocate a 32-byte frame (> 16 bytes) with {x29, x30} at [sp, #0] per
+ * AArch64 PCS so fp + 16 != caller_sp, exercising state->sp_valid tracking.
+ */
+static const uint32_t jit_stub_code[] = {
+	0xd503245fU,			/* bti    c */
+	0xa9be7bfdU,			/* stp    x29, x30, [sp, #-32]! */
+	0x910003fdU,			/* mov    x29, sp */
+	0xaa0003e9U,			/* mov    x9, x0 */
+	0x2a0103e0U,			/* mov    w0, w1 */
+	0xd63f0120U,			/* blr    x9 */
+	0xa8c27bfdU,			/* ldp    x29, x30, [sp], #32 */
+	0xd65f03c0U,			/* ret */
+};
+#elif defined(__riscv) && __riscv_xlen == 64
+#define HAVE_JIT_FP_STUB 1
+#define HAVE_JIT_FP_STUB_LE32 1
+static const uint32_t jit_stub_code[] = {
+	0xff010113U,			/* addi   sp, sp, -16 */
+	0x00813023U,			/* sd     s0, 0(sp) */
+	0x00113423U,			/* sd     ra, 8(sp) */
+	0x01010413U,			/* addi   s0, sp, 16 */
+	0x00050313U,			/* mv     t1, a0 */
+	0x00058513U,			/* mv     a0, a1 */
+	0x000300e7U,			/* jalr   ra, 0(t1) */
+	0x00813083U,			/* ld     ra, 8(sp) */
+	0x00013403U,			/* ld     s0, 0(sp) */
+	0x01010113U,			/* addi   sp, sp, 16 */
+	0x00008067U,			/* ret */
+};
+#else
+#define HAVE_JIT_FP_STUB 0
+#endif
+
+static int (*g_jit_fn)(int (*fn)(int), int arg);
+
+static uintptr_t expect_ip_leaf;
+static uintptr_t expect_ip_shrink;
+static uintptr_t expect_ip_jit;
+static uintptr_t expect_ip_bridge;
+static uintptr_t expect_ip_drap;
+static uintptr_t expect_ip_vla;
+static uintptr_t expect_ip_clobber;
+static uintptr_t expect_ip_main;
+
+static __always_inline uintptr_t caller_return_ip(void)
+{
+	uintptr_t ip = (uintptr_t)__builtin_extract_return_addr(__builtin_return_address(0));
+
+#ifdef __arm__
+	ip &= ~(uintptr_t)1;
+#endif
+	return ip;
+}
+
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
+	defined(__riscv)
+#define HAVE_PLT_STUB_TEST 1
+
+static uintptr_t expect_ip_plt_main;
+
+/*
+ * Canonical PLT stub emitted in .text without .cfi_startproc (no FDE) plus a
+ * page-aligned GOT slot. Protecting plt_test_got with PROT_NONE forces a
+ * deterministic SIGSEGV right on the PLT GOT dereference; the signal handler
+ * restores PROT_READ | PROT_WRITE and sleeps to capture a deferred unwind
+ * walking signal handler -> sigreturn -> PLT stub -> FP-clobbered caller.
+ */
+union plt_got_page {
+	void (*fn)(void);
+	uint8_t page[65536];
+};
+
+extern union plt_got_page plt_test_got;
+union plt_got_page __aligned(65536) plt_test_got;
+
+extern void plt_test_stub(void);
+extern void plt_test_ret(void);
+
+#if defined(__x86_64__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	".byte 0xf3, 0x0f, 0x1e, 0xfa\n" /* endbr64 */
+	"ret\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	".byte 0xff, 0x35, 0, 0, 0, 0\n"
+	".byte 0xff, 0x25, 2, 0, 0, 0\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"jmp *plt_test_got(%rip)\n"
+	".byte 0x68, 0, 0, 0, 0\n"
+	".byte 0xe9\n"
+	".long plt_test_plt0 - (. + 4)\n"
+	".popsection\n"
+);
+#elif defined(__i386__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	".byte 0xf3, 0x0f, 0x1e, 0xfb\n" /* endbr32 */
+	"ret\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	".byte 0xff, 0xb3, 4, 0, 0, 0\n"
+	".byte 0xff, 0xa3, 8, 0, 0, 0\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	".byte 0xff, 0xa3, 0, 0, 0, 0\n"
+	".byte 0x68, 0, 0, 0, 0\n"
+	".byte 0xe9\n"
+	".long plt_test_plt0 - (. + 4)\n"
+	".popsection\n"
+);
+#elif defined(__aarch64__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	".inst 0xd503245f\n" /* bti c */
+	"ret\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"adrp x16, plt_test_got\n"
+	"ldr x17, [x16, :lo12:plt_test_got]\n"
+	"add x16, x16, :lo12:plt_test_got\n"
+	"br x17\n"
+	".popsection\n"
+);
+#elif defined(__riscv)
+#if __riscv_xlen == 64
+#define RV_PLT_LD "ld"
+#else
+#define RV_PLT_LD "lw"
+#endif
+asm(
+	".pushsection .text\n"
+	".option push\n"
+	".option norvc\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	"ret\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"1:\n"
+	"auipc t3, %pcrel_hi(plt_test_got)\n"
+	RV_PLT_LD " t3, %pcrel_lo(1b)(t3)\n"
+	"jalr t1, t3\n"
+	"nop\n"
+	".option pop\n"
+	".popsection\n"
+);
+#endif
+
+static volatile sig_atomic_t plt_sigsegv_hits;
+static size_t plt_prot_sz;
+
+noinline __noclone
+static void plt_sigsegv_handler(int sig)
+{
+	struct timespec ts = { .tv_sec = 0, .tv_nsec = 1000 * 1000 };
+
+	(void)sig;
+	if (plt_sigsegv_hits++)
+		_exit(1);
+
+	if (syscall(__NR_mprotect, &plt_test_got, plt_prot_sz,
+		    PROT_READ | PROT_WRITE) != 0)
+		_exit(1);
+
+	nanosleep(&ts, /*rem=*/NULL);
+}
+
+noinline __noclone
+static int cfi_plt_caller(int x)
+{
+#if defined(__x86_64__)
+	register long bad_fp asm("rbp") = 0x2468ace0L + x;
+#elif defined(__aarch64__)
+	register long bad_fp asm("x29") = 0x2468ace0L + x;
+#elif defined(__riscv)
+	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#else
+	long bad_fp = 0x2468ace0L + x;
+#endif
+	char pad[32];
+
+	expect_ip_plt_main = caller_return_ip();
+	asm volatile("" : "+r"(x));
+	memset(pad, x, sizeof(pad));
+	asm volatile("" : "+r"(bad_fp), "+m"(pad) :: "memory");
+#if defined(__i386__)
+	{
+		void *got_ptr = &plt_test_got;
+
+		asm volatile("xchgl %%ebx, %%eax\n\t"
+			     "call plt_test_stub\n\t"
+			     "xchgl %%ebx, %%eax\n\t"
+			     : "+a"(got_ptr) : : "cc", "memory");
+	}
+#else
+	plt_test_stub();
+#endif
+	return (int)bad_fp ^ pad[0];
+}
+#else
+#define HAVE_PLT_STUB_TEST 0
+#endif
+
+static long sys_perf_event_open(struct perf_event_attr *attr, pid_t pid,
+				int cpu, int group_fd, unsigned long flags)
+{
+	return syscall(__NR_perf_event_open, attr, pid, cpu, group_fd, flags);
+}
+
+noinline __noclone
+static void cfi_do_nanosleep(const struct timespec *ts)
+{
+	expect_ip_leaf = caller_return_ip();
+	asm volatile("" ::: "memory");
+	nanosleep(ts, /*rem=*/NULL);
+	asm volatile("" ::: "memory");
+}
+
+noinline __noclone
+static void cfi_leaf_sleep(void)
+{
+	struct timespec ts = { .tv_sec = 0, .tv_nsec = 1000 * 1000 };
+
+	expect_ip_shrink = caller_return_ip();
+	asm volatile("" ::: "memory");
+	cfi_do_nanosleep(&ts);
+	asm volatile("" ::: "memory");
+}
+
+/* 4. Shrink-wrapped early-return epilogue before main call */
+noinline __noclone
+static int cfi_shrink_wrap(int mode)
+{
+	expect_ip_jit = caller_return_ip();
+	if (mode < 0)
+		return -1;
+
+	{
+		char pad[32];
+
+		memset(pad, mode, sizeof(pad));
+		asm volatile("" : "+m"(pad) :: "memory");
+		cfi_leaf_sleep();
+		return pad[0];
+	}
+}
+
+/*
+ * 5. Hybrid CFI -> FP -> CFI -> FP -> CFI bridge:
+ *    cfi_pre_jit -> jit_stub #1 -> cfi_jit_bridge -> cfi_mid_jit ->
+ *    jit_stub #2 -> cfi_shrink_wrap
+ *
+ * Invoking the anonymous RX JIT stub twice with -fomit-frame-pointer C frames
+ * in between exercises both per-frame CFI<->FP transitions and negative VMA
+ * cache insertion + hit in find_user_eh_frame_hdr().
+ */
+noinline __noclone
+static int cfi_mid_jit(int x)
+{
+	size_t sz;
+	char *pad;
+	int res;
+
+	expect_ip_bridge = caller_return_ip();
+	asm volatile("" : "+r"(x));
+	sz = (size_t)((x & 0xf) + 32);
+	pad = alloca(sz);
+	memset(pad, x + 5, sz);
+	asm volatile("" : "+m"(*(char (*)[32])pad) :: "memory");
+	res = g_jit_fn ? g_jit_fn(cfi_shrink_wrap, x) : cfi_shrink_wrap(x);
+	asm volatile("" : "+m"(*(char (*)[32])pad) :: "memory");
+	return res + pad[0];
+}
+
+noinline __noclone
+static int cfi_jit_bridge(int x)
+{
+	char pad[32];
+	int res;
+
+	memset(pad, x + 7, sizeof(pad));
+	asm volatile("" : "+m"(pad) :: "memory");
+	res = cfi_mid_jit(x);
+	asm volatile("" : "+m"(pad) :: "memory");
+	return res + pad[0];
+}
+
+noinline __noclone
+static int cfi_pre_jit(int x)
+{
+	size_t sz;
+	char *pad;
+	int res;
+
+	expect_ip_drap = caller_return_ip();
+	asm volatile("" : "+r"(x));
+	sz = (size_t)((x & 0xf) + 32);
+	pad = alloca(sz);
+	memset(pad, x + 9, sz);
+	asm volatile("" : "+m"(*(char (*)[32])pad) :: "memory");
+	res = g_jit_fn ? g_jit_fn(cfi_jit_bridge, x) : cfi_jit_bridge(x);
+	asm volatile("" : "+m"(*(char (*)[32])pad) :: "memory");
+	return res + pad[0];
+}
+
+/* 3. 64-byte aligned local buffer forcing stack realignment (DRAP on x86-64) */
+noinline __noclone
+static int cfi_drap_realigned(int x)
+{
+	uint8_t __aligned(64) aligned_buf[128];
+
+	expect_ip_vla = caller_return_ip();
+	memset(aligned_buf, x + 3, sizeof(aligned_buf));
+	asm volatile("" : "+m"(aligned_buf) :: "memory");
+	return cfi_pre_jit(x) + aligned_buf[0];
+}
+
+/* 2. Dynamic VLA / alloca() forcing FP-based CFA (DW_CFA_def_cfa_register) */
+noinline __noclone
+static int cfi_vla_fp_frame(int n)
+{
+	size_t sz;
+	char *dyn;
+	int res;
+
+	expect_ip_clobber = caller_return_ip();
+	asm volatile("" : "+r"(n));
+	sz = (size_t)((n & 0x3f) + 32);
+	dyn = alloca(sz);
+
+	memset(dyn, n, sz);
+	asm volatile("" : "+m"(*(char (*)[32])dyn) :: "memory");
+	res = cfi_drap_realigned(n + dyn[0]);
+	asm volatile("" : "+m"(*(char (*)[32])dyn) :: "memory");
+	return res + dyn[1];
+}
+
+/* 1. SP-based frame with FP (%rbp / x29 / s0) clobbered to defeat FP unwinding */
+noinline __noclone
+static int cfi_clobber_fp(int x)
+{
+#if defined(__x86_64__)
+	register long bad_fp asm("rbp") = 0x13579bdfL + x;
+#elif defined(__aarch64__)
+	register long bad_fp asm("x29") = 0x13579bdfL + x;
+#elif defined(__riscv)
+	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#else
+	long bad_fp = 0x13579bdfL + x;
+#endif
+	char pad[48];
+
+	expect_ip_main = caller_return_ip();
+	asm volatile("" : "+r"(x));
+	memset(pad, x, sizeof(pad));
+	asm volatile("" : "+r"(bad_fp), "+m"(pad) :: "memory");
+	return cfi_vla_fp_frame(x + 1) ^ (int)bad_fp ^ pad[1];
+}
+
+static int check_main_eh_frame_cb(struct dl_phdr_info *info, size_t size,
+				  void *data)
+{
+	bool *has_eh_frame = data;
+
+	(void)size;
+	if (!info->dlpi_name || info->dlpi_name[0] != '\0')
+		return 0;
+
+	for (int i = 0; i < info->dlpi_phnum; i++) {
+		if (info->dlpi_phdr[i].p_type == PT_GNU_EH_FRAME &&
+		    info->dlpi_phdr[i].p_memsz > 0) {
+			*has_eh_frame = true;
+			return 1;
+		}
+	}
+	return 1;
+}
+
+int main(void)
+{
+	struct perf_event_attr attr;
+	struct perf_event_mmap_page *mpage;
+	size_t page_sz = (size_t)sysconf(_SC_PAGESIZE);
+	size_t mmap_len = (1 + 16) * page_sz;
+	void *jit_page = MAP_FAILED;
+	uint8_t *ring;
+	uint64_t head, tail;
+	bool got_deferred = false, saw_deferred_context = false;
+	bool saw_leaf = false, saw_shrink = false, saw_jit = false;
+	bool saw_bridge = false, saw_drap = false, saw_vla = false;
+	bool saw_clobber = false, saw_main = false;
+	bool saw_full_chain = false;
+	bool plt_ran = false, saw_plt_stub = false, saw_plt_main = false;
+	bool saw_plt_chain = false;
+	bool has_eh_frame = false;
+	int fd, arg = 1;
+
+	ksft_print_header();
+
+#if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
+	!defined(__arm__) && !defined(__riscv)
+	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
+#endif
+
+	dl_iterate_phdr(check_main_eh_frame_cb, &has_eh_frame);
+	if (!has_eh_frame)
+		ksft_exit_skip("Test binary lacks PT_GNU_EH_FRAME\n");
+
+#if HAVE_JIT_FP_STUB
+	jit_page = mmap(/*addr=*/NULL, page_sz, PROT_READ | PROT_WRITE,
+			MAP_PRIVATE | MAP_ANONYMOUS, /*fd=*/-1, /*offset=*/0);
+	if (jit_page != MAP_FAILED) {
+#ifdef HAVE_JIT_FP_STUB_LE32
+		uint32_t *dst = jit_page;
+
+		for (size_t i = 0; i < sizeof(jit_stub_code) / sizeof(jit_stub_code[0]); i++)
+			dst[i] = htole32(jit_stub_code[i]);
+#else
+		memcpy(jit_page, jit_stub_code, sizeof(jit_stub_code));
+#endif
+		if (mprotect(jit_page, page_sz, PROT_READ | PROT_EXEC) == 0) {
+			__builtin___clear_cache((char *)jit_page,
+						(char *)jit_page + sizeof(jit_stub_code));
+			g_jit_fn = (int (*)(int (*)(int), int))jit_page;
+		} else {
+			ksft_print_msg("W^X JIT mprotect unavailable (%s); skipping JIT stub\n",
+				       strerror(errno));
+			munmap(jit_page, page_sz);
+			jit_page = MAP_FAILED;
+		}
+	}
+#endif
+
+	memset(&attr, 0, sizeof(attr));
+	attr.type = PERF_TYPE_SOFTWARE;
+	attr.size = sizeof(attr);
+	attr.config = PERF_COUNT_SW_CONTEXT_SWITCHES;
+	attr.sample_period = 1;
+	attr.sample_type = PERF_SAMPLE_IP | PERF_SAMPLE_CALLCHAIN;
+	attr.disabled = 1;
+	attr.defer_callchain = 1;
+	attr.defer_output = 1;
+
+	fd = (int)sys_perf_event_open(&attr, /*pid=*/0, /*cpu=*/-1,
+				      /*group_fd=*/-1, /*flags=*/0);
+	if (fd < 0) {
+		int err = errno;
+
+		if (jit_page != MAP_FAILED)
+			munmap(jit_page, page_sz);
+		if (err == EACCES || err == EPERM || err == EINVAL ||
+		    err == ENOSYS)
+			ksft_exit_skip("perf_event_open(defer_callchain) unavailable: %s\n",
+				       strerror(err));
+		ksft_exit_fail_msg("perf_event_open failed: %s\n",
+				   strerror(err));
+	}
+
+	mpage = mmap(/*addr=*/NULL, mmap_len, PROT_READ | PROT_WRITE,
+		     MAP_SHARED, fd, /*offset=*/0);
+	if (mpage == MAP_FAILED) {
+		int err = errno;
+
+		if (jit_page != MAP_FAILED)
+			munmap(jit_page, page_sz);
+		close(fd);
+		ksft_exit_fail_msg("mmap failed: %s\n", strerror(err));
+	}
+
+	ioctl(fd, PERF_EVENT_IOC_RESET, 0);
+	ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);
+
+	asm volatile("" : "+r"(arg));
+	cfi_clobber_fp(arg);
+
+#if HAVE_PLT_STUB_TEST
+	if (page_sz <= sizeof(plt_test_got)) {
+		struct sigaction sa, old_sa;
+
+		plt_prot_sz = page_sz;
+		plt_sigsegv_hits = 0;
+		plt_test_got.fn = plt_test_ret;
+		memset(&sa, 0, sizeof(sa));
+		sa.sa_handler = plt_sigsegv_handler;
+		if (sigaction(SIGSEGV, &sa, &old_sa) == 0) {
+			if (mprotect(&plt_test_got, page_sz, PROT_NONE) == 0) {
+				plt_ran = true;
+				cfi_plt_caller(arg);
+			}
+			sigaction(SIGSEGV, &old_sa, /*oldact=*/NULL);
+		}
+	}
+#endif
+
+	ioctl(fd, PERF_EVENT_IOC_DISABLE, 0);
+
+	ring = (uint8_t *)mpage + page_sz;
+	head = *(const volatile __typeof__(mpage->data_head) *)&mpage->data_head;
+	__atomic_thread_fence(__ATOMIC_ACQUIRE);
+	tail = mpage->data_tail;
+
+	while (tail < head) {
+		size_t mask = 16 * page_sz - 1;
+		struct perf_event_header *hdr =
+			(struct perf_event_header *)(ring + (tail & mask));
+
+		if (!hdr->size)
+			break;
+
+		if (hdr->type == PERF_RECORD_SAMPLE &&
+		    hdr->size >= sizeof(struct perf_record_sample_cc)) {
+			struct perf_record_sample_cc *sample = (void *)hdr;
+			uint64_t max_nr = (hdr->size - sizeof(*sample)) /
+					  sizeof(sample->ips[0]);
+			uint64_t nr = sample->nr < max_nr ? sample->nr : max_nr;
+
+			for (uint64_t i = 0; i < nr; i++) {
+				if (sample->ips[i] == PERF_CONTEXT_USER_DEFERRED)
+					saw_deferred_context = true;
+			}
+		} else if (hdr->type == PERF_RECORD_CALLCHAIN_DEFERRED &&
+			   hdr->size >= sizeof(struct perf_record_deferred)) {
+			struct perf_record_deferred *rec = (void *)hdr;
+			uint64_t max_nr = (hdr->size - sizeof(*rec)) /
+					  sizeof(rec->ips[0]);
+			uint64_t nr = rec->nr < max_nr ? rec->nr : max_nr;
+			bool c_leaf = false, c_shrink = false, c_bridge = false;
+			bool c_drap = false, c_vla = false, c_clobber = false;
+			bool c_main = false, c_jit_ok = false;
+			bool c_plt_stub = false, c_plt_main = false;
+			unsigned int c_jit_hits = 0;
+
+			got_deferred = true;
+			for (uint64_t i = 0; i < nr; i++) {
+				uintptr_t ip = (uintptr_t)rec->ips[i];
+
+				if (ip == expect_ip_leaf)
+					c_leaf = true;
+				else if (ip == expect_ip_shrink)
+					c_shrink = true;
+				else if (ip == expect_ip_jit)
+					c_jit_hits++;
+				else if (ip == expect_ip_bridge)
+					c_bridge = true;
+				else if (ip == expect_ip_drap)
+					c_drap = true;
+				else if (ip == expect_ip_vla)
+					c_vla = true;
+				else if (ip == expect_ip_clobber)
+					c_clobber = true;
+				else if (ip == expect_ip_main)
+					c_main = true;
+#if HAVE_PLT_STUB_TEST
+				if (ip >= (uintptr_t)plt_test_stub &&
+				    ip < (uintptr_t)plt_test_stub + 16)
+					c_plt_stub = true;
+				else if (expect_ip_plt_main &&
+					 ip == expect_ip_plt_main)
+					c_plt_main = true;
+#endif
+			}
+
+#if HAVE_JIT_FP_STUB
+			if (g_jit_fn) {
+				uintptr_t jb = (uintptr_t)jit_page;
+
+				c_jit_ok = expect_ip_jit >= jb &&
+					   expect_ip_jit < jb + sizeof(jit_stub_code) &&
+					   c_jit_hits >= 2;
+			} else {
+				c_jit_ok = c_jit_hits >= 1;
+			}
+#else
+			c_jit_ok = c_jit_hits >= 1;
+#endif
+			saw_leaf |= c_leaf;
+			saw_shrink |= c_shrink;
+			saw_jit |= c_jit_ok;
+			saw_bridge |= c_bridge;
+			saw_drap |= c_drap;
+			saw_vla |= c_vla;
+			saw_clobber |= c_clobber;
+			saw_main |= c_main;
+
+			if (c_leaf && c_shrink && c_jit_ok && c_bridge &&
+			    c_drap && c_vla && c_clobber && c_main)
+				saw_full_chain = true;
+
+			saw_plt_stub |= c_plt_stub;
+			saw_plt_main |= c_plt_main;
+			if (c_plt_stub && c_plt_main)
+				saw_plt_chain = true;
+		}
+		tail += hdr->size;
+	}
+
+	munmap(mpage, mmap_len);
+	if (jit_page != MAP_FAILED)
+		munmap(jit_page, page_sz);
+	close(fd);
+
+	if (!got_deferred) {
+		if (saw_deferred_context)
+			ksft_exit_fail_msg("PERF_CONTEXT_USER_DEFERRED without deferred sample\n");
+		ksft_exit_skip("Kernel lacks CONFIG_UNWIND_USER (no deferred samples)\n");
+	}
+
+	ksft_set_plan(2);
+	ksft_print_msg("def=%d ok=%d leaf=%d shr=%d jit=%d br=%d drap=%d vla=%d fp=%d "
+		       "entry=%d plt=%d/%d\n",
+		       got_deferred, saw_full_chain, saw_leaf, saw_shrink,
+		       saw_jit, saw_bridge, saw_drap, saw_vla, saw_clobber,
+		       saw_main, saw_plt_stub, saw_plt_main);
+
+	ksft_test_result(saw_full_chain,
+			 "unwind_user Minimal DWARF CFI across SP, VLA, DRAP, shrink-wrap, and hybrid JIT FP frames\n");
+	if (plt_ran)
+		ksft_test_result(saw_plt_chain,
+				 "unwind_user Minimal DWARF CFI across signal-interrupted FDE-less PLT stub\n");
+	else
+		ksft_test_result_skip("FDE-less PLT stub test unavailable on this target\n");
+	ksft_finished();
+}
-- 
2.56.1.987.g2ec0ab4260-goog

