Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386263;
	b=PEZr3ijhaVsa5Lx/Ym2HUKlzn61srqNpojIWJSZgPCy/8huZtQcjraTwuCny5/rpNvRG
	 HXIcDpOR55bCNpCU5e6xYylfFm828+/LxKCL1SDOh5sNJaS4mCzIbYOehnT45iG8p+S5d
	 A3fmN7a16xJgmZvBSCD//7cI9M7PA+23VIjq3GZcJhUgiHkf7qUGDV1geByub180TQ+E9
	 WSuJO4Ln/0kcbd+6t/i9mYLOZvy4MqN1hW7722xLum5HSRUmccZaDXIxKHW7F58f2GPBG
	 Xxms7ZFcxzbP4mqRXZn7ULaNzx3T8+pD5Ag0Ln2y9FHZeVy8NvVnjs0FnMY3roLx9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MaVegoy4dvPmTCnqSpMxOOouIZmoT1dSMfR8S2/uW9g=;
	b=Wnjm2+wy9hZXv5yPkm1TCkQdu6HGP9+zlV0zh+p3y1ay525fXcVRV2G5eqc1kYKN+nht
	 gD68Zl0evPFQ6rsqFFIPeny0s2BdIQ6fOTX8nPZ9gZjOO9kfl2JIkqyR3KpaiACSfnhwa
	 fEi0OqMH29jj5mEFhDWBm6xrfdwPpkcAgdXVEILLC3T79YB12U35TClQYgzAenDw/bNfu
	 TGBBaXzfSeBMnugA9d+tOQS8+Cmi7zBXBdxCRp3JbZl/y/SpESyTGOprfUuqkgtKkLLWr
	 XQmqyF2DFqyLGnfyX5w512p/+5ZmYDjpWxPShp8I71h83QMnkf+VjdFLh16GqkuIocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R2sPCDnY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D85F606A32F;
	Fri,  4 Dec 2026 12:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D85F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R2sPCDnY
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYaGj366787;
	Fri, 4 Dec 2026 12:10:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MaVego
	y4dvPmTCnqSpMxOOouIZmoT1dSMfR8S2/uW9g=; b=R2sPCDnY+Lk8t1B9hECjDk
	tkT9lXY9FK1cqLK0hZcNi/NqOavPmYLuHMfaMgCDCC0q4F2SgpdRUZvdKVFAM2M1
	vc9k1aGqSyMyYuVhUsSlrvXoUkFX3r0kv5kChPCSX4ZrJujPkWICSG7rnpQebCvf
	HaJjaiapiBHbXZuWjvSYg9v3X62IUCOHhjSYPuEtz05yy8lOQeYln3ybfnn8sOX/
	0gpFuz+/UInax2grP5xeUGUqc1iAOo3XH5RXO+uV6rW69HTJdA8f42FsIqBe1Qeh
	52fmUrMibcbDM/mDC5k2gnFcF8LzU9TJgSv2Gh1UAgUvRrGmirwsn3LjIR2uFO8A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcsfxf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJKkv1936698;
	Fri, 4 Dec 2026 12:10:29 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1n9px-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:29 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CASjI721582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:28 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 841B858054;
	Fri,  4 Dec 2026 12:10:28 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0A70D58050;
	Fri,  4 Dec 2026 12:10:24 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:23 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:19 +0100
