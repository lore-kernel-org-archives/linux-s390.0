Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921573;
	b=nLZWu7h053S0CR+wL4s+wFjPUqaQFU3RUtikOLi6eVbPyMyNS2cIkFi+P5aOK3+LgzZm
	 0/4rz9Q3Qhpe2lRI+nMn6+8PQejfZH2DugANplcleyL5YKIoCAQrjqd4zxH3Z2gufDzf4
	 CWJkQPtFy76CPmxwwNiBCO0Bom8IcVEcQ7LcQam/+P79QECDm7L1B18RzVLaWToK5Jxdh
	 uRs+7Bdq6DayjxJDNFF931H5wFk3ETgUCN3AxJzM+Hpuv4mdkgrLDEYTBGCD5pijy6VDu
	 5O6W7aEIai1G88CcGRskzLnaJx7WEBjn4udbRBMDHTCunrgA627hdEEpsLg2UTkSCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQPdXGmdOMhGeYVn0Dfo+1Zv582OayKpJ+5wqVtFUHQ=;
	b=F2MdYD7w1IFObOUcPSx3MV1cU7uqLIbbJl7pXWkCdbW/NNfsaaxo5NPO3PP7/QzEQ0Y/
	 r87p7/EfIFsfAJmj9H4E031UxYUn6CXo1Gkt3Q8Racnm1UrglwWxQc2h7Jv0Vg3ym9hhI
	 Q11O6neHYjxIzM7zAZ+RyIzhAbtnOcx8KUTlqKodoy0vPazPM+7CZbZSPKWhvE2Ll1wPS
	 aN6locb/gqNFCh9tUF7Pw7FTNm9VSOUg23FXR1JreYEaFo8Ci8d7ziasrTl5ad0p5+c5B
	 jcCSsbS2lYftyCunMgy+c4fWNsuzqxzCd6sVOa8B/nWvMPkR2YqXN95rBl+aOuY5xEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SPFwAEvi;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C41606A336;
	Thu, 10 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C41606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SPFwAEvi
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA62J5q4144879;
	Thu, 10 Dec 2026 16:52:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TQPdXGmdOMhGeYVn0
	Dfo+1Zv582OayKpJ+5wqVtFUHQ=; b=SPFwAEviowyzqJ+ERQROP+bGlFd3o5Ol7
	7+otNehwbj2soRwSfsyBMrLPG45coqoyxZ3+kN6pgd3xRIH/1KFdqZgZe7kKhBcO
	3VDLq3gkxScIP4HlICi1oRp2WQN3Lt9eXzCGQM4mjQ9a4+qBqjVYSpCZhkdWKu2q
	HSHkrZjV2JB67ra0oeBIzX2n//BlHGG5md5Ckn2os+6nnA4LLMX3Ua81uWmQQEiv
	Tem2hWvbivk4TwGOJSEDtRpwA3gw/lqEgIW37iLlhruxMWAc7zvpJ4tV+UzzmwsO
	lK273CDhJ6Su9aLsIBqR3fP2kO2tFSJL4dhWtQ2oxgCxKSEFRhUwA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4aa0f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:50 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAECA8s146032;
	Thu, 10 Dec 2026 16:52:49 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj1ff5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGqlVP65405308
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:52:48 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 96CF058060;
	Thu, 10 Dec 2026 16:52:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B455B5805A;
	Thu, 10 Dec 2026 16:52:45 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:45 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 5/7] KVM: s390: Fix NULL ptr dereferences in case of gisa race
