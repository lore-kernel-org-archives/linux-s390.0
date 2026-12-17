Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486799;
	b=gn+W8/QbAT3a1oUT/CIC9EHIfpXBRWJz/Pdu1y5KbNpxZ9ZV/UiRBkwV6PAg/lbEe/CN
	 kPvUVJvQTix2TT/rDhR+/d61ZanXMkY9iicZrTp38dBf1ZK5Vwm4NRUi7bdfTED4vwOw0
	 PjSP6zEcqSN5bbY/9OWkMlsNk2S8EhIXi2LYseR53lfuLKfTVdsP+0GXh/2tKfyX3Aql0
	 6vxHERdLamdPeqN05UXGyYVH0FTd4NpvvZqdZkG8E5d+I3gheKnwovMjBoeYAeYPptAFH
	 Dcz3UN6KlEPCkUGBXCcrPCSTM8NeS/pDYIe+8nh9Vj7MS2vocRGQWoS1GCyupJWyQmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sJaADSr7RP1tLLshbrsdD+2heYgVnIqJniXppL3ivcw=;
	b=wMxsdxdAqZP7bxffB5o6owEf6NyH/gajKbWtXoJecExXAqjtJ0KWQZ4RPqjz2jPlBnXj
	 ivkmlYmRw++rJGDqf8Kl4ZlyNmWODhfWYmZEGFiAzizcE3J3Vd6+SoDY8U/6bmEz8hwQu
	 /ZVnjc5yAM5SOriPpu/v3+di1rswYfquAKsE1/Onmm9JpE2GB6SzbkZxJ7rYDhFg8naZT
	 hglWjVwSI8OOQQDbbJ1qM1/6SLNM89aolp3/Ryk5h/edtObvYiWFHeSjJijzo1e/oerMm
	 gIp/x2whQapMwjn6xH3JRTT3Fq1epmAMAtaBLBYVcG+pzgWFXTxPAHZxB9Vus74p2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gw12Hgu8;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ECE606A32F
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02ECE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gw12Hgu8
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso884443eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486797; x=1798091597; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJaADSr7RP1tLLshbrsdD+2heYgVnIqJniXppL3ivcw=;
        b=Gw12Hgu87pITkJt3GaOHkDx+MLK2ZMw0Ns2ALKsmxlHqhHetJZb1WXhdZmpczMu3OJ
         P/PwmwTVLZDjSCPzQhLBgpO/tq6Qk7XczVRYil9whd1YBk9EcAVOUy85WpsdDcC4n7H5
         7dHBPaTbK3Ipw6zhdUkHWTnb07MS/cBWV9023VORzE+G5FLKCknPyJVHY9gYn2q8W6F+
         Wu6/e/OfUQZo+iBNt63JeNDyNElkvyKEenBTW+NIX8wI5WvQ1f0LUaxKyDGBBWMqaqe4
         K30nqOeMex08WoZn0lK3SyqQOH7Y4tSsrICODAVGJlConDYARs2lwotwaRIMTM4lOW+D
         Le0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486797; x=1798091597;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sJaADSr7RP1tLLshbrsdD+2heYgVnIqJniXppL3ivcw=;
        b=BKosLpTu6vLrZNE2J4mIMzUOZ7sDVzeJfIrHbVcn/TaWgfejf41oOVax0O2/I1kfMw
         JDecjb3t6pL+/QxlITlbu/NnWg4eXrzM4nFZ6qfwubrW7NFBJ5v05b6KZiQlN4hVLt7j
         VX/2XzqsfDa315zaR1SdZ7KxNUqy9vlVbtuZVFVsml5cFNMqvvwFj4LAIC0YCi5gHq55
         CgPJ5N03HWG+y47xHr9muyX1Yig9mai/RH9Q7iQOijhfCR48iax4EGm7OXVDBm8+/UbI
         geEdE/yP34GaoXpvYkvODyUG32Mpf1/ZQ44aqiGjpSo8AZMICB2Q8xF3olgyperV2d6U
         QqWw==
X-Forwarded-Encrypted: i=1; AL+hErErPRyWq3XH5TAnDhsu8JrBINUvBcCgg9kjJL00N8TQwlVfBUQJ5oX9UpvGfgXoivETLt5Nq8S2YR3p@vger.kernel.org
X-Gm-Message-State: AB4q+uGYibHq6WZZt6jiWNdRiWUG0GYBmMe42apW719i0+si+b0drxkc
	yXlcjerM3L48dcsTg6BJiyXVb6ZACDRFKjz3Bh+7OQZhXsRujeMHNbXfwAHaRGRDdQau9Fm4NxA
	vejuG5KWZgw==
X-Received: from dlbvg14.prod.google.com ([2002:a05:7022:7f0e:b0:1b5:9ce:e6d5])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4306:b0:387:51d9:4b39
 with SMTP id 5a478bee46e88-38a721e8ae8mr1002764eec.3.1797486796546; Wed, 16
 Dec 2026 21:53:16 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:23 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-9-irogers@google.com>
