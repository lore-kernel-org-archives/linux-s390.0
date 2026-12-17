Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486807;
	b=Jw+Bp43dnWY22+BQ8mXAZFj4s5Aq/uim8Lf+NW3H3Z+rN+SMRbRGm0DrkOZQZJjz0cwZ
	 VsXreRkUxYaPgRT9lsXAZWzrG+6YdpdFCbrK3uFIbxD8M+3Eopc9cUvVtldIrdEDuZv6a
	 H6lvKM6jwxUabiwDEW6Xg5pgXiyhxKMvBSgImeVq8WzEYc/C5z+0kXu4xbd4fWzyjUEe/
	 hxX2WoODCKAqCy+CnXqdqIPVdzomKOh16uYm4kZ0PJPSiNHmWFAguUdZkDl8XulBKiP8w
	 1zw7zHhTDTwSC40xfv8TVx0fcPcIku+dAMNPuhnyVJZYabmCb7LAKj4tLLD2dEoY3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qtBmfXpqIN4aS1FZDwnAzhLnU6ieCzcjrp1bs8EFJBA=;
	b=hBMRFHh1vaIVz3370pnXUEDU6ha8TODdZrNt/4bivzaeIBbSNPEETAK/34OeieWK7MCP
	 +5U2X8wYOaTPSapo0K0kIPI37m8mWjzSYkzYHZ3j6siiGkQQSoxWDsO8JVDgL4Voh/0J9
	 Hk4e0Z+Kpb2hl7R1CVrfgWTHS6EeoYnKtFA3NHJjvyHxs34YY/oOj71GG3PluuPqnmxBL
	 K+jjbVKIWETymobPiXsT8Ev4MkZZ+sIAj4LJtS0aiWa6cL2eD8CS2Ce3AB5Io3M7eP0Ou
	 2aRuKSWySrA3Fe3PgFPnKP81XIewXOEOwbS06s+0Kw5UHwk7i6lU3nN0QDd0EMlj8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btgullqg;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220C7606A68E
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220C7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btgullqg
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a489564e1so405071eec.0
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486806; x=1798091606; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtBmfXpqIN4aS1FZDwnAzhLnU6ieCzcjrp1bs8EFJBA=;
        b=btgullqgmxAf1H/oCRUPRaaZkUoZmXBtm8duxK77ONHq7A4zbGc1a2RU6Nj89qtot9
         adVTzenss+3LWrdONAQ1IqeOcuEWgKHfLEXT63KjPNSyJLXSLxtcukFAEXkz74HTfHag
         XP59/APsistVzk1zayYPljjzr7jr1k/AmwtKMslzIH4e7MX+5GcDzSH/7APrHvVmXDEH
         3ic8Ryy1qTN/lt5QNCuZhEs7Hti9ReykibHLc9X1usxeOsrRV8tD/uoHS89NWlF7+Den
         BwVqSrycVOqXdHOfrvLyQso2ronMtP5n2CQyjD11H5cHCS3Idu/N92fCYPSbyXHtzyn4
         NXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486806; x=1798091606;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtBmfXpqIN4aS1FZDwnAzhLnU6ieCzcjrp1bs8EFJBA=;
        b=nxCycH54G1xzs96iauX4/TYzjb0uv2xsy6FuU3nMCN0SVkiHYAcaqp+RNnYd0o92a9
         ExZ9HiMZDGTeiA3DW9JeTRDjJ55o2vpKIGNCCY5TIpgPgX4Q7OmRP7fC+gUJlXEBWNqU
         mj1rvLbYSBxfyMRCIZhjg5O2Um0TZbFYYopLcmiLOuNNszPzp3xuY1/FdmuTQ/3pRE/r
         WDgJa6xvmJYljK8uNbyakiow7n+2xudxYeNvr/bNNcjlsKm8r15PISYm9kA64bb832pw
         onNTQsJ/SkQj8F+p9mBsFS2zaPH33Alj8f+JZY5+xsS6oK/dmhfeXKt8wzhQ6o5QTk8o
         xvcQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ54c8qJaK4ARCJg89xZWA0dYsauH73BgeP2APCzKGk2xRnhcI939JzaxEXtb1lPP4HNXk3nxyV/me@vger.kernel.org
