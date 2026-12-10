Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921719;
	b=4jAEqRyyFWZGbhEWYOIFr4LaVC4AY58mFC7Vv/V9C7GnaOlwVEVbb23FrlB49ZBGbaJL
	 jbUXt38xD07vrHZY2IhwH8nP5WDSo2voXxs2oSZFKJcxgoHl2D6k44K2KiOyA9v3FGPAr
	 /lXFVb8/Li6MiMnPRqJP0Mn9iV6a/b9HxkKyZKVFCbTplRmzhc+wkoQESF5Bfnj97Llx/
	 ozZM5GgSbMsE2BIkoQtgsXRRPWo56ei15lz7jHuuIUvirz5YaIg/ku6Jk0Kt2R6/UJT64
	 /80KLkA3SHo0RhLW4LhhMcpCkrA8/xXcm/v1HEzuRzI21NcVRr3lb6qj5/7NyM4Esag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AH984CJHuNsguUa3IK5pPEvQ7GfAi/WSRpMldJd1NQ8=;
	b=ScKvdDAN57Y3W9pvCWYM5EYFF5j6pkNWyF8AqO9zPjLTNw8VZkUDv6APqsAIl+tf2Ufd
	 Vrk1picHP7qmMsDr/BX2+CikrGRGGYD9flLSIyktQgBAAQ6pW/EhuyT1GtYJh6OBmuJIc
	 6mnunumIlmoNymC5D1Hbuhiw1npg+w9cqOel/fEbnOLpYnsA7Q0jzjXlZDohBk2A6rxYr
	 gY+ZpEugV2Hylnhey8mNXJ7A/kR20yKzCEshElTnm/ZIGUVPDckVjlf1kXNJjQMPSG5HO
	 HDknXFaIyevafezu4y2Zc3Uxgl/0cceW/q1cbcEL4ANSiOW2hjiVUlMJ2BHLbEnYhJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UkCSeiRj;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA17D606A32D;
	Thu, 10 Dec 2026 16:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA17D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UkCSeiRj
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6oVPP073560;
	Thu, 10 Dec 2026 16:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=AH984CJHuNsguUa3I
	K5pPEvQ7GfAi/WSRpMldJd1NQ8=; b=UkCSeiRjB8ygIWNGI8X2A7q/E5Jt7Fbqh
	QQ0IeTRbQOE3LChpZa5A30ecRipUA4WOR5YhF70ROpx9zICvulXT5nyjMj7olA4u
	DZP76KzOBh7y/uVpaZfcGJ9eT2W4CBnvMiuCSVH3QrMSUwvhLmGf2S8PIpaU2SpT
	RJavCi+NEiUxfIP/WeE9gDtlut2k8kmEFivYzMc5I6l1mC/G3ziOrZpWIi9H1ZyM
	ALWZkx8n9AnMpQBv5FMFr0q/mHrjtjv+g2nsMOSER4veNJxEQWlmsEckIQ2Uq3aT
	sKcQkhpp9xQ6E122e0RWcQF5i98ZTsuzv3DzgMxdhuTCHZgZDi7tg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43jew7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:55:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGDDWo656041;
	Thu, 10 Dec 2026 16:55:02 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r1y3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:55:02 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGt0UH62128586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:55:00 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 220B55806A;
	Thu, 10 Dec 2026 16:55:00 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 08A1558056;
	Thu, 10 Dec 2026 16:54:57 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:56 +0000 (GMT)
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
Subject: [RFC PATCH v1 10/10] tools/unwind: Add SystemZ target and symbolic lifter to verify_unwind
Date: Thu, 10 Dec 2026 17:54:31 +0100
Message-ID: <20261210165420.4052566-22-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX+RbId1xubUps
 0PMPfac8iu0R/Ur9qFjg7SKgmZPtdq0gQdGhDo+qgweuORMoqLv1P71uOQQX1OYMIWOdDUZcDpm
 0Go1bmECFBL39YszBz6WDOwAE4APOjL3h7viwIJ+XecC/MunnJADOrnNNwXhsRiwKySi/Tk5Rd5
 qRySDTHXk9iwifTB6Z+50pq4VV3zXc+aR3IfcwXfUopLO3or0NGf1kRAHMYUKqjxnvUfk5vRbaB
 YwC8dgbb+GO21IL5AUy3Sw5tvoaNH4izlVKN7Xh34nUYqG0ej4VYc4c4SYhrlEiTijMFXj7JquM
 MjhaeKeXQy8uIf+zriUCbZEUi1IKf6hZ2R1IH2HLhlS4AmDTPbCLohfdQvyLA0MEtGK9m3bHKmO
 zIl2vmQNOKugvD2UbeTVBCAHWD2jeUkhWvxiYYugVulTVxFEmwPFjl2Z5PJbfPLBU7Dpnr5dRsv
 1S4b73Tn3yF8T9akMOg==
