Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663396;
	b=1f9nKs78FrrsHB9FNH28b0aHpuqVF9KYQZ4jWjr1Ldyv4K770UjVZsrElcXZ/LC+UG+w
	 W5uTDfi/NK5SGnep7aTWpfcevN48rAK0cKFBPvloprntgMGQOsFyKwB1N7EKX0UN5ULBb
	 1Z6HsBVaYXKRE+udXBWFCSh0hdipFmyCnaM3LD0IfS7pFpJ11pUdjgeGIvqydPUg1gFka
	 bxCl65/LZx5+mKbv8TbZy8FsT6Kob3r/7KDiHLqv8x1bIEWqxaHXmqdh9Vj2NtjE8oLXY
	 jGvMpEUrFosCPBurVeQbvQJ1JBRMlY1pUUxmJdEsGVEAmStR2mKlxC3kB8iLp7txJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2nRXFcBPqch8rJkLNPMIqV8217U9QoY4LmCdGN3+Ea0=;
	b=XPFgOSux3VVip40V7Fm0gnxIJ9jAMqEC5eLg1HZ3owuVVD/ymckD6mG5oAMotC0DtKmV
	 5cZ3kpn07615YaNyszEAzuN9Wl4uuYS0DEnro/RHJGfA8E0ozUqTBnjyBBTdngrOHTDhG
	 5CGpT77pid0n1p+q/Qm1al/7i3HXtz/hiruzI+phpiLEYLr5lEpLv15OI7RkdWUXTKLYy
	 KBLRqYJqxdJnWqqJD1RZEaZExCi8Pchwpxd1GmDYGsf6CkVqeSd43G87Q2lDA418v02iE
	 g3Lo2r6jZOECyTMt8Pm2yNwUr2DUqKNJyQ6FWEu/bO6Mrv7QjBvd1/iVG3YkhmCQvhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VfauShfw;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEEB606A31D;
	Mon,  7 Dec 2026 17:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VfauShfw
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUdAc1012968;
	Mon, 7 Dec 2026 17:09:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=2nRXFcBPqch8rJkLN
	PMIqV8217U9QoY4LmCdGN3+Ea0=; b=VfauShfwgbnueh80GdRze2h2OE9BFza/k
	m12fN2RG9ExTmYTnG5e0oEsX3ndq+hI2sY4KMjSWTFmN8qsTjNGRaXxaEUxYq2YG
	ZJGnXTrwXa4tsMmEhpT1HpS+Y8u/4mUrKW18c5ytLQb9Ozx/vMQwrGX54w2zfpYT
	SskOmLcSBWjdVRVtwnY7TzG4ycWUg9uDxInhqfFRuS27w5ZUj7VN1c4KpqnZ8YXU
	1d4YNSvkjsmbOVf6P9hluPInoEcVPbZxxigORMJUAyc1f+m9SNsItEzFllI1KoHq
	6bdvhopCGrkP8pLRRuvtGLRaOefgfC8sk44qvXiaVFTDHJe/idyFA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qj0js-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYKBj3880277;
	Mon, 7 Dec 2026 17:09:53 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh62se-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7H9pEj59638222
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:09:51 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4337B58059;
	Mon,  7 Dec 2026 17:09:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B1F158058;
	Mon,  7 Dec 2026 17:09:49 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:49 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 1/5] KVM: s390: Only allocate page table when cmma is enabled
Date: Mon,  7 Dec 2026 18:09:42 +0100
Message-ID: <20261207170946.56593-2-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170946.56593-1-imbrenda@linux.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: 3x2V2wQ_2hMBcZc2qDJhwDQC6p-8H0VS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX99Jqn1TzZEvY
 7bCg+Ts4TKKhpd469W/CcYu8aYz6W1FVi01XJp5R131JxLonQ33/sOOx6l3pk577WKK45jCBfXG
 8Hu8NUwyb57aEbGPNX2WVOcjV0AARlr0PC4Pp4biXZrvVOvArFIjB/KGaB5T00Z1uucFYR5tdb6
 lxq+/KS06oyozYcT7Xy9HFTJ5uXwvYu8wYT/uGx3hqtT+pJxx7xax6kr6GveQHHqqqY1epymVhB
 wIndx78558ZaYNtkkS7JUcpokF5E8q/HgyIbQADGrWaV7MnFs7hg0s0SKjEi7REDo07CpofIBNt
 s2BYIZh5oPpJ6DcqzrvG5MHSz/tAIH8oMFbvarVBMqQdJsiwnrZmduVsZm+WQJ6DbRWJkEHun7f
 lM/hxGHuedjNgjrYg3PRWSIV47WDCB5iUW8eKVUC7n4bZ/YwUqi+23xNFTbADAvKj3WATAIiBNX
 e69HVQ4ajAsSX/0Ai0A==