X-Gm-Message-State: AB4q+uFBoJ4YYwJa929SwrPe+8Na7KrFmZLmAGBKnFySX+ZkBtTYPrt+
	TsBG+NRjawpAkgJqUNVAQEUaIoHOz8RweBuIxN35mX5mT+JVGrw6K7wi+QbRKXMdPOdJLPDmOEw
	AtUfCg3ynUA==
X-Received: from dlgz27-n1.prod.google.com ([2002:a05:7023:d21b:10b0:1bb:22a9:4f3e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a145:b0:387:4c40:b7a0
 with SMTP id 5a478bee46e88-38a725b3710mr886444eec.14.1797486805831; Wed, 16
 Dec 2026 21:53:25 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:26 -0800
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
Message-ID: <20261217055226.1748829-12-irogers@google.com>
Subject: [RFC PATCH v3 11/11] tools/unwind: Add SystemZ target and symbolic
 lifter to verify_unwind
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

From: Jens Remus <jremus@linux.ibm.com>

Teach verify_unwind about s390 64-bit (s390x / SystemZ).

getArchSpec() now recognizes Triple::systemz and maps the s390 64-bit
(s390x) ELF ABI: r15 is the stack pointer, r11 the preferred frame
pointer, and r14 the return address.  The CFA is defined as the stack
pointer at the call site plus 160, the size of the caller-provided
register save area.  Consequently the CFA offset at function entry is
160 and the caller's stack pointer is recovered as SP = CFA - 160.

LLVM only decodes SystemZ instructions that the selected CPU supports,
and its default "generic" CPU cannot handle instructions that are
common in s390 64-bit (s390x) userspace.  Examples are the IBM z196
distinct-operand (e.g. ARK) and load-on-condition instructions
(e.g. LOCGR) and the IBM z13 vector instructions (e.g. VL).  To cope
with this, struct ArchSpec gains a "cpu" member that is passed to
createMCSubtargetInfo() instead of an empty string, and SystemZ uses
"z17", the newest CPU level supported by both LLVM 21 and 22.
Binaries that use instructions of a newer CPU level are reported as
decode errors.  The other targets (x86-64, arm64 and riscv64) set "cpu"
to "" and behave as before.

For the symbolic lifter, clobberGenericDefs() now keeps the callee-saved
registers of the s390 64-bit (s390x) ELF ABI (r6..r13, r15 and f8..f15)
intact across calls.  A new stepInstructionSystemZ() in
verify_insn_arch.cpp models stack frame allocation and deallocation
(AGHI, AGFI, LAY, LA), register moves (LGR, LDGR, LGDR) and register
spills and restores (STMG, LMG, STG, LG).  Everything else is handled
by the generic register-def clobbering.

Two special cases need care.  The first is SVC.  LLVM flags it as a
call, which would clobber all call-saved registers, for instance f0,
which GCC may use to save the entry stack pointer across a syscall.  The
Linux s390 syscall ABI preserves everything except the return value in
r2.  SVC is therefore no longer treated as a call in verify_insn.cpp and
is modeled in stepInstructionSystemZ() as clobbering only r2.

The second is the undecodable opcode 0x0000.  It is architecturally
illegal and used on purpose as a trap after a syscall that must not
return, such as in the vDSO __kernel_sigreturn() and in glibc abort().
On SystemZ it is no longer reported as a decode error and simply ends
the path.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: require Obj.is64Bit() for Triple::systemz so 32-bit s390 ELFs
 are rejected, and add normalizeSystemZControlFlow() so conditional
 indirect branches/returns (BRAsm*/BAsm*), bcr 15,%r0 NOPs, and
 mask-encoded BCR/BRC/BRCL branches preserve CFG fallthrough properly]

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/verify_insn.cpp      |  19 ++-
 tools/unwind/verify_insn.hpp      |   6 +
 tools/unwind/verify_insn_arch.cpp | 204 +++++++++++++++++++++++++++++-
 tools/unwind/verify_unwind.cpp    |  17 ++-
 tools/unwind/verify_unwind.hpp    |  10 +-
 5 files changed, 245 insertions(+), 11 deletions(-)

diff --git a/tools/unwind/verify_insn.cpp b/tools/unwind/verify_insn.cpp
index 5595f21c67c9..4226f9c6429b 100644
--- a/tools/unwind/verify_insn.cpp
+++ b/tools/unwind/verify_insn.cpp
@@ -331,6 +331,15 @@ void verifyOracle2Instructions(
 			auto DStat = Disasm.getInstruction(MI, InsnSize, slice,
 							   pc, nulls());
 			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				/*
+				 * s390: Opcode 0x0000 is architecturally
+				 * illegal and used as deliberate trap, e.g.
+				 * after a syscall that must not return.
+				 */
+				if (AS.llvm_arch == Triple::systemz &&
+				    slice.size() >= 2 && slice[0] == 0 &&
+				    slice[1] == 0)
+					continue;
 				func_ok = false;
 				char loc_buf[160];
 				snprintf(loc_buf, sizeof(loc_buf),
@@ -347,12 +356,20 @@ void verifyOracle2Instructions(
 				Desc.isReturn() || Desc.isIndirectBranch();
 			bool is_uncond_branch = Desc.isUnconditionalBranch();
 			bool is_cond_branch = Desc.isConditionalBranch();
+			bool is_barrier = Desc.isBarrier();
 			bool is_call = Desc.isCall();
 			if (AS.llvm_arch == Triple::riscv64)
 				normalizeRiscvControlFlow(MI, OpName, MCRI,
 							  is_ret_or_ind_jump,
 							  is_uncond_branch,
 							  is_call);
+			else if (AS.llvm_arch == Triple::systemz)
+				normalizeSystemZControlFlow(MI, OpName, Desc,
+							    is_ret_or_ind_jump,
+							    is_uncond_branch,
+							    is_cond_branch,
+							    is_barrier,
+							    is_call);
 
 			if (is_ret_or_ind_jump || Desc.isTrap() ||
 			    OpName == "UD2" || OpName == "BRK" ||
@@ -400,7 +417,7 @@ void verifyOracle2Instructions(
 					enqueue(BranchTarget);
 				if (is_cond_branch)
 					enqueue(next_pc);
-			} else if (!Desc.isBarrier()) {
+			} else if (!is_barrier) {
 				enqueue(next_pc);
 			}
 		}
diff --git a/tools/unwind/verify_insn.hpp b/tools/unwind/verify_insn.hpp
index a5f9bd0d5094..403dde6872be 100644
--- a/tools/unwind/verify_insn.hpp
+++ b/tools/unwind/verify_insn.hpp
@@ -107,4 +107,10 @@ void normalizeRiscvControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
 			       bool &is_ret_or_ind_jump, bool &is_uncond_branch,
 			       bool &is_call);
 
+void normalizeSystemZControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
+				 const llvm::MCInstrDesc &Desc,
+				 bool &is_ret_or_ind_jump,
+				 bool &is_uncond_branch, bool &is_cond_branch,
+				 bool &is_barrier, bool &is_call);
+
 #endif /* _TOOLS_UNWIND_VERIFY_INSN_H */
diff --git a/tools/unwind/verify_insn_arch.cpp b/tools/unwind/verify_insn_arch.cpp
index e8981dd45795..52cb9f5fcad7 100644
--- a/tools/unwind/verify_insn_arch.cpp
+++ b/tools/unwind/verify_insn_arch.cpp
@@ -1,7 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0-only OR MIT
 /*
- * Per-architecture Tier-2 symbolic instruction lifters (x86_64, arm64, riscv64)
- * and Tier-1 generic MCInstrDesc register-def clobber fallback for verify_unwind.
+ * Per-architecture Tier-2 symbolic instruction lifters (x86_64, arm64, riscv64,
+ * s390x) and Tier-1 generic MCInstrDesc register-def clobber fallback for
+ * verify_unwind.
  */
 
 #include "verify_insn.hpp"
@@ -141,6 +142,11 @@ void clobberGenericDefs(AbsState &st, const MCInst &MI, const MCInstrDesc &Desc,
 				    d == 8 || d == 9 || (d >= 18 && d <= 27))
 					continue;
 				st.regs[d] = {VK_UNKNOWN, 0};
+			} else if (AS.llvm_arch == Triple::systemz) {
+				if ((d >= 6 && d <= 13) || d == 15 ||
+				    (d >= 24 && d <= 31))
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
 			}
 		}
 	}