X-Proofpoint-GUID: HC2oEIC0bHwprAQRTckqOEjrR6T6G7og
X-Proofpoint-ORIG-GUID: tLKbOLFC6oL_8X3KUS47cEV46O_MKjPm
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1ad967 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=dI0UvstRO0PoXJAsWC0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXwQBj7s1mLXFq
 itXtOlgIVhF8DiXLjFxry0WTlTwUnL9Qn1L7v1aYzOca+lXivcM3MLeBQWxFA09KM4G8FIxNUIU
 N/Nfl/5WK5svxgJLfQt6ADOjqgFcBiI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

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
---
 tools/unwind/verify_insn.cpp      |  16 ++++
 tools/unwind/verify_insn_arch.cpp | 146 +++++++++++++++++++++++++++++-
 tools/unwind/verify_unwind.cpp    |  17 ++--
 tools/unwind/verify_unwind.hpp    |  10 +-
 4 files changed, 179 insertions(+), 10 deletions(-)

diff --git a/tools/unwind/verify_insn.cpp b/tools/unwind/verify_insn.cpp
index 86107367dfd7..9af97f8047d9 100644
--- a/tools/unwind/verify_insn.cpp
+++ b/tools/unwind/verify_insn.cpp
@@ -303,6 +303,15 @@ void verifyOracle2Instructions(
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
@@ -325,6 +334,13 @@ void verifyOracle2Instructions(
 							  is_ret_or_ind_jump,
 							  is_uncond_branch,
 							  is_call);
+			/*
+			 * s390: LLVM flags SVC as call, but the Linux syscall
+			 * ABI preserves all registers except the return value
+			 * in %r2 (see stepInstructionSystemZ()).
+			 */
+			if (AS.llvm_arch == Triple::systemz && OpName == "SVC")
+				is_call = false;
 
 			if (is_ret_or_ind_jump || Desc.isTrap() ||
 			    OpName == "UD2" || OpName == "BRK" ||
diff --git a/tools/unwind/verify_insn_arch.cpp b/tools/unwind/verify_insn_arch.cpp
index ceff4c3631b5..b1aeeaeb793c 100644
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
@@ -752,6 +758,140 @@ static bool stepInstructionRiscv(AbsState &st, StringRef OpName,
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
@@ -767,6 +907,8 @@ bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		handled = stepInstructionArm64(st, OpName, ctx);
 	else if (AS.llvm_arch == Triple::riscv64)
 		handled = stepInstructionRiscv(st, OpName, ctx);
+	else if (AS.llvm_arch == Triple::systemz)
+		handled = stepInstructionSystemZ(st, OpName, ctx);
 
 	if (!handled)
 		clobberGenericDefs(st, MI, Desc, MCRI, AS, is_call);
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index c57a6789c19c..3707b612532a 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -45,28 +45,33 @@ using namespace llvm::object;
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
+	if (A == Triple::systemz) {
+		Out = {Triple::systemz, "s390x-unknown-linux-gnu", "z17", "",
+		       {-160, 8, 15, 11, 14}, 160, false};
+		return true;
+	}
 	return false;
 }
 
@@ -675,7 +680,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	std::unique_ptr<MCAsmInfo> MAI(
 		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
 	std::unique_ptr<MCSubtargetInfo> STI(
-		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+		TheTarget->createMCSubtargetInfo(AS.triple_str, AS.cpu,
 						 AS.features));
 	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
 	std::unique_ptr<MCInstrAnalysis> MIA(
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
2.53.0

