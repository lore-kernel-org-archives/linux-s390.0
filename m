Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348435;
	b=kR17Pn6NDDBROf4FiTuznT86Xcw+ouc7EmcGbC5XXbAeI0i6eXPnmbSGiYPccGIW3ZFX
	 FFaq4gGvk99m66IMD+hlK4tel+joblPBwq3cU6HW+SR81JzoOLw6JV9dJudGpoqtyTKsR
	 n5Zl7RmC+etir05zz2x4Li58zY5eo4o1MTrAFwtXAYQXvjuFuLrxIStaimh4N9t4bQHXB
	 P5YLO6JQmJ84RpOkacx1R/aRhen49VBpoUIlAk6PFGBcPdTCFT5TRsTUJNGsCmJXuOrew
	 Ck+3O4Mxq27/xuwF499GzQXSfwqAanYEw9Uh2HNXUmD7Tb+c/53XGDeBIDykSHp3EEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q8k1UgSZ6ZSoh8uLd6H+sx1Ph8TrdVK+iolE7h3p3sc=;
	b=3yIBxNrL11XRzOi++3LgMJ9m+Lm93FAik+2QkWh3+14L17p1TKNfNzoc/os5R54I83fm
	 l2b2ici0mUvsL4l8y7ECWkN5K3BYtgDT0HcSvLHPS1cjUx/jkUFUY52m2vdeyBLWKsQ6S
	 VJvipAnEfa3UgTkYXG1iwSJtFqQMvsbL2Na5IrDHP/jkWWh9Y1/zY2ByWtzaMYUeXcz61
	 Q5mORY4SwYB/z8588jmoODstnBo6eJrqo9T1cL3pGMMAT/rbQxQgDPbGGdAKuz4UAd1Y9
	 OxsXxxBvAF0oqF9Gnvi0vGOXlFxCqoZpUnZNYV54SPQE4OKPMSDF6ZjclXK4oyDa6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYx0iZCv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA469606A339;
	Tue, 15 Dec 2026 15:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA469606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BYx0iZCv
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0PUS607554;
	Tue, 15 Dec 2026 15:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=q8k1UgSZ6ZSoh8uLd
	6H+sx1Ph8TrdVK+iolE7h3p3sc=; b=BYx0iZCv+/tAOESAGeFiZT0RpH8/wcpma
	lNRe5gKZUUd+gBsuMXX4Cmp4vVVQw/sGWan8+5/tks4Zwxazu59BMaUdJp1XZ8zt
	qAPf1lSNgBJdDrU8Pu4PuEZk1Iw1YyHLLl/dqfTU7qByFI/1rrmxUQjzM7pCu634
	ErvkW2DMd13IgjXyWuRnzxLvkFyRuY4zPkSaTUg1Fi1dtv+/fLZ1qwX5LtuoQagP
	fZQvnlCjAXGlNsNBCOBsCZaYGE8fYPc2E+RiRJ5V89/IREw7kikgjHCGgFlrd4pF
	7y2bmB/Ye7sOC5njvZYPTF9CzeWSimQPEMupi6MF+ZbG3C/OOjrAQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbfjbg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:11 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4I2s2388984;
	Tue, 15 Dec 2026 15:27:10 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt8wh8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:10 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR9HD30409322
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:09 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEACA58052;
	Tue, 15 Dec 2026 15:27:08 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E3F6558056;
	Tue, 15 Dec 2026 15:27:07 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:07 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 10/10] KVM: s390: Fix noinstr for sie64a()