Subject: [RFC PATCH v3 08/11] tools/unwind: Add x86-64 ORC standalone
 verification and cross-check to verify_unwind
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/unwind/verify_orc.cpp using
tools/arch/x86/include/asm/orc_types.h to support x86-64 .orc_unwind /
.orc_unwind_ip tables in two modes:

1. Standalone ORC verification (OrcTable implementing UnwindTableView):
   automatically selected for Oracle 2 CFG machine-instruction abstract
   execution when an x86-64 ELF binary has .orc_unwind / .orc_unwind_ip
   without .eh_frame (such as a stock CONFIG_UNWINDER_ORC=y vmlinux), or
   explicitly forced via --orc when both unwind tables are present.
   Matches kernel unwind_orc.c semantics including ORC_REG_SP_INDIRECT
   post-dereference offset addition (via cfa_deref_off) and
   orc_sort_cmp() tie-breaking for weak ORC_TYPE_UNDEFINED section
   terminators.

2. Oracle 3 ORC-vs-CFI cross-check (verifyOracle3Orc()):
   when both .orc_unwind and .eh_frame are present in the same binary,
   cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/Makefile          |   5 +-
 tools/unwind/verify_orc.cpp    | 370 +++++++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.cpp | 191 +++++++++++------
 tools/unwind/verify_unwind.hpp |  27 +++
 4 files changed, 530 insertions(+), 63 deletions(-)
 create mode 100644 tools/unwind/verify_orc.cpp

diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
index 551884b5380f..deed2e5eeb60 100644
--- a/tools/unwind/Makefile
+++ b/tools/unwind/Makefile
@@ -85,7 +85,8 @@ endif
 VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
 		 $(OUTPUT)verify_unwind.o \
 		 $(OUTPUT)verify_insn_arch.o \
-		 $(OUTPUT)verify_insn.o
+		 $(OUTPUT)verify_insn.o \
+		 $(OUTPUT)verify_orc.o
 
 ifeq ($(HAS_LIBLLVM),1)
 all: $(OUTPUT)verify_unwind
@@ -101,7 +102,7 @@ endif
 $(OUTPUT)dwarf_cfi_host.o: dwarf_cfi_host.c dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
 	$(QUIET_CC)$(HOSTCC) $(SHIM_CFLAGS) -c $< -o $@
 
-$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS) $(srctree)/tools/objtool/noreturns.h
+$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS) $(srctree)/tools/objtool/noreturns.h $(srctree)/tools/arch/x86/include/asm/orc_types.h
 	$(QUIET_CXX)$(HOSTCXX) $(VERIFY_CXXFLAGS) -c $< -o $@
 
 $(OUTPUT)verify_unwind: $(VERIFY_OBJS)
