Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921690;
	b=Zg/89GwKilq3m5t0WHKx3jwrmBVWS/XZqU8HYuOfhY2GuBwQJmlUA6yc8WtZV+GsC/fl
	 STu9xqUxOzp8IDopPEIApt4uAe3hwARNxUIMtRoQTUkCfGGFfJjikJ+rEWJVkd4qFN/g9
	 KP7BHHSMgEXmgaKbJTVM9hrTN/5BRer1JJk65/ha3GoL8HV3VTehJ+ppnd93YzmT5mW4T
	 1AgYJoyeJauvF4/0+/V+hHVMp1RG4SGSC1GDyV6JJQFFWXOCN++iUuCSb13F1lLkKJWco
	 OwHiqkPedekzAG8DDviDAQ4ZISzGoe2iPY6826AQZ/ks5lzTCCndrnGp8JtRZADQ3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lnrBrf6TogZ3UKjgSH07EaMMVD+zCn3AdTGLq7YiXvw=;
	b=FS+HaNC/L6W0m/N0hQkGV20KUT7t7QfbJMyv1errWF1It2icsS7htIuIJSO0e4ROydqz
	 KnmG7tgbMr5p/yAVPwcSBfevfWgO/w2aJKPmWRsZ9fKXWAG/DFNKR9S77MMjYm/sfd/dq
	 OV5nvbCMbQfw2KymnXw0yN6ivB3W6bzZ4oVWx8/IKxpuboRlTCGvL6vpXMWFfUODhJW5S
	 hr7QaeGKQfR510SNyGpJ1CmPOCLjrPVa2nYX+2BCa3nOsVae1M2z2gYuhfdXrJxT2qMv9
	 ROUKArX4eDHy7nhC/onV21+maJrr4wqfoT/lHXM//P3869rrEtZrirgYi3oKABydKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GwnQXAvt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E478606A336;
	Thu, 10 Dec 2026 16:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E478606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GwnQXAvt
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACISDc2219741;
	Thu, 10 Dec 2026 16:54:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=lnrBrf6TogZ3UKjgSH07EaMMVD+zCn3AdTGLq7YiX
	vw=; b=GwnQXAvtuxqn9paonbNKA7ENlUd9c39tc5NRjutYeSrx0N49HocKPQNna
	ndgq/z6HLyW9QGiXvCG2bY7tOQR6ad6cnzgEEmxugougHL1u31qacANgXRD0BzEF
	DHiMi4z+z8Weg3ajrPLI5CbmDZQLDGFDBYi/e2gXQgZvFBC/jJsA22zbY0FhZCaS
	Ctx0HiSTEU2EagUHNUxjOl/4zf+m+rgc+94YIvfcJw3Gob4iwRafEG3VtstdC61T
	rQ7113j4UwOwTKgGFdpdQGHj1ckmCh1TpoBR3nyKW23tu/6fvcG3g/oY3Jy/ncjQ
	+j4t9DG3Q8ITuHNTK+deyC1+9Tm1Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y6hb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFwIYP655960;
	Thu, 10 Dec 2026 16:54:28 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r1uk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:28 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGsQ3h19858046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:54:26 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85FAD58056;
	Thu, 10 Dec 2026 16:54:26 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72A0D58065;
	Thu, 10 Dec 2026 16:54:23 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:23 +0000 (GMT)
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
Subject: [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space unwinding
Date: Thu, 10 Dec 2026 17:54:21 +0100
Message-ID: <20261210165420.4052566-12-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXwBaxvKJR5NBi
 sdeQXW05aEOP4XIgw6oEREJLmSyhCALMuFlqHu0E3jzmTuiG/d5N7uQ6DBpQIeKghVKc8had7QB
 Yw3qGz825NcnNe4N2KnI9kGvjzBdFIclHpgFDzzmSY2gMcAjS6ALLZnRMg8KMskZldunv79+MU8
 Zd8vpqQnew4EhE4XzZzK9oRKRcASVpoVy8+67Ilbc7q7Z3A2RowVjd+kLZc1xiPEB3SEDTuZ9Lb
 jdymGEnB4M4GfEWIutn/a5AvMMiZfYlV3egUyzuBIzI4JRdAcoxHpHgh0CE5oD5rFVDXpA8wT6L
 yD7Q1PzJSKYRxAyHawIOhJAWvkusWyTVm25ypSddTAvIEWzL6xt5XnEgJGbpYGzWr7Hn0To4BVx
 K+j/Xkvlz5X6qQC2a19M5Bn3UoN+9tEKYeX+kmRQ1SZqtW4qLAZbyQTBXGQ8xl/wcvlu/qUuYAH
 LkSQkt2CVR7c5znn1dA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX8yGLtQGn/jON
 39bIGAjMLTFIjj1ZJ2ilPZ3l4EHgc3HaakOvCFZuKqqVQTU46m6Ky/1/Q2cVuNmXhn2JxwqjfMk
 U7usxjgQbvre63o8OZ52rO1/X7n2haQ=
X-Proofpoint-GUID: WG94D9GJPQMekxGTu9WC0GVIrwHP89yU
X-Proofpoint-ORIG-GUID: G_hb7bVRJUZTkFxzeLaKHEnzZNIuKRRU
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ad945 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=TOY_8snQAAAA:8
 a=J5kr6XHAAAAA:8 a=k9xzZW7tTv8JkHqMffsA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=1-V9h6BHp-r8_tbamw7_:22 a=LmxkXC-lfreLARYPkWyB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

This series adds s390 support for Ian's RFC v3 minimal DWARF CFI user-
space unwinding [1] and the related verify_unwind tool [2].

It is based on v7.4-rc6 with Ian's series [1] and [2] applied on top.


MOTIVATION

On s390, neither frame-pointer nor back-chain based unwinding of user
space from the kernel is feasible or reliable [3]:
- Frame-pointer (FP) based unwinding is impossible.  The s390 64-bit
  (s390x) ELF ABI [4] only designates a "preferred" FP register and does
  not require the FP to be set up early in the prologue
  (-fno-omit-frame-pointer does not have the desired effect).
- Back-chain based unwinding is unreliable.  Like with FP-based
  unwinding on other architectures, an unwinder may skip the caller if
  the topmost frame is early in the prologue.  During static and dynamic
  stack allocation the back chain is undefined, so an unwinder may read
  arbitrary stack contents as back chain.  Furthermore, user space is
  not built with back chain in most major distributions.

On s390, minimal DWARF CFI unwinding using .eh_frame is therefore the
only reliable way to unwind user space from the kernel.


PATCH OVERVIEW

Patches 1-5 enhance the generic user unwinder (on top of [1]):
- Patches 1-2: Preparatory cleanups to unwind_user_next_common().
- Patch 3: Allows an unchanged SP whenever the link register is valid
  (topmost or signal frames), fixing unwinding in function prologues and
  epilogues (e.g. on s390).
- Patches 4-5: Add generic support for register rules (DW_CFA_register)
  for SP, FP, RA, and arbitrary CFA base registers
  (DW_CFA_def_cfa_register).  These are required on s390 (leaf FPR
  spills and stack clash protection), but are generic and architecture-
  extensible.

Patches 6-8 enable s390 minimal DWARF CFI unwinding (on top of [1]):
- Patch 6: Retains function symbols in the s390 vDSO for symbol
  resolution.
- Patch 7: Wires up CONFIG_HAVE_UNWIND_USER_CFI on s390 and implements
  unwind_user_sigreturn() (recognizing svc __NR_[rt_]sigreturn).
- Patch 8: Enables s390 in the unwind_user_cfi selftest.

Patches 9-10 enhance verify_unwind (on top of [2]):
- Patch 9: Fixes target endianness decoding in verify_unwind so cross-
  endian verification works (e.g. big-endian s390 on little-endian hosts,
  or vice versa).
- Patch 10: Adds SystemZ (s390x) target and symbolic lifter to
  verify_unwind.

Ian, please feel free to fold patches 1-5 and 9 into the corresponding
commits in your series, or take any/all of the s390 enablement patches
directly.


TESTING

All tests were performed on Fedora 45 on s390 64-bit (s390x).

Deferred callchains were recorded system-wide while building Binutils
with GCC and Clang using "perf record -F 99 -a --call-graph fp,defer".
99.4% of the user/mixed callchains are complete, terminating in a known
outermost frame (_start, _dl_start[_user], thread_start, _exit):

Total samples: 47518
  No callchain: 0 (0.0% of total)
  Kernel-only: 16062 (33.8% of total)
  User/mixed: 31456 (66.2% of total)
    Complete: 31279 (99.4% of user/mixed)
    Non-CFI: 20 (0.1% of user/mixed)
    Known bad: 46 (0.1% of user/mixed)
      __do_global_dtors_aux: 46 (0.1% of user/mixed)
    Incomplete: 111 (0.4% of user/mixed)
      With FDE: 34 (30.6% of incomplete)
      Without FDE: 0 (0.0% of incomplete)
      In PLT: 38 (34.2% of incomplete)
      FDE check errors: 39 (35.1% of incomplete)

Incomplete callchains are due to:
- In PLT: LLVM linker does not emit DWARF CFI for PLT.
- With FDE: s390 Clang does not emit DWARF CFI for epilogues.  I am
  working on teaching LLVM that.
- FDE check errors: Stripped binaries, where perf could not lookup any
  symbols.

Known bad frames are due to:
- GCC crtbegin*.o on s390 not having DWARF CFI.

verify_unwind (patches 9-10) checks the minimal DWARF CFI interpreter
against LLVM's DWARF CFI interpreter (Oracle 1), and the CFI against the
instruction stream (Oracle 2).  It was run on the vDSO, which needs the
function symbols from patch 6, and on Glibc libc.so and ld64.so of the
distribution:

                   FDEs   Oracle 1 mismatches   Oracle 2 clean
  vdso.so            15            0                15 / 15
  libc.so.6        3640            0              3629 / 3635
  ld64.so.1         301            0               298 / 299

The 7 Oracle 2 findings are:
- __longjmp, ____longjmp_chk: Context is reloaded from the jmp_buf, but
  the handwritten assembly lacks proper CFI.
- setcontext, swapcontext: Context is reloaded from the ucontext;
  likewise.
- ____gconv_transform_internal_ucs4le_vx: BRAS is marked as call, but is
  used to jump over inline data and setup base register.
- ydhms_diff: Bad DWARF CFI emitted by s390 GCC for the epilogue, if r11
  is not used as FP, but got spilled into a FPR and is restored.  I am
  working on a GCC fix.


LIMITATIONS

- unwind_user_init_regs() flushes user FPU state via save_user_fpu_regs()
  and copies all GPRs and FPRs into struct unwind_user_state.  This is
  done for each callchain.  An alternative would be to do it lazy in
  unwind_user_get_reg() if actually needed using the following state
  information:

  struct unwind_user_state {
    ...
    enum unwind_user_reg_state {
      UNWIND_USER_REGS_INVALID = 0,  /* set by unwind_user_next_common() */
      UNWIND_USER_REGS_TASK    = 1,  /* init; use task_pt_regs(current) */
      UNWIND_USER_REGS_SIGREGS = 2,  /* use state->sr; set by
                                        unwind_user_sigreturn() */
    } regs_valid;
    const _sigregs __user *sr;       /* init to NULL; set by
                                        unwind_user_sigreturn() */
    ...
  }

- In verify_unwind, LLVM MC subtarget is configured for "z17";
  instructions from newer CPU levels will be reported as decode errors.


REFERENCES

[1] [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261207212625.1532012-1-irogers@google.com/
[2] [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier
    (verify_unwind),
    https://lore.kernel.org/all/20261207212817.1541814-1-irogers@google.com/
[3] s390: Stack tracing using Frame Pointer, Back Chain, and SFrame,
    https://conf.gnu-tools-cauldron.org/opo25/talk/Y3CVHY/
[4] s390 64-bit (s390x) ELF ABI,
    https://ibm.github.io/s390x-abi/

Regards,
Jens

Jens Remus (10):
  unwind_user: Drop old_sp and rename new_sp to sp
  unwind_user: Validate link register when recovering RA from it
  unwind_user: Allow unchanged SP when link register is valid
  unwind_user: Support register rule for SP, FP and RA
  unwind_user: Support CFA based on any register
  s390/vdso: Keep function symbols in vDSO
  s390: unwind_user: Support Minimal DWARF CFI user unwinding
  selftests/perf_events: Support s390 in unwind_user_cfi test
  tools/unwind: Decode DWARF CFI in target endianness in verify_unwind
  tools/unwind: Add SystemZ target and symbolic lifter to verify_unwind

 MAINTAINERS                                   |   1 +
 arch/s390/Kconfig                             |   1 +
 arch/s390/include/asm/unwind_user.h           | 132 ++++++++++++++++
 arch/s390/include/asm/unwind_user_types.h     |  26 ++++
 arch/s390/kernel/signal.c                     |  78 ++++++++++
 arch/s390/kernel/vdso/Makefile                |   2 +-
 include/asm-generic/Kbuild                    |   1 +
 include/asm-generic/unwind_user_types.h       |   5 +
 include/linux/unwind_user.h                   |  48 ++++++
 include/linux/unwind_user_types.h             |  31 +++-
 kernel/unwind/dwarf_cfi.c                     |   6 +
 kernel/unwind/user.c                          |  66 +++++---
 .../selftests/perf_events/unwind_user_cfi.c   |   4 +-
 tools/unwind/dwarf_cfi_host.c                 |  38 +++++
 tools/unwind/dwarf_cfi_host.h                 |   8 +
 tools/unwind/verify_insn.cpp                  |  16 ++
 tools/unwind/verify_insn_arch.cpp             | 146 +++++++++++++++++-
 tools/unwind/verify_unwind.cpp                |  18 ++-
 tools/unwind/verify_unwind.hpp                |  10 +-
 19 files changed, 601 insertions(+), 36 deletions(-)
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h
 create mode 100644 include/asm-generic/unwind_user_types.h

-- 
2.53.0

