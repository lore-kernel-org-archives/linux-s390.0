Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386243;
	b=oel66+5sNjwduXfFw1crY1bmlwc7slGlse72AEentu6s9YbhTBQpwHmWEb47Yo89ofYB
	 dTKaDC1wCowHLrPMlyZTPoXFQJypPvv632xUIdqVcLPvvkEBU5vWTsRzhR97ydt0lcjsJ
	 p5juo01FuOlPkXWDh/5LLHSbbNf1M/DDLZyqbe6LOu/+MOCjJl23rsfgmWzVJ6H6HdWRG
	 yasiDHQDqvlSL0bA/o/+qmknM8GI7hwd9+lie7FXfhEr1o6ivyWqJnvqvWqA6M3VEjWt0
	 foA5IbTrIQ03bdKOccpUjTkCFSOOHrtXg/9D5ijn8dGWLCbSEjxrGq3krvR6WUtu5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0gG0rKdNlC5CzG8zBHjWHWiHkYOeCXVTYTW1mLT9y8w=;
	b=5W26caSaLRXBA5/0nXGh77jXK56tOMAIZ9y0rF4rrpvDDo7Nw0Sjb8RgNGpSL04ovGur
	 vNu7ZAvouENQAMAL5uNZTmndXWH6/lIYV/1H0tn1bBrvNEVXutDcG9okyL9gch6EVSlA4
	 mh8nAd8i/SbfLKyNEx+2rIwtBseVBMcwhBd4eOb9d7YKnR0BKYYC7DER97xtF68ZydPPS
	 JY6J+496MRfdYZDeB/BHhULqBz7YaX1YicZwk/4otomx8BBjsyuNibVzU7DXb8IHvzXKT
	 GqZyNWdzJNTL91y92kUk5waNbKHW1ZJ2WC0tng00lOJsMAJDnjhcA9kfC+/eN/tNuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gMg1cxhK;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23734606A322;
	Fri,  4 Dec 2026 12:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23734606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gMg1cxhK
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYXvo2008370;
	Fri, 4 Dec 2026 12:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0gG0rK
	dNlC5CzG8zBHjWHWiHkYOeCXVTYTW1mLT9y8w=; b=gMg1cxhKrWcmoLo0SyZBQq
	fFsJGokSEIjVPGTuaLEGeGsojrhl/ikbC5oIC2k6UgfJKzqINxAJLjHle2mY5jhs
	fwRI+h/sTiH+ZWWinPKzijv8nr35JEpt1e2Bguepz98dlIVI7hP4lha0ZRnP39VR
	TKVm8Naqk38VRfM4+A7fNsGPxshffmHIXMGL4Zgnn2kfzMTxbkin20z+7J0KKigf
	ZB8OPeO/hoOT/mAAvZ5GkV9jEOMsem0tlpa5BeIGzbKAPGQGvuJhVsWyzbAZABWf
	jnsuPYo/13QtSP21/qmD5H17X5ivl+IZp/Sayiz3hKMhozhyYYCOqQ8m6JCM4z5w
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesg08-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:16 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJRSs3436078;
	Fri, 4 Dec 2026 12:10:15 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5t5q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:15 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CAEGK14353010
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 19FD858052;
	Fri,  4 Dec 2026 12:10:14 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 921B658045;
	Fri,  4 Dec 2026 12:10:09 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:09 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:16 +0100
