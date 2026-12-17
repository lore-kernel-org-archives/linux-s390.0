Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486793;
	b=lNmna1ykUzHtEem7rwsWzF7E00qt6+A4/fGUc0bcsdeYxPqlqewJFRzAh1rZ3+lZ2gnp
	 2W9ruNmAK6ihczDT66Jh60lPecCW8wjC8nQzfzefj68OELJLR2E3aLlop9LOLG421XajJ
	 H8CvPVvOmAjIesmCLcuLB44EWXr5Uqjr9avXV8xbWoVtGY3H79Sx4gqUmJOKnt3z/ZRSr
	 lTRnrLOONqkbaOl9g7wgNv8oysSUpC80V6OdLnI6bXaUhCFGlB0EScPCjVwlqR3COKDtK
	 fz4MmRrP0G6FW040hKXNzY8BsE2+InzLh/Eh21ttZ6JRMMYGbDsElTj0o6AXoRdu+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=W8IU6mNa0CzU9tsMSwxOWjkwUOC37yMgkxf0zpvnIhE=;
	b=NjPLF9omYWCcTm4GOfZ2wI/88v8S4URT2Q8QsE6j32kIPN/gAvm7wl7WbEvnIOF5Y8zP
	 PWyx3VI3ScHDmsVzQOWAe0KRc4xnk/6ecHCcSKWsjIhfOR3NUzIG8TofVeHKBvJNDgy99
	 vW2DBHMTImYsRM6ogmIxkEXxP8l0GGZa7d56xlt3U6qH+OPccsrwOeAcv6BO0b3bESz/5
	 qdyKkwVmiYqLV2KC2/k6byIMdpD5s+JM0+lBx1HEn7VPA2Pf45FKO/rZg7Cc10el8goVh
	 YMsJ+4BB8GGNh4v18XQq4Hd8k8GuX3r4eqSDR+p+O9UjHD+D+PW2bs9UwLX1lhT8exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n85QuZAc;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39396606A32A
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39396606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n85QuZAc
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso884218eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486791; x=1798091591; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8IU6mNa0CzU9tsMSwxOWjkwUOC37yMgkxf0zpvnIhE=;
        b=n85QuZAcDa7VPYCpWSnv3huXQZVon1KAOHZtA4OIRAI/4QY6ZBLXMrLkY/bv/HdKBc
         QtutBnZjMWCdl8/S05i5eC81IGnXZzfrAU2lzeRVk8gVSfUH4rpXPsDszo+eplt1FjUS
         Y9S42C6uAxiZ3AOvKTaBclEyEtm2HHew6SDQF+oMR5UlaCJFEq/gLP05Nr5lRFne+u3x
         ILYJBiQxvKgHHaoiAFQZyeKMs16kc9aI8aa6Ec2O8RoHPQxkxtp5xPAOlxkNVbc1NGNA
         rCoeaVVxQfnrj7iItvDtj2x8S3p3c/+WftuOKfKC0doZVvvkWpCVI4hbBbdpslYkunSN
         Y+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486791; x=1798091591;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8IU6mNa0CzU9tsMSwxOWjkwUOC37yMgkxf0zpvnIhE=;
        b=JCFM/q619M5BWVY28R60j5rAXJ8UpsF0iuskxH76DDcqbhYCzhYyi2KZOdTsOoitcn
         L2nyOv96xJidzp93KU5RUO/GO+k87gSvmVrq8eLacyhEsX3a47DLhpn0SmjgYSoOBoQ1
         HNv9zFXj+dIc2LaY80GukenJ52Rhn4eb75E8RVogwhKQEttMDn2P/w3Tb25tKC6XcpaJ
         I8YaHnig2Gg9cfvKrIUGFFjJLjbrKR9ABtk+8Hz5CAf3W4VFpMDo0toPptA+OXLcwqMI
         zNWXSqeqiNQ7jHGCJ5WtQLYfapR6wU/niPu9IFBccy+zvzXSCONWQahU158mgDZ/Ou+f
         rBwQ==
X-Forwarded-Encrypted: i=1; AL+hErEjmdHF56seWn3iN9l/uiFT33gXLXi2IJBdOFF2vXSPWbyusDJHp1boVVaRU8dYb3IlLzyxjZnAqjpd@vger.kernel.org
X-Gm-Message-State: AB4q+uFmJ+jKGtfGxqhoGWbiGP8Ff98jiytWX3cFPbXno28C0ipY4ve4
	QCu6tKN+GGoupmDSHChO8+X9ZV21NFMBI0pM81L49yEVOnWYo2/rPdhLPWchaq06zaMElyXfETT
	9ZRBb3+eeAg==
X-Received: from dybmi45.prod.google.com ([2002:a05:7301:fad:b0:38a:50b2:b3db])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4347:b0:386:8d2:929b
 with SMTP id 5a478bee46e88-38a72620864mr968864eec.23.1797486791080; Wed, 16
 Dec 2026 21:53:11 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:22 -0800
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
Message-ID: <20261217055226.1748829-8-irogers@google.com>
Subject: [RFC PATCH v3 07/11] tools/unwind: Add CFG instruction abstract
 execution oracle to verify_unwind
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