X-Proofpoint-ORIG-GUID: 3x2V2wQ_2hMBcZc2qDJhwDQC6p-8H0VS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXyOwQVsKziUtZ
 Li5mDwOhCcO9Or2ucK5PIcOUoS5WdrtPz4tSVhnnPI+hRo4VhE6QTw2rB/rLQkEeV5tFYeihUFr
 UnxHmKe8J3a86EggkSDFWZHi4dKH7Sw=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16e862 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=BMHoB0EWV-e_n5Xuo64A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

When a guest-originated page fault happens, if CMMA is enabled, and if
the fault looks like it is the first fault in the segment, allocate
only the page table, and do not attempt to also actually fault-in the
memory. Whether the fault is the first one is determined by checking
that the gmap tables have neither page tables nor large pages for the
faulting address.

For a CMMA-enabled guest, the first fault in a segment is almost surely
caused by the guest running ESSA. Once the page table is in place, even
if all the entries within are not present, ESSA will not cause any
further page faults.

If the origin of the fault was not ESSA, a new DAT fault will occur
immediately, which will then go through the normal path (since the ptes
are now reachable) and actually fault-in the memory.

Without this fix, ESSA will cause a fault on the first page of each
segment (1M block). If userspace is backing the guest with huge pages
(hugetlbfs or THP), the page fault will be resolved by faulting in the
whole huge page. The result is that, at guest startup, the whole guest
memory is faulted in, since the guest will usually mark all of its
memory at boot using ESSA.

With this fix, no extra guest memory is allocated. This will also
prevent the first page in each segment from being faulted in, regardless
of hugepages.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.h     |  1 +
 arch/s390/kvm/gmap/faultin.c | 27 +++++++++++++++++++++++++--
 arch/s390/kvm/s390/s390.c    |  1 +
 3 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
index 79efc56710b7..d273956b3eb7 100644
--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -522,6 +522,7 @@ struct guest_fault {
 	bool attempt_pfault;	/* Attempt a pfault first */
 	bool valid;		/* This entry contains valid data */
 	bool crste_region3;     /* Whether crstep refers to a region3 entry */
+	bool guest_originated;	/* Fault event actually generated by guest operation */
 	void (*callback)(struct guest_fault *f);
 	void *priv;
 };
diff --git a/arch/s390/kvm/gmap/faultin.c b/arch/s390/kvm/gmap/faultin.c
index 2e93bd563d5c..df8ae9f0a9be 100644
--- a/arch/s390/kvm/gmap/faultin.c
+++ b/arch/s390/kvm/gmap/faultin.c
@@ -42,8 +42,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 	struct kvm_s390_mmu_cache *mc = NULL;
 	struct kvm_memory_slot *slot;
 	unsigned long inv_seq;
-	int rc = -EAGAIN;
-	int foll;
+	bool cmm_first_fault;
+	int foll, rc;
 
 	foll = f->write_attempt ? FOLL_WRITE : 0;
 	foll |= f->attempt_pfault ? FOLL_NOWAIT : 0;
@@ -58,6 +58,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 	scoped_guard(read_lock, &kvm->mmu_lock) {
 		if (gmap_try_fixup_minor(kvm->arch.gmap, f) == 0)
 			return 0;
+		cmm_first_fault = uses_cmm(kvm->arch.gmap) && f->guest_originated && !f->ptep &&
+				  f->crstep && crste_none(READ_ONCE(*f->crstep));
 	}
 
 	if (!mc) {
@@ -67,6 +69,27 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 		mc = local_mc;
 	}
 
+	/*
+	 * For guest-originated faults when CMMA is active, if no leaf
+	 * tables were present, allocate the page table only, do not also
+	 * fault-in the memory.
+	 */
+	if (cmm_first_fault) {
+		int flags = DAT_WALK_ALLOC;
+
+		rc = kvm_s390_mmu_cache_topup(mc);
+		if (rc)
+			return rc;
+		scoped_guard(read_lock, &kvm->mmu_lock) {
+			flags |= uses_skeys(kvm->arch.gmap) ? DAT_WALK_USES_SKEYS : 0;
+			rc = dat_entry_walk(mc, f->gfn, kvm->arch.gmap->asce, flags,
+					    TABLE_TYPE_PAGE_TABLE, &f->crstep, &f->ptep);
+			if (!rc)
+				return 0;
+		}
+	}
+
+	rc = -EAGAIN;
 	while (rc == -EAGAIN) {
 		f->valid = false;
 		inv_seq = kvm->mmu_invalidate_seq;
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 09c43770296d..dcb4446301a2 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4614,6 +4614,7 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
 	struct guest_fault f = {
 		.write_attempt = wr,
 		.attempt_pfault = pfault_enabled(vcpu->arch.gmap),
+		.guest_originated = true,
 	};
 	int rc;
 
-- 
2.56.1

