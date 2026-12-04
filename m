Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386224;
	b=NPfRiE5ZoPzS18P/TBYdFxAjnKhzNFkSyRScC2/H0ltApez8gA9vaHav53tznt75wfdB
	 4/OmlnJv5AoC3JrRjWbcJPsB1D+OXNyPbKzEh5IHpTgo+6miAfoBQmOzfMVc/xXbcFpYF
	 9+5Sgx7FDcj1tQR66GHJ3VLn5fm2/UfZi5jyp4HVpgOUywKBHX/ji2KZqxYJQ3MBoTA7o
	 heF3gNJBYtSk9QSO7XuZjRklYS+lEYcpVn2Q8hULHbAA8v0mvSZuSCl2Eyd7OmVAX2kxd
	 BOPkLe160cdaCqAxIYX2EwwMo/4PiqZEJxZ4dNiH3tTVlKz4I1wbc8Y4fKRgiHAlgMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0HDVxhFrfPs4Gy4VxkKRasBRmxYXU/0XV/mTpXIex6w=;
	b=rOnJJcd1zp1TsHHNPW8W18NpPYooUaskAzEO7S+er6YA6S0ES2/WqUJ1GrqfGfqYA//r
	 TbSYLzNSyG+m9B1q2XE4LwmEIwizxVxB0SJz+oalabgjmn1rHn/T5/O56cwTOQYhiQf3V
	 SCOl15MBEETYhy+CrABu5Z5LKkqywoR6eDguXwOO2+CFuqmt/EnM2AWaiP6q/IDd9d2ND
	 QVk/yYCvWs5qiFLUP6SM6/YGEGDWqNTWnDEElB2HQwA9GuveGVls7SgBsxZyHe7ud0nIK
	 b+6afgGoON2a1PT1Vh/c0z+PQa8W+AGb9Q2jaZAyxN+wOWOUDGElGroLVfMe7kEcnDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PV9dGBG0;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A17606A336;
	Fri,  4 Dec 2026 12:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A17606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PV9dGBG0
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ8vx2141380;
	Fri, 4 Dec 2026 12:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0HDVxh
	FrfPs4Gy4VxkKRasBRmxYXU/0XV/mTpXIex6w=; b=PV9dGBG0iA2Qp5W0hmIKG/
	EJWAuEjPwgVIlZeklLFRZZoTd/ZH6VlKHXCZgM7ojJWF+hF7yjAP9P3di81BOdGe
	98jrlXl4d2Zn0r46Fn0BSsDPoQndBc3vx1u7vwXnQNlJj+qizMkCly6ggiZRH6f3
	CGezn81o9OOM+Pu2PG7vYDMzR1NfuHN4vPBxFKiVpqRmJul2yaSNBdz7LexQbDQS
	sL2pQZXx1fzFocKktJunOFXJDIgQQ9yM/mrzRnyLw4Q3giVHkUAcKWzToYbLJP4s
	Qpb3JR3IGMA0a30dtHqh6E8z+uz3j0jlUnkF922xOX8rp7dCW2e8vIINQazfZcCA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgc1g7d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJV5w890276;
	Fri, 4 Dec 2026 12:10:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9t7c3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:01 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C9xej28574338
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:09:59 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A8F8B58050;
	Fri,  4 Dec 2026 12:09:59 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2D7FA58045;
	Fri,  4 Dec 2026 12:09:55 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:09:54 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:13 +0100