Date: Thu, 10 Dec 2026 17:52:31 +0100
Message-ID: <20261210165233.277957-6-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165233.277957-1-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9XUtmaL1rRI7
 hm5HVNUSXTWA5I9gP+UIHB6fpfMzYzis18F1Vn2da2yuSv3rsd7CjAJPqInMn4HaaZQMCwX33FH
 /cjEGzDLJBiAty8dUnTtxlpzkM5zQcVMiLX/C2IeHnt2VyWn4rXMIYBK0moeLehBXm7zVG7w1uB
 NtOEuTJNAmu7AtFqo+mLVpRP1mwrraQb+n4tzWkn21IT++47CPrjPDJDIiT3smmGC/Z9A8b9EZK
 9bleOD1KeYfgUbG4404Ze6F44N17dEQMEaQuqr1nsvEyFLXNyIJQrBxMzNYV1LPZ+qICBREH5h1
 oFIL/hWOift6qHdRFJLb4/as2Wnqf65b6y8IB2C7liIPQf4Tkf0HjgGz92DLCEQXwtQCxC7fwjM
 IztqZnDXF0EVvD+2ICWlJg7f2a7JHfIVubLAdRcsDMTvRb/WxIW5AKVw2/jDVHCEKMxIdLszzLh
 p8uiYgp3hg1nsAKSYNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9sEEk8H3NUcq
 SfA8Q3XUi2lg1MQ169iXj/t58FsW5d8HYDqdStYyRL/UkC7r/vPpHBld178aJHnQkrfvTzUmpOD
 d0FKwwRfx4kH0JcIhkoCz5CJXPjKDns=
X-Proofpoint-GUID: 1wSmjN6TlnKmFQBDJB3hNR8Ii9uwubSB
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1ad8e2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=YX-YepOq3LSgFeKYXscA:9
X-Proofpoint-ORIG-GUID: 1wSmjN6TlnKmFQBDJB3hNR8Ii9uwubSB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

When kvm_s390_gisa_disable() runs, it sets gi->origin to NULL. In
several place there are checks for NULL, but only at the beginning, and
no other locking exists to prevent the pointer from becoming NULL and
being dereferenced later on.

Read gi->origin only once at the beginning, and use the cached value
throughout the functions. This prevents the NULL pointer dereference.
The memory pointed to by the cached pointer will not be freed anyway.

Opportunistically fix a minor case of UB in get_top_gisa_isc().

Fixes: ee6a569d3bf6 ("KVM: s390: pv: make use of ultravisor AIV support")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/interrupt.c | 52 ++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 8612d2e96205..59825e731e40 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -243,17 +243,21 @@ static inline void gisa_clear_ipm(struct kvm_s390_gisa *gisa)
  */
 static inline u8 gisa_get_ipm_or_restore_iam(struct kvm_s390_gisa_interrupt *gi)
 {
+	struct kvm_s390_gisa *origin;
 	u8 pending_mask, alert_mask;
 	u64 word, _word;
 
-	word = READ_ONCE(gi->origin->u64.word[0]);
+	origin = READ_ONCE(gi->origin);
+	if (!origin)
+		return 0;
+	word = READ_ONCE(origin->u64.word[0]);
 	do {
 		alert_mask = READ_ONCE(gi->alert.mask);
 		pending_mask = (u8)(word >> 24) & alert_mask;
 		if (pending_mask)
 			return pending_mask;
 		_word = (word & ~0xffUL) | alert_mask;
-	} while (!try_cmpxchg(&gi->origin->u64.word[0], &word, _word));
+	} while (!try_cmpxchg(&origin->u64.word[0], &word, _word));
 
 	return 0;
 }
@@ -1132,6 +1136,7 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 	struct kvm_s390_float_interrupt *fi;
 	struct kvm_s390_gisa_interrupt *gi = &vcpu->kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti = NULL;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_io_info io;
 	u32 isc;
 	int rc = 0;
@@ -1174,7 +1179,8 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 		goto out;
 	}
 
-	if (gi->origin && gisa_tac_ipm_gisc(gi->origin, isc)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_tac_ipm_gisc(origin, isc)) {
 		/*
 		 * in case an adapter interrupt was not delivered
 		 * in SIE context KVM will handle the delivery
@@ -1278,7 +1284,7 @@ int kvm_s390_handle_wait(struct kvm_vcpu *vcpu)
 		return -EOPNOTSUPP; /* disabled wait */
 	}
 
