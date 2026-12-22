Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932075;
	b=FFotiRoZ216+RD8rv/tc2qeHdcIWTyZ7/lpCK/845763e3QE8CEc1DJBA15iRcRfZVx1
	 YevjRAHo4X9FFE/XZHB7t6cg/TQ0NyByEdAhP14Stob9LtnoRXIwX2QiFv/Tj3mhWY3wW
	 QwRQAhJYYXy+VblwK5WKd94i+JItQ1jXCazxZZCpDgRXrYonF16W3EkKkQ090wTs98SPC
	 Z61XJIdr5Gy7+o3MHmbtSYaj2885/TTplX2M8jfvaDOBix/t+uWcnZ/FD2z151cDwEKrp
	 2rw1hGpezrADH2VFEWDz7nUn/92SHWYp1VzPVSCikTJF6Kc3RxoKffSnPcjv9whbiUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+SWVvONNTQVEKy/KfWMAwHde4D1Fuv2226NMOJFUjE=;
	b=VrMsPffZvLZgzdpYrZLZ9P/+6OwMWidQ2f7l1lmmkyNhlbA2gBc0prcZjXgrPaeuQyig
	 IyIll89SRSYzAz3rO78okMdCsSC7Qz/hKfiBjkXCLIWIhgDJ6pN/0IHYyiUsbVSM766vp
	 zv6sw/Zc+2pfbMk3Qp19xgxYbciY4Wr2O1PP7DAsF9oKBj7rLlU15q2ZcUjyKdapwpl1L
	 MVQO8er5eRTfa+D7pTurQa8BrWXfFF3VSzQ+qnQ+lX6C919QeJaPrplafJTBqFaSL8X7d
	 xEEGGg6vwzcoT1oxC8Gwi439X8APeNcCPe+KtoUu8mDOopX6X1lrP6SOELOe8YRizZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lvWMLg7j;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111DD606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lvWMLg7j
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ULv7064083
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=J+SWVvONNTQVEKy/KfWMAwHde4D1Fuv2226NMOJFU
	jE=; b=lvWMLg7jGXNcQ21a8s0XF0qyIAFPncMTNvsF2uVruDI4BxdfmvpkF66o4
	8+uIL0hlLssHsExM8Cio80G9Tt0YZO4wpvjkOgbyRUb7a25X4+W54WipvB9EY41X
	RqRLtG9eqYUVWLX9rEpQ4+vygbgh95Lp4jvsmb8LRI6BK/c7OkeP+6kSI8BjKmYF
	rgsx523D8nBgiGvGkyeAoZ3MRnFNWt7NDvHEiip9Chxq12bwkuNWWO0LoEELS7qG
	stIvF/tGxl2gJtNhjWzBTpL+moRf52paFjRdEjjmnlVju/hGJFyB17QKUq0nibvK
	Ado/opIBD9/Ndog69a370yXIIda2Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefhjhk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:34:33 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9JPIJ1673029
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:34:33 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh0423-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:34:33 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM9YWn214680766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 09:34:32 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E579E5805D;
	Tue, 22 Dec 2026 09:34:31 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D022258055;
	Tue, 22 Dec 2026 09:34:30 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 09:34:30 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: linux-s390@vger.kernel.org, Sven Schnelle <svens@linux.ibm.com>
Cc: Jens Remus <jremus@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH] s390/vdso: Remove DWARF CFI for signal return trampolines
Date: Tue, 22 Dec 2026 10:34:27 +0100
Message-ID: <20261222093426.2317915-2-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a442a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=98b41kr97pWnBLKxdgwA:9
X-Proofpoint-ORIG-GUID: a9bPcNU4CQLnGVg_03jgy8F5Mm7vYhvR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX4Dj0srT+VTjk
 /4WFezf4iMe2lwf7YuK4d/WoiGkCpb8WqwmGj+8zLqAmdx51t31Q1G/lC2riY5Sf2gfJ6rlN/XH
 TUahB2ONq1kgrqDtgzOsB1074ceTP8QTQk6T55iWXVOI1uGBTq6CuqHBE3EEimhjld8/gD88oJX
 +21CjyWsfwvsMFmheP15TjjlcJH85voD+Izr/tEjgd5EZkG356T6LDSE6csXEUElN8mZB3U0gV3
 s6XvyGxgFlZJtQbm2Xv2hdZjX+nnRVWh4/fJONtpcyTgZhQvF2z+1vpB2dIh/HG4Eafjx/CjdBz
 vIzA6qkfxpAZ5tw8dzSeNt1sxQmMWep+aPb29X7PbOpa9FHMNF3GvrylZYKuyJnR+OJo5a0sxNl
 2YeDys3Z2wp+Ny7o0I2VuloOfyXeT7oJIArvfE5mF4dzoFsx2DJM2EY682CxmoJ+7SIDL8zTMm5
 ymi0ncThWiZdvNlxD8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX1hARkyOI3Jhg
 q+3rH4UQX+0jBukr+eDv/cHg82h3xhXa660VltYJJE7LCZD/KkbmuFcJakHIK8Mj2eWu/0azKJS
 V1DaXRfYeKG+zFp3TW5OCChkYy4Rn0o=
