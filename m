Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638028;
	b=MPdCryAR1hSgJm8by6GfkF236eHWWiBh+CzwMJJP/Z0Dmd5zJoV1gQ9hDLiW2zgHdcJu
	 3esjTnHNsyYISI+lXzQY2LPm/U5kI3QBQikyVGBdpAbg0HH/+5LgR0hnlU4K0vMMhQi+E
	 U0/vhve5ud6ZPedUahzHlyz2eqaFfiGIEv2LeF9DKhjegnrn43/q+DlVIAkaIFRSzN97b
	 4+4snIE33tcwUqVLCRqMNh9YAPOgqtFTE5xaMFMTG+OjcqzvaQ3QFdFUxRupugmC0Mlbw
	 6A3kFF6OkGIyNPpXUuQAEtnS+/QerXdCr31Z7xqExXeMvgwSVouQTFWK9cVOnp3deAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Lbriqd/phxpJbfDGHpmgJyf3OcmKuhl64OKNRT6EXVY=;
	b=TBvqVz9so32e8C2XfEx1nkT7iQ2fTkmVlCL370yojDYumoZ6jRfBvZNqNRPrACcSg083
	 2RFxMRPkn3/ePQ0yVyAilra/onDAm9SA8hvFeYL7YXzMONYsHFkFuWjXixj9tOzf9HWPE
	 NY/OZZ6XEk+VBlGmUXntgS9OMuPck4Vfhu2W05D7rFHtvUteYZG5RoiO7Qz+rS4J2X2XE
	 jh7EAImy4aGkK1zPc9rn5ieNGFmsd7vaA8AkuZTI1+G9ABYGI4zopZ+qG2tN4gTqLrBri
	 gLP+M+H8vjH5DkXFFwBOoJuROTVZFFDyI/XLLz7/a4LQGRAJFy29OCHvKsFypgbpfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dYeiUjuL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A210606A324;
	Mon,  7 Dec 2026 10:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A210606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dYeiUjuL
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770VUD1488686;
	Mon, 7 Dec 2026 10:07:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Lbriqd/phxpJbfDGH
	pmgJyf3OcmKuhl64OKNRT6EXVY=; b=dYeiUjuLHdFxOc+B+xrYJKc/yKlv+eE+L
	hse9Y8RrKgOpJUipOvwD4J18IQtv+dfgggzgiJtl6F39yksnif59boHRBszWs0H6
	smGT55es47VpDlndMMdeGSJpJLgE9CIK/WlltMxd+CnJimCtXPPdpm2tU4cJKmLq
	ZW3ZxU3fQFhXXvuA/npLsgTw+GtnF2sUrtxlaZBJl0Ons5+3fadbs1eksFcv1eUu
	CobFSPTTVbNTjS+O+3TGOAz7IImweFepJLHpRzvJwOLcVeei9IV+fzNaRUJ06z6Q
	b9AUqIhDxNBz8wPIar4YrpHIj4Q6MQIjvCENxWzAql02QVfVkGChA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s01d5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:05 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nFXH2034465;
	Mon, 7 Dec 2026 10:07:05 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpms7a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7A73CA19202730
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:07:03 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D6A258059;
	Mon,  7 Dec 2026 10:07:03 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 44B885804B;
	Mon,  7 Dec 2026 10:07:02 +0000 (GMT)