Subject: [PATCH 07/10] s390/nmi: Handle MCCKs for SAE guests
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
Message-Id: <20261204-host-irq-v1-7-a8387ee8a380@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8527; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=URy21gv46AYPbSfRG4Im3ipmgU8Eo/QE5tD58grwBXI=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2GjvaSC580X1iGL+MW9Pxh9tWPepMK9qWIP
 1fTqrozu9+JAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKthgAKCRB1INbdJPJK
 JwdzD/wMBfTuEUTclW9mJb6I99tWcZ+DE2MDm7bDip8ghSlw2V1x3ax4LRFQ6HjS+VS9oCNMJNg
 Nq10rtST6iS6EKEkN+fyxdzHiJObud1e2itg4WnY1WZMT4fZh5DkVt/QsVw3FwpypsHaA8Ef6uL
 6LlpkpkBNiyh/DkOoEpGSihpZTueCMnqn9jkJ0V8bJJ0wTFOqaW4sqfLWHt2tAvGGg8RBu2/RAb
 c8g40R4O2NUtgU53jdMkSzxd0AtKF/96MEwLhe4UrLNXwy22BfNTrM8kVqIHxNCd0TROwYGG2Vn
 WaM/dLJ73ULDR+0l81a09nINWQu6fEHdjiYcd1svoI1O8qhvz9yuelJPzvPd96RtdUdJu0JpbCR
 RuvIJEH3iPWSmKArK1q6fSPeTlqDurVuaRWr1cbyyh5UotW874K1e6NzVJ4SNns9XIXlq4ErR5L
 IqPcIr5k8sGHoRoS10VYLZrix4Kcqybs9x3ReX+h2ZbwW7N0BofBJ4fSFPWEZvenIgOo6oo4Oi0
 /9zxyuIknElsS5giC9iTeaelWNCEOZSXC7wp8m8KFl3r8+UrpTzsDha7QHBgfR67RKVXF5qMT4u
 Ns7w9tTp13PEAjmQZoHzdExs8mLrC9SfzNF6N4fB5hSiSoaxjnWMQ0XvX2GbJJwGdt1hwjn5D8N
 PEkFlg5DUDEucJA==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: l1k1sdkqMbzNZ81ax1UhYK9xCn-qGgW5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXyjhMRN+Xxy4/
 B18A91v/HrGhW/5dDgbb/dRGNVkXeDwCao3uEC5eKAkyeCBPG8MyezExUZYWtH4p9Z+o1GLaggA
 5fwM5w0NPhDRoCaEVG28NPGs+kh2gliio/jSQAu2si+d32SajlalT4Za2v8fUY0wPbEZaouZqJn
 28ZNuAdAxgtX3pYiJFh/xProDzycCftSWg2/uy271Ex3ApN7EU0OUIyWCkRJWnbHomg2MJASEnN
 vxy5qtGq3I+OMUqynANtyjAx0j0D+QREtQt3YC0qloPOudEX3tG35jSesEza3eAfC+3Gnvqn0cQ
 h2/2abIOafrFCow2iryhULkRi6feOMsB4edAMl0l+cUDjsclY0krdQM+OOM6vlBHWCRc78OakMv
 CgF/pe79BVEkr9DxOVif5jpUAmCLeasZIJYjSY3LTAGp84mquG7LdJcr2K/Pqpsp10pvmEVWaBx
 zKLPVJG75XTmUeMdTJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXyXRSUuRyydCx
 M+YdqcFBa1JgyYlCYsGmfFiPkgfNBz3bs+U82emQx/+gUasoDb2MHY6lOilOjEHQO16CEFNWrfF
 L9T0LC2sagoGMAsoyFoWokFenbq4Leg=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12adb7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=5lIUnvGSA6hunS5cH3wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ZMbtM2AiXHLy1Uk0ala40volbB-qy7Mr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Detect machine checks occurring during SAE execution, fix up the return
address to sae_exit, and pass the vCPU pointer to s390_do_machine_check().
Forward the machine check details to KVM ARM64 via a new backup callback
for later guest injection. Prevent host damage termination for errors
that are caused by the guest.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/include/asm/nmi.h       |  6 ++++-
 arch/s390/include/asm/processor.h |  2 ++
 arch/s390/kernel/entry.S          | 17 ++++++++++++-
 arch/s390/kernel/nmi.c            | 50 +++++++++++++++++++++++++++++++++++----
 4 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/arch/s390/include/asm/nmi.h b/arch/s390/include/asm/nmi.h