-	if (gi->origin &&
+	if (READ_ONCE(gi->origin) &&
 	    (gisa_get_ipm_or_restore_iam(gi) &
 	     vcpu->arch.sie_block->gcr[6] >> 24))
 		return 0;
@@ -1712,25 +1718,23 @@ static struct kvm_s390_interrupt_info *get_top_io_int(struct kvm *kvm,
 	return inti;
 }
 
-static int get_top_gisa_isc(struct kvm *kvm, u64 isc_mask, u32 schid)
+static int get_top_gisa_isc(struct kvm *kvm, struct kvm_s390_gisa *origin, u64 isc_mask, u32 schid)
 {
-	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	unsigned long active_mask;
 	int isc;
 
 	if (schid)
-		goto out;
-	if (!gi->origin)
-		goto out;
+		return -EINVAL;
+	if (!origin)
+		return -EINVAL;
 
-	active_mask = (isc_mask & gisa_get_ipm(gi->origin) << 24) << 32;
+	active_mask = (isc_mask & (unsigned long)gisa_get_ipm(origin) << 24) << 32;
 	while (active_mask) {
 		isc = __fls(active_mask) ^ (BITS_PER_LONG - 1);
-		if (gisa_tac_ipm_gisc(gi->origin, isc))
+		if (gisa_tac_ipm_gisc(origin, isc))
 			return isc;
 		clear_bit_inv(isc, &active_mask);
 	}
-out:
 	return -EINVAL;
 }
 
@@ -1751,11 +1755,13 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti, *tmp_inti;
+	struct kvm_s390_gisa *origin;
 	int isc;
 
+	origin = READ_ONCE(gi->origin);
 	inti = get_top_io_int(kvm, isc_mask, schid);
 
-	isc = get_top_gisa_isc(kvm, isc_mask, schid);
+	isc = get_top_gisa_isc(kvm, origin, isc_mask, schid);
 	if (isc < 0)
 		/* no AI in GISA */
 		goto out;
@@ -1767,7 +1773,7 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 	/* both types of interrupts present */
 	if (int_word_to_isc(inti->io.io_int_word) <= isc) {
 		/* classical IO int with higher priority */
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		goto out;
 	}
 gisa_out:
@@ -1787,12 +1793,12 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 			 * interrupt entirely.
 			 */
 			kfree(tmp_inti);
-			gisa_set_ipm_gisc(gi->origin, isc);
+			gisa_set_ipm_gisc(origin, isc);
 			goto out;
 		}
 		inti = tmp_inti;
 	} else
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 out:
 	return inti;
 }
@@ -1889,6 +1895,7 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct list_head *list;
 	int isc;
 	unsigned long flags;
@@ -1902,9 +1909,10 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 	 * This is ok as the code will pick interrupts from both "lists"
 	 * for delivery.
 	 */
-	if (gi->origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
 		VM_EVENT(kvm, 4, "%s isc %1u", "inject: I/O (AI/gisa)", isc);
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		kfree(inti);
 		return 0;
 	}
@@ -2314,6 +2322,7 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_irq *buf;
 	struct kvm_s390_irq *irq;
 	int max_irqs;
@@ -2336,14 +2345,15 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 
 	max_irqs = len / sizeof(struct kvm_s390_irq);
 
-	if (gi->origin && gisa_get_ipm(gi->origin)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_get_ipm(origin)) {
 		for (i = 0; i <= MAX_ISC; i++) {
 			if (n == max_irqs) {
 				/* signal userspace to try again */
 				ret = -ENOMEM;
 				goto out_nolock;
 			}
-			if (gisa_test_ipm_gisc(gi->origin, i)) {
+			if (gisa_test_ipm_gisc(origin, i)) {
 				irq = (struct kvm_s390_irq *) &buf[n];
 				irq->type = KVM_S390_INT_IO(1, 0, 0, 0);
 				irq->u.io.io_int_word = isc_to_int_word(i);
@@ -3581,7 +3591,7 @@ void kvm_s390_gisa_destroy(struct kvm *kvm)
 	if (gisa_set_iam(gi->origin, gi->alert.mask))
 		process_gib_alert_list();
 	hrtimer_cancel(&gi->timer);
-	gi->origin = NULL;
+	WRITE_ONCE(gi->origin, NULL);
 	VM_EVENT(kvm, 3, "gisa 0x%p destroyed", gisa);
 }
 
-- 
2.56.1

