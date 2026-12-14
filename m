Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291602;
	b=gnMt4YuFkKKfZax1i/vnhwn9KrzzXrmrg9I9f5fSMmhXISRTD53XGqxRnvl1ooBjXU9v
	 xgArubT2RahGourjnhNXTDqvxulpMXeiNNAgj3eTZVhd9JYGQ0EP6dOrLYrXJolwg2OLj
	 u9f4gBnp4UfDRXyFHROXggMD+PhGJcaVY4ii9zs2eyfV4cMoUqGwYZMSFSETyZsO66K9+
	 k/wvCeIP/7MzrKDaEKNyXQbE4rPgzhojxqw2OwQ+0azl5N/lonN8H7AZHgX6WS3/3Ujp6
	 0inYj8qQD2O2fwtnga393+DcDDC2EMaYawJ8lHi2gHiXaxaXZ2dyNRha4i4oTOP3xuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=;
	b=eH7Q0/5rLkL5wpe0M1MNshkvStrAaaCccNjB6ZPcOv/pAfrr2K9NTo7rDNzoDPMVGtef
	 Eh4SAnNabAyIRAR7N8MCSpRyHyH0P+Rk7YEsk9e4kWSn/K2eiAOCOQRWtcs0W8DvQ8Abk
	 7oTThzIUHFPoH4HbgrxfOnSL1kau72AUgzt7YVzvlhUFV6+xGQ9hwICNQPNXIgWPCFhQj
	 OVsooSa8a6POysk/weQF/KWADS7zMlbTw/M0RPlRw/qkCmd2pESL/z+4sxdzCX/ZQCRy8
	 0PRdqPBzlrmpMGgbm5BeF2U7n5WcYX1xKXviOLZEa3r8TImtlbBPkEz5XW3E1+Pj05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fFB2lKtg;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1760A2611
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1760A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fFB2lKtg
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8628955a085so73391a34.3
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291601; x=1797896401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=;
        b=fFB2lKtgA1P4IdsLmqZnzjeSeWkmFDN6Eo9HGR6W2vl8lNQe3naX3p3THyZ5idblfQ
         0lhk6lXTqik771ITlF5nP8VjxWxYkfyaUCach7jszWXYf8di8Ec+2G+vkfsv5oUfD4DA
         7zmG9StO5+tnEILkacmHpi8sHc/JTGGrT55ybLDpXXnLh9dkVy68f9vuIp9lyoTs70Qx
         CpEBNwVQ1Dndx1Udr93fBBCdwH22GZ12ofWgSubAX6x1Fdy1kZTCK0QSPWv7i4JSFGoA
         TI1ATdH+tPmypbodEZO81xl8HB3iJLlGNtEnbdkEireriyPUHXkLpXyU6c8693Zdpn+s
         ZbCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291601; x=1797896401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=;
        b=QlO++w8RqL+CecCoIHJL8vh/ejdGvP6YEkVZITlOuysIZ3ap/YCMWtAPQXVMFoaJZr
         dIkzd/th7Qn834AgzJWOQy9PqNE0GsOBIVaI2x7zvWR75yN7pWVN7JhP0EMyu+P5HPZC
         mjJsWJ8RFQGgmfFzcaTtbxRQHqx91uCcu3i/Yej4+CjVw/OR8VLhR4SG3qkfPLEZSQET
         uwNv6EGOW6bCAng5SYjqKBzm6TygEx7kB35JaVg4lBrI/azc7N7D3H4PVxL+/Bjp0cKV
         2yp7mgSRxyH/BTTibTom/uVH5GN4ZE3vP2xw1Y5W2SocmtS5abtQjckJXwXLw7IqtOcF
         F+zQ==
X-Forwarded-Encrypted: i=1; AL+hErHK7hP0PDr93l22QYKdFNv0xye6ooogUxcTxqKHEP4VLI55rB5Wkg/Cu1L3hKwubgZL3ndKqr8+OcRj@vger.kernel.org
X-Gm-Message-State: APuU4Z+K1sgq8FcTJli65WGR7cSp1235kTmKzPgpSMKqcEWKB+i8ebST
	xza8sHkGd9xEHUo7zwhbC5Xb1VqlCd8fAVTkZ941LlgTDAFzdtlBocY49bHf90LgocTVYyInJqP
	6t3JCjCcmsw==
X-Received: from otjp24-n1.prod.google.com ([2002:a05:6830:a198:10b0:863:e498:e0cf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:411a:b0:863:fba4:2e89
 with SMTP id 46e09a7af769-865799247d4mr407311a34.19.1797291601043; Mon, 14
 Dec 2026 15:40:01 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:29 -0800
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
Message-ID: <20261214233929.2816999-12-irogers@google.com>
Subject: [RFC PATCH v2 11/11] tools/unwind: Add SystemZ target and symbolic
 lifter to verify_unwind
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
index 141ac8eb4ee3..bca170163940 100644
--- a/tools/unwind/verify_insn.cpp
+++ b/tools/unwind/verify_insn.cpp
@@ -329,6 +329,15 @@ void verifyOracle2Instructions(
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
@@ -345,12 +354,20 @@ void verifyOracle2Instructions(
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
@@ -398,7 +415,7 @@ void verifyOracle2Instructions(
 					enqueue(BranchTarget);
 				if (is_cond_branch)
 					enqueue(next_pc);
-			} else if (!Desc.isBarrier()) {
+			} else if (!is_barrier) {
 				enqueue(next_pc);
 			}
 		}
diff --git a/tools/unwind/verify_insn.hpp b/tools/unwind/verify_insn.hpp
index c5ce31d46535..393e0505d782 100644
--- a/tools/unwind/verify_insn.hpp
+++ b/tools/unwind/verify_insn.hpp
@@ -101,4 +101,10 @@ void normalizeRiscvControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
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
index 21046148879a..30cb0f627b62 100644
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
@@ -836,6 +842,140 @@ static bool stepInstructionRiscv(AbsState &st, StringRef OpName,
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
@@ -851,6 +991,8 @@ bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		handled = stepInstructionArm64(st, OpName, ctx);
 	else if (AS.llvm_arch == Triple::riscv64)
 		handled = stepInstructionRiscv(st, OpName, ctx);
+	else if (AS.llvm_arch == Triple::systemz)
+		handled = stepInstructionSystemZ(st, OpName, ctx);
 
 	if (!handled)
 		clobberGenericDefs(st, MI, Desc, MCRI, AS, is_call);
@@ -893,3 +1035,61 @@ void normalizeRiscvControlFlow(const MCInst &MI, StringRef OpName,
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
index 0cc8d364e5b7..0a7c869eb641 100644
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
 
@@ -726,7 +731,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	std::unique_ptr<MCAsmInfo> MAI(
 		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
 	std::unique_ptr<MCSubtargetInfo> STI(
-		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+		TheTarget->createMCSubtargetInfo(AS.triple_str, AS.cpu,
 						 AS.features));
 	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
 	if (!MAI || !STI || !MCII) {
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 192d5487a28f..1927cb36ea6a 100644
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
2.56.1.987.g2ec0ab4260-goog