diff --git a/tools/unwind/verify_orc.cpp b/tools/unwind/verify_orc.cpp
new file mode 100644
index 000000000000..7b5bb5d4a7f8
--- /dev/null
+++ b/tools/unwind/verify_orc.cpp
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * x86-64 .orc_unwind / .orc_unwind_ip support:
+ *  - Standalone OrcTable UnwindTableView for Oracle 2 CFG instruction
+ *    verification on stock CONFIG_UNWINDER_ORC=y vmlinux binaries (no
+ *    .eh_frame required).
+ *  - Oracle 3 direct ORC vs. kernel/unwind/dwarf_cfi.c cross-check when both
+ *    tables are present in the same binary.
+ */
+
+#pragma GCC diagnostic push
+#pragma GCC diagnostic ignored "-Wunused-parameter"
+#include "llvm/MC/MCInst.h"
+#include "llvm/Support/Endian.h"
+#include "llvm/Support/raw_ostream.h"
+#pragma GCC diagnostic pop
+
+#include "verify_unwind.hpp"
+
+#include <algorithm>
+#include <cinttypes>
+#include <cstdio>
+#include <cstring>
+
+extern "C" {
+#include "../arch/x86/include/asm/orc_types.h"
+}
+
+using namespace llvm;
+
+namespace {
+
+struct OrcDecoded {
+	int16_t sp_offset;
+	int16_t bp_offset;
+	unsigned sp_reg;
+	unsigned bp_reg;
+	unsigned type;
+	bool signal;
+};
+
+static int orcRegToDwarf(unsigned sp_reg)
+{
+	switch (sp_reg) {
+	case ORC_REG_AX:
+		return 0;
+	case ORC_REG_DX:
+		return 1;
+	case ORC_REG_DI:
+		return 5;
+	case ORC_REG_R10:
+		return 10;
+	case ORC_REG_R13:
+		return 13;
+	default:
+		return -1;
+	}
+}
+
+static bool orcToMinimalRow(const OrcDecoded &o, dwarf_cfi_row &row)
+{
+	if (o.type != ORC_TYPE_CALL || o.sp_reg == ORC_REG_UNDEFINED)
+		return false;
+
+	memset(&row, 0, sizeof(row));
+	row.signal = o.signal;
+	row.sp_rule = DWARF_CFI_RULE_SAME;
+	row.ra_rule = DWARF_CFI_RULE_OFFSET;
+	row.ra_off = -8;
+
+	switch (o.sp_reg) {
+	case ORC_REG_SP:
+		row.cfa_rule = DWARF_CFI_CFA_SP;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_BP:
+		row.cfa_rule = DWARF_CFI_CFA_FP;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_BP_INDIRECT:
+		row.cfa_rule = DWARF_CFI_CFA_FP_INDIRECT;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_SP_INDIRECT:
+		row.cfa_rule = DWARF_CFI_CFA_SP_INDIRECT;
+		row.cfa_off = 0;
+		row.cfa_deref_off = o.sp_offset;
+		break;
+	default: {
+		int dreg = orcRegToDwarf(o.sp_reg);
+		if (dreg < 0)
+			return false;
+		row.cfa_rule = DWARF_CFI_CFA_REGISTER;
+		row.cfa_reg = (uint8_t)dreg;
+		/*
+		 * arch/x86/kernel/unwind_orc.c loads sp directly from pt_regs
+		 * for ORC_REG_AX..ORC_REG_R13 without adding orc->sp_offset.
+		 */
+		row.cfa_off = 0;
+		break;
+	}
+	}
+
+	switch (o.bp_reg) {
+	case ORC_REG_UNDEFINED:
+		row.fp_rule = DWARF_CFI_RULE_SAME;
+		break;
+	case ORC_REG_PREV_SP:
+		row.fp_rule = DWARF_CFI_RULE_OFFSET;
+		row.fp_off = o.bp_offset;
+		break;
+	case ORC_REG_BP:
+		row.fp_rule = DWARF_CFI_RULE_FP_OFFSET;
+		row.fp_off = o.bp_offset;
+		break;
+	default:
+		return false;
+	}
+
+	return true;
+}
+
+/**
+ * struct OrcTable - Indexed x86-64 ORC unwind table view
+ */
+struct OrcTable : UnwindTableView {
+	static constexpr size_t kOrcEntSz = 6;
+	const uint8_t *orc_raw = nullptr;
+	std::vector<std::pair<uint64_t, size_t>> sorted_orc;
+
+	OrcTable(StringRef orc_bytes, StringRef orc_ip_bytes,
+		 uint64_t orc_ip_vma)
+	{
+		name = "ORC";
+
+		size_t n_orc = orc_bytes.size() / kOrcEntSz;
+		size_t n_ip = orc_ip_bytes.size() / 4;
+		size_t n = std::min(n_orc, n_ip);
+		orc_raw = reinterpret_cast<const uint8_t *>(orc_bytes.data());
+		const uint8_t *ip_raw =
+			reinterpret_cast<const uint8_t *>(orc_ip_bytes.data());
+
+		sorted_orc.reserve(n);
+		for (size_t i = 0; i < n; i++) {
+			int32_t rel =
+				(int32_t)support::endian::read32le(ip_raw +
+								   i * 4);
+			uint64_t epc =
+				orc_ip_vma + i * 4 + (uint64_t)(int64_t)rel;
+			sorted_orc.push_back({epc, i});
+		}
+		auto orcTypeAt = [&](size_t idx) -> unsigned {
+			uint16_t flags = support::endian::read16le(
+				orc_raw + idx * kOrcEntSz + 4);
+			return (flags >> 8) & 0x7;
+		};
+		/*
+		 * Match kernel orc_sort_cmp(): place weak ORC_TYPE_UNDEFINED
+		 * section terminators before real entries at identical PCs so
+		 * rightmost binary search ignores the terminator.
+		 */
+		std::stable_sort(sorted_orc.begin(), sorted_orc.end(),
+				 [&](const auto &a, const auto &b) {
+					 if (a.first != b.first)
+						 return a.first < b.first;
+					 bool a_undef = orcTypeAt(a.second) ==
+							ORC_TYPE_UNDEFINED;
+					 bool b_undef = orcTypeAt(b.second) ==
+							ORC_TYPE_UNDEFINED;
+					 return a_undef && !b_undef;
+				 });
+	}
+
+	bool lookupRaw(uint64_t pc, OrcDecoded &out) const
+	{
+		auto it = std::upper_bound(
+			sorted_orc.begin(), sorted_orc.end(), pc,
+			[](uint64_t val, const std::pair<uint64_t, size_t> &e) {
+				return val < e.first;
+			});
+		if (it == sorted_orc.begin())
+			return false;
+		--it;
+		const uint8_t *ep = orc_raw + it->second * kOrcEntSz;
+		out.sp_offset = (int16_t)support::endian::read16le(ep + 0);
+		out.bp_offset = (int16_t)support::endian::read16le(ep + 2);
+		uint16_t flags = support::endian::read16le(ep + 4);
+		out.sp_reg = flags & 0xf;
+		out.bp_reg = (flags >> 4) & 0xf;
+		out.type = (flags >> 8) & 0x7;
+		out.signal = ((flags >> 11) & 0x1) != 0;
+		return true;
+	}
+
+	bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+			   uint64_t &range_end_out, bool &is_signal_out,
+			   bool &is_mid_frame_out) const override
+	{
+		(void)is_mid_frame_out;
+		OrcDecoded o{};
+		if (!lookupRaw(fn_addr, o) || o.type == ORC_TYPE_UNDEFINED)
+			return false;
+		if (o.signal || o.type == ORC_TYPE_REGS ||
+		    o.type == ORC_TYPE_REGS_PARTIAL ||
+		    o.type == ORC_TYPE_END_OF_STACK) {
+			is_signal_out = true;
+			return false;
+		}
+		if (o.type != ORC_TYPE_CALL || o.sp_reg == ORC_REG_UNDEFINED)
+			return false;
+		if (fn_size == 0 || fn_addr > UINT64_MAX - fn_size)
+			return false;
+		range_end_out = fn_addr + fn_size;
+		return true;
+	}
+
+	bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const override
+	{
+		OrcDecoded o{};
+		if (!lookupRaw(pc, o))
+			return false;
+		return orcToMinimalRow(o, out_row);
+	}
+};
+
+} // namespace
+
+std::unique_ptr<UnwindTableView> createOrcTableView(StringRef orc_bytes,
+						    StringRef orc_ip_bytes,
+						    uint64_t orc_ip_vma)
+{
+	return std::make_unique<OrcTable>(orc_bytes, orc_ip_bytes, orc_ip_vma);
+}
+
+/**
+ * verifyOracle3Orc() - Cross-check x86-64 .orc_unwind against Minimal DWARF CFI
+ * @AS: Target architecture specification (x86_64).
+ * @eh_hdr_vma: Virtual address of .eh_frame_hdr.
+ * @eh_hdr_bytes: Raw contents of .eh_frame_hdr.
+ * @orc_bytes: Raw contents of .orc_unwind (6-byte &struct orc_entry records).
+ * @orc_ip_bytes: Raw contents of .orc_unwind_ip (PC-relative s32 offsets).
+ * @orc_ip_vma: Virtual address of .orc_unwind_ip.
+ * @exec_secs: Executable ELF sections.
+ * @func_syms: Deduplicated STT_FUNC symbol list.
+ * @Disasm: x86-64 LLVM MCDisassembler.
+ * @STI: Target subtarget info for instruction printing.
+ * @InstPrinter: Disassembly formatter for mismatch diagnostics.
+ * @opts: CLI verification options.
+ * @st: Aggregated verification counters and diagnostic samples.
+ *
+ * Evaluates every instruction inside STT_FUNC symbols whose active ORC record
+ * has type %ORC_TYPE_CALL and a defined SP base register, mapping `<asm/
+ * orc_types.h>` `ORC_REG_*` encodings directly to `DWARF_CFI_CFA_*` and
+ * `DWARF_CFI_RULE_*` fields.
+ */
+void verifyOracle3Orc(const ArchSpec &AS, uint64_t eh_hdr_vma,
+		      StringRef eh_hdr_bytes, StringRef orc_bytes,
+		      StringRef orc_ip_bytes, uint64_t orc_ip_vma,
+		      const std::vector<ExecSec> &exec_secs,
+		      const std::vector<FuncSym> &func_syms,
+		      const MCDisassembler &Disasm, const MCSubtargetInfo &STI,
+		      MCInstPrinter &InstPrinter, const VerifyOptions &opts,
+		      VerifyStats &st)
+{
+	st.has_orc_crosscheck = true;
+	OrcTable orc(orc_bytes, orc_ip_bytes, orc_ip_vma);
+
+	for (const FuncSym &fn : func_syms) {
+		if (!fn.size)
+			continue;
+		ArrayRef<uint8_t> code =
+			findExecBytes(exec_secs, fn.addr, fn.size);
+		if (code.empty())
+			continue;
+
+		uint64_t off = 0;
+		while (off < code.size()) {
+			uint64_t pc = fn.addr + off;
+			MCInst MI;
+			uint64_t InsnSize = 0;
+			auto DStat = Disasm.getInstruction(
+				MI, InsnSize, code.slice(off), pc, nulls());
+			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				off++;
+				continue;
+			}
+			off += InsnSize;
+
+			OrcDecoded o{};
+			if (!orc.lookupRaw(pc, o) ||
+			    o.type != ORC_TYPE_CALL ||
+			    o.sp_reg == ORC_REG_UNDEFINED)
+				continue;
+
+			st.orc_call_insns++;
+			dwarf_cfi_row row{};
+			if (dwarf_cfi_unwind_user_eh_frame_hdr(
+				    (unsigned long)eh_hdr_vma,
+				    eh_hdr_bytes.size(), (unsigned long)pc,
+				    &AS.karch, &row) != 0) {
+				st.orc_no_fde++;
+				continue;
+			}
+
+			bool cfa_ok = false;
+			if (o.sp_reg == ORC_REG_SP) {
+				cfa_ok = (row.cfa_rule == DWARF_CFI_CFA_SP &&
+					  row.cfa_off == o.sp_offset);
+			} else if (o.sp_reg == ORC_REG_BP) {
+				cfa_ok = (row.cfa_rule == DWARF_CFI_CFA_FP &&
+					  row.cfa_off == o.sp_offset);
+			} else if (o.sp_reg == ORC_REG_BP_INDIRECT) {
+				cfa_ok = (row.cfa_rule ==
+						  DWARF_CFI_CFA_FP_INDIRECT &&
+					  row.cfa_off == o.sp_offset &&
+					  row.cfa_deref_off == 0);
+			} else if (o.sp_reg == ORC_REG_SP_INDIRECT) {
+				cfa_ok = (row.cfa_rule ==
+						  DWARF_CFI_CFA_SP_INDIRECT &&
+					  row.cfa_off == 0 &&
+					  row.cfa_deref_off == o.sp_offset);
+			} else if (row.cfa_rule == DWARF_CFI_CFA_REGISTER) {
+				int exp_dreg = orcRegToDwarf(o.sp_reg);
+				cfa_ok = (exp_dreg >= 0 &&
+					  row.cfa_reg == exp_dreg &&
+					  row.cfa_off == 0);
+			}
+
+			bool bp_ok = false;
+			if (o.bp_reg == ORC_REG_UNDEFINED) {
+				bp_ok = (row.fp_rule == DWARF_CFI_RULE_SAME);
+			} else if (o.bp_reg == ORC_REG_PREV_SP) {
+				bp_ok = (row.fp_rule == DWARF_CFI_RULE_OFFSET &&
+					 row.fp_off == o.bp_offset);
+			} else if (o.bp_reg == ORC_REG_BP) {
+				bp_ok = (row.fp_rule ==
+						 DWARF_CFI_RULE_FP_OFFSET &&
+					 row.fp_off == o.bp_offset);
+			}
+
+			if (cfa_ok && bp_ok) {
+				st.orc_matched++;
+			} else {
+				if (!cfa_ok)
+					st.orc_cfa_mismatch++;
+				if (!bp_ok)
+					st.orc_bp_mismatch++;
+				if (st.sample_orc_diffs.size() <
+				    opts.max_samples * 3) {
+					std::string dis_str;
+					raw_string_ostream rso(dis_str);
+					InstPrinter.printInst(&MI, pc, "", STI,
+							      rso);
+					char b[256];
+					snprintf(b, sizeof(b),
+						 "%s+0x%" PRIx64 " (0x%" PRIx64
+						 ")%s | ORC(sp=%u:%+d bp=%u:%+d)"
+						 " vs CFI(cfa=%u:%+d fp=%u:%+d)",
+						 fn.name.c_str(), pc - fn.addr,
+						 pc, rso.str().c_str(),
+						 o.sp_reg, o.sp_offset,
+						 o.bp_reg, o.bp_offset,
+						 row.cfa_rule, row.cfa_off,
+						 row.fp_rule, row.fp_off);
+					st.sample_orc_diffs.push_back(b);
+				}
+			}
+		}
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index d9edd2d08bf6..e249a5917744 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -615,8 +615,8 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		return 1;
 	}
 