Add UnwindTableView and verifyOracle2Instructions() in
tools/unwind/verify_insn.cpp (reusing tools/objtool/noreturns.h for
kernel noreturn callees) and wire EhFrameTableView into
verify_unwind.cpp, propagating symbolic register and stack state over
per-function basic-block CFGs across x86_64, arm64, and riscv64 and
verifying at every reachable instruction that the unwind table recovers
the caller's exact CFA (including indirect post-dereference addends via
cfa_deref_off), RA (including AArch64 PAC sign state), and FP.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/Makefile          |   7 +-
 tools/unwind/verify_insn.cpp   | 420 +++++++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.cpp | 255 ++++++++++++++++++--
 tools/unwind/verify_unwind.hpp |  40 ++++
 4 files changed, 699 insertions(+), 23 deletions(-)
 create mode 100644 tools/unwind/verify_insn.cpp

diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
index 5b099444f1d0..551884b5380f 100644
--- a/tools/unwind/Makefile
+++ b/tools/unwind/Makefile
@@ -70,7 +70,7 @@ ifeq ($(HOSTCC_NO_CLANG),1)
 endif
 
 VERIFY_CXXFLAGS := -O2 -g -Wall -Wextra -std=gnu++20 $(LLVM_CXXFLAGS) \
-	-I$(CURDIR) $(TOOLS_INCLUDES) $(CXXFLAGS)
+	-I$(CURDIR) -I$(srctree)/tools/objtool $(TOOLS_INCLUDES) $(CXXFLAGS)
 VERIFY_LDFLAGS  := $(LLVM_LDFLAGS) $(LDFLAGS)
 
 KERNEL_CFI_DEPS := $(srctree)/kernel/unwind/dwarf_cfi.c \
@@ -84,7 +84,8 @@ endif
 
 VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
 		 $(OUTPUT)verify_unwind.o \
-		 $(OUTPUT)verify_insn_arch.o
+		 $(OUTPUT)verify_insn_arch.o \
+		 $(OUTPUT)verify_insn.o
 
 ifeq ($(HAS_LIBLLVM),1)
 all: $(OUTPUT)verify_unwind
@@ -100,7 +101,7 @@ endif
 $(OUTPUT)dwarf_cfi_host.o: dwarf_cfi_host.c dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
 	$(QUIET_CC)$(HOSTCC) $(SHIM_CFLAGS) -c $< -o $@
 
-$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
+$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS) $(srctree)/tools/objtool/noreturns.h
 	$(QUIET_CXX)$(HOSTCXX) $(VERIFY_CXXFLAGS) -c $< -o $@
 
 $(OUTPUT)verify_unwind: $(VERIFY_OBJS)