Subject: [PATCH 01/10] s390/sae: Prepare handling host interrupts during
 SAE execution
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
Message-Id: <20261204-host-irq-v1-1-a8387ee8a380@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5551; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=ouLEJSCE7jfCIoKAeNr0ncIztn20UJQ6CRGoC8aq5yA=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq16Zg0q9IF8PjrIz5dIKwiDEMGahyKB/wiGq
 DsHcbGGB6mJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtegAKCRB1INbdJPJK
 JzyzEACTdY5ZIPw8Kbi8AHCGRo3oat1sGwSre5I8823mAwR9znT+2ixO8kxAha3qaXpJl3IxEWB
 9h/UdLxdjWedjuQW1sRLcrRdAo4taVKMt9W5VZ8WweZWlklhE3RO8ulcrBHeVxIbZEWu+cFqdAM
 nCmgSE7A4csLqgvnr56+Sg9HQbnnCNigNDpmfwIHw8UtQ3fNqdGQ6ENaVM1xs9/mj0mvGt4nPeP
 Ngihc93aTV1nbYurSUFKM0BgHqXQG+/9/DiwryMH7idRLkEaIRqWZ0xEmJVrOuMuTh4EUJt2HeH
 B0p0RBjdy8HFe3drY53JVIYcX/xL/7eXvzjvix8Fxr+QWc39krCT9lnnkTFU9iL0FQK/lmzcKUo
 5ppCzmXwmg+Hb98r4am3okhXmbrC41MaMsv7MFGId8geACA6A7QNs/Iiulw9bxyBlSA4wYTT7dS
 Ub7SRNlw2XHDquZg6u8oxTL4YxHuJqfGrL14OD2TQeDYxD5LiBwLD1wDJxi2qve32IA9prk/ezL
 klLrf24LYUmtXIXnEww7K+V3ivRRRBjMjEb5Q0hZJFDtmz+uNkfG56Q3Oonnk2tnZIxZMTrZlcd
 TBDBOoB6b8by9DYD1qOnM7ELV2kjkLUPpXr3IXpLsx7It3uZlDZy//ZF2dkvS3fZJxdCeG+S13Z
 Y3XLl1hZnIpD11A==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Pcvex8Ssh6cLOFLUZEPpdHqb3fRXvASU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX+UpfiC+JXCpV
 +Ue2L2RZRAn6xaXOPgVy+YP8sjxqnNALQnWduKuidZ5pzkHn2/hU/HLRELJ9AmFe/ODepvb6ihd
 9TJr8+2fPna8BuaFbMNdPM4W0/LEJR9m0PgEpVXbCRLAqQSWIxkYgBW7alq+Jn/GNb1rkxiUvXn
 zEWoilAQv3DHm2vViFixrVE3uevTLoo+dE3AlMQ+uKYRQLP3AtM4/MI7ihaiJ79wWXaRfS4Iv3D
 aL5gWTNx5KD7QW2lLSKVNGDusLabPmzdVUN9QZZn8HvEspiA9legGUqmwXqSQ10e7/pkD2mi5ch
 4tMWrSzmQmz+yc9fOfwSSbiTInB0avwYrdr429idkG9KpqMLzWVCtmL0ijag7ztaxn9nF/Yxtp0
 Jo+vwsr1nPH3wG8QCPf6o3XoaQmeC/RxWCouLDtj9J2bJHIf/huyMnLRD/PObUJ+fnGrdApgMH3
 Z9IZ95XJ7lkUFCIe9UQ==
X-Authority-Analysis: v=2.4 cv=A435rKWG c=1 sm=1 tr=0 ts=6b12ad9a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=57bo6DEqMof5Mg4YWsIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: c4QWIbDwqmMGPswb4h7A35878bRSDl7x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX97vg5pnM5Jib
 gd9dksRm8Hg5+Ta9aDUc2bWwRnXFuttDEejYnNLOwoxHiSDwtDO+an4/Ngdx59OMEvBowqmmv/K
 ud4HQPrTocV3zAUlo9vSly/CwRcvP9k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Manage the host interrupt mask directly in assembly. Remove the
temporary raw_local_irq enable/ disable workaround from C code to
prepare to eliminate entry/exit races later.

Add a pointer to the current vCPU, SAE control block, and an IRQ state
slot to the SAE stack frame. The vCPU pointer can be used by s390 kernel
handlers to forward work to the arm on s390 module. The control block
can be used for correctly handling perf events for SAE guests. The IRQ
stack slot is used by the stosm/stnsm instructions to enable and disable
interrupts around SAE execution like SIE does.

Co-developed-by: Sven Schnelle <svens@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/sae.h        |  2 +-
 arch/s390/include/asm/stacktrace.h |  3 +++
 arch/s390/kernel/asm-offsets.c     |  3 +++
 arch/s390/kernel/entry.S           | 11 ++++++++++-
 arch/s390/kvm/arm64/arm.c          | 18 ++++--------------
 5 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/sae.h b/arch/s390/include/asm/sae.h
index d1b9af770108..fd3f042fb497 100644
--- a/arch/s390/include/asm/sae.h
+++ b/arch/s390/include/asm/sae.h
@@ -9,7 +9,7 @@
 #ifndef __ASSEMBLER__
 
 /* defined in arch/s390/kernel/entry.S */
-asmlinkage void sae(phys_addr_t sae_block_phys);
+asmlinkage void sae(phys_addr_t sae_block_phys, void *sae_block, void *vcpu);
 
 #include <linux/io.h>
 #include <asm/extable.h>
