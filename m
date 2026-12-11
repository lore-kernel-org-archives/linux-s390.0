Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998771;
	b=aNR2wRk+okvkSV6WYVTMP6Ge5GOEgukM7O7OfuTL9UO9sdhVZmtSZ/OJF8crjAHxbJrA
	 GajvYL/zFyCiZ7sq7MEctjR2rHsfMFmg3T9AmXr9msH7y2qyftZtlLYJpqEWGqVLLCOJo
	 3tUM1vgnZ4bCdJ43Zah2WW0hD1egXv6an2JwdRnGxLNnrq3+/QUpKEgg/rDf8TuoMkgIP
	 xSHdl7xn0+j1+Idnt9kEQaRxCZ+QqtYrOfNsbzGvFgay8zzTiW/lx0Cn0wPN3QShDgRq6
	 3/ULTmvexAIMFNyc2tm/q0lYFFwNblbETPi9fqkGRmpz1hIY7x71WK9JNxQHzlazgTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KRheIThxw+Z/XZqMAhwgBbJsz6qzzB6GCTb8L/hACAk=;
	b=WVWpROgO444RccmE8tc0ZsPNuxUxfEGMcQBzV7PbliPgYa7OnHiYfAj997oGcaEB/UCf
	 HPotO1EhM2KgPtJfqB+LwZqwNRfzQt3uPsk0mI4x7flZJrD/6t4+1LiosQsfAmHU7kI6x
	 yYU0Ue91B01sTOeisoIj9WPhSmyebcnrQknAp95fyBraT0bWQJHNBMh1ehmi/0L2RD5r0
	 0/xCTXTQjgBdbl27uQyo4YqvfABtktsj5wZE79LVX/woo1tMfvTkCGGZZZPNC+4fJTXYf
	 p+BT04qLrw/RmlP7qUAAcg8e7pWdxvTWbvuRucLWG4WlMewQEMJ66JPTJ2gKf+FSRTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="s/db888f";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99590606A327;
	Fri, 11 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99590606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s/db888f
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90LNg3856711;
	Fri, 11 Dec 2026 14:19:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=KRheIThxw+Z/XZqMA
	hwgBbJsz6qzzB6GCTb8L/hACAk=; b=s/db888fq2IND2q4QBwvAYsgi3JRQBeJT
	zcdkq+wBvhssRMsBqRjlcvarilWcj4WfR4roDaWiKfGAnTnCnJV+mU9//lIFmYnq
	25dyz+oG0q8VM5k7PpiGESCPTBw5B8V/Cm6YBV3FDNNeUfEWEHX3ocn7L5Sdw5lJ
	FJAhhydPl/uaKe8JwaB9+KX5/ubQLt9U84J27cOF3JUMweIQe6lTJj1iO/M3NBEw
	O3dQ326SZpY/Q6TS7BibF5ykshcBAxydfMjuakxwbWnR1MyHp70HemnklCLtR+jS
	NxBBKzjuFWWm6odLFOVCGB4HLOEQNStox4ReEFHuBwJEZojBgWW0A==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy843b2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:27 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBE1VEL268257;
	Fri, 11 Dec 2026 14:19:27 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhed0ww-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:26 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJPP113369892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:25 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 749745805D;
	Fri, 11 Dec 2026 14:19:25 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3559E5805A;
	Fri, 11 Dec 2026 14:19:23 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 4/6] KVM: s390: Fix NULL ptr dereferences in case of gisa race
Date: Fri, 11 Dec 2026 15:19:09 +0100
Message-ID: <20261211141911.286908-5-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXx6S2QY2YiH6f
 qxOvwrjf5776sbO6NweSjgXMRGTs4hd+By9seARgxml490hOdVCgAuQb2lgHzSeFvK7MU+l681J
 GpQzsEifGeEC/xdSXYcv7nHH5tYqzHWPQQacoJ4OvVYEdqu3Kcw3o9koXQo9TWqJJLQLWgUcT/8
 eJLm34vGKYYuDi8QV/16dQjwlNvyjccYPEcgAvACJFG8amHZAKaCTHwUOQSZn3GJcE/VU7TO02+
 op1jyB5jfiZXud/An0eXnQskh4/QEUEsW/47tpMR5QeOmod+lv8lzMSasdut4fiODywyr2u1c3x
 Ew+maW60LRyrB1lc01GzQV/zaSU57Qs7OpsAmLY4adWh1pwI8nkDtTyNHrYPKwuBAsFjMEXcwBt
 Jtt1SS0U+0roPNkMg3+K+IUlrOucARQe7y4HSQhGZkyvcJBu+Bx/2MVWcdEJhAN3XZkvtaUERkm
 7XxqyN/DQzHPPui9mUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX/bFNiz+BXpVu
 vl/wpJVMkBgJrdgod2ZERbwdOSH90WB/S1bZIFxSCcnbESJ2espHuZ+Szzuu/OOibaYXtzKStDz
 O4Pjob1XiA0zDRld/vYj7KNei3LUzmY=
X-Proofpoint-GUID: d74_2iq5qmzmdY34DRZQllZSwivZ6NwK
X-Proofpoint-ORIG-GUID: d74_2iq5qmzmdY34DRZQllZSwivZ6NwK
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c066f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=YX-YepOq3LSgFeKYXscA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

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
index 8612d2e96205..a88103aba6bf 100644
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
+static int get_top_gisa_isc(struct kvm_s390_gisa *origin, u64 isc_mask, u32 schid)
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
+	isc = get_top_gisa_isc(origin, isc_mask, schid);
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