-	StringRef eh_bytes, eh_hdr_bytes;
-	uint64_t eh_vma = 0, eh_hdr_vma = 0;
+	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
+	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
 	std::vector<ExecSec> exec_secs;
 
 	for (const SectionRef &Sec : Obj.sections()) {
@@ -640,64 +640,85 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		} else if (Name == ".eh_frame_hdr") {
 			eh_hdr_bytes = Data;
 			eh_hdr_vma = Addr;
+		} else if (Name == ".orc_unwind") {
+			orc_bytes = Data;
+		} else if (Name == ".orc_unwind_ip") {
+			orc_ip_bytes = Data;
+			orc_ip_vma = Addr;
 		}
 		if (Sec.isText() && !Data.empty())
 			exec_secs.push_back({Name.str(), Addr, Data});
 	}
 
-	if (eh_bytes.empty() || eh_hdr_bytes.empty() ||
-	    eh_hdr_bytes.size() < 12) {
-		errs() << path << ": missing .eh_frame or .eh_frame_hdr\n";
+	bool has_eh = !eh_bytes.empty() && !eh_hdr_bytes.empty() &&
+		      eh_hdr_bytes.size() >= 12;
+	bool has_orc = AS.llvm_arch == Triple::x86_64 && !orc_bytes.empty() &&
+		       !orc_ip_bytes.empty();
+
+	if (opts.force_orc && !has_orc) {
+		errs() << path
+		       << ": --orc specified but missing x86-64 .orc_unwind or .orc_unwind_ip\n";
 		return 1;
 	}
-
-	host_vma_seg segs[2] = {
-		{(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
-		 reinterpret_cast<const uint8_t *>(eh_hdr_bytes.data())},
-		{(unsigned long)eh_vma, eh_bytes.size(),
-		 reinterpret_cast<const uint8_t *>(eh_bytes.data())},
-	};
-	host_set_vma_segs(segs, 2);
-
-	bool eh_bounds_ok = eh_hdr_vma <= UINT64_MAX - eh_hdr_bytes.size() &&
-			    eh_vma <= UINT64_MAX - eh_bytes.size();
-	uint64_t min_eh_vma = std::min(eh_hdr_vma, eh_vma);
-	uint64_t max_eh_end = eh_bounds_ok
-				  ? std::max(eh_hdr_vma + eh_hdr_bytes.size(),
-					     eh_vma + eh_bytes.size())
-				  : 0;
-	std::vector<uint8_t> kmem_arena;
-	bool can_test_kmem =
-		eh_bounds_ok && (max_eh_end >= min_eh_vma) &&
-		(max_eh_end - min_eh_vma) <= (64ULL * 1024 * 1024) &&
-		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[1]) &&
-		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[3]);
-	const uint8_t *kmem_hdr = nullptr;
-	const uint8_t *kmem_eh_start = nullptr;
-	const uint8_t *kmem_eh_end = nullptr;
-	if (can_test_kmem) {
-		kmem_arena.assign(max_eh_end - min_eh_vma, 0);
-		memcpy(kmem_arena.data() + (eh_hdr_vma - min_eh_vma),
-		       eh_hdr_bytes.data(), eh_hdr_bytes.size());
-		memcpy(kmem_arena.data() + (eh_vma - min_eh_vma),
-		       eh_bytes.data(), eh_bytes.size());
-		kmem_hdr = kmem_arena.data() + (eh_hdr_vma - min_eh_vma);
-		kmem_eh_start = kmem_arena.data() + (eh_vma - min_eh_vma);
-		kmem_eh_end = kmem_eh_start + eh_bytes.size();
-		uintptr_t h_addr = reinterpret_cast<uintptr_t>(kmem_hdr);
-		if (h_addr < 0x80000000ULL ||
-		    h_addr > UINTPTR_MAX - 0x80000000ULL)
-			can_test_kmem = false;
+	if (!has_eh && !has_orc) {
+		errs() << path
+		       << ": missing both .eh_frame/.eh_frame_hdr and .orc_unwind/.orc_unwind_ip\n";
+		return 1;
 	}
 
 	VerifyStats st;
 	std::vector<FDERange> fde_ranges;
-	if (verifyOracle1Dwarf(Obj, AS, eh_hdr_vma, eh_hdr_bytes, min_eh_vma,
-			       can_test_kmem, kmem_arena, kmem_hdr,
-			       kmem_eh_start, kmem_eh_end, opts, st,
-			       fde_ranges) != 0) {
-		errs() << path << ": LLVM getEHFrame() failed\n";
-		return 1;
+	host_vma_seg segs[2] = {};
+	std::vector<uint8_t> kmem_arena;
+
+	if (has_eh) {
+		segs[0] = {(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
+			   reinterpret_cast<const uint8_t *>(eh_hdr_bytes.data())};
+		segs[1] = {(unsigned long)eh_vma, eh_bytes.size(),
+			   reinterpret_cast<const uint8_t *>(eh_bytes.data())};
+		host_set_vma_segs(segs, 2);
+
+		bool eh_bounds_ok =
+			eh_hdr_vma <= UINT64_MAX - eh_hdr_bytes.size() &&
+			eh_vma <= UINT64_MAX - eh_bytes.size();
+		uint64_t min_eh_vma = std::min(eh_hdr_vma, eh_vma);
+		uint64_t max_eh_end =
+			eh_bounds_ok
+				? std::max(eh_hdr_vma + eh_hdr_bytes.size(),
+					   eh_vma + eh_bytes.size())
+				: 0;
+		bool can_test_kmem =
+			eh_bounds_ok && (max_eh_end >= min_eh_vma) &&
+			(max_eh_end - min_eh_vma) <= (64ULL * 1024 * 1024) &&
+			isRelativeEhEncoding((uint8_t)eh_hdr_bytes[1]) &&
+			isRelativeEhEncoding((uint8_t)eh_hdr_bytes[3]);
+		const uint8_t *kmem_hdr = nullptr;
+		const uint8_t *kmem_eh_start = nullptr;
+		const uint8_t *kmem_eh_end = nullptr;
+		if (can_test_kmem) {
+			kmem_arena.assign(max_eh_end - min_eh_vma, 0);
+			memcpy(kmem_arena.data() + (eh_hdr_vma - min_eh_vma),
+			       eh_hdr_bytes.data(), eh_hdr_bytes.size());
+			memcpy(kmem_arena.data() + (eh_vma - min_eh_vma),
+			       eh_bytes.data(), eh_bytes.size());
+			kmem_hdr = kmem_arena.data() + (eh_hdr_vma - min_eh_vma);
+			kmem_eh_start =
+				kmem_arena.data() + (eh_vma - min_eh_vma);
+			kmem_eh_end = kmem_eh_start + eh_bytes.size();
+			uintptr_t h_addr =
+				reinterpret_cast<uintptr_t>(kmem_hdr);
+			if (h_addr < 0x80000000ULL ||
+			    h_addr > UINTPTR_MAX - 0x80000000ULL)
+				can_test_kmem = false;
+		}
+
+		if (verifyOracle1Dwarf(Obj, AS, eh_hdr_vma, eh_hdr_bytes,
+				       min_eh_vma, can_test_kmem, kmem_arena,
+				       kmem_hdr, kmem_eh_start, kmem_eh_end,
+				       opts, st, fde_ranges) != 0) {
+			errs() << path << ": LLVM getEHFrame() failed\n";
+			return 1;
+		}
 	}
 
 	std::string TargetErr;
@@ -739,9 +760,12 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	Ctx.setObjectFileInfo(MOFI.get());
 	std::unique_ptr<MCDisassembler> Disasm(
 		TheTarget->createMCDisassembler(*STI, Ctx));
-	if (!Disasm) {
-		errs() << "createMCDisassembler failed for " << AS.triple_str
-		       << "\n";
+	std::unique_ptr<MCInstPrinter> InstPrinter(
+		TheTarget->createMCInstPrinter(Triple(AS.triple_str), 0, *MAI,
+					       *MCII, *MCRI));
+	if (!Disasm || !InstPrinter) {
+		errs() << "LLVM disassembler/printer unavailable for "
+		       << AS.triple_str << "\n";
 		return 1;
 	}
 
@@ -811,10 +835,25 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 				    }),
 			func_syms.end());
 
-	EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes, fde_ranges);
-	verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
-				  noreturn_addrs, *Disasm, *MCII, *MCRI,
-				  MIA.get(), opts, st);
+	if (opts.force_orc || !has_eh) {
+		auto orc_view =
+			createOrcTableView(orc_bytes, orc_ip_bytes, orc_ip_vma);
+		verifyOracle2Instructions(AS, *orc_view, exec_secs, func_syms,
+					  noreturn_addrs, *Disasm, *MCII, *MCRI,
+					  MIA.get(), opts, st);
+	} else {
+		EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes,
+					 fde_ranges);
+		verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
+					  noreturn_addrs, *Disasm, *MCII, *MCRI,
+					  MIA.get(), opts, st);
+	}
+
+	if (has_eh && has_orc) {
+		verifyOracle3Orc(AS, eh_hdr_vma, eh_hdr_bytes, orc_bytes,
+				 orc_ip_bytes, orc_ip_vma, exec_secs, func_syms,
+				 *Disasm, *STI, *InstPrinter, opts, st);
+	}
 
 	bool oracle1_fail = (st.llvm_vs_kernel_mismatches > 0 ||
 			     st.kmem_vs_user_mismatches > 0);
