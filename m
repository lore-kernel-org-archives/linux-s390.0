Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291583;
	b=ER+YVTP290nkkNywvTh6QxkVJ1lu9MMaiggccYMdn0Nw9JoTN0I3fvJRG+PXZoAdXvpM
	 nPxRXu2zXojJyeu8fydnTsRyrb4FL2d/jnRwPmP33Au00cpfGyFUfdN2LVp9/uGi/UUPa
	 ePWNrrXfhypFj7SORxDpM0lTL24QtCwe0FC5VEMA7VNX79RqlXItA8x1CqbiPTbcjpzJl
	 0aQSjNcsJGSNRZcf+uEJsLdOnguYh00fhUq1MwY7LWWX/yODwx3o1qvza+nftx01a6RAg
	 QH0lW5lSdH9zQeiO1kwTMfIZS4Xw8ZaYVTftjSBcwrUmbOW7J0/j5QlVnV1lpNh1Rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Bxu2V6yeRoC9mi1ykmj4JjvkPee6NloRxrf0wd3tN+Y=;
	b=jMr/cg3clc3nXP+pnQE49yFXbAlziq9Llm1csYfct3tT68RzQp3ys2ygCw7MiUVL5z1l
	 bAnrNS4sqK9ISv9gL8QvcTR3eM7IPgXy3TEExtEDK+cfKoIu1H3Z3mYNnlcGRlnhkYZxm
	 9EBR+usYziCfrPM9b6cguf8Qu/MOBfQsrxj5P5YxCt7Z3SweIoBWF5WXLFxKwO3mhxlo1
	 iVYFYPQYaaCa612xniaO7lz9nYeedeOkRllIq+2iHuK4zEB7CILbjcTmTGNrwfY3l1MGT
	 efFlMSKljkr2FIMdMi5E/Yx9XdSzYOooobmS5b/gX+Bnfnk7oTTIK2QC/CxOHaZ/ELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fuTIqAjn;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00858606A681
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00858606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fuTIqAjn
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so414981c88.1
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291582; x=1797896382; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bxu2V6yeRoC9mi1ykmj4JjvkPee6NloRxrf0wd3tN+Y=;
        b=fuTIqAjnld0nsrMxbQbyMMnab12BnAwIEXIMtmbWfnrvvNbp+O0XF6dcqwt6NEZLyG
         fjpUaBRbMPDALXju5xWF+YNFS7lBLaemEt0eaYZ9yBJchtRAXcEFCX7qyV+yHD9ojx9Z
         KhdIRhpDK6zcavFXlX4z1eYgQ8kXaKGbqWhytfoCtsR6ukT0opc7pYn/RVtYz2ny2TjC
         6Yi4jpqY/ownIzMWxBrHWAwLqf5yxLOQTFzpkBa86JhtLXwhYEy0v1BH1JRG8iu2KXsS
         Bpnvtk1t6H7jemH5NZjljZgtDghg2uGwaavFgUdLf8HVBfm/Yivq6iAZ9PTTa0wWKUES
         NdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291582; x=1797896382;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bxu2V6yeRoC9mi1ykmj4JjvkPee6NloRxrf0wd3tN+Y=;
        b=inBVdR14tNw3/JXR2HzJKvR0d9GOt6wANr3YnFfc4MFWctgUO26V/kkj9pIj7zmIUi
         r36LdnMNi8oG8k5P9qWeu6Ru1GmIiCLPg6FgZz1MLj0DM/OKunWSXA2TogulnDY0mEXG
         Xnul8zluMpcHrDc8jDsvBgN7Y+0S4ciJDleIuP6flBRtYa6XaSPCWhjCgUcTQJN4keyb
         Gnv2bgam9expxNmP3iXFVBUjlwL7hBsyaaL8CnpbZQ6RbRJSkQOwSIXTCjmKbNwq9cIc
         vzTuvVkPNCTnjNkwT9SCoCUQZkeRzQ2qaBEYqY31yWvWnb0Diau9INPNyO20kGiDdKR1
         sQ9A==