Received: from b46lp25.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:07:02 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
Subject: [kvm-unit-tests PATCH 3/4] lib: s390x: Add sie into vm related names
Date: Mon,  7 Dec 2026 10:06:11 +0000
Message-ID: <20261207100640.826596-4-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207100640.826596-1-frankja@linux.ibm.com>
References: <20261207100640.826596-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b168549 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=uaokrhPcumaG1g2flJ8A:9
X-Proofpoint-GUID: Kc4prLiLjx5qtN55D3TeEbpnKvEwSwsp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX6245TflM6Q7M
 zpefK4obxMVp0XVIyFYJm+rF02tQbiavIBB8cy7a6Sb0vk3u5cHT41PX3hV13Hb+gP/oBNW7geL
 hJd+/4eepx8W+M6gudy7YLxbdGdCBkqkYAi+H5NlhVN3i4+rJyudCEMzyeagBr0BRSWzKI8Pd9T
 hrNbVoYII98kO+/nD9RHTQyYzj3TnCTRVPAkD0rihv9UuxAVezaZrBUr1PCyO3OK1T6Ik5z55Ec
 XTCYkLL0IAy5L9iTX+yQQ/TTb00hXXv/I9T3B4n5IEIAwuMq13pY2eUpOeE+ken8RodP1I+GTYh
 te1PfCmJz7vsj/qA4ubv/O5VJT0b8EZDRVYtLZYYyFvBXOL+DGnBwiT2PtuXK+dC5jljn5ei0RQ
 5fVffdPnoPVlW7wnjdRB1Lah2RmPRTAOaqnLdfr711Hmr6OMYX8MwGA/gYsq5CxEXIAFoqZ0FIB
 KSXvSj+KfYP/tjfl/WA==
X-Proofpoint-ORIG-GUID: Kc4prLiLjx5qtN55D3TeEbpnKvEwSwsp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX2rjBRcNRlx1Q
 6XQ3RQH6y9Dpm/XZnwIMh+aCqLlL13pjNkDcHa8A/BacSIU7Vf/fFd1mlX7Xwk6Uldmfso6PDFp
 oC91aGnd2bY/EYSUPi7pTyxTWn/FsiY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029

This makes it clearer which type of virtualization is being used.

Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 lib/s390x/asm-offsets.c  | 16 ++++++++--------
 lib/s390x/interrupt.c    |  4 ++--
 lib/s390x/sie-icpt.c     |  2 +-
 lib/s390x/sie-icpt.h     |  2 +-
 lib/s390x/sie.c          | 20 ++++++++++----------
 lib/s390x/sie.h          | 38 +++++++++++++++++++-------------------
 lib/s390x/snippet-exit.h |  8 ++++----
 lib/s390x/snippet.h      | 12 ++++++------
 lib/s390x/uv.c           |  8 ++++----
 lib/s390x/uv.h           | 10 +++++-----
 s390x/mvpg-sie.c         |  2 +-
 s390x/pv-diags.c         |  2 +-
 s390x/pv-icptcode.c      |  2 +-
 s390x/pv-ipl.c           |  2 +-
 s390x/sie-dat.c          |  2 +-
 s390x/sie.c              |  2 +-
 s390x/spec_ex-sie.c      |  2 +-
 s390x/stfle-sie.c        |  2 +-
 18 files changed, 68 insertions(+), 68 deletions(-)

diff --git a/lib/s390x/asm-offsets.c b/lib/s390x/asm-offsets.c
index 188dd2e5..67a94ac1 100644
--- a/lib/s390x/asm-offsets.c
+++ b/lib/s390x/asm-offsets.c
@@ -72,14 +72,14 @@ int main(void)
 	OFFSET(__SF_SIE_SAVEAREA, stack_frame, argument_area[1]);
 	OFFSET(__SF_SIE_REASON, stack_frame, argument_area[2]);
 	OFFSET(__SF_SIE_FLAGS, stack_frame, argument_area[3]);
-	OFFSET(SIE_SAVEAREA_HOST_GRS, vm_save_area, host.grs[0]);
-	OFFSET(SIE_SAVEAREA_HOST_FPRS, vm_save_area, host.fprs[0]);
-	OFFSET(SIE_SAVEAREA_HOST_FPC, vm_save_area, host.fpc);
-	OFFSET(SIE_SAVEAREA_HOST_ASCE, vm_save_area, host.asce);
-	OFFSET(SIE_SAVEAREA_GUEST_GRS, vm_save_area, guest.grs[0]);
-	OFFSET(SIE_SAVEAREA_GUEST_FPRS, vm_save_area, guest.fprs[0]);
-	OFFSET(SIE_SAVEAREA_GUEST_FPC, vm_save_area, guest.fpc);
-	OFFSET(SIE_SAVEAREA_GUEST_ASCE, vm_save_area, guest.asce);
+	OFFSET(SIE_SAVEAREA_HOST_GRS, vm_sie_save_area, host.grs[0]);
+	OFFSET(SIE_SAVEAREA_HOST_FPRS, vm_sie_save_area, host.fprs[0]);
+	OFFSET(SIE_SAVEAREA_HOST_FPC, vm_sie_save_area, host.fpc);
+	OFFSET(SIE_SAVEAREA_HOST_ASCE, vm_sie_save_area, host.asce);
+	OFFSET(SIE_SAVEAREA_GUEST_GRS, vm_sie_save_area, guest.grs[0]);
+	OFFSET(SIE_SAVEAREA_GUEST_FPRS, vm_sie_save_area, guest.fprs[0]);
+	OFFSET(SIE_SAVEAREA_GUEST_FPC, vm_sie_save_area, guest.fpc);
+	OFFSET(SIE_SAVEAREA_GUEST_ASCE, vm_sie_save_area, guest.asce);
 	OFFSET(STACK_FRAME_INT_BACKCHAIN, stack_frame_int, back_chain);
 	OFFSET(STACK_FRAME_INT_FPC, stack_frame_int, fpc);
 	OFFSET(STACK_FRAME_INT_FPRS, stack_frame_int, fprs);