Subject: [PATCH 04/10] s390/irq: Add kvm_exit callback for arm-on-s390
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9755; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=3K+3gyyZote3Do7X5jw+Hwbt/UP856ksCMhEKVJzMjQ=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2AGMfJJwItamTqaIA+yE4Z5rYF+La92SsMc
 w3by7Z+8LWJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtgAAKCRB1INbdJPJK
 JwCbD/46kqz4zn3vFyibRH1FQueq1znBuSA54jrAU1eil10R2lyuQxFptjckRrzDjfKasJp1+KJ
 XK+c6Dr1d3PnF2CO7yen4yYvyHr39ivDD61DIn1BfZwA7OpbodCs9x+9NZKG76lfSQrcOI6NvZY
 Tp5tLimIDx9ZmhYyR7d/1dbWYsHerRRyOK3jfwhqWNyc4V491ZNJCi2nuhvVngGB7dI+Y41C2Ud
 zoiKZy8GeHgzIO+Ti9/1wsSd03qa9E6crYkYBCMwxF9lTaAPw2jOYH42V9lNLw1hGZlUFNTiJpT
 FrVdzfFkEkpBzvGU/g0JxFCOQGqCSdRpVI4OpANK8AdSU5cDFGA/SxuPqKauAAIxVA2jkuWi8eq
 hdfL3FstzI22R+699zgHkt9MpzFRsRhU0qeKMY97kEx1Hawjm26hN80Ypo7lqA6SEoIrRGxns6b
 UAXRpGn6Oww6x+6OE8GbMlwlkexLyg3Y6GUuqCU6VXshmtmLTFmREPjvvzTbuGmbWxw+eBLl+nZ
 OnnCsVcCDTFCx+BTPLO9QI2JCQ2Y5fXc28NEc3U3c/5thaC4hGcuUjJuRQmrb5wLN5TwskIgEOk
 PfCCq6xh63jDG/HadML8uPf4XxS8iTPFY/EqqW2xIh55GafcT1HVFnRDE6hjQ9PNFealWpY5mjT
 Ks22L7cTPJXF0RQ==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX/dQttlZpveND
 806vEvUZIFEuc6874AvD+PMk/Q5sYv/GOVwsbfL0PhIMHTAMaxBSb7SrWKE6C/8+gVE4hzmzICh
 QDsuJ4xCXiILnq15MAy65H36HU+CwuupjFFUj7VbaodmR88Rnq45CB0sSe4UFZMiYZDH620jQtT
 1nHApE8yXGr86hAOKTjf+MN/l2X1Qm+SyWam4NT2rNcNGeFX7uX9sG9OUfCE6sSChf7bfZ7/xXU
 1SNhJ6zu4XTJN8KgkmgO3luAWZlbESrNUb3HFb1KbDBltmiIB1dDYGlfA7Kc/r/mzO5k2Z7HIRS
 2IXFCQC6rspeKmaEiBLdGyBtltKIu2e4EvzM/AifABp0a1T7zrFJ6nloyjVekzq85Ah0xgJcL7w
 1FZmIRpKFbU7VGEdIrNtYTFRs447UAwF876fgKi1PRDX8XWuBmyW7FHEZz5q84qOjxxAgGHJQSX
 ic4Bezl+BjwnFd6Ju2w==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12ada8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=WXiAc5bJIZClO6_B0O0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: czruhcOftXd8POIkxaALvbwePdRa-9oR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX3bmMJMxqNptR
 ScalW1mX3DCAYjEpXb4NjynHST5/2/TirD+79e4L25XTHdCPCGm1vwogkZInHyGfcSyhx2crz1P
 De7z5mlwJ0lOkCnRTKsuy01CvQOJhBs=
X-Proofpoint-ORIG-GUID: 8-zOPAcviDxczVwQGvRmIXysn3q-gJmI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

From: Sven Schnelle <svens@linux.ibm.com>

Detect host interrupts occurring during SAE execution, fix up the return
address to sae_exit, and extract the interrupted vCPU pointer from the
stack frame. Pass the vCPU pointer to the interrupt handlers to invoke
the new kvm_s390_arm64_vcpu_exit callback. This notifies KVM ARM64 of
guest exits caused by external or I/O interrupts.

Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/include/asm/irq.h         |  2 ++
 arch/s390/include/asm/ptrace.h      |  3 +++
 arch/s390/include/asm/thread_info.h |  8 +++++++-
 arch/s390/kernel/asm-offsets.c      |  3 ++-
 arch/s390/kernel/entry.S            | 37 +++++++++++++++++++++++++++++--------
 arch/s390/kernel/irq.c              |  9 +++++++++
 6 files changed, 52 insertions(+), 10 deletions(-)

diff --git a/arch/s390/include/asm/irq.h b/arch/s390/include/asm/irq.h
index 697497e7d13e..485c5f57c077 100644
--- a/arch/s390/include/asm/irq.h
+++ b/arch/s390/include/asm/irq.h
@@ -70,6 +70,8 @@ enum interruption_class {
 	NR_ARCH_IRQS
 };
 
+extern void (*kvm_s390_arm64_vcpu_exit)(unsigned long vcpu);
+
 struct irq_stat {
 	unsigned int irqs[NR_ARCH_IRQS];
 };