X-Forwarded-Encrypted: i=1; AL+hErHczDW+bQFU9Zc6ijai84cg2/DTcdBFlxJhcKUyukG0zuYpdfb2Dw9Ruf4VE/U2iUvDeK5M1jwzVrIV@vger.kernel.org
X-Gm-Message-State: APuU4Z/95G9Tc5oGDV8zWpJL1Pc+1Ih7o+Ae2n6nIdLfmWeU0Q4Gm7pl
	SR2gpr8CtqKSyMpGzkQPMbfOEN3Zy/DdgFa0LSdT3K90+SO/l3Lb57/tXhydm4J7FlfczFhn4Xf
	X9M0JEoY2Fg==
X-Received: from dlbay7.prod.google.com ([2002:a05:7022:6607:b0:1b5:b713:6bba])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc1a:10b0:1b6:198c:ef32
 with SMTP id a92af1059eb24-1b62518d205mr6192801c88.8.1797291581771; Mon, 14
 Dec 2026 15:39:41 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:21 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-4-irogers@google.com>
Subject: [RFC PATCH v2 03/11] tools headers: Add linux/unwind_dwarf_cfi.h copy
 from the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/unwind_dwarf_cfi.h to
tools/include/linux/unwind_dwarf_cfi.h for host unwinding verification
tools under tools/, and add it to tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/unwind_dwarf_cfi.h | 218 +++++++++++++++++++++++++
 tools/perf/check-headers.sh            |   1 +
 2 files changed, 219 insertions(+)
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h