@@ -845,6 +851,140 @@ static bool stepInstructionRiscv(AbsState &st, StringRef OpName,
 	return false;
 }
 
+/**
+ * stepInstructionSystemZ() - Tier-2 symbolic lifter for s390 64-bit (s390x / SystemZ)
+ * @st: Abstract register/stack state updated in place.
+ * @OpName: LLVM MC opcode name (e.g. "AGHI", "LAY", "STMG", "LMG", "LDGR").
+ * @ctx: Disassembled instruction context.
+ *
+ * Models s390 64-bit (s390x / SystemZ) prologue, epilogue, register saves
+ * (STG/STMG), restores (LG/LMG), frame-pointer setups, GPR<->FPR leaf register
+ * spills (LDGR/LGDR), and stack clash probe loops (LAY r14/r15 / LGR r15, r14).
+ *
+ * Return: true if @OpName was modeled; false to trigger generic clobbering.
+ */
+static bool stepInstructionSystemZ(AbsState &st, StringRef OpName,
+				   const InsnStepCtx &ctx)
+{
+	const MCInst &MI = ctx.MI;
+
+	auto evalBDX = [&](unsigned base_idx, unsigned disp_idx,
+			   unsigned index_idx) -> SymVal {
+		int base = ctx.regD(base_idx);
+		int index = ctx.regD(index_idx);
+		int64_t disp = (disp_idx < MI.getNumOperands() &&
+				MI.getOperand(disp_idx).isImm())
+				   ? MI.getOperand(disp_idx).getImm()
+				   : 0;
+
+		if (base >= 0 && index >= 0)
+			return addSymImm(addSymVals(ctx.getRegVal(st, base),
+						    ctx.getRegVal(st, index)),
+					 disp);
+		if (base >= 0)
+			return addSymImm(ctx.getRegVal(st, base), disp);
+		if (index >= 0)
+			return addSymImm(ctx.getRegVal(st, index), disp);
+		return {VK_CONST, disp};
+	};
+
+	if (OpName == "AGHI" || OpName == "AGFI") {
+		int dst = ctx.regD(0);
+		if (MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+			int src = ctx.regD(1);
+			ctx.setRegVal(st, dst,
+				      addSymImm(ctx.getRegVal(st, src),
+						MI.getOperand(2).getImm()));
+			return true;
+		}
+		if (MI.getNumOperands() >= 2 && MI.getOperand(1).isImm()) {
+			ctx.setRegVal(st, dst,
+				      addSymImm(ctx.getRegVal(st, dst),
+						MI.getOperand(1).getImm()));
+			return true;
+		}
+	}
+	if (OpName == "LAY" || OpName == "LA") {
+		if (MI.getNumOperands() >= 4) {
+			int dst = ctx.regD(0);
+			ctx.setRegVal(st, dst, evalBDX(1, 2, 3));
+			return true;
+		}
+	}
+	if (OpName == "LGR" || OpName == "LDGR" || OpName == "LGDR") {
+		if (MI.getNumOperands() >= 2) {
+			int dst = ctx.regD(0), src = ctx.regD(1);
+			ctx.setRegVal(st, dst, ctx.getRegVal(st, src));
+			return true;
+		}
+	}
+	if (OpName == "STG") {
+		if (MI.getNumOperands() >= 4) {
+			int src = ctx.regD(0);
+			SymVal addr = evalBDX(1, 2, 3);
+			st.store(addr, ctx.getRegVal(st, src));
+			return true;
+		}
+	}
+	if (OpName == "LG") {
+		if (MI.getNumOperands() >= 4) {
+			int dst = ctx.regD(0);
+			SymVal addr = evalBDX(1, 2, 3);
+			ctx.setRegVal(st, dst, st.load(addr));
+			return true;
+		}
+	}
+	if (OpName == "STMG") {
+		if (MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+			int rL = ctx.regD(0), rH = ctx.regD(1);
+			int base = ctx.regD(2);
+			int64_t disp = MI.getOperand(3).getImm();
+			SymVal base_val = ctx.getRegVal(st, base);
+			if (rL >= 0 && rH >= 0 && rL < 16 && rH < 16) {
+				int cur = rL;
+				int64_t off = disp;
+				while (true) {
+					st.store(addSymImm(base_val, off),
+						 ctx.getRegVal(st, cur));
+					off += 8;
+					if (cur == rH)
+						break;
+					cur = (cur + 1) % 16;
+				}
+				return true;
+			}
+		}
+	}
+	if (OpName == "LMG") {
+		if (MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+			int rL = ctx.regD(0), rH = ctx.regD(1);
+			int base = ctx.regD(2);
+			int64_t disp = MI.getOperand(3).getImm();
+			SymVal base_val = ctx.getRegVal(st, base);
+			if (rL >= 0 && rH >= 0 && rL < 16 && rH < 16) {
+				int cur = rL;
+				int64_t off = disp;
+				while (true) {
+					ctx.setRegVal(st, cur,
+						      st.load(addSymImm(base_val, off)));
+					off += 8;
+					if (cur == rH)
+						break;
+					cur = (cur + 1) % 16;
+				}
+				return true;
+			}
+		}
+	}
+	/* The Linux syscall ABI only modifies the return value in %r2. */
+	if (OpName == "SVC") {
+		st.regs[2] = {VK_UNKNOWN, 0};
+		return true;
+	}
+
+	return false;
+}
+
 bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		     const MCInstrDesc &Desc, const MCRegisterInfo &MCRI,
 		     const ArchSpec &AS, bool is_call, uint64_t NextPC,