index 7919b2b9ac9c..e4020deee997 100644
--- a/arch/s390/include/asm/nmi.h
+++ b/arch/s390/include/asm/nmi.h
@@ -77,7 +77,9 @@ union mci {
 		u64 da :  1; /* 34 delayed access exception */
 		u64    :  1; /* 35 */
 		u64 gs :  1; /* 36 guarded storage registers validity */
-		u64    :  5; /* 37-41 */
+		u64    :  1; /* 37 */
+		u64 au :  1; /* 38 Arm unique CPU register validity */
+		u64    :  3; /* 39-41 */
 		u64 pr :  1; /* 42 tod programmable register validity */
 		u64 fc :  1; /* 43 fp control register validity */
 		u64 ap :  1; /* 44 ancillary report */
@@ -100,6 +102,8 @@ struct mcesa {
 
 struct pt_regs;
 
+struct mcck_volatile_info;
+extern void (*kvm_sae_backup_mci)(void *vcpu, struct mcck_volatile_info *mcck_info);
 void nmi_alloc_mcesa_early(u64 *mcesad);
 int nmi_alloc_mcesa(u64 *mcesad);
 void nmi_free_mcesa(u64 *mcesad);
diff --git a/arch/s390/include/asm/processor.h b/arch/s390/include/asm/processor.h
index 757b0b56d50c..6f887f349412 100644
--- a/arch/s390/include/asm/processor.h
+++ b/arch/s390/include/asm/processor.h
@@ -14,6 +14,7 @@
 
 #include <linux/bits.h>
 
+#define CIF_MCCK_SAE		0	/* machine check happening in SAE guest */
 #define CIF_ENABLED_WAIT	5	/* in enabled wait state */
 #define CIF_MCCK_SIE		6	/* machine check happening in SIE guest */
 #define CIF_DEDICATED_CPU	7	/* this CPU is dedicated */
@@ -21,6 +22,7 @@
 #define _CIF_ENABLED_WAIT	BIT(CIF_ENABLED_WAIT)
 #define _CIF_MCCK_SIE		BIT(CIF_MCCK_SIE)
 #define _CIF_DEDICATED_CPU	BIT(CIF_DEDICATED_CPU)
+#define _CIF_MCCK_SAE		BIT(CIF_MCCK_SAE)
 
 #define RESTART_FLAG_CTLREGS	_AC(1 << 0, U)
 
diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index b53193deff93..7691d0cb6e42 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -506,6 +506,7 @@ INT_HANDLER io_int_handler,__LC_IO_OLD_PSW,do_io_irq
 SYM_CODE_START(mcck_int_handler)
 	BPOFF
 	GET_LC	%r13
+	xgr	%r12,%r12
 	lmg	%r8,%r9,__LC_MCK_OLD_PSW(%r13)
 	TSTMSK	__LC_MCCK_CODE(%r13),MCCK_CODE_SYSTEM_DAMAGE
 	jo	.Lmcck_panic		# yes -> rest of mcck code invalid
@@ -533,8 +534,10 @@ SYM_CODE_START(mcck_int_handler)
 	jno	.Lmcck_panic
 #if IS_ENABLED(CONFIG_KVM)
 	lg	%r10,__LC_CURRENT(%r13)
-	tm	__TI_guest(%r10),TI_GUEST_SIE
+	tm	__TI_guest(%r10),TI_GUEST_MASK
 	jz	.Lmcck_user
+	tm	__TI_guest(%r10),TI_GUEST_SIE
+	jz	.Lmcck_sae
 	# Need to compare the address instead of __TI_guest flag.
 	# Otherwise there would be a race between setting the flag
 	# and entering SIE (or leaving and clearing the flag). This
@@ -548,10 +551,22 @@ SYM_CODE_START(mcck_int_handler)
 	oi	__PCPU_FLAGS+7(%r10),_CIF_MCCK_SIE
 4:	BPENTER	__SF_SIE_FLAGS(%r15),_TIF_ISOLATE_BP_GUEST
 	SIEEXIT __SF_SIE_CONTROL(%r15),%r13
+	j	.Lmcck_user
+.Lmcck_sae:
+	larl	%r14,sae_entry
+	clgrjl	%r9,%r14,.Lmcck_user
+	larl	%r14,.Lsae_leave
+	clgrjhe	%r9,%r14,.Lmcck_user
+	mvi	__TI_guest(%r10),TI_GUEST_NONE
+	lg	%r10,__LC_PCPU(%r13)
+	oi	__PCPU_FLAGS+7(%r10),_CIF_MCCK_SAE
+	larl	%r9,sae_exit
+	lg	%r12,__SF_SAE_VCPU(%r15)
 #endif
 .Lmcck_user:
 	lg	%r15,__LC_MCCK_STACK(%r13)
 	la	%r11,STACK_FRAME_OVERHEAD(%r15)
+	stg	%r12,__PT_SAE_VCPU(%r11)		# store vcpu ptr, 0 if not in SAE
 	xc	__SF_BACKCHAIN(8,%r15),__SF_BACKCHAIN(%r15)
 	lay	%r14,__LC_GPREGS_SAVE_AREA(%r13)
 	mvc	__PT_R0(128,%r11),0(%r14)
diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
index 5ff85bb01d94..5cc0bfe221ed 100644
--- a/arch/s390/kernel/nmi.c
+++ b/arch/s390/kernel/nmi.c
@@ -269,6 +269,11 @@ void s390_handle_mcck(void)
 	}
 }
 
+static __always_inline bool mcck_in_guest(void)
+{
+	return test_cpu_flag(CIF_MCCK_SIE) || test_cpu_flag(CIF_MCCK_SAE);
+}
+
 /**
  * nmi_registers_valid - verify if registers are valid
  * @mci: machine check interruption code
@@ -302,7 +307,7 @@ static bool notrace nmi_registers_valid(union mci mci)
 	 * appropriate actions. The host vector or FPU values have been
 	 * saved by KVM and will be restored by KVM.
 	 */