Date: Tue, 15 Dec 2026 16:21:49 +0100
Message-ID: <20261215152630.555303-11-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: tCuO6EIZLIKwSV4lBR9CEG-uPi2wzRw4
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b215c4f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=oxuyj0iXHyiLZNJSF8IA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+SGrwMlm7NJc
 rvg4EZ3Jxx5N3BugQAT5Hy72LWpaBlSn/n0errejsU10vGgH5ozcmHT7lXcP7ISYQDwX2lbIvMA
 f7f5Vla5XAXdrkLLXQc1YIMFyvB2Tj9jLFVGgGjUS+1WRPITqTtuHNxrimfkx5Thak8IbSSJkUG
 HIkA80iqXeCTJ8tg7WPNdFkVYh2h7x6sn4j89nsm4K1i5SlB7WSfvjlAOEhvd2YWa0SfjdUbTWH
 JUfuyBmZq+aHkzTjsgCbNDaOCLiwER830y82fAZg2pCn9y4t4hK5dLFDtYMEnNtYbIq5PdF8urg
 Lzt+IsHN74sORyEjblcVnFq5bs6tNlfmwbyfp5YXTzy/Rt4QH9n69GM2NqoSht0m0wY4/fq3ELy
 4gVQviItUqvkvKhbOskszTkm+k30oip9agvQ789mxBhaSu34r8kNnzKqYK8D5pfHcZyXc7nBeNJ
 YtaOYbAuIhVSurBllmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+qyCdCfM/ema
 7ojnabcV352mzwu4C+glqRoXIY3FOLbdRkyPV+275gVr5O0xd9izrBaVoqxhMUeVXiKTwpA1NXV
 nxiCoUBvLmib6TqP7egvW6S7FU8p9bU=
X-Proofpoint-GUID: tCuO6EIZLIKwSV4lBR9CEG-uPi2wzRw4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

The sie64a() wrapper for __sie64a() converts the virtual address of the
state description to a physical address using virt_to_phys(), and is
called by kvm_s390_enter_exit_sie(), which is marked noinstr.

But virt_to_phys() is not inline, is not marked noinstr, and calls
common code that is not marked noinstr.

Fix by passing the physical address to kvm_s390_enter_exit_sie() as
parameter, so it can be evaluated with instrumentation.

The wrapper is now useless and can be removed, since __sie64a() is now
called directly.

Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_s390.h | 7 +------
 arch/s390/kvm/s390/s390.c             | 7 ++++---
 arch/s390/kvm/s390/vsie.c             | 3 ++-
 3 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
index f7802600b3fb..c439bea102b1 100644
--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@ -696,17 +696,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
 int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
 	     unsigned long gasce);
 
-static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
-{
-	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
-}
-
 extern char sie_exit;
 
 bool kvm_s390_pv_is_protected(struct kvm *kvm);
 bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 
-extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				   u64 *gprs, unsigned long gasce);
 
 extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 264db39ad271..b62344cdd0cb 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4749,7 +4749,7 @@ static int vcpu_post_run(struct kvm_vcpu *vcpu, int sie_return)
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -4761,7 +4761,7 @@ int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 	 * tracing that entry to the guest will enable host IRQs, and exit from
 	 * the guest will disable host IRQs.
 	 */
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 
 	guest_state_exit_irqoff();
 
@@ -4811,7 +4811,8 @@ static int __vcpu_run(struct kvm_vcpu *vcpu)
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		sie_return = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						     vcpu->arch.sie_block,
 						     vcpu->run->s.regs.gprs,
 						     vcpu->arch.gmap->asce.val);
 
diff --git a/arch/s390/kvm/s390/vsie.c b/arch/s390/kvm/s390/vsie.c
index 426724830c58..552046ee04d0 100644
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -1217,7 +1217,8 @@ static int do_vsie_run(struct kvm_vcpu *vcpu, struct vsie_page *vsie_page, struc
 			goto xfer_to_guest_mode_check;
 		}
 		guest_timing_enter_irqoff();
-		sie_return = kvm_s390_enter_exit_sie(scb_s, vcpu->run->s.regs.gprs, sg->asce.val);
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(scb_s), scb_s,
+						     vcpu->run->s.regs.gprs, sg->asce.val);
 		guest_timing_exit_irqoff();
 		local_irq_enable();
 	}
-- 
2.56.1