diff --git a/tools/unwind/verify_insn.cpp b/tools/unwind/verify_insn.cpp
new file mode 100644
index 000000000000..5595f21c67c9
--- /dev/null
+++ b/tools/unwind/verify_insn.cpp
@@ -0,0 +1,420 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Oracle 2: Multi-architecture basic-block CFG abstract execution & soundness
+ * verification against any UnwindTableView (Minimal DWARF CFI or x86-64 ORC).
+ */
+
+#include "verify_insn.hpp"
+
+#include <algorithm>
+#include <cinttypes>
+#include <cstdio>
+#include <queue>
+#include <unordered_map>
+
+using namespace llvm;
+
+/**
+ * isKnownNoreturnName() - Check if a symbol name is a non-returning callee
+ * @Name: ELF symbol name of a direct call target.
+ *
+ * Return: true if calls to @Name never return to the fallthrough instruction.
+ */
+bool isKnownNoreturnName(StringRef Name)
+{
+	static const char *const Exact[] = {
+#define NORETURN(fn) #fn,
+#include "noreturns.h"
+#undef NORETURN
+		"__stack_chk_fail_local",
+		"__bug",
+		"abort",
+		"_exit",
+		"_Exit",
+		"exit",
+		"__assert_fail",
+		"__assert_perror_fail",
+		"__cxa_throw",
+		"__cxa_rethrow",
+		"__cxa_bad_cast",
+		"__cxa_bad_typeid",
+		"_Unwind_Resume",
+		"_ZSt9terminatev",
+		"__libc_fatal",
+		"__chk_fail",
+		"pthread_exit",
+		"__longjmp_chk",
+		"longjmp",
+		"_longjmp",
+		"siglongjmp",
+		"verr",
+		"verrx",
+		"err",
+		"errx",
+	};
+	for (const char *s : Exact) {
+		if (Name == s)
+			return true;
+	}
+	if (Name.starts_with("__throw_"))
+		return true;
+	if (Name.starts_with("_ZSt")) {
+		StringRef rest = Name.drop_front(4);
+		size_t digits = 0;
+
+		while (digits < rest.size() && rest[digits] >= '0' &&
+		       rest[digits] <= '9')
+			digits++;
+		if (digits > 0 && rest.drop_front(digits).starts_with("__throw"))
+			return true;
+	}
+	if (Name.starts_with("_ZN4core9panicking") ||
+	    Name.starts_with("rust_begin_unwind"))
+		return true;
+	return false;
+}
+
+/**
+ * evalRowAgainstAbs() - Check unwind row against abstract machine state
+ * @st: Symbolic register/stack state reaching the current instruction PC.
+ * @row: Unwind row returned by @table at the same PC.
+ * @AS: Target architecture parameters.
+ * @table: Unwind table provider (supplies format name).
+ * @err_kind: Populated with a short category tag on mismatch.
+ * @err_detail: Populated with diagnostic state details on mismatch.
+ *
+ * Return: true if CFA, RA (including AArch64 PAC sign state), and FP all
+ * recover the exact caller entry state; false on any discrepancy.
+ */
+static bool evalRowAgainstAbs(const AbsState &st, const dwarf_cfi_row &row,
+			      const ArchSpec &AS, const UnwindTableView &table,
+			      std::string &err_kind, std::string &err_detail)
+{
+	SymVal cfa{VK_UNKNOWN, 0};
+	if (row.cfa_rule == DWARF_CFI_CFA_SP) {
+		cfa = addSymImm(st.regs[AS.karch.sp_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_FP) {
+		cfa = addSymImm(st.regs[AS.karch.fp_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_REGISTER && row.cfa_reg < 32) {
+		cfa = addSymImm(st.regs[row.cfa_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_FP_INDIRECT) {
+		cfa = addSymImm(
+			st.load(addSymImm(st.regs[AS.karch.fp_reg],
+					  row.cfa_off)),
+			row.cfa_deref_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_SP_INDIRECT) {
+		cfa = addSymImm(
+			st.load(addSymImm(st.regs[AS.karch.sp_reg],
+					  row.cfa_off)),
+			row.cfa_deref_off);
+	}
+
+	SymVal expected_cfa{VK_ENTRY_SP, AS.entry_cfa_off};
+	if (cfa != expected_cfa) {
+		err_kind = (cfa.kind == VK_UNKNOWN) ? "cfa_clobbered_or_opaque"
+						    : "cfa_offset_mismatch";
+		char buf[192];
+		snprintf(buf, sizeof(buf),
+			 "%s cfa_rule=%u off=%d+%d evaluated to kind=%u off=%" PRId64
+			 ", expected ENTRY_SP+%d",
+			 table.name, row.cfa_rule, row.cfa_off,
+			 row.cfa_deref_off, cfa.kind, cfa.off,
+			 AS.entry_cfa_off);
+		err_detail = buf;
+		return false;
+	}
+
+	if (row.ra_rule != DWARF_CFI_RULE_UNDEFINED) {
+		SymVal ra{VK_UNKNOWN, 0};
+		if (row.ra_rule == DWARF_CFI_RULE_SAME) {
+			if (AS.karch.ra_reg < 32)
+				ra = st.regs[AS.karch.ra_reg];
+		} else if (row.ra_rule == DWARF_CFI_RULE_OFFSET) {
+			ra = st.load(addSymImm(cfa, row.ra_off));
+		} else if (row.ra_rule == DWARF_CFI_RULE_SP_OFFSET) {
+			ra = st.load(addSymImm(st.regs[AS.karch.sp_reg],
+					       row.ra_off));
+		} else if (row.ra_rule == DWARF_CFI_RULE_REGISTER) {
+			if (row.ra_reg < 32)
+				ra = st.regs[row.ra_reg];
+		}
+		int64_t exp_signed =
+			(AS.llvm_arch == Triple::aarch64 && row.ra_signed) ? 1 : 0;
+		if (ra.kind != VK_CALLER_RA ||
+		    (AS.llvm_arch == Triple::aarch64 && ra.off != exp_signed)) {
+			err_kind = "ra_recovery_mismatch";
+			char buf[192];
+			snprintf(buf, sizeof(buf),
+				 "%s ra_rule=%u reg=%u off=%d signed=%d evaluated to kind=%u off=%" PRId64,
+				 table.name, row.ra_rule, row.ra_reg,
+				 row.ra_off, (int)row.ra_signed, ra.kind,
+				 ra.off);
+			err_detail = buf;
+			return false;
+		}
+	}
+
+	if (row.fp_rule != DWARF_CFI_RULE_UNDEFINED) {
+		SymVal fp{VK_UNKNOWN, 0};
+		if (row.fp_rule == DWARF_CFI_RULE_SAME)
+			fp = st.regs[AS.karch.fp_reg];
+		else if (row.fp_rule == DWARF_CFI_RULE_OFFSET)
+			fp = st.load(addSymImm(cfa, row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET)
+			fp = st.load(addSymImm(st.regs[AS.karch.fp_reg],
+					       row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_SP_OFFSET)
+			fp = st.load(addSymImm(st.regs[AS.karch.sp_reg],
+					       row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_REGISTER &&
+			 row.fp_reg < 32)
+			fp = st.regs[row.fp_reg];
+		if (fp.kind != VK_CALLER_FP) {
+			err_kind = "fp_recovery_mismatch";
+			char buf[192];
+			snprintf(buf, sizeof(buf),
+				 "%s fp_rule=%u reg=%u off=%d evaluated to kind=%u off=%" PRId64,
+				 table.name, row.fp_rule, row.fp_reg,
+				 row.fp_off, fp.kind, fp.off);
+			err_detail = buf;
+			return false;
+		}
+	}
+
+	return true;
+}
+
+static bool meetAbsState(AbsState &dst, const AbsState &incoming)
+{
+	bool changed = false;
+
+	for (int r = 0; r < 32; r++) {
+		if (dst.regs[r] != incoming.regs[r] &&
+		    dst.regs[r].kind != VK_UNKNOWN) {
+			dst.regs[r] = {VK_UNKNOWN, 0};
+			changed = true;
+		}
+	}
+	for (auto it = dst.stack.begin(); it != dst.stack.end(); ) {
+		auto iit = incoming.stack.find(it->first);
+		if (iit == incoming.stack.end() || iit->second != it->second) {
+			it = dst.stack.erase(it);
+			changed = true;
+		} else {
+			++it;
+		}
+	}
+	return changed;
+}
+
+/**
+ * verifyOracle2Instructions() - Verify unwind rows via CFG symbolic execution
+ */
+void verifyOracle2Instructions(
+	const ArchSpec &AS, const UnwindTableView &table,
+	const std::vector<ExecSec> &exec_secs,
+	const std::vector<FuncSym> &func_syms,
+	const std::unordered_set<uint64_t> &noreturn_addrs,
+	const MCDisassembler &Disasm, const MCInstrInfo &MCII,
+	const MCRegisterInfo &MCRI, const MCInstrAnalysis *MIA,
+	const VerifyOptions &opts, VerifyStats &st)
+{
+	st.has_insn_oracle = true;
+	st.insn_table_name = table.name;
+
+	for (const FuncSym &fn : func_syms) {
+		st.funcs_total++;
+		uint64_t range_end = 0;
+		bool is_signal = false;
+		bool is_mid_frame = false;
+		if (!table.findFuncRange(fn.addr, fn.size, range_end,
+					 is_signal, is_mid_frame)) {
+			if (is_signal)
+				continue;
+			if (is_mid_frame)
+				st.funcs_mid_frame_split++;
+			else
+				st.funcs_no_unwind++;
+			continue;
+		}
+
+		dwarf_cfi_row entry_row{};
+		if (!table.lookupRow(fn.addr, entry_row)) {
+			st.funcs_no_unwind++;
+			continue;
+		}
+		if (entry_row.cfa_rule != DWARF_CFI_CFA_SP ||
+		    entry_row.cfa_off != AS.entry_cfa_off ||
+		    entry_row.fp_rule != DWARF_CFI_RULE_SAME ||
+		    (AS.ra_on_entry_stack
+			 ? (entry_row.ra_rule != DWARF_CFI_RULE_OFFSET ||
+			    entry_row.ra_off != -8)
+			 : (entry_row.ra_rule != DWARF_CFI_RULE_SAME))) {
+			st.funcs_mid_frame_split++;
+			continue;
+		}
+
+		if (range_end <= fn.addr)
+			continue;
+		ArrayRef<uint8_t> code =
+			findExecBytes(exec_secs, fn.addr, range_end - fn.addr);
+		if (code.empty())
+			continue;
+
+		st.funcs_verified++;
+
+		AbsState init_st;
+		init_st.regs[AS.karch.sp_reg] = {VK_ENTRY_SP, 0};
+		init_st.regs[AS.karch.fp_reg] = {VK_CALLER_FP, 0};
+		if (AS.ra_on_entry_stack)
+			init_st.store({VK_ENTRY_SP, 0}, {VK_CALLER_RA, 0});
+		else
+			init_st.regs[AS.karch.ra_reg] = {VK_CALLER_RA, 0};
+
+		std::unordered_map<uint64_t, AbsState> visited;
+		std::unordered_set<uint64_t> in_worklist;
+		std::queue<uint64_t> worklist;
+		visited[fn.addr] = init_st;
+		worklist.push(fn.addr);
+		in_worklist.insert(fn.addr);
+
+		bool func_ok = true;
+		unsigned steps = 0;
+		const unsigned max_steps = 32768;
+		while (!worklist.empty() && steps < max_steps) {
+			uint64_t pc = worklist.front();
+			worklist.pop();
+			in_worklist.erase(pc);
+			steps++;
+
+			if (pc < fn.addr || pc >= range_end)
+				continue;
+
+			const AbsState &cur = visited.at(pc);
+
+			dwarf_cfi_row row{};
+			if (!table.lookupRow(pc, row)) {
+				func_ok = false;
+				char loc_buf[160];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 ")",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, "unwind_eval_error",
+					    loc_buf);
+				break;
+			}
+
+			st.insns_verified++;
+			std::string ekind, edetail;
+			if (!evalRowAgainstAbs(cur, row, AS, table, ekind,
+					       edetail)) {
+				func_ok = false;
+				if (ekind.starts_with("cfa"))
+					st.insns_cfa_mismatch++;
+				else if (ekind.starts_with("ra"))
+					st.insns_ra_mismatch++;
+				else
+					st.insns_fp_mismatch++;
+
+				char loc_buf[128];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 "): ",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, ekind,
+					    std::string(loc_buf) + edetail);
+				break;
+			}
+
+			MCInst MI;
+			uint64_t InsnSize = 0;
+			ArrayRef<uint8_t> slice = code.slice(pc - fn.addr);
+			auto DStat = Disasm.getInstruction(MI, InsnSize, slice,
+							   pc, nulls());
+			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				func_ok = false;
+				char loc_buf[160];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 "): failed to decode instruction",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, "decode_error", loc_buf);
+				break;
+			}
+
+			const MCInstrDesc &Desc = MCII.get(MI.getOpcode());
+			StringRef OpName = MCII.getName(MI.getOpcode());
+
+			bool is_ret_or_ind_jump =
+				Desc.isReturn() || Desc.isIndirectBranch();
+			bool is_uncond_branch = Desc.isUnconditionalBranch();
+			bool is_cond_branch = Desc.isConditionalBranch();
+			bool is_call = Desc.isCall();
+			if (AS.llvm_arch == Triple::riscv64)
+				normalizeRiscvControlFlow(MI, OpName, MCRI,
+							  is_ret_or_ind_jump,
+							  is_uncond_branch,
+							  is_call);
+
+			if (is_ret_or_ind_jump || Desc.isTrap() ||
+			    OpName == "UD2" || OpName == "BRK" ||
+			    OpName == "EBREAK" || OpName == "C_EBREAK" ||
+			    OpName == "IRET64" || OpName == "SYSRET64" ||
+			    OpName == "ERET" || OpName == "SRET" ||
+			    OpName == "MRET")
+				continue;
+
+			uint64_t next_pc = pc + InsnSize;
+
+			if (is_call) {
+				uint64_t CallTarget = 0;
+				bool has_target = MIA &&
+						  MIA->evaluateBranch(MI, pc,
+								      InsnSize,
+								      CallTarget);
+				if (has_target &&
+				    noreturn_addrs.count(CallTarget))
+					continue;
+			}
+
+			AbsState next_st = cur;
+			stepInstruction(next_st, MI, OpName, Desc, MCRI, AS,
+					is_call, next_pc, MIA, pc, InsnSize);
+
+			auto enqueue = [&](uint64_t target) {
+				if (target < fn.addr || target >= range_end)
+					return;
+				auto it = visited.find(target);
+				if (it == visited.end()) {
+					visited.emplace(target, next_st);
+					worklist.push(target);
+					in_worklist.insert(target);
+				} else if (meetAbsState(it->second, next_st) &&
+					   in_worklist.insert(target).second) {
+					worklist.push(target);
+				}
+			};
+
+			if (is_uncond_branch || is_cond_branch) {
+				uint64_t BranchTarget = 0;
+				if (MIA && MIA->evaluateBranch(MI, pc, InsnSize,
+							       BranchTarget))
+					enqueue(BranchTarget);
+				if (is_cond_branch)
+					enqueue(next_pc);
+			} else if (!Desc.isBarrier()) {
+				enqueue(next_pc);
+			}
+		}
+
+		if (func_ok && !worklist.empty()) {
+			func_ok = false;
+			char buf[160];
+			snprintf(buf, sizeof(buf),
+				 "%s (0x%" PRIx64 "): reached %u-instruction CFG limit",
+				 fn.name.c_str(), fn.addr, max_steps);
+			recordIssue(st, opts, "step_limit", buf);
+		}
+
+		if (func_ok)
+			st.funcs_clean++;
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index cf6d59036dfb..d9edd2d08bf6 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -15,6 +15,11 @@
 #include "llvm/DebugInfo/DWARF/DWARFDebugFrame.h"
 #include "llvm/DebugInfo/DWARF/LowLevel/DWARFExpression.h"
 #include "llvm/DebugInfo/DWARF/LowLevel/DWARFUnwindTable.h"
+#include "llvm/MC/MCAsmInfo.h"
+#include "llvm/MC/MCContext.h"
+#include "llvm/MC/MCObjectFileInfo.h"
+#include "llvm/MC/MCTargetOptions.h"
+#include "llvm/MC/TargetRegistry.h"
 #include "llvm/Object/ELFObjectFile.h"
 #include "llvm/Object/ObjectFile.h"
 #include "llvm/Support/InitLLVM.h"
@@ -513,6 +518,65 @@ static int verifyOracle1Dwarf(const ObjectFile &Obj, const ArchSpec &AS,
 	return 0;
 }
 
+/**
+ * struct EhFrameTableView - UnwindTableView backed by kernel/unwind/dwarf_cfi.c
+ */
+struct EhFrameTableView : UnwindTableView {
+	const ArchSpec &AS;
+	dwarf_cfi_user_hdr parsed_hdr{};
+	bool hdr_valid = false;
+	const std::vector<FDERange> &fde_ranges;
+
+	EhFrameTableView(const ArchSpec &as, uint64_t hdr_vma,
+			 StringRef hdr_bytes,
+			 const std::vector<FDERange> &ranges)
+		: AS(as), fde_ranges(ranges)
+	{
+		name = "DWARF CFI";
+		hdr_valid = dwarf_cfi_parse_user_eh_frame_hdr(
+				    (unsigned long)hdr_vma, hdr_bytes.size(),
+				    AS.karch.ws, &parsed_hdr) == 0;
+	}
+
+	bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+			   uint64_t &range_end_out, bool &is_signal_out,
+			   bool &is_mid_frame_out) const override
+	{
+		auto it = std::upper_bound(
+			fde_ranges.begin(), fde_ranges.end(), fn_addr,
+			[](uint64_t val, const FDERange &r) {
+				return val < r.start;
+			});
+		if (it == fde_ranges.begin())
+			return false;
+		--it;
+		if (fn_addr < it->start || fn_addr >= it->end || !it->supported)
+			return false;
+		if (it->signal) {
+			is_signal_out = true;
+			return false;
+		}
+		if (fn_addr != it->start) {
+			is_mid_frame_out = true;
+			return false;
+		}
+		range_end_out = (fn_size && fn_size < it->end - fn_addr)
+					? fn_addr + fn_size
+					: it->end;
+		return true;
+	}
+
+	bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const override
+	{
+		if (!hdr_valid)
+			return false;
+		return dwarf_cfi_unwind_user_table(&parsed_hdr,
+						   (unsigned long)pc,
+						   /*signal_pc=*/0, &AS.karch,
+						   &out_row) == 0;
+	}
+};
+
 static int verifyFile(const char *path, const VerifyOptions &opts)
 {
 	auto BufOrErr = MemoryBuffer::getFile(path);
@@ -528,7 +592,8 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		return 1;
 	}
 	ObjectFile &Obj = *ObjOrErr.get();
-	if (!isa<ELFObjectFileBase>(&Obj)) {
+	const auto *EObj = dyn_cast<ELFObjectFileBase>(&Obj);
+	if (!EObj) {
 		errs() << "Not an ELF object file: " << path << "\n";
 		return 1;
 	}
@@ -552,6 +617,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 
 	StringRef eh_bytes, eh_hdr_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0;
+	std::vector<ExecSec> exec_secs;
 
 	for (const SectionRef &Sec : Obj.sections()) {
 		Expected<StringRef> NameOrErr = Sec.getName();
@@ -575,6 +641,8 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 			eh_hdr_bytes = Data;
 			eh_hdr_vma = Addr;
 		}
+		if (Sec.isText() && !Data.empty())
+			exec_secs.push_back({Name.str(), Addr, Data});
 	}
 
 	if (eh_bytes.empty() || eh_hdr_bytes.empty() ||
@@ -632,31 +700,178 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		return 1;
 	}
 
+	std::string TargetErr;
+	const Target *TheTarget =
+		TargetRegistry::lookupTarget(AS.triple_str, TargetErr);
+	if (!TheTarget) {
+		errs() << "lookupTarget failed: " << TargetErr << "\n";
+		return 1;
+	}
+
+	MCTargetOptions MCOpts;
+	std::unique_ptr<MCRegisterInfo> MCRI(
+		TheTarget->createMCRegInfo(AS.triple_str));
+	if (!MCRI) {
+		errs() << "createMCRegInfo failed for " << AS.triple_str << "\n";
+		return 1;
+	}
+	std::unique_ptr<MCAsmInfo> MAI(
+		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
+	std::unique_ptr<MCSubtargetInfo> STI(
+		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+						 AS.features));
+	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
+	if (!MAI || !STI || !MCII) {
+		errs() << "LLVM MC initialization failed for " << AS.triple_str
+		       << "\n";
+		return 1;
+	}
+	std::unique_ptr<MCInstrAnalysis> MIA(
+		TheTarget->createMCInstrAnalysis(MCII.get()));
+	MCContext Ctx(Triple(AS.triple_str), MAI.get(), MCRI.get(), STI.get());
+	std::unique_ptr<MCObjectFileInfo> MOFI(
+		TheTarget->createMCObjectFileInfo(Ctx, /*PIC=*/false));
+	if (!MOFI) {
+		errs() << "createMCObjectFileInfo failed for " << AS.triple_str
+		       << "\n";
+		return 1;
+	}
+	Ctx.setObjectFileInfo(MOFI.get());
+	std::unique_ptr<MCDisassembler> Disasm(
+		TheTarget->createMCDisassembler(*STI, Ctx));
+	if (!Disasm) {
+		errs() << "createMCDisassembler failed for " << AS.triple_str
+		       << "\n";
+		return 1;
+	}
+
+	std::vector<FuncSym> func_syms;
+	std::unordered_set<uint64_t> noreturn_addrs;
+
+	auto collectSyms = [&](symbol_iterator begin, symbol_iterator end) {
+		for (auto it = begin; it != end; ++it) {
+			SymbolRef Sym = *it;
+			auto FlagsOrErr = Sym.getFlags();
+			if (!FlagsOrErr) {
+				consumeError(FlagsOrErr.takeError());
+				continue;
+			}
+			if (*FlagsOrErr & SymbolRef::SF_Undefined)
+				continue;
+			auto TypeOrErr = Sym.getType();
+			auto AddrOrErr = Sym.getAddress();
+			auto NameOrErr = Sym.getName();
+			if (!TypeOrErr || !AddrOrErr || !NameOrErr) {
+				if (!TypeOrErr)
+					consumeError(TypeOrErr.takeError());
+				if (!AddrOrErr)
+					consumeError(AddrOrErr.takeError());
+				if (!NameOrErr)
+					consumeError(NameOrErr.takeError());
+				continue;
+			}
+			uint64_t addr = *AddrOrErr;
+			StringRef name = *NameOrErr;
+			if ((AS.llvm_arch == Triple::aarch64 ||
+			     AS.llvm_arch == Triple::riscv64) &&
+			    (name.starts_with("$x") || name.starts_with("$d")))
+				continue;
+			if (!name.empty() && isKnownNoreturnName(name))
+				noreturn_addrs.insert(addr);
+			if (*TypeOrErr == SymbolRef::ST_Function) {
+				uint64_t sz = ELFSymbolRef(Sym).getSize();
+				func_syms.push_back({addr, sz, name.str()});
+			}
+		}
+	};
+	collectSyms(Obj.symbol_begin(), Obj.symbol_end());
+	auto DynSyms = EObj->getDynamicSymbolIterators();
+	collectSyms(DynSyms.begin(), DynSyms.end());
+	for (const ELFPltEntry &Plt : EObj->getPltEntries(*STI)) {
+		if (!Plt.Symbol)
+			continue;
+		SymbolRef Sym(*Plt.Symbol, EObj);
+		auto NameOrErr = Sym.getName();
+		if (!NameOrErr) {
+			consumeError(NameOrErr.takeError());
+			continue;
+		}
+		if (!NameOrErr->empty() && isKnownNoreturnName(*NameOrErr))
+			noreturn_addrs.insert(Plt.Address);
+	}
+
+	std::sort(func_syms.begin(), func_syms.end(),
+		  [](const FuncSym &a, const FuncSym &b) {
+			  return a.addr != b.addr ? a.addr < b.addr
+						  : a.size > b.size;
+		  });
+	func_syms.erase(std::unique(func_syms.begin(), func_syms.end(),
+				    [](const FuncSym &a, const FuncSym &b) {
+					    return a.addr == b.addr;
+				    }),
+			func_syms.end());
+
+	EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes, fde_ranges);
+	verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
+				  noreturn_addrs, *Disasm, *MCII, *MCRI,
+				  MIA.get(), opts, st);
+
 	bool oracle1_fail = (st.llvm_vs_kernel_mismatches > 0 ||
 			     st.kmem_vs_user_mismatches > 0);
-
-	if (opts.quiet && !oracle1_fail) {
-		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64 ")\n",
-		       path, st.fdes_minimal_supported, st.fdes_total);
+	bool strict_fail = opts.strict &&
+			   (st.funcs_clean < st.funcs_verified ||
+			    st.insns_cfa_mismatch > 0 ||
+			    st.insns_ra_mismatch > 0 ||
+			    st.insns_fp_mismatch > 0);
+
+	if (opts.quiet && !oracle1_fail && !strict_fail) {
+		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
+		       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+		       path, st.fdes_minimal_supported, st.fdes_total,
+		       st.insn_table_name, st.funcs_clean, st.funcs_verified);
 		fflush(stdout);
 		return 0;
 	}
 
 	printf("=== %s (%s) ===\n", path, AS.triple_str);
-	printf("  [Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF]\n");
-	printf("    FDEs total / Minimal-supported : %" PRIu64 " / %" PRIu64
-	       " (%.2f%%)\n",
-	       st.fdes_total, st.fdes_minimal_supported,
-	       st.fdes_total ? 100.0 * st.fdes_minimal_supported / st.fdes_total
-			     : 0.0);
-	printf("    Transition PCs evaluated       : %" PRIu64 "\n",
-	       st.fde_pc_checks);
-	printf("    LLVM vs Kernel mismatches      : %" PRIu64 "\n",
-	       st.llvm_vs_kernel_mismatches);
-	if (st.kmem_pc_checks > 0)
-		printf("    kmem vs user stream mismatches : %" PRIu64
-		       " (%" PRIu64 " PCs)\n",
-		       st.kmem_vs_user_mismatches, st.kmem_pc_checks);
+	if (st.has_eh) {
+		printf("  [Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF]\n");
+		printf("    FDEs total / Minimal-supported : %" PRIu64 " / %" PRIu64
+		       " (%.2f%%)\n",
+		       st.fdes_total, st.fdes_minimal_supported,
+		       st.fdes_total
+			   ? 100.0 * st.fdes_minimal_supported / st.fdes_total
+			   : 0.0);
+		printf("    Transition PCs evaluated       : %" PRIu64 "\n",
+		       st.fde_pc_checks);
+		printf("    LLVM vs Kernel mismatches      : %" PRIu64 "\n",
+		       st.llvm_vs_kernel_mismatches);
+		if (st.kmem_pc_checks > 0)
+			printf("    kmem vs user stream mismatches : %" PRIu64
+			       " (%" PRIu64 " PCs)\n",
+			       st.kmem_vs_user_mismatches, st.kmem_pc_checks);
+	}
+
+	if (st.has_insn_oracle) {
+		printf("  [Oracle 2: Machine-Instruction Abstract Execution (%s)]\n",
+		       st.insn_table_name);
+		printf("    STT_FUNC total / verified      : %" PRIu64
+		       " / %" PRIu64 " (no-unwind: %" PRIu64
+		       ", split/custom-entry: %" PRIu64 ")\n",
+		       st.funcs_total, st.funcs_verified, st.funcs_no_unwind,
+		       st.funcs_mid_frame_split);
+		printf("    Functions 100%% instruction-clean: %" PRIu64
+		       " / %" PRIu64 " (%.2f%%)\n",
+		       st.funcs_clean, st.funcs_verified,
+		       st.funcs_verified
+			   ? 100.0 * st.funcs_clean / st.funcs_verified
+			   : 0.0);
+		printf("    Reachable instructions checked : %" PRIu64
+		       " (CFA diff: %" PRIu64 ", RA diff: %" PRIu64
+		       ", FP diff: %" PRIu64 ")\n",
+		       st.insns_verified, st.insns_cfa_mismatch,
+		       st.insns_ra_mismatch, st.insns_fp_mismatch);
+	}
 	for (const auto &kv : st.mismatch_reasons)
 		printf("      - %-28s : %" PRIu64 "\n", kv.first.c_str(),
 		       kv.second);
@@ -665,7 +880,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 
 	printf("\n");
 	fflush(stdout);
-	return oracle1_fail ? 1 : 0;
+	return (oracle1_fail || strict_fail) ? 1 : 0;
 }
 
 static void printUsage(const char *prog)
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 04bf8e914f17..5b45039d36b3 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -19,6 +19,7 @@
 #include <cstdint>
 #include <map>
 #include <string>
+#include <unordered_set>
 #include <vector>
 
 #include "dwarf_cfi_host.h"
@@ -71,10 +72,38 @@ struct VerifyStats {
 	uint64_t kmem_vs_user_mismatches = 0;
 	uint64_t llvm_vs_kernel_mismatches = 0;
 
+	// Oracle 2: Instruction Abstract Execution & Clobber Check
+	bool has_insn_oracle = false;
+	const char *insn_table_name = "DWARF CFI";
+	uint64_t funcs_total = 0;
+	uint64_t funcs_no_unwind = 0;
+	uint64_t funcs_mid_frame_split = 0;
+	uint64_t funcs_verified = 0;
+	uint64_t funcs_clean = 0;
+	uint64_t insns_verified = 0;
+	uint64_t insns_cfa_mismatch = 0;
+	uint64_t insns_ra_mismatch = 0;
+	uint64_t insns_fp_mismatch = 0;
+
 	std::map<std::string, uint64_t> mismatch_reasons;
 	std::vector<std::string> sample_issues;
 };
 
+/**
+ * struct UnwindTableView - Format-neutral unwind table interface for Oracle 2
+ * @name: Human-readable table format name (e.g. "DWARF CFI" or "ORC").
+ */
+struct UnwindTableView {
+	const char *name = "";
+
+	virtual ~UnwindTableView() = default;
+	virtual bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+				   uint64_t &range_end_out,
+				   bool &is_signal_out,
+				   bool &is_mid_frame_out) const = 0;
+	virtual bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const = 0;
+};
+
 struct FDERange {
 	uint64_t start;
 	uint64_t end;
@@ -102,4 +131,15 @@ void recordIssue(VerifyStats &st, const VerifyOptions &opts,
 llvm::ArrayRef<uint8_t> findExecBytes(const std::vector<ExecSec> &exec_secs,
 				      uint64_t addr, uint64_t len);
 
+bool isKnownNoreturnName(llvm::StringRef Name);
+
+void verifyOracle2Instructions(
+	const ArchSpec &AS, const UnwindTableView &table,
+	const std::vector<ExecSec> &exec_secs,
+	const std::vector<FuncSym> &func_syms,
+	const std::unordered_set<uint64_t> &noreturn_addrs,
+	const llvm::MCDisassembler &Disasm, const llvm::MCInstrInfo &MCII,
+	const llvm::MCRegisterInfo &MCRI, const llvm::MCInstrAnalysis *MIA,
+	const VerifyOptions &opts, VerifyStats &st);
+
 #endif /* _TOOLS_UNWIND_VERIFY_UNWIND_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