@@ -822,13 +861,22 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 			   (st.funcs_clean < st.funcs_verified ||
 			    st.insns_cfa_mismatch > 0 ||
 			    st.insns_ra_mismatch > 0 ||
-			    st.insns_fp_mismatch > 0);
+			    st.insns_fp_mismatch > 0 ||
+			    st.orc_cfa_mismatch > 0 ||
+			    st.orc_bp_mismatch > 0);
 
 	if (opts.quiet && !oracle1_fail && !strict_fail) {
-		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
-		       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
-		       path, st.fdes_minimal_supported, st.fdes_total,
-		       st.insn_table_name, st.funcs_clean, st.funcs_verified);
+		if (st.has_eh) {
+			printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
+			       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+			       path, st.fdes_minimal_supported, st.fdes_total,
+			       st.insn_table_name, st.funcs_clean,
+			       st.funcs_verified);
+		} else {
+			printf("%s: OK (%s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+			       path, st.insn_table_name, st.funcs_clean,
+			       st.funcs_verified);
+		}
 		fflush(stdout);
 		return 0;
 	}
@@ -878,6 +926,23 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	for (const auto &s : st.sample_issues)
 		printf("      sample: %s\n", s.c_str());
 
+	if (st.has_orc_crosscheck) {
+		uint64_t denom = st.orc_call_insns - st.orc_no_fde;
+		printf("  [Oracle 3: Direct x86-64 ORC (.orc_unwind) vs Kernel Minimal DWARF]\n");
+		printf("    ORC_TYPE_CALL insns (with FDE) : %" PRIu64
+		       " (no-FDE asm: %" PRIu64 ")\n",
+		       denom, st.orc_no_fde);
+		printf("    Exact ORC == CFI matches       : %" PRIu64
+		       " / %" PRIu64 " (%.4f%%)\n",
+		       st.orc_matched, denom,
+		       denom ? 100.0 * st.orc_matched / denom : 0.0);
+		printf("    ORC diffs (CFA / BP)           : %" PRIu64
+		       " / %" PRIu64 "\n",
+		       st.orc_cfa_mismatch, st.orc_bp_mismatch);
+		for (const auto &s : st.sample_orc_diffs)
+			printf("      orc_diff: %s\n", s.c_str());
+	}
+
 	printf("\n");
 	fflush(stdout);
 	return (oracle1_fail || strict_fail) ? 1 : 0;
