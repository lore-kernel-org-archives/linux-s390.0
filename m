Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348431;
	b=ObWmHtef7fQLJpXgp/Hst3F3FaJXCDlIuE/nYHLZqS4ELm9NDaGWcWyGQ/l3xjDX2juq
	 SIRMhiIDA0/Smf5wPemV74mQoo5d7496CTPI3xaZEyeZijaghYtCZOQwLwSnbNoMGxisx
	 gmmAELzhL+CPRnxKuZ2sMCv/Da6hjYdHa1qthD29mjeU3aeLZZecC+nRPet1mG64RikHL
	 3cLYfRjWiB9vrXqWn+LSMM3+sK75qjU3jQd4/P+gBk5pVYjDiUg1qwAwJ3vpjsWxVB6ie
	 wNn7y3Q3pIOuEICDN4Mqc2pC+v9otFSlvhEQ/ZD4eZQ4inVMok3MdkgdsChZHkYDAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IaJkn7gDAHm02bpueoRlJWsh3k1heOkPpscrXbqQ7aM=;
	b=dHD/9Xa1kxV6Dl5UuoxhBiVPXldWraoIVj6wCOhAlyRAzhlTIjhgYBkHQV2X62acM4I0
	 AqSwReoErGmFrhVSOJywsHGRExLrJVNInCQw4T/O9Ta98I4/orgxZ16kwhpUj5W4fD7D2
	 H/OsAqqtg7j/LpGEL3lr2vWheVNstLTiWVConsGH2+7i7+6ZCH4v2W/bGGMkpyRjXsHhq
	 Ax3APipyYSFeMLNVkxHVZ+S42N7vgkejvOGa1BlDM5Xvc74X2NeEwN6mwG/nFUpGHRt7z
	 3nNZOpFB3aYsSVoHx14TljOkLQfTejHQNn5ePp6BCmPHSAQ7KFjjpZlDNQ3+2UHYaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fHVAHWzF;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434D2606A31D;
	Tue, 15 Dec 2026 15:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fHVAHWzF
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0HFW604907;
	Tue, 15 Dec 2026 15:27:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=IaJkn7gDAHm02bpue
	oRlJWsh3k1heOkPpscrXbqQ7aM=; b=fHVAHWzFpA8NbIhVhzbf9RLuYA+GtC7kL
	oGcB8fVP/7taeWOYi78gAXEE6JHZGWrg/9nKOSon5kmEl/uG2tCNazdudyLWCtH7
	4njNwA4QqqjSJsvkGYXe4DayFuAZy/iGxIFEBw9dBXWgLsHxPA/00t939mdVh1W2
	Fjg9nxuPgiMpqy/ivBFXgQJp27pqP/BoreElwioQGdnPW/oZyFY70FTQ847Cnuvt
	Z3ybL6Iv0ieEAD2jWm9AnYjSSiLtKVJCjk0VG27ii+wHm90wAWL0cIdHu+mluQFj
	BoOlT9jPSRyQScM3NSXFuxvlx3AhYC3EOEQDJjVWNFOZUMmQ2qS0A==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw8689-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:01 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4ieA3615508;
	Tue, 15 Dec 2026 15:27:00 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h1xe3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:00 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFQxRh34865778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:26:59 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F42F58050;
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 65DEB58045;
	Tue, 15 Dec 2026 15:26:58 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:26:58 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 02/10] KVM: s390: Only allocate page table when cmma is enabled
Date: Tue, 15 Dec 2026 16:21:41 +0100
Message-ID: <20261215152630.555303-3-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b215c45 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=BMHoB0EWV-e_n5Xuo64A:9
X-Proofpoint-ORIG-GUID: G_F5AD1Lg1MwcJwtc3WICmNerIrriXUl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXx8Zf14f7D20Z
 Ygw2mMPhRrMqshEgWutTRAPoGOY21jf09H5VOPlJFxN656UcO+sZMOFAFVNo/D8OpIoFeX6iy7+
 frx/BYpQG+KVpYW0615NH4IvDJy2In8=
X-Proofpoint-GUID: G_F5AD1Lg1MwcJwtc3WICmNerIrriXUl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX3uB4RNNQlQM6
 /9D708Wn1OiTsLBh5FCwEGKPjyfUncE2ycTLVnspAjMErMY8gOcELQK9PeIqBwKfQD2xAmtlez+
 aC98geacnUkYJJa54SN3TKlnFIJ7tcNJuoRVTDZdx2RPmOEWNQ2hsdbVWXJaE/QSnNJNVaRBphw
 YCvtKm6fGndcNHcDl6jXzjVTWBNtjbqsyXnbZw1a+ibZbICHnLYwMpTrCJGO2apjATC6c/u7n0Y
 cBpMYwwV1QQu0oMTE8YUpu9HxakJ02vPq6WFJhTPlgyb9jMk2l5JHdn2tnrPMyZCiPyqSTK7ZVe
 nqpDKzKl3TJ5MVSzau68vZ8QiSnjk0Xa7Qgzt61zNxmkdVSNLv52cc4f4Fq7CXNdXZW/tuHR7pE
 XYXBZMr/IYLBgJmItHadn8LuQK9XmYDYErEXyfcmCxhrtklBt258/hMQTsY30rbKXwWlR96kozh
 geoZ9QFwbtD+uXFqpag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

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
Acked-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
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
index c45e5cbb1f08..e9ddaed915d6 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4621,6 +4621,7 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
 	struct guest_fault f = {
 		.write_attempt = wr,
 		.attempt_pfault = pfault_enabled(vcpu->arch.gmap),
+		.guest_originated = true,
 	};
 	int rc;
 
-- 
2.56.1