diff --git a/arch/s390/include/asm/ptrace.h b/arch/s390/include/asm/ptrace.h
index d8f3a2dbe689..7821efcd68cd 100644
--- a/arch/s390/include/asm/ptrace.h
+++ b/arch/s390/include/asm/ptrace.h
@@ -19,6 +19,7 @@
 #define PIF_FTRACE_FULL_REGS		3	/* all register contents valid (ftrace) */
 #define PIF_WARN_TRAP_SKIPPED		4	/* __WARN_trap() was skipped */
 #define PIF_PGM_CHECK			5	/* inside a program check */
+#define PIF_GUEST_SAE			6	/* interrupted SAE guest, regs->sae_vcpu valid */
 
 #define _PIF_SYSCALL			BIT(PIF_SYSCALL)
 #define _PIF_ADDR_PSW_ADJUSTED		BIT(PIF_PSW_ADDR_ADJUSTED)
@@ -26,6 +27,7 @@
 #define _PIF_FTRACE_FULL_REGS		BIT(PIF_FTRACE_FULL_REGS)
 #define _PIF_WARN_TRAP_SKIPPED		BIT(PIF_WARN_TRAP_SKIPPED)
 #define _PIF_PGM_CHECK			BIT(PIF_PGM_CHECK)
+#define _PIF_GUEST_SAE			BIT(PIF_GUEST_SAE)
 
 #define PSW32_MASK_PER		_AC(0x40000000, UL)
 #define PSW32_MASK_DAT		_AC(0x04000000, UL)