@@ -888,6 +953,8 @@ static void printUsage(const char *prog)
 	printf("Usage: %s [options] <elf_file> [elf_file...]\n"
 	       "\n"
 	       "Options:\n"
+	       "  --orc              Verify x86-64 .orc_unwind with Oracle 2 even when\n"
+	       "                     .eh_frame is also present (automatic when absent)\n"
 	       "  --strict           Fail (exit 1) on any instruction or ORC diff\n"
 	       "                     (Oracle 1 DWARF interpreter mismatches always fail)\n"
 	       "  --max-samples <N>  Maximum sample diagnostics per category (default: 6)\n"
@@ -911,6 +978,8 @@ int main(int argc, char **argv)
 		if (arg == "-h" || arg == "--help") {
 			printUsage(argv[0]);
 			return 0;
+		} else if (arg == "--orc") {
+			opts.force_orc = true;
 		} else if (arg == "--strict") {
 			opts.strict = true;
 		} else if (arg == "-q" || arg == "--quiet") {
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 5b45039d36b3..e1fc36c96c09 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -18,6 +18,7 @@
 #include <cstddef>
 #include <cstdint>
 #include <map>
+#include <memory>
 #include <string>
 #include <unordered_set>
 #include <vector>
@@ -29,11 +30,14 @@
  * @strict: Return exit status 1 if Oracle 2 or Oracle 3 finds any instruction
  *          or ORC discrepancy (Oracle 1 mismatches always return exit status 1).
  * @quiet: Emit a single-line summary per verified file when no failure occurs.
+ * @force_orc: Verify x86-64 .orc_unwind directly with Oracle 2 even when
+ *             .eh_frame is also present.
  * @max_samples: Maximum number of diagnostic mismatch samples printed per kind.
  */
 struct VerifyOptions {
 	bool strict = false;
 	bool quiet = false;
+	bool force_orc = false;
 	size_t max_samples = 6;
 };
 
@@ -85,6 +89,15 @@ struct VerifyStats {
 	uint64_t insns_ra_mismatch = 0;
 	uint64_t insns_fp_mismatch = 0;
 
+	// Oracle 3: ORC vs Kernel Minimal DWARF
+	bool has_orc_crosscheck = false;
+	uint64_t orc_call_insns = 0;
+	uint64_t orc_matched = 0;
+	uint64_t orc_no_fde = 0;
+	uint64_t orc_cfa_mismatch = 0;
+	uint64_t orc_bp_mismatch = 0;
+	std::vector<std::string> sample_orc_diffs;
+
 	std::map<std::string, uint64_t> mismatch_reasons;
 	std::vector<std::string> sample_issues;
 };
@@ -142,4 +155,18 @@ void verifyOracle2Instructions(
 	const llvm::MCRegisterInfo &MCRI, const llvm::MCInstrAnalysis *MIA,
 	const VerifyOptions &opts, VerifyStats &st);
 
+std::unique_ptr<UnwindTableView> createOrcTableView(
+	llvm::StringRef orc_bytes, llvm::StringRef orc_ip_bytes,
+	uint64_t orc_ip_vma);
+
+void verifyOracle3Orc(const ArchSpec &AS, uint64_t eh_hdr_vma,
+		      llvm::StringRef eh_hdr_bytes, llvm::StringRef orc_bytes,
+		      llvm::StringRef orc_ip_bytes, uint64_t orc_ip_vma,
+		      const std::vector<ExecSec> &exec_secs,
+		      const std::vector<FuncSym> &func_syms,
+		      const llvm::MCDisassembler &Disasm,
+		      const llvm::MCSubtargetInfo &STI,
+		      llvm::MCInstPrinter &InstPrinter,
+		      const VerifyOptions &opts, VerifyStats &st);
+
 #endif /* _TOOLS_UNWIND_VERIFY_UNWIND_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