diff --git a/tools/include/linux/unwind_dwarf_cfi.h b/tools/include/linux/unwind_dwarf_cfi.h
new file mode 100644
index 000000000000..3f341286c44c
--- /dev/null
+++ b/tools/include/linux/unwind_dwarf_cfi.h
@@ -0,0 +1,218 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _LINUX_UNWIND_DWARF_CFI_H
+#define _LINUX_UNWIND_DWARF_CFI_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+/*
+ * Minimal DWARF Call Frame Information (CFI) unwinder subset.
+ *
+ * Evaluates a strictly bounded, non-Turing-complete subset of .eh_frame and
+ * .eh_frame_hdr tables matching SFrame's stack-unwinding state model (plus
+ * fixed-pattern DRAP stack-realignment and signal-frame expressions):
+ *  - Advances PC monotonically through a single FDE (no backward jumps)
+ *  - Tracks CFA = (SP | FP | scratch) + cfa_off or *(FP/SP + cfa_off)
+ *  - Tracks stack save offsets, CFA-relative SP value offsets, and register
+ *    moves for SP, FP, and RA (ignoring callee-saved GPR spills)
+ *  - Rejects general DWARF expressions and DW_EH_PE_indirect FDE/table pointer
+ *    encodings (skipping CIE personality and LSDA fields without dereferencing).
+ */
+
+/* Hard safety bounds enforced on CIE/FDE lengths, offsets, and state stack */
+#define DWARF_CFI_MAX_CIE_LEN		128U
+#define DWARF_CFI_MAX_FDE_LEN		4096U
+#define DWARF_CFI_MAX_CIE_DELTA		(64U * 1024U * 1024U)
+#define DWARF_CFI_MAX_FDE_COUNT		(4U * 1024U * 1024U)
+#define DWARF_CFI_MAX_STATE_STACK	4U
+
+/**
+ * enum dwarf_cfi_cfa_rule - Addressing mode for computing the CFA
+ * @DWARF_CFI_CFA_UNDEFINED: CFA rule has not been established yet.
+ * @DWARF_CFI_CFA_SP: CFA = stack pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP: CFA = frame pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP_INDIRECT: DRAP stack realignment: CFA = *(FP + cfa_off).
+ * @DWARF_CFI_CFA_SP_INDIRECT: Signal trampoline frame: CFA = *(SP + cfa_off).
+ * @DWARF_CFI_CFA_REGISTER: Transient prologue/epilogue scratch register:
+ *                          CFA = reg(cfa_reg) + cfa_off.
+ */
+enum dwarf_cfi_cfa_rule {
+	DWARF_CFI_CFA_UNDEFINED = 0,
+	DWARF_CFI_CFA_SP,
+	DWARF_CFI_CFA_FP,
+	DWARF_CFI_CFA_FP_INDIRECT,
+	DWARF_CFI_CFA_SP_INDIRECT,
+	DWARF_CFI_CFA_REGISTER,
+};
+
+/**
+ * enum dwarf_cfi_rule - Recovery rule for caller's SP, FP, or return address
+ * @DWARF_CFI_RULE_SAME: Register retains its value from the current frame
+ *                       (or defaults to CFA for SP).
+ * @DWARF_CFI_RULE_OFFSET: Saved on the stack at *(CFA + off).
+ * @DWARF_CFI_RULE_FP_OFFSET: Saved relative to FP at *(FP + off) (DRAP frame).
+ * @DWARF_CFI_RULE_SP_OFFSET: Saved relative to SP at *(SP + off) (sigframe).
+ * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @DWARF_CFI_RULE_REGISTER: Saved in another register (DW_CFA_register).
+ * @DWARF_CFI_RULE_UNDEFINED: Explicitly undefined (DW_CFA_undefined); marks
+ *                            the bottom of a stack (e.g. _start or clone).
+ */
+enum dwarf_cfi_rule {
+	DWARF_CFI_RULE_SAME = 0,
+	DWARF_CFI_RULE_OFFSET,
+	DWARF_CFI_RULE_FP_OFFSET,
+	DWARF_CFI_RULE_SP_OFFSET,
+	DWARF_CFI_RULE_VAL_OFFSET,
+	DWARF_CFI_RULE_REGISTER,
+	DWARF_CFI_RULE_UNDEFINED,
+};
+
+/**
+ * struct dwarf_cfi_arch - Architecture DWARF register numbers and word size
+ * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
+ *          otherwise, caller SP = CFA + @sp_off.
+ *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
+ * @ws: Target address/word size in bytes (4 or 8).
+ * @sp_reg: DWARF register number for the stack pointer.
+ * @fp_reg: DWARF register number for the frame pointer.
+ * @ra_reg: Default DWARF return-address column number.
+ */
+struct dwarf_cfi_arch {
+	s32 sp_off;
+	u8 ws;
+	u8 sp_reg;
+	u8 fp_reg;
+	u8 ra_reg;
+};
+
+/**
+ * struct dwarf_cfi_row - Evaluated Minimal DWARF unwind state at a target PC
+ * @cfa_off: Byte offset added to the CFA base register.
+ * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
+ * @fp_off: Byte offset used to load the saved FP when @fp_rule is an offset.
+ * @ra_off: Byte offset used to load the saved RA when @ra_rule is an offset.
+ * @cfa_rule: CFA computation mode (&enum dwarf_cfi_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %DWARF_CFI_CFA_REGISTER.
+ * @sp_rule: Recovery rule for the stack pointer (&enum dwarf_cfi_rule;
+ *           %DWARF_CFI_RULE_SAME indicates caller SP equals CFA).
+ * @sp_reg: DWARF register number holding saved SP when @sp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @fp_rule: Recovery rule for the frame pointer (&enum dwarf_cfi_rule).
+ * @fp_reg: DWARF register number holding saved FP when @fp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @ra_rule: Recovery rule for the return address (&enum dwarf_cfi_rule).
+ * @ra_reg: DWARF register number holding saved RA when @ra_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @signal: True if the CIE carries the 'S' signal/interrupt frame augmentation,
+ *          indicating that the saved PC points directly to the interrupted
+ *          instruction rather than after a call instruction.
+ * @ra_signed: True on AArch64 when DW_CFA_AARCH64_negate_ra_state indicates
+ *             that the saved return address carries a PAC signature.
+ */
+struct dwarf_cfi_row {
+	s32 cfa_off;
+	s32 sp_off;
+	s32 fp_off;
+	s32 ra_off;
+	u8 cfa_rule;
+	u8 cfa_reg;
+	u8 sp_rule;
+	u8 sp_reg;
+	u8 fp_rule;
+	u8 fp_reg;
+	u8 ra_rule;
+	u8 ra_reg;
+	bool signal;
+	bool ra_signed;
+};
+
+/**
+ * struct eh_frame_hdr_entry - Binary-search index entry for an FDE
+ * @start_off: Signed 32-bit offset from the table base (or entry field) to the
+ *             FDE's initial PC location.
+ * @fde_off: Signed 32-bit offset from the table base (or entry field) to the
+ *           start of the FDE record in .eh_frame.
+ */
+struct eh_frame_hdr_entry {
+	s32 start_off;
+	s32 fde_off;
+};
+
+/**
+ * struct dwarf_cfi_user_hdr - Parsed user-space .eh_frame_hdr search table
+ * @hdr_uaddr: Base user virtual address of the .eh_frame_hdr segment.
+ * @table_uaddr: User virtual address of the sorted FDE lookup table.
+ * @fde_cnt: Number of entries in the FDE lookup table (bounded by
+ *           %DWARF_CFI_MAX_FDE_COUNT).
+ * @table_enc: Validated DW_EH_PE_* encoding of table entries
+ *             (datarel|sdata4 or pcrel|sdata4).
+ */
+struct dwarf_cfi_user_hdr {
+	unsigned long	hdr_uaddr;
+	unsigned long	table_uaddr;
+	u32		fde_cnt;
+	u8		table_enc;
+};
+
+#ifdef CONFIG_UNWIND_DWARF_CFI
+
+int dwarf_cfi_eval_fde_kmem(const u8 *fde, const u8 *eh_start,
+			    const u8 *eh_end, unsigned long pc,
+			    const struct dwarf_cfi_arch *arch,
+			    struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_eh_frame_hdr(const u8 *hdr, size_t hdr_size,
+				  const u8 *eh_start, const u8 *eh_end,
+				  unsigned long pc,
+				  const struct dwarf_cfi_arch *arch,
+				  struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_parse_user_eh_frame_hdr(unsigned long hdr_uaddr,
+				      size_t hdr_size, u8 ws,
+				      struct dwarf_cfi_user_hdr *out_hdr);
+
+int dwarf_cfi_unwind_user_table(const struct dwarf_cfi_user_hdr *hdr,
+				unsigned long pc, unsigned long signal_pc,
+				const struct dwarf_cfi_arch *arch,
+				struct dwarf_cfi_row *out_row);
+
+/**
+ * dwarf_cfi_unwind_user_eh_frame_hdr() - Evaluate user-space CFI from user hdr
+ * @hdr_uaddr: User virtual address of the binary's PT_GNU_EH_FRAME segment.
+ * @hdr_size: Size in bytes of the PT_GNU_EH_FRAME segment.
+ * @pc: Target user instruction pointer.
+ * @arch: User architecture DWARF register descriptor (native or compat).
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ *
+ * Convenience wrapper parsing @hdr_uaddr and evaluating the matching FDE for
+ * @pc. Callers unwinding multiple frames from the same mapping should cache
+ * &struct dwarf_cfi_user_hdr via dwarf_cfi_parse_user_eh_frame_hdr() and call
+ * dwarf_cfi_unwind_user_table() directly.
+ *
+ * Return: 0 on success, -ENOENT if @pc is not covered, -EFAULT on unmapped
+ * user memory, or -EINVAL / -EOVERFLOW on invalid encodings.
+ */
+static inline int
+dwarf_cfi_unwind_user_eh_frame_hdr(unsigned long hdr_uaddr, size_t hdr_size,
+				   unsigned long pc,
+				   const struct dwarf_cfi_arch *arch,
+				   struct dwarf_cfi_row *out_row)
+{
+	struct dwarf_cfi_user_hdr hdr;
+	int err;
+
+	if (!arch)
+		return -EINVAL;
+
+	err = dwarf_cfi_parse_user_eh_frame_hdr(hdr_uaddr, hdr_size,
+						arch->ws, &hdr);
+	if (err)
+		return err;
+
+	return dwarf_cfi_unwind_user_table(&hdr, pc, /*signal_pc=*/0, arch,
+					   out_row);
+}
+
+#endif /* CONFIG_UNWIND_DWARF_CFI */
+
+#endif /* _LINUX_UNWIND_DWARF_CFI_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 3e684c851a86..1b1bd04a6690 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -30,6 +30,7 @@ declare -a FILES=(
   "include/linux/hash.h"
   "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
+  "include/linux/unwind_dwarf_cfi.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
   "arch/x86/include/asm/inat_types.h"
-- 
2.56.1.987.g2ec0ab4260-goog