X-Proofpoint-GUID: a9bPcNU4CQLnGVg_03jgy8F5Mm7vYhvR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220021

The vDSO __kernel_sigreturn and __kernel_rt_sigreturn trampolines are
wrapped in CFI_STARTPROC and CFI_ENDPROC without any CFI instructions.
The resulting FDEs are empty, neither flagged as signal frames nor
describing the registers saved in the signal frame.  Unwinders that use
the FDE therefore treat the trampolines like a regular function, with
the ABI CFA (SP + 160) and all registers unchanged, which is wrong.

Existing unwinders (libgcc, GDB, elfutils) already recognize the s390
signal trampolines by their code instructions and restore the registers
from the signal frame.  libgcc and elfutils only use this fallback if no
FDE is found.  libgcc's unwinder only worked because it looks up the FDE
at PC - 1 (the return address from the signal handler pointing to the
start of the trampoline), thus missing the empty FDE and falling back
to code inspection.

Describing the trampolines properly with DWARF CFI is problematic:
In the s390x DWARF ABI, register column 14 represents both GPR 14 and
the return address.  A signal frame must describe both the interrupted
PSW address (as the return address) and the interrupted GPR 14 value.
With only column 14 available, one overwrites the other.  Unwinding then
breaks for interrupted frames that did not save r14 (such as leaf
functions and function prologues/epilogues).

Repurposing a call-clobbered register (such as r0 or r1) as the return
address column (.cfi_return_column) is also problematic.  Unlike regular
function calls where volatile registers are dead across calls, signals
interrupt at arbitrary instructions where they hold live data.  In
particular, r0 is used as the return address register by -mfentry
profiling calls, so failing to restore r0 breaks unwinding from such
frames.

A dedicated synthetic return address column (>= 32) in the signal frame
CIE would avoid register collisions, but is not supported by all
userspace unwinders (e.g. elfutils sets the number of frame registers
for s390 to 32).

In addition, the interrupted PSW address points after the faulting
instruction for SIGILL, SIGFPE, and SIGTRAP, but at the next instruction
to execute for other signals.  Unwinders therefore need to look up the
FDE at PC - 1 or PC depending on the signal, which a static FDE with or
without .cfi_signal_frame cannot express conditionally.

Remove the CFI from the trampolines so that no FDE is emitted for them.
Keep the symbols and the code unchanged.

Note that the FDEs of the other vDSO functions are not affected.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 arch/s390/kernel/vdso/vdso_user_wrapper.S | 29 +++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/vdso/vdso_user_wrapper.S b/arch/s390/kernel/vdso/vdso_user_wrapper.S
index aa06c85bcbd3..f5917a860d11 100644
--- a/arch/s390/kernel/vdso/vdso_user_wrapper.S
+++ b/arch/s390/kernel/vdso/vdso_user_wrapper.S
@@ -48,5 +48,30 @@ SYM_FUNC_END(__kernel_\func)
 .endm
 
 vdso_syscall restart_syscall,__NR_restart_syscall
-vdso_syscall sigreturn,__NR_sigreturn
-vdso_syscall rt_sigreturn,__NR_rt_sigreturn
+
+/*
+ * Signal return trampolines.
+ *
+ * Do not emit DWARF CFI (an FDE) for them. They cannot be described properly
+ * with DWARF CFI: The ABI return address column is r14, which is also GPR 14.
+ * A signal frame would need to describe both the interrupted PSW address and
+ * the interrupted r14. Furthermore, the interrupted PSW address points after
+ * the faulting instruction for SIGILL, SIGFPE and SIGTRAP, but at the next
+ * instruction to execute for other signals. Whether .cfi_signal_frame applies
+ * (PC vs. PC - 1 for the FDE lookup) therefore depends on the signal, which a
+ * static FDE cannot express.
+ *
+ * Userspace unwinders (libgcc, GDB, elfutils) recognize the trampolines by
+ * their code instead and have fallbacks for this case. An FDE would make them
+ * use the FDE instead of the fallbacks.
+ */
+.macro vdso_sigreturn func,syscall
+SYM_FUNC_START(__kernel_\func)
+	svc	\syscall
+	/* Make sure we notice when a syscall returns, which shouldn't happen */
+	.word	0
+SYM_FUNC_END(__kernel_\func)
+.endm
+
+vdso_sigreturn sigreturn,__NR_sigreturn
+vdso_sigreturn rt_sigreturn,__NR_rt_sigreturn

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.55.0