@@ -125,6 +127,7 @@ struct pt_regs {
 	union {
 		unsigned long orig_gpr2;
 		unsigned long monitor_code;
+		unsigned long sae_vcpu;
 	};
 	union {
 		struct {
diff --git a/arch/s390/include/asm/thread_info.h b/arch/s390/include/asm/thread_info.h
index 2554cef3a6a5..d6ef8196a46f 100644
--- a/arch/s390/include/asm/thread_info.h
+++ b/arch/s390/include/asm/thread_info.h
@@ -24,6 +24,12 @@
 
 #define STACK_INIT_OFFSET (THREAD_SIZE - STACK_FRAME_OVERHEAD - __PT_SIZE)
 
+/* thread_info.guest bits */
+#define TI_GUEST_NONE		0
+#define TI_GUEST_SIE		0x1
+#define TI_GUEST_SAE		0x2
+#define TI_GUEST_MASK		(TI_GUEST_SIE | TI_GUEST_SAE)
+
 #ifndef __ASSEMBLER__
 
 /*
@@ -36,7 +42,7 @@ struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 	unsigned int		cpu;		/* current CPU */
-	unsigned char		sie;		/* running in SIE context */
+	unsigned char		guest;		/* running in guest context (SIE/SAE) */
 };
 
 /*
diff --git a/arch/s390/kernel/asm-offsets.c b/arch/s390/kernel/asm-offsets.c
index e09158248248..82248f5b69a2 100644
--- a/arch/s390/kernel/asm-offsets.c
+++ b/arch/s390/kernel/asm-offsets.c
@@ -32,7 +32,7 @@ int main(void)
 	BLANK();
 	/* thread info offsets */
 	OFFSET(__TI_flags, task_struct, thread_info.flags);
-	OFFSET(__TI_sie, task_struct, thread_info.sie);
+	OFFSET(__TI_guest, task_struct, thread_info.guest);
 	BLANK();
 	/* pt_regs offsets */
 	OFFSET(__PT_PSW, pt_regs, psw);
@@ -54,6 +54,7 @@ int main(void)
 	OFFSET(__PT_R14, pt_regs, gprs[14]);
 	OFFSET(__PT_R15, pt_regs, gprs[15]);
 	OFFSET(__PT_ORIG_GPR2, pt_regs, orig_gpr2);
+	OFFSET(__PT_SAE_VCPU, pt_regs, sae_vcpu);
 	OFFSET(__PT_INT_CODE, pt_regs, int_code);
 	OFFSET(__PT_FLAGS, pt_regs, flags);
 	OFFSET(__PT_LAST_BREAK, pt_regs, last_break);
diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index 8ef6fc13fc08..bee1083ff214 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -120,7 +120,7 @@ _LPP_OFFSET	= __LC_LPP
 	ni	__SIE_PROG0C+3(%r9),0xfe		# no longer in SIE
 	lctlg	%c1,%c1,__LC_USER_ASCE(\lowcore)	# load primary asce
 	lg	%r9,__LC_CURRENT(\lowcore)
-	mvi	__TI_sie(%r9),0
+	mvi	__TI_guest(%r9),TI_GUEST_NONE
 	larl	%r9,sie_exit			# skip forward to sie_exit
 	.endm
 #endif
@@ -204,7 +204,7 @@ SYM_FUNC_START(__sie64a)
 	xc	__SF_SIE_RETURN(8,%r15),__SF_SIE_RETURN(%r15) # return code = 0
 	mvc	__SF_SIE_FLAGS(8,%r15),__TI_flags(%r14) # copy thread flags
 	lmg	%r0,%r13,0(%r4)			# load guest gprs 0-13
-	mvi	__TI_sie(%r14),1
+	mvi	__TI_guest(%r14),TI_GUEST_SIE
 	stosm	__SF_SIE_IRQ(%r15),0x03		# enable interrupts
 	lctlg	%c1,%c1,__SF_SIE_GUEST_ASCE(%r15) # load primary asce
 	lg	%r14,__SF_SIE_CONTROL(%r15)	# get control block pointer
@@ -227,7 +227,7 @@ SYM_FUNC_START(__sie64a)
 	GET_LC	%r14
 	lctlg	%c1,%c1,__LC_USER_ASCE(%r14)	# load primary asce
 	lg	%r14,__LC_CURRENT(%r14)
-	mvi	__TI_sie(%r14),0
+	mvi	__TI_guest(%r14),TI_GUEST_NONE
 SYM_INNER_LABEL(sie_exit, SYM_L_GLOBAL)
 	stnsm	__SF_SIE_IRQ(%r15),0xfc		# disable interrupts
 	lg	%r14,__SF_SIE_SAVEAREA(%r15)	# load guest register save area
@@ -257,12 +257,19 @@ SYM_FUNC_START(sae)
 	STBEAR	__SF_SAE_BEAR(%r15)		# save breaking event address register
 	stg	%r3,__SF_SAE_BLOCK(%r15)	# save sae block for perf
 	stg	%r4,__SF_SAE_VCPU(%r15)		# save vcpu ptr for interrupt handling
+	GET_LC	%r13
+	lg	%r14,__LC_CURRENT(%r13)
+	mvi	__TI_guest(%r14),TI_GUEST_SAE
 	stosm	__SF_SAE_IRQ(%r15),0x03
 SYM_INNER_LABEL(sae_entry, SYM_L_LOCAL)
 	.insn	rre,0xb9a50000,%r2,0		# Start Arm Execution
 # Let the next instruction be NOP to avoid triggering a machine check
 # and handling it in a guest as result of the instruction execution.
 	nopr	7
+.Lsae_leave:
+	GET_LC	%r13
+	lg	%r14,__LC_CURRENT(%r13)
+	mvi	__TI_guest(%r14),TI_GUEST_NONE
 SYM_INNER_LABEL(sae_exit, SYM_L_GLOBAL)
 	stnsm	__SF_SAE_IRQ(%r15),0xfc
 	LBEAR	__SF_SAE_BEAR(%r15)		# restore breaking event address register
@@ -352,8 +359,9 @@ SYM_CODE_START(pgm_check_handler)
 	jo	3f			# -> fault in user space
 #if IS_ENABLED(CONFIG_KVM)
 	lg	%r11,__LC_CURRENT(%r13)
-	tm	__TI_sie(%r11),0xff
+	tm	__TI_guest(%r11),TI_GUEST_SIE
 	jz	1f
+	# program check during SIE execution
 	BPENTER	__SF_SIE_FLAGS(%r15),_TIF_ISOLATE_BP_GUEST
 	SIEEXIT __SF_SIE_CONTROL(%r15),%r13
 	lghi	%r10,PGM_FLAG_GUEST_FAULT
@@ -429,21 +437,34 @@ SYM_CODE_START(\name)
 #endif
 	STBEAR	__LC_LAST_BREAK(%r13)
 	BPOFF
+	# clear r12 and r14 here, will be assigned vcpu pointer
+	xgr	%r12,%r12
+	xgr	%r14,%r14
 	lmg	%r8,%r9,\lc_old_psw(%r13)
 	tmhh	%r8,0x0001			# interrupting from user ?
 	jnz	1f
 #if IS_ENABLED(CONFIG_KVM)
 	lg	%r10,__LC_CURRENT(%r13)
-	tm	__TI_sie(%r10),0xff
+	tm	__TI_guest(%r10),TI_GUEST_MASK
 	jz	0f
+	tm	__TI_guest(%r10),TI_GUEST_SIE
+	jz	4f
+	# Interrupt during SIE execution
 	BPENTER	__SF_SIE_FLAGS(%r15),_TIF_ISOLATE_BP_GUEST
 	SIEEXIT __SF_SIE_CONTROL(%r15),%r13
+	j	0f
+4:	# Interrupt during SAE execution
+	larl	%r9,sae_exit
+	lg	%r12,__SF_SAE_VCPU(%r15)
+	lghi	%r14,_PIF_GUEST_SAE
+	mvi	__TI_guest(%r10),TI_GUEST_NONE
 #endif
 0:	aghi	%r15,-(STACK_FRAME_OVERHEAD + __PT_SIZE)
 	j	2f
 1:	lg	%r15,__LC_KERNEL_STACK(%r13)
 2:	xc	__SF_BACKCHAIN(8,%r15),__SF_BACKCHAIN(%r15)
 	la	%r11,STACK_FRAME_OVERHEAD(%r15)
+	stg	%r12,__PT_SAE_VCPU(%r11)		# store vcpu ptr, 0 if not in SAE
 	stmg	%r0,%r7,__PT_R0(%r11)
 	# clear user controlled registers to prevent speculative use
 	xgr	%r0,%r0
@@ -454,7 +475,7 @@ SYM_CODE_START(\name)
 	xgr	%r6,%r6
 	xgr	%r7,%r7
 	xgr	%r12,%r12
-	xc	__PT_FLAGS(8,%r11),__PT_FLAGS(%r11)
+	stg	%r14,__PT_FLAGS(%r11)
 	mvc	__PT_R8(64,%r11),__LC_SAVE_AREA(%r13)
 	MBEAR	%r11,%r13
 	stmg	%r8,%r9,__PT_PSW(%r11)
@@ -512,9 +533,9 @@ SYM_CODE_START(mcck_int_handler)
 	jno	.Lmcck_panic
 #if IS_ENABLED(CONFIG_KVM)
 	lg	%r10,__LC_CURRENT(%r13)
-	tm	__TI_sie(%r10),0xff
+	tm	__TI_guest(%r10),TI_GUEST_SIE
 	jz	.Lmcck_user
-	# Need to compare the address instead of __TI_SIE flag.
+	# Need to compare the address instead of __TI_guest flag.
 	# Otherwise there would be a race between setting the flag
 	# and entering SIE (or leaving and clearing the flag). This
 	# would cause machine checks targeted at the guest to be
diff --git a/arch/s390/kernel/irq.c b/arch/s390/kernel/irq.c
index 8f21bea349a6..4cc30ae63794 100644
--- a/arch/s390/kernel/irq.c
+++ b/arch/s390/kernel/irq.c
@@ -142,6 +142,9 @@ static int irq_pending(struct pt_regs *regs)
 	return CC_TRANSFORM(cc);
 }
 
+void (*kvm_s390_arm64_vcpu_exit)(unsigned long vcpu);
+EXPORT_SYMBOL_FOR_MODULES(kvm_s390_arm64_vcpu_exit, "kvm_arm64");
+
 void noinstr do_io_irq(struct pt_regs *regs)
 {
 	struct pt_regs *old_regs;
@@ -163,6 +166,9 @@ void noinstr do_io_irq(struct pt_regs *regs)
 			current->thread.last_break = regs->last_break;
 	}
 
+	if (test_pt_regs_flag(regs, PIF_GUEST_SAE))
+		kvm_s390_arm64_vcpu_exit(regs->sae_vcpu);
+
 	if (from_idle)
 		account_idle_time_irq();
 
@@ -204,6 +210,9 @@ void noinstr do_ext_irq(struct pt_regs *regs)
 			current->thread.last_break = regs->last_break;
 	}
 
+	if (test_pt_regs_flag(regs, PIF_GUEST_SAE))
+		kvm_s390_arm64_vcpu_exit(regs->sae_vcpu);
+
 	regs->int_code = get_lowcore()->ext_int_code_addr;
 	regs->int_parm = get_lowcore()->ext_params;
 	regs->int_parm_long = get_lowcore()->ext_params2;

-- 
2.55.0

