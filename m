Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998776;
	b=qYYDR1hXKPwSwjirfnNl4HooxS+ZUDSqJ8exRsix3R4UVWVv1h1GcAIAxh5pMrFy/ZEv
	 YCL0AHG5Z7UFbKJhFf4NmWAdiarSOmcLL5uq20Q6VidQ609yEGCqqGUOfz7jpTlacK7IT
	 9bTvlqNfgEf6iLj4PEKPpEvbf85YrzD9uiejRGdoGVP3LqfDOVSSCBh22HsUnv67Ok8W5
	 rdsDSxGU0LG5eWzyyAlzHdCpwj6cLWuZ3Zd0HxaHhnMGlLz10pZ/1mxnKQt+w/mh6blS2
	 TxrToFm95fPrsbeZYLA1fWS7EQF4VPqqva9NhaXNU+45pu1Y4fnNXF5n4MyX7qRHGvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SZoqDO/noSmn0eyGE1FBX4EbcNPuPRoVr6aSLTDtMKM=;
	b=EM9Rt/FL8kbZreRtxsmLgIG9MhvLsLM3y4ZnIpDZe4qbv5cUfZ92aJ+bqZDut+GcBCRI
	 8M4srezlcWlp4RaDRBFUpE98slE1aEjm0FTv8263ePS/paO1+rt64IB0M9OLpjnPkAu1v
	 lYggY8cadiOYFSeQ34HRQXVPg/2fS2JKtmUqUcAkLODaVmvCQQSzQ4ybx4fSmstsVbxzf
	 Hb0IdjYTdbBXllcwaEY4Ql4DXfXJwUPhX/Zpemf40ADWRk2FCBVEg+Q1wrZG8TNUEEuHx
	 Uc5AEWu7jZR4B3cq0h9dBoKzEoSmiu7oH4rDqD/sPP8vP0H1EPANPy/hSvsT2r6nEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ssn70tZU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2B7606A334;
	Fri, 11 Dec 2026 14:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ssn70tZU
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90M0b925770;
	Fri, 11 Dec 2026 14:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SZoqDO/noSmn0eyGE
	1FBX4EbcNPuPRoVr6aSLTDtMKM=; b=ssn70tZUDi3tEMG8CpZ2FSFrg/YAlSVJn
	vjAAHeztBanSZNF6AvDIMU6hBu/RWb67gKE/0YMQW8XMz/phOiHYMEuu5xXo/JSs
	9UewHQ7mQHtYZv835xKiQZfEWELmcKp3NugLArcQPjPohEpyosn+JBmGSz9w3fZB
	iTl5kcut/nW+LiFfWoJPOMwG3PtvBnCWqniXzGYipQYgBk0xN8+AogvL+tjj34Fm
	1WDOn33VPYz4cgJIY96CW8viFd9hItUAfEF4wAG4jkORELYs2vFWBv9+cVkqCdl7
	yxy3hcEkLe376k8BMgdoDvMXfUb+WznzUzItW2GQ1RrSoMdNsBalQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4fd1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:33 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDwu5S1361337;
	Fri, 11 Dec 2026 14:19:32 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuy5r3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJV4s27394646
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:31 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4BC2558066;
	Fri, 11 Dec 2026 14:19:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 098505805D;
	Fri, 11 Dec 2026 14:19:29 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 6/6] KVM: s390: Fix noinstr for sie64a()
Date: Fri, 11 Dec 2026 15:19:11 +0100
Message-ID: <20261211141911.286908-7-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141911.286908-1-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX/sBszlCzXfT8
 Ogvn4hBj4HfW2j8yvOymn0ffhJE0m52KJ52VyvMTbrkpkEa+DKfHCZrgID0fBuNRuHW1D+tT89O
 5xs35UiJkEbNoDpiMe88Eh0urlnCU7AI57SlFpNXgYCoOLDj2vQRWTrlxNbSyBboMvNOWLk6Sz6
 ecCOW9QGc/RUaNw1w3URT6VKJpMqDZMCxCVdSogd4cQGAYfpJABai9DC8XeCPIZq6GwUQmHhR3/
 hyIjY4qrqyRH6SRoA36OeWgLQA7+YX7JcutDOkiHrUYmJXClN8Ui+gcBFQVPedQG3NPIgP5dPb4
 yNxIyy0Mr+7yt75Ir252sbWcCjz/xYn63SRlKencSJVSbzZqwRssUCrNlH4vYi2p2Up+IzwEA1K
 UySqU7B09Z1T5N7lWawwKOEMAIX2Ydt0R8ascTuwrSeFJXIvVb4gCFv0J+mcXQ5jQmp6Kq4b2uz
 U1bc7WgHyOiinXHM6Ig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX3Lva3I0ybBTT
 k27GTq7TqKpkh/DdOGe9fDcJA8Hb7Oquygn1iOsUQ2jHjq8egig2UICY/q0luiYe0KWPTQx3ha9
 BmlZxaVyunkMWyMthNp4oBDiT93dPy4=
X-Proofpoint-GUID: M-cUMgy_LC92Y2Pytu11PxdWpQCA7Sz7
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1c0675 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=oxuyj0iXHyiLZNJSF8IA:9
X-Proofpoint-ORIG-GUID: M-cUMgy_LC92Y2Pytu11PxdWpQCA7Sz7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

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
index a18a40631a8f..3727643a13f9 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4742,7 +4742,7 @@ static int vcpu_post_run(struct kvm_vcpu *vcpu, int sie_return)
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -4754,7 +4754,7 @@ int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 	 * tracing that entry to the guest will enable host IRQs, and exit from
 	 * the guest will disable host IRQs.
 	 */
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 
 	guest_state_exit_irqoff();
 
@@ -4804,7 +4804,8 @@ static int __vcpu_run(struct kvm_vcpu *vcpu)
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		sie_return = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						     vcpu->arch.sie_block,
 						     vcpu->run->s.regs.gprs,
 						     vcpu->arch.gmap->asce.val);
 
diff --git a/arch/s390/kvm/s390/vsie.c b/arch/s390/kvm/s390/vsie.c
index 3ce133f20fa2..c23ddf81b9f3 100644
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -1193,7 +1193,8 @@ static int do_vsie_run(struct kvm_vcpu *vcpu, struct vsie_page *vsie_page, struc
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