@@ -860,6 +1000,8 @@ bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		handled = stepInstructionArm64(st, OpName, ctx);
 	else if (AS.llvm_arch == Triple::riscv64)
 		handled = stepInstructionRiscv(st, OpName, ctx);
+	else if (AS.llvm_arch == Triple::systemz)
+		handled = stepInstructionSystemZ(st, OpName, ctx);
 
 	if (!handled)
 		clobberGenericDefs(st, MI, Desc, MCRI, AS, is_call);
@@ -902,3 +1044,61 @@ void normalizeRiscvControlFlow(const MCInst &MI, StringRef OpName,
 		is_call = true;
 	}
 }
+
+/**
+ * normalizeSystemZControlFlow() - Classify SystemZ SVC and mask-based branches
+ */
+void normalizeSystemZControlFlow(const MCInst &MI, StringRef OpName,
+				 const MCInstrDesc &Desc,
+				 bool &is_ret_or_ind_jump,
+				 bool &is_uncond_branch, bool &is_cond_branch,
+				 bool &is_barrier, bool &is_call)
+{
+	/*
+	 * LLVM flags SVC as call, but the Linux syscall ABI preserves all
+	 * registers except the return value in %r2 (see stepInstructionSystemZ).
+	 */
+	if (OpName == "SVC") {
+		is_call = false;
+		return;
+	}
+
+	/*
+	 * Conditional indirect branches/returns (e.g. BRAsmE/ber %r14, BAsmE)
+	 * set isIndirectBranch() without isBarrier(); they fall through when
+	 * not taken, so do not terminate the CFG walk.
+	 */
+	if (Desc.isIndirectBranch() && !Desc.isBarrier())
+		is_ret_or_ind_jump = false;
+
+	/*
+	 * bcr 15, %r0 (0x07 0xf0) decodes as BR with Reg == 0 and is a NOP.
+	 */
+	if (OpName == "BR" && MI.getNumOperands() >= 1 &&
+	    MI.getOperand(0).isReg() && MI.getOperand(0).getReg() == 0) {
+		is_ret_or_ind_jump = false;
+		is_barrier = false;
+		return;
+	}
+
+	/*
+	 * Handle mask-encoded BCR / BRC / BRCL opcodes directly if decoded.
+	 */
+	if ((OpName == "BCR" || OpName == "BCRAsm") &&
+	    MI.getNumOperands() >= 2 && MI.getOperand(0).isImm() &&
+	    MI.getOperand(1).isReg()) {
+		int64_t m1 = MI.getOperand(0).getImm();
+		bool r2_zero = MI.getOperand(1).getReg() == 0;
+
+		is_ret_or_ind_jump = (m1 == 15 && !r2_zero);
+		is_barrier = is_ret_or_ind_jump;
+	} else if ((OpName == "BRC" || OpName == "BRCAsm" ||
+		    OpName == "BRCL" || OpName == "BRCLAsm") &&
+		   MI.getNumOperands() >= 1 && MI.getOperand(0).isImm()) {
+		int64_t m1 = MI.getOperand(0).getImm();
+
+		is_uncond_branch = (m1 == 15);
+		is_cond_branch = (m1 > 0 && m1 < 15);
+		is_barrier = (m1 == 15);
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 247a08121939..a9599ac2882d 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -47,28 +47,33 @@ using namespace llvm::object;
  * @Obj: Parsed LLVM ObjectFile under inspection.
  * @Out: Output &struct ArchSpec populated on success.
  *
- * Return: true if @Obj targets a supported architecture (x86_64, aarch64, or
- * riscv64); false otherwise.
+ * Return: true if @Obj targets a supported architecture (x86_64, aarch64,
+ * riscv64, or systemz); false otherwise.
  */
 static bool getArchSpec(const ObjectFile &Obj, ArchSpec &Out)
 {
 	auto A = Obj.getArch();
 	if (A == Triple::x86_64) {
-		Out = {Triple::x86_64, "x86_64-unknown-linux-gnu", "",
+		Out = {Triple::x86_64, "x86_64-unknown-linux-gnu", "", "",
 		       {0, 8, 7, 6, 16}, 8, true};
 		return true;
 	}
 	if (A == Triple::aarch64) {
-		Out = {Triple::aarch64, "aarch64-unknown-linux-gnu",
+		Out = {Triple::aarch64, "aarch64-unknown-linux-gnu", "",
 		       "+all", {0, 8, 31, 29, 30}, 0, false};
 		return true;
 	}
 	if (A == Triple::riscv64) {
-		Out = {Triple::riscv64, "riscv64-unknown-linux-gnu",
+		Out = {Triple::riscv64, "riscv64-unknown-linux-gnu", "",
 		       "+m,+a,+f,+d,+c,+zicsr,+zifencei",
 		       {0, 8, 2, 8, 1}, 0, false};
 		return true;
 	}
+	if (A == Triple::systemz && Obj.is64Bit()) {
+		Out = {Triple::systemz, "s390x-unknown-linux-gnu", "z17", "",
+		       {-160, 8, 15, 11, 14}, 160, false};
+		return true;
+	}
 	return false;
 }
 
@@ -740,7 +745,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	std::unique_ptr<MCAsmInfo> MAI(
 		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
 	std::unique_ptr<MCSubtargetInfo> STI(
-		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+		TheTarget->createMCSubtargetInfo(AS.triple_str, AS.cpu,
 						 AS.features));
 	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
 	if (!MAI || !STI || !MCII) {
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index e1fc36c96c09..b9a1e9d88e0a 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -45,17 +45,23 @@ struct VerifyOptions {
  * struct ArchSpec - Target architecture parameters for LLVM MC and kernel CFI
  * @llvm_arch: LLVM Triple::ArchType identifier.
  * @triple_str: Target triple passed to LLVM TargetRegistry / MCDisassembler.
+ * @cpu: Subtarget CPU name passed to LLVM MC (e.g. "z17" on s390x, which
+ *       decodes only instructions supported by the selected CPU level); empty
+ *       for the generic CPU.
  * @features: Subtarget feature string enabling ISA extensions in disassembly
  *            (e.g. PAC/BTI on AArch64, compressed RVC on RISC-V).
  * @karch: Kernel DWARF register mapping passed to kernel/unwind/dwarf_cfi.c.
- * @entry_cfa_off: Byte offset from entry SP to caller's SP (8 on x86_64 where
- *                 CALL pushes the 8-byte return address; 0 on arm64/riscv64).
+ * @entry_cfa_off: Byte offset from entry SP to the CFA (8 on x86_64 where
+ *                 CALL pushes the 8-byte return address; 160 on s390x, the
+ *                 size of the caller-provided register save area; 0 on
+ *                 arm64/riscv64).
  * @ra_on_entry_stack: True if the return address starts at *(entry_SP + 0)
  *                     rather than in @karch.ra_reg.
  */
 struct ArchSpec {
 	llvm::Triple::ArchType llvm_arch;
 	const char *triple_str;
+	const char *cpu;
 	const char *features;
 	dwarf_cfi_arch karch;
 	int32_t entry_cfa_off;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

