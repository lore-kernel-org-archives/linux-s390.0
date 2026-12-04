Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402268;
	b=S+jrOrNcBY3yrCxZPuLA8esPHsz8UtNcDlQM/HOt0H2emcbhxZCqUgXLlVWzhEPJs5IB
	 kWT8e2Wn25wx5IjCP+3fBRxI+VQ5QxShzq4AKNQ7py/biea8rq1F174iNzDxqXYqjn3VA
	 nhsnzSjrv2SadawQaKPXp0mY4endREbTjmMCvZiuwcHdpA3XuPnqURh/P8XjOhT+2LdeR
	 kZc9CoE1fhneuhPycmpWRxfa2H22NuD36oZy39OwdWHZI8stIHwm9qCz8E50DsrV4WIEv
	 fihQX9nYRe1OCWv4Czjirc7DJPSUaMZFoxmfXDXCALG40v+CZhaJL50Dkzpy/9OX+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ahcq0aT8msYXA9im/kVuHRWJt+0MLJZmVizH+/iYoIw=;
	b=RcEfXwYkQNjwzMmlvOVcvX9/8usSCRTPCxUBwPoJ/+RIptEu5IFMz5en9eWCEWz1AM7i
	 ZHbHMxV3jOabC+X6r3DRU6Q798lIa7AH7eSFaZ24P4iqsDvL1rtwC6Vup/DH6gI7XJh7J
	 KeJR0JBnDcm9WG9EGKrjnYKeKB0lCUAdNDvQB9GbejhCun8TDizSrD684TbSn7KzDfUAX
	 bdJTj4QeBjKTmqnyEfwA8X/3GkYBv/CYEaaOybGxrsLfAhIU0HRyO4WsuL21fyG/6I3kp
	 nZcDSzDvEk0KOjMEDXr08M2nXoBXPR/V6rL8Ekqr5AoNfdZvjOE13ntKKiJZJXm5wvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PXi65la3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E099606A322;
	Fri,  4 Dec 2026 16:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E099606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PXi65la3
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYUmU742693;
	Fri, 4 Dec 2026 16:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ahcq0aT8msYXA9im/
	kVuHRWJt+0MLJZmVizH+/iYoIw=; b=PXi65la3hCeNlA4aZhC94nZnnHsVMr6YD
	COx7krwHuKNMiSt9Km0R8KgZAk/MLe8tYDGZs7p5SlS2Uu6ke3eWzORQA+IUE/KW
	B5W5vkphKDHqHlspS9JBHi30pXTjES5GM0QsWagODlJgxTI4FwqFEEpjqWUcwc0T
	t7s4UWOwf2goh+dBQ4/w/PdVMJdpy4OYZPnQOSEik3bnoSXUgUspcGV6Wg1lWQyB
	+lNGTnTpSuNh2JiYCGu9U364McUq1+IxfO7ZvaPKiYD8NSz0hwkDaBONsbzQUfdf
	lNhGWaZZJ9EH/+N7F1TeCG8QXFt/lR/acIx30Ji4Uu9ymK+w/DU/Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgctu1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYN7w2283376;
	Fri, 4 Dec 2026 16:37:42 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9dsuq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:42 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GbepX26083898
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:40 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C2CAC5805D;
	Fri,  4 Dec 2026 16:37:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A0F015805A;
	Fri,  4 Dec 2026 16:37:38 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:38 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 1/5] KVM: s390: Only allocate page table when cmma is enabled
Date: Fri,  4 Dec 2026 17:37:31 +0100
Message-ID: <20261204163735.237528-2-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204163735.237528-1-imbrenda@linux.ibm.com>
References: <20261204163735.237528-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: vgMAmdQ4XS4e7CTxCiVNONnOHFpVfr4P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX2fRrIhy5Y1T0
 oMr4ziQaBknIrnhep9SjFpjSIvgXGYjvllImZgfoFBvKmPofAF3bfo3ThK/T4VDJnnSQy6zp+rc
 O6YCKW/4MzkIyDaUrKdCMy0Mq0GRX/FqmDIpEUzOlEJ7OYA9xbYXprSnLLdx7n2OEizT6DKYz1R
 jsfT2eHEtPHxGSsGPIvaeFR7iIBjjHzwmNLvScu0KHRHt6/dOYrtUeHQ66uiSX0Jy/EJS3jspHC
 lkVPXSx5ZQkP3k1+cWbjvJ5FPm4LD1JWyDkbS+qbHAER/cDxOESG6yhgH26KCDMEbp0NTA6IvcC
 jSPo2OTRjw3Wc4UomnBEmY6IRAOAyErNvmHuQ4YxDNR7oQjyZ7Szbwp3ViG9X1A3hx/h/pW0Gby
 sUI1pxQeWOrs0DYWo9AKRYsThp5/PCw9avFCtrtweCHq+h7ZRufNxojhCzV4erlWWT40OlX9VS3
 3OtkULQBPPOMO9gcy4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX16/+m/ue1xuD
 YTVh6ByUijRMkOO+R38JClVBW8j9zklaa9OJ3MymqBbXYMcDU2foM05y4JU5sespKrqXXjgcOPa
 mHsiOOeymoUVRd++o+k34PNiT6ST3I4=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12ec57 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=BMHoB0EWV-e_n5Xuo64A:9
X-Proofpoint-GUID: vgMAmdQ4XS4e7CTxCiVNONnOHFpVfr4P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040066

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
 arch/s390/kvm/gmap/faultin.c | 21 +++++++++++++++++++--
 arch/s390/kvm/s390/s390.c    |  1 +
 3 files changed, 21 insertions(+), 2 deletions(-)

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
index 2e93bd563d5c..8d0e86943b23 100644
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
@@ -67,6 +69,21 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 		mc = local_mc;
 	}
 
+	/*
+	 * For guest-originated faults when CMMA is active, if no leaf
+	 * tables were present, allocate the page table only, do not also
+	 * fault-in the memory.
+	 */
+	if (cmm_first_fault) {
+		scoped_guard(read_lock, &kvm->mmu_lock) {
+			rc = dat_entry_walk(mc, f->gfn, kvm->arch.gmap->asce, DAT_WALK_ALLOC,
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