-	if (!mci.vr && !test_cpu_flag(CIF_MCCK_SIE))
+	if (!mci.vr && !mcck_in_guest())
 		return false;
 	if (!mci.ar)
 		return false;
@@ -317,6 +322,8 @@ static bool notrace nmi_registers_valid(union mci mci)
 	 * guest. The guest will be notified by KVM code and the guests machine
 	 * check handling must take care of this. The host values are saved by
 	 * KVM and are not affected.
+	 * For SAE, the guest does not use GS, and KVM does not save / restore
+	 * the host values, so they can not be recreated.
 	 */
 	cr2.reg = get_lowcore()->cregs_save_area[2];
 	if (cr2.gse && !mci.gs && !test_cpu_flag(CIF_MCCK_SIE))
@@ -327,6 +334,31 @@ static bool notrace nmi_registers_valid(union mci mci)
 }
 NOKPROBE_SYMBOL(nmi_registers_valid);
 
+void (*kvm_sae_backup_mci)(void *vcpu, struct mcck_volatile_info *mcck_info);
+EXPORT_SYMBOL_FOR_MODULES(kvm_sae_backup_mci, "kvm_arm64");
+
+/*
+ * Backup the arm guest's machine check info to its vCPU
+ * For arm guests the vcpu pointer is stored to the sf during SAE
+ * The handling is forwarded via a callback.
+ */
+static void notrace sae_backup_mci(void *vcpu)
+{
+	struct mcck_volatile_info mcck_backup = { 0 };
+
+	if (!vcpu || !kvm_sae_backup_mci) {
+		/* Something's seriously wrong, stop system. */
+		s390_handle_damage();
+	}
+
+	mcck_backup.mcic = get_lowcore()->mcck_interruption_code & ~MCCK_CODE_NO_GUEST;
+	mcck_backup.ext_damage_code = get_lowcore()->external_damage_code;
+	mcck_backup.failing_storage_address = get_lowcore()->failing_storage_address;
+
+	kvm_sae_backup_mci(vcpu, &mcck_backup);
+}
+NOKPROBE_SYMBOL(sae_backup_mci);
+
 /*
  * Backup the guest's machine check info to its description block
  */
@@ -386,7 +418,7 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * including Delayed Access Exception into the guest
 	 * instead of damaging the host if they happen in the guest.
 	 */
-	if (mci.pd && !test_cpu_flag(CIF_MCCK_SIE)) {
+	if (mci.pd && !mcck_in_guest()) {
 		if (mci.b) {
 			/* Processing backup -> verify if we can survive this */
 			u64 z_mcic, o_mcic, t_mcic;
@@ -440,6 +472,16 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	if (test_cpu_flag(CIF_MCCK_SIE))
 		s390_backup_mcck_info(regs);
 
+	mcck_dam_code = mci.val & MCIC_SUBCLASS_MASK;
+	/*
+	 * Backup the machine check info for the arm64 guest only if it
+	 * is not a host-only condition, see the CIF_MCCK_SIE handling
+	 * below.
+	 */
+	if (test_cpu_flag(CIF_MCCK_SAE) &&
+	    (mcck_dam_code & MCCK_CODE_NO_GUEST) != mcck_dam_code)
+		sae_backup_mci((void *)regs->sae_vcpu);
+
 	if (mci.cd) {
 		/* Timing facility damage */
 		s390_handle_damage();
@@ -456,7 +498,7 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * Reinject storage related machine checks into the guest if they
 	 * happen when the guest is running.
 	 */
-	if (!test_cpu_flag(CIF_MCCK_SIE)) {
+	if (!mcck_in_guest()) {
 		/* Storage error uncorrected */
 		if (mci.se)
 			s390_handle_damage();
@@ -483,13 +525,13 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * machine checks, they will not be reinjected into the guest
 	 * because they refer to host conditions only.
 	 */
-	mcck_dam_code = (mci.val & MCIC_SUBCLASS_MASK);
 	if (test_cpu_flag(CIF_MCCK_SIE) &&
 	(mcck_dam_code & MCCK_CODE_NO_GUEST) != mcck_dam_code) {
 		/* Set sie return code for host's later handling */
 		((struct stack_frame *)regs->gprs[15])->sie_return = SIE64_RETURN_MCCK;
 	}
 	clear_cpu_flag(CIF_MCCK_SIE);
+	clear_cpu_flag(CIF_MCCK_SAE);
 
 	if (mcck_pending)
 		schedule_mcck_handler();

-- 
2.55.0