diff --git a/lib/s390x/interrupt.c b/lib/s390x/interrupt.c
index a75128b9..65e3fa9d 100644
--- a/lib/s390x/interrupt.c
+++ b/lib/s390x/interrupt.c
@@ -255,7 +255,7 @@ static void print_pgm_info(struct stack_frame_int *stack)
 
 {
 	bool in_sie, in_sie_gregs;
-	struct vm_save_area *vregs;
+	struct vm_sie_save_area *vregs;
 
 	in_sie = (lowcore.pgm_old_psw.addr >= (uintptr_t)sie_entry &&
 		  lowcore.pgm_old_psw.addr <= (uintptr_t)sie_exit);
@@ -276,7 +276,7 @@ static void print_pgm_info(struct stack_frame_int *stack)
 	 */
 	if (in_sie_gregs) {
 		print_int_regs(stack, true);
-		vregs = *((struct vm_save_area **)(stack->grs0[13] + __SF_SIE_SAVEAREA));
+		vregs = *((struct vm_sie_save_area **)(stack->grs0[13] + __SF_SIE_SAVEAREA));
 
 		/*
 		 * The grs are not linear on the interrupt stack frame.
diff --git a/lib/s390x/sie-icpt.c b/lib/s390x/sie-icpt.c
index 17064424..a2e31c9a 100644
--- a/lib/s390x/sie-icpt.c
+++ b/lib/s390x/sie-icpt.c
@@ -21,7 +21,7 @@ struct diag_itext sblk_ip_as_diag(struct kvm_s390_sie_block *sblk)
 	return instr.diag;
 }
 
-bool sie_is_diag_icpt(struct vm *vm, unsigned int diag)
+bool sie_is_diag_icpt(struct vm_sie *vm, unsigned int diag)
 {
 	struct diag_itext instr = sblk_ip_as_diag(vm->sblk);
 	uint8_t icptcode;
diff --git a/lib/s390x/sie-icpt.h b/lib/s390x/sie-icpt.h
index 604a7221..7ab95699 100644
--- a/lib/s390x/sie-icpt.h
+++ b/lib/s390x/sie-icpt.h
@@ -34,6 +34,6 @@ struct diag_itext sblk_ip_as_diag(struct kvm_s390_sie_block *sblk);
  *
  * Returns: true if intercept is due to a valid and has matching diagnose code
  */
-bool sie_is_diag_icpt(struct vm *vm, unsigned int diag);
+bool sie_is_diag_icpt(struct vm_sie *vm, unsigned int diag);
 
 #endif /* _S390X_SIE_ICPT_H_ */
diff --git a/lib/s390x/sie.c b/lib/s390x/sie.c
index 99089dc3..cca952cf 100644
--- a/lib/s390x/sie.c
+++ b/lib/s390x/sie.c
@@ -19,12 +19,12 @@
 #include <sclp.h>
 #include <mmu.h>
 
-void sie_expect_validity(struct vm *vm)
+void sie_expect_validity(struct vm_sie *vm)
 {
 	vm->validity_expected = true;
 }
 
-uint16_t sie_get_validity(struct vm *vm)
+uint16_t sie_get_validity(struct vm_sie *vm)
 {
 	/*
 	 * 0xffff will never be returned by SIE, so we can indicate a
@@ -36,14 +36,14 @@ uint16_t sie_get_validity(struct vm *vm)
 	return vm->sblk->ipb >> 16;
 }
 
-void sie_check_validity(struct vm *vm, uint16_t vir_exp)
+void sie_check_validity(struct vm_sie *vm, uint16_t vir_exp)
 {
 	uint16_t vir = sie_get_validity(vm);
 
 	report(vir_exp == vir, "VALIDITY: %x", vir);
 }
 
-void sie_check_optional_validity(struct vm *vm, uint16_t vir_exp)
+void sie_check_optional_validity(struct vm_sie *vm, uint16_t vir_exp)
 {
 	uint16_t vir = sie_get_validity(vm);
 
@@ -54,7 +54,7 @@ void sie_check_optional_validity(struct vm *vm, uint16_t vir_exp)
 	vm->validity_expected = false;
 }
 
-void sie_handle_validity(struct vm *vm)
+void sie_handle_validity(struct vm_sie *vm)
 {
 	if (vm->sblk->icptcode != ICPT_VALIDITY)
 		return;
@@ -64,7 +64,7 @@ void sie_handle_validity(struct vm *vm)
 	vm->validity_expected = false;
 }
 
-void sie(struct vm *vm)
+void sie(struct vm_sie *vm)
 {
 	uint64_t old_cr13;
 
@@ -115,7 +115,7 @@ void sie(struct vm *vm)
 		       sizeof(vm->save_area.guest.grs));
 }
 
-void sie_guest_sca_create(struct vm *vm)
+void sie_guest_sca_create(struct vm_sie *vm)
 {
 	vm->sca = (struct esca_block *)alloc_page();
 
@@ -132,8 +132,8 @@ void sie_guest_sca_create(struct vm *vm)
 	vm->sca->cpu[0].sda = (uint64_t)vm->sblk;
 }
 
-/* Initializes the struct vm members like the SIE control block. */
-void sie_guest_create(struct vm *vm, uint64_t guest_mem_len)
+/* Initializes the struct vm_sie members like the SIE control block. */
+void sie_guest_create(struct vm_sie *vm, uint64_t guest_mem_len)
 {
 	void *guest_mem = sie_guest_alloc(guest_mem_len);
 
@@ -199,7 +199,7 @@ uint8_t *sie_guest_alloc(uint64_t guest_size)
 }
 
 /* Frees the memory that was gathered on initialization */
-void sie_guest_destroy(struct vm *vm)
+void sie_guest_destroy(struct vm_sie *vm)
 {
 	free_page(vm->crycb);
 	free_page(vm->sblk);
diff --git a/lib/s390x/sie.h b/lib/s390x/sie.h
index e5970f36..0b85a8d6 100644
--- a/lib/s390x/sie.h
+++ b/lib/s390x/sie.h
@@ -6,7 +6,7 @@
 #include <asm/arch_def.h>
 #include <asm/sie-arch.h>
 
-struct vm_uv {
+struct vm_sie_uv {
 	uint64_t vm_handle;
 	uint64_t vcpu_handle;
 	uint64_t asce;
@@ -15,7 +15,7 @@ struct vm_uv {
 	void *cpu_stor;
 };
 
-struct vm_save_regs {
+struct vm_sie_save_regs {
 	uint64_t asce;
 	uint64_t grs[16];
 	uint64_t fprs[16];
@@ -26,17 +26,17 @@ struct vm_save_regs {
  * having a dedicated save area that saves more than the s390 ELF ABI
  * defines leaves us more freedom in the implementation.
 */
-struct vm_save_area {
-	struct vm_save_regs guest;
-	struct vm_save_regs host;
+struct vm_sie_save_area {
+	struct vm_sie_save_regs guest;
+	struct vm_sie_save_regs host;
 };
 
-struct vm {
+struct vm_sie {
 	struct kvm_s390_sie_block *sblk;
-	struct vm_save_area save_area;
+	struct vm_sie_save_area save_area;
 	struct esca_block *sca;			/* System Control Area */
 	uint8_t *crycb;				/* Crypto Control Block */
-	struct vm_uv uv;			/* PV UV information */
+	struct vm_sie_uv uv;			/* PV UV information */
 	/* Ptr to first guest page */
 	uint8_t *guest_mem;
 	bool validity_expected;
@@ -46,22 +46,22 @@ extern void sie_entry(void);
 extern void sie_exit(void);
 extern void sie_entry_gregs(void);
 extern void sie_exit_gregs(void);
-extern void sie64a(struct kvm_s390_sie_block *sblk, struct vm_save_area *save_area);
-void sie(struct vm *vm);
-void sie_expect_validity(struct vm *vm);
-uint16_t sie_get_validity(struct vm *vm);
-void sie_check_validity(struct vm *vm, uint16_t vir_exp);
-void sie_check_optional_validity(struct vm *vm, uint16_t vir_exp);
-void sie_handle_validity(struct vm *vm);
+extern void sie64a(struct kvm_s390_sie_block *sblk, struct vm_sie_save_area *save_area);
+void sie(struct vm_sie *vm);
+void sie_expect_validity(struct vm_sie *vm);
+uint16_t sie_get_validity(struct vm_sie *vm);
+void sie_check_validity(struct vm_sie *vm, uint16_t vir_exp);
+void sie_check_optional_validity(struct vm_sie *vm, uint16_t vir_exp);
+void sie_handle_validity(struct vm_sie *vm);
 
-static inline bool sie_is_pv(struct vm *vm)
+static inline bool sie_is_pv(struct vm_sie *vm)
 {
 	return vm->sblk->sdf == 2;
 }
 
-void sie_guest_sca_create(struct vm *vm);
-void sie_guest_create(struct vm *vm, uint64_t guest_mem_len);
-void sie_guest_destroy(struct vm *vm);
+void sie_guest_sca_create(struct vm_sie *vm);
+void sie_guest_create(struct vm_sie *vm, uint64_t guest_mem_len);
+void sie_guest_destroy(struct vm_sie *vm);
 
 uint8_t *sie_guest_alloc(uint64_t guest_size);
 
diff --git a/lib/s390x/snippet-exit.h b/lib/s390x/snippet-exit.h
index 3ed4c22c..fb7d0ec0 100644
--- a/lib/s390x/snippet-exit.h
+++ b/lib/s390x/snippet-exit.h
@@ -12,24 +12,24 @@
 #include <sie.h>
 #include <sie-icpt.h>
 
-static inline bool snippet_is_force_exit(struct vm *vm)
+static inline bool snippet_is_force_exit(struct vm_sie *vm)
 {
 	return sie_is_diag_icpt(vm, 0x44);
 }
 
-static inline bool snippet_is_force_exit_value(struct vm *vm)
+static inline bool snippet_is_force_exit_value(struct vm_sie *vm)
 {
 	return sie_is_diag_icpt(vm, 0x500);
 }
 
-static inline uint64_t snippet_get_force_exit_value(struct vm *vm)
+static inline uint64_t snippet_get_force_exit_value(struct vm_sie *vm)
 {
 	assert(snippet_is_force_exit_value(vm));
 
 	return vm->save_area.guest.grs[2];
 }
 
-static inline void snippet_check_force_exit_value(struct vm *vm, uint64_t value_exp)
+static inline void snippet_check_force_exit_value(struct vm_sie *vm, uint64_t value_exp)
 {
 	uint64_t value;
 
diff --git a/lib/s390x/snippet.h b/lib/s390x/snippet.h
index 0ff7ad7d..daea3274 100644
--- a/lib/s390x/snippet.h
+++ b/lib/s390x/snippet.h
@@ -92,7 +92,7 @@ static const struct psw snippet_psw = {
  * @gbin_len: Length of the gbin data
  * @off: Offset from guest absolute 0x0 where snippet is copied to
  */
-static inline void snippet_init(struct vm *vm, const char *gbin,
+static inline void snippet_init(struct vm_sie *vm, const char *gbin,
 				uint64_t gbin_len, uint64_t off)
 {
 	uint64_t mso = vm->sblk->mso;
@@ -110,7 +110,7 @@ static inline void snippet_init(struct vm *vm, const char *gbin,
 	vm->sblk->ictl = ICTL_OPEREXC | ICTL_PINT;
 }
 
-static inline void reset_guest(struct vm *vm)
+static inline void reset_guest(struct vm_sie *vm)
 {
 	vm->sblk->gpsw = snippet_psw;
 	vm->sblk->icptcode = 0;
@@ -128,7 +128,7 @@ static inline void reset_guest(struct vm *vm)
  * @hdr_len: Length of the hdr data
  * @off: Offset from guest absolute 0x0 where snippet is copied to
  */
-static inline void snippet_pv_init(struct vm *vm, const char *gbin,
+static inline void snippet_pv_init(struct vm_sie *vm, const char *gbin,
 				   const char *hdr, uint64_t gbin_len,
 				   uint64_t hdr_len, uint64_t off)
 {
@@ -156,7 +156,7 @@ static inline void snippet_pv_init(struct vm *vm, const char *gbin,
 }
 
 /* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest_len(struct vm *vm, bool is_pv,
+static inline void snippet_setup_guest_len(struct vm_sie *vm, bool is_pv,
 					   unsigned long len)
 {
 	/* Guest sizes are specified in megabyte chunks */
@@ -179,12 +179,12 @@ static inline void snippet_setup_guest_len(struct vm *vm, bool is_pv,
 }
 
 /* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest(struct vm *vm, bool is_pv)
+static inline void snippet_setup_guest(struct vm_sie *vm, bool is_pv)
 {
 	snippet_setup_guest_len(vm, is_pv, SZ_1M);
 }
 
-static inline void snippet_destroy_guest(struct vm *vm)
+static inline void snippet_destroy_guest(struct vm_sie *vm)
 {
 	sie_guest_destroy(vm);
 }
diff --git a/lib/s390x/uv.c b/lib/s390x/uv.c
index 723bb4f2..82a80d65 100644
--- a/lib/s390x/uv.c
+++ b/lib/s390x/uv.c
@@ -130,7 +130,7 @@ static uint64_t create_asce(void)
 	return asce;
 }
 
-void uv_create_guest(struct vm *vm)
+void uv_create_guest(struct vm_sie *vm)
 {
 	struct uv_cb_cgc uvcb_cgc = {
 		.header.cmd = UVC_CMD_CREATE_SEC_CONF,
@@ -191,7 +191,7 @@ void uv_create_guest(struct vm *vm)
 	vm->sblk->pv_handle_config = uvcb_cgc.guest_handle;
 }
 
-void uv_destroy_guest(struct vm *vm)
+void uv_destroy_guest(struct vm_sie *vm)
 {
 	int cc;
 	u16 rc, rrc;
@@ -219,7 +219,7 @@ void uv_destroy_guest(struct vm *vm)
 	vm->sblk->pv_handle_config = 0;
 }
 
-int uv_unpack(struct vm *vm, uint64_t addr, uint64_t len, uint64_t tweak)
+int uv_unpack(struct vm_sie *vm, uint64_t addr, uint64_t len, uint64_t tweak)
 {
 	int i, cc;
 
@@ -231,7 +231,7 @@ int uv_unpack(struct vm *vm, uint64_t addr, uint64_t len, uint64_t tweak)
 	return cc;
 }
 
-void uv_verify_load(struct vm *vm)
+void uv_verify_load(struct vm_sie *vm)
 {
 	uint16_t rc, rrc;
 	int cc;
diff --git a/lib/s390x/uv.h b/lib/s390x/uv.h
index 00a37041..a3a3adc3 100644
--- a/lib/s390x/uv.h
+++ b/lib/s390x/uv.h
@@ -13,10 +13,10 @@ bool uv_query_test_call(unsigned int nr);
 const struct uv_cb_qui *uv_get_query_data(void);
 void uv_init(void);
 int uv_setup(void);
-void uv_create_guest(struct vm *vm);
-void uv_destroy_guest(struct vm *vm);
-int uv_unpack(struct vm *vm, uint64_t addr, uint64_t len, uint64_t tweak);
-void uv_verify_load(struct vm *vm);
+void uv_create_guest(struct vm_sie *vm);
+void uv_destroy_guest(struct vm_sie *vm);
+int uv_unpack(struct vm_sie *vm, uint64_t addr, uint64_t len, uint64_t tweak);
+void uv_verify_load(struct vm_sie *vm);
 
 /*
  * To run PV guests we need to setup a few things:
@@ -37,7 +37,7 @@ static inline void uv_setup_asces(void)
 	lctlg(13, asce);
 }
 
-static inline bool uv_validity_check(struct vm *vm)
+static inline bool uv_validity_check(struct vm_sie *vm)
 {
 	uint16_t vir = sie_get_validity(vm);
 
diff --git a/s390x/mvpg-sie.c b/s390x/mvpg-sie.c
index e75e83f0..debbea57 100644
--- a/s390x/mvpg-sie.c
+++ b/s390x/mvpg-sie.c
@@ -21,7 +21,7 @@
 #include <sie.h>
 #include <snippet.h>
 
-static struct vm vm;
+static struct vm_sie vm;
 
 static uint8_t *src;
 static phys_addr_t src_phys;
diff --git a/s390x/pv-diags.c b/s390x/pv-diags.c
index a5f32954..0e61d07a 100644
--- a/s390x/pv-diags.c
+++ b/s390x/pv-diags.c
@@ -14,7 +14,7 @@
 #include <sclp.h>
 #include <asm/facility.h>
 
-static struct vm vm;
+static struct vm_sie vm;
 
 static void test_diag_500(void)
 {
diff --git a/s390x/pv-icptcode.c b/s390x/pv-icptcode.c
index 71baef2f..12aabd3a 100644
--- a/s390x/pv-icptcode.c
+++ b/s390x/pv-icptcode.c
@@ -20,7 +20,7 @@
 #include <asm/uv.h>
 #include <asm/time.h>
 
-static struct vm vm, vm2;
+static struct vm_sie vm, vm2;
 
 /*
  * The hypervisor should not be able to decrease the cpu timer by an
diff --git a/s390x/pv-ipl.c b/s390x/pv-ipl.c
index 8affeb1c..e53abc04 100644
--- a/s390x/pv-ipl.c
+++ b/s390x/pv-ipl.c
@@ -15,7 +15,7 @@
 #include <asm/facility.h>
 #include <asm/uv.h>
 
-static struct vm vm;
+static struct vm_sie vm;
 
 static void test_diag_308(int subcode)
 {
diff --git a/s390x/sie-dat.c b/s390x/sie-dat.c
index 46d20dab..4aff4128 100644
--- a/s390x/sie-dat.c
+++ b/s390x/sie-dat.c
@@ -20,7 +20,7 @@
 #include <snippet-exit.h>
 #include "snippets/c/sie-dat.h"
 
-static struct vm vm;
+static struct vm_sie vm;
 static pgd_t *guest_root;
 
 static void test_sie_dat(void)
diff --git a/s390x/sie.c b/s390x/sie.c
index f08564b1..92970a74 100644
--- a/s390x/sie.c
+++ b/s390x/sie.c
@@ -21,7 +21,7 @@
 #include <sie.h>
 
 static u8 *guest_instr;
-static struct vm vm;
+static struct vm_sie vm;
 
 static void test_diag(u32 instr)
 {
diff --git a/s390x/spec_ex-sie.c b/s390x/spec_ex-sie.c
index 102f0345..790f057c 100644
--- a/s390x/spec_ex-sie.c
+++ b/s390x/spec_ex-sie.c
@@ -16,7 +16,7 @@
 #include <snippet.h>
 #include <hardware.h>
 
-static struct vm vm;
+static struct vm_sie vm;
 static bool strict;
 
 static void setup_guest(void)
diff --git a/s390x/stfle-sie.c b/s390x/stfle-sie.c
index 178c6815..5c6bfbb7 100644
--- a/s390x/stfle-sie.c
+++ b/s390x/stfle-sie.c
@@ -14,7 +14,7 @@
 #include <sclp.h>
 #include <rand.h>
 
-static struct vm vm;
+static struct vm_sie vm;
 static uint64_t (*fac)[PAGE_SIZE / sizeof(uint64_t)];
 static prng_state prng_s;
 
-- 
2.53.0

