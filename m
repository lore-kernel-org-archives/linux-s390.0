Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348434;
	b=hQ8YBXxzJyLOPGkbrErm7EtdFQScgZ5IoMT09aIvq3ecJqTMPJcC7NcZaYPzV7AnI1+A
	 9fFAlsDiK4rpOLKJLB47j8qgnouT+5ew50JLRBLdqfFC/FhrrKfM0ReyB+DIVoYWJx/pY
	 batpxM0051EfZs5TMAU1DNAfgFr5Dj31t5AIBqakHMo/sD1YOpZHQuBXh6uohgWesaIx+
	 9qYvckTsY6nr5bknyje2WfpIb926AQxnwWs5d45prvOFG3RP+DX5lR7A9TFFM7ghwM4Qs
	 sWlZgSCUBj/ErAtqd0ZEf5HnXOA5W0KScg43UekwQeMLgzxhm3PzuNzVSBzqya6ugJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v2noo8udxqDnHMagyNtS5MZuHizotroZ3QgScN/+nps=;
	b=XGfV6nJYaOj/lWYg4e9aEnZubB0k7xJ5ShgD2kET7uDrIUhSzvH2Ph1Tu/+yDsrA/YkB
	 noRFZz3XI0HfbvLdrEWaNqmONrfwBb+rxouo6uTFvJ66Fv6xLad5gfPye6yJJ24dNYfS1
	 l4dVpK9gyLvvelUKATTA4DvUyNZALmdUlnhPR/cUtnVRjFyatpql6wLCii+bgbkDwgkvN
	 6XNDBzFSMVYVAixRCaKYzH42WigBFTGG44iQrnWlE20Iqh8CXuAE2+5/YuB3M5JgFIbpz
	 9wirB7MjbRa9KSWqppnHca/iDWEUKDPgpvvPYC1/Xc5LowTq2uQW/s9PXzSenGlKfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HWYTi0f+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03758606A329;
	Tue, 15 Dec 2026 15:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03758606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HWYTi0f+
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0Jiw747347;
	Tue, 15 Dec 2026 15:27:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=v2noo8udxqDnHMagy
	NtS5MZuHizotroZ3QgScN/+nps=; b=HWYTi0f+iTRZqGz4CYIePuDDklyaUcr1k
	WHhs0y90bMjihxPoBDFA4mWEV5L2EXZHA0zBZOAtpNPJVhQG0htWQxxPqbvi8JnP
	K64bcza90KSc58fUJfWYLe4m0bfqOpBJzSQFaYx5zDD999aVpXIPPqku/ZwZAEAF
	2OrWTai8nNIlzbi/aRxScKoCq5mp56MArFB922qhwf2IfyxTRiNdvBFzzy/tva0y
	O5zU42luUctGB4hjEJu5hc2YlU8ABvr8IwIxckt0vHw1qSnwjWqh4bcSXXt3mXaO
	GB1XWPDCuvouviSYXbHxaydv7s6Ihw19mt3B397K3vo1BqzL72H3g==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpmnuj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:10 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4agD2389312;
	Tue, 15 Dec 2026 15:27:09 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt8wh3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:09 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR7ii22938310
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:08 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B685658054;
	Tue, 15 Dec 2026 15:27:07 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACC7D58052;
	Tue, 15 Dec 2026 15:27:06 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:06 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 09/10] KVM: s390: Fix NULL ptr dereferences in case of gisa race
Date: Tue, 15 Dec 2026 16:21:48 +0100
Message-ID: <20261215152630.555303-10-frankja@linux.ibm.com>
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
X-Proofpoint-GUID: XSP_bVaBzUHbv_XGYstqPrLw21i4-fdK
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b215c4e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=YX-YepOq3LSgFeKYXscA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzamFGBLyV7Zc
 XjAvwBNuhd/7vkncwqt33aHOzI0Qg042FdpxL5pVxCZwN6Y00oUIwt3QC8m63NOhLsBZp2czavy
 X8ThVDe0lmG4gwrwKYqx925pIpvEqc0=
X-Proofpoint-ORIG-GUID: XSP_bVaBzUHbv_XGYstqPrLw21i4-fdK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX92NR6+RWl3hs
 CGZltNtQKSlUN8RPYhCZ5QAbUfo4ida3+4WiFQ1vps0Ek/SJp6jZFOEdZXMJsoi62g7BH8pthTj
 3l6PfjZvqfKGUvth5A0cDk1bq1XXWL9qUUtWYyHdanlJb9b5Nn89JdJmwnbYVWShAnTIRpgzToV
 IfglfvhYJdx7QR7O9CZaMAx5nmYlr/VCmrWsWKOiySAe8Vmj+d3OqQNMDYpIeJXqoLUHKkRWVh1
 OyMKgbzOHjg9J9qpkpjxVON+WEwitywjyZdg39zcG9bVOgWwUcHg5vC8RjdNS3XuZKPAur99NAp
 PtKUFnfOlvnnCdl+9LnWTH5OJ1HzkTayFuKDTFpH1Vfc1E0TMi5ZopnyuT4ZwIGyuIpvWUNxo9Q
 +QacaAJojOStxYi1PijJbi9p4hmhXE1qr0saognPnhIK1YkoHdOE4nRGNLAyZ6tSWDqwJApskzG
 G1/h0ZdrQOHwgrdEFRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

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
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/s390/interrupt.c | 52 ++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 9b3c9a844362..05e895798f4e 100644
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
@@ -2328,6 +2336,7 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_irq *buf;
 	struct kvm_s390_irq *irq;
 	int max_irqs;
@@ -2350,14 +2359,15 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 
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
@@ -3595,7 +3605,7 @@ void kvm_s390_gisa_destroy(struct kvm *kvm)
 	if (gisa_set_iam(gi->origin, gi->alert.mask))
 		process_gib_alert_list();
 	hrtimer_cancel(&gi->timer);
-	gi->origin = NULL;
+	WRITE_ONCE(gi->origin, NULL);
 	VM_EVENT(kvm, 3, "gisa 0x%p destroyed", gisa);
 }
 
-- 
2.56.1