diff --git a/arch/s390/include/asm/stacktrace.h b/arch/s390/include/asm/stacktrace.h
index 2d332d7c8145..d0cc948444d6 100644
--- a/arch/s390/include/asm/stacktrace.h
+++ b/arch/s390/include/asm/stacktrace.h
@@ -72,6 +72,9 @@ struct stack_frame {
 		/* SAE stack frame */
 		struct {
 			unsigned long sae_bear;
+			unsigned long sae_block;
+			unsigned long sae_vcpu;
+			unsigned long sae_irq;
 		};
 	};
 	unsigned long gprs[10];
diff --git a/arch/s390/kernel/asm-offsets.c b/arch/s390/kernel/asm-offsets.c
index f9f9c2246074..e09158248248 100644
--- a/arch/s390/kernel/asm-offsets.c
+++ b/arch/s390/kernel/asm-offsets.c
@@ -71,6 +71,9 @@ int main(void)
 	OFFSET(__SF_SIE_GUEST_ASCE, stack_frame, sie_guest_asce);
 	OFFSET(__SF_SIE_IRQ, stack_frame, sie_irq);
 	OFFSET(__SF_SAE_BEAR, stack_frame, sae_bear);
+	OFFSET(__SF_SAE_BLOCK, stack_frame, sae_block);
+	OFFSET(__SF_SAE_VCPU, stack_frame, sae_vcpu);
+	OFFSET(__SF_SAE_IRQ, stack_frame, sae_irq);
 	DEFINE(STACK_FRAME_OVERHEAD, sizeof(struct stack_frame));
 	BLANK();
 	OFFSET(__SFUSER_BACKCHAIN, stack_frame_user, back_chain);
diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index 999dc7d0c637..14dea207b30e 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -248,12 +248,21 @@ EXPORT_SYMBOL(sie_exit)
 #if IS_ENABLED(CONFIG_KVM)
 /*
  * SAE calling convention:
- * %r2 physical address of the SAE control block
+ * %r2 pointer to sae control block phys
+ * %r3 pointer to sae control block virt
+ * %r4 vcpu pointer
  */
 SYM_FUNC_START(sae)
 	stmg	%r6,%r14,__SF_GPRS(%r15)	# store kernel registers
 	STBEAR	__SF_SAE_BEAR(%r15)		# save breaking event address register
+	stg	%r3,__SF_SAE_BLOCK(%r15)	# save sae block for perf
+	stg	%r4,__SF_SAE_VCPU(%r15)		# save vcpu ptr for interrupt handling
+	stosm	__SF_SAE_IRQ(%r15),0x03
 	.insn	rre,0xb9a50000,%r2,0		# Start Arm Execution
+# Let the next instruction be NOP to avoid triggering a machine check
+# and handling it in a guest as result of the instruction execution.
+	nopr	7
+	stnsm	__SF_SAE_IRQ(%r15),0xfc
 	LBEAR	__SF_SAE_BEAR(%r15)		# restore breaking event address register
 	lmg	%r6,%r14,__SF_GPRS(%r15)	# restore kernel registers
 	xgr	%r0,%r0				# clear guest registers to
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index cd59a382a70c..547f77be7e3c 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -425,23 +425,13 @@ int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irq_level,
 	return -EINVAL;
 }
 
-static noinstr void arm_vcpu_enter_exit(phys_addr_t sae_block)
+static noinstr void arm_vcpu_enter_exit(struct kvm_sae_block *sae_block,
+					struct kvm_vcpu *vcpu)
 {
 	guest_timing_enter_irqoff();
 	guest_state_enter_irqoff();
 
-	/*
-	 * External interrupts may occur while the SAE instruction is executing
-	 * and must preempt guest execution to maintain responsiveness of the
-	 * host.
-	 *
-	 * As a temporary workaround, run SAE with interrupts enabled so that any
-	 * interrupt is taken via the normal host interrupt path rather than
-	 * being subsumed inside the SAE window.
-	 */
-	raw_local_irq_enable();
-	sae(sae_block);
-	raw_local_irq_disable();
+	sae(virt_to_phys(sae_block), sae_block, vcpu);
 
 	guest_state_exit_irqoff();
 	guest_timing_exit_irqoff();
@@ -522,7 +512,7 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.elr_el1, SYS_ELR_EL1);
 		_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.spsr_el1, SYS_SPSR_EL1);
 
-		arm_vcpu_enter_exit(virt_to_phys(&vcpu->arch.sae_block));
+		arm_vcpu_enter_exit(&vcpu->arch.sae_block, vcpu);
 
 		vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
 		vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);

-- 
2.55.0

