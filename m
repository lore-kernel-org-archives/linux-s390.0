Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314538;
	b=bows7zHKlTMiIs4k4ac0/1WdCwIZBWMR/3JTH0+6MigTJloJsvq2OBBTngS+nmTYS96t
	 nO071CQCJILF6rCw0OttYfyi2Ftfkjv9zw2DJe3bx6B93IFLvdSqElZLk1pHpoy/VF2k3
	 eG+jOlBtitOX+RS0t7lziNyPGJStbr/xmOyr5wyW/1SJol8EhzALR9biBAKL/j1KoXncE
	 kvXNvFriWBUkwsSINcK6tyMfMQC9z6YdzrG3bYojf/LKuabHy+8Dy3HLf+i3jDUejyayQ
	 bORrchBePZltQoIzxyk1UiudsTIT9AY31yd00X0QpseJ74NqP+lzei+MyzelV3f/ZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8PAxY4YKsV0607C4TzZ7WTOisWO+XwdhBfhJ6f1LIGc=;
	b=qJjXbk9p/zZNnZgprJx44iDbf89h0bFVNp3cdy1X5/mQeYxNIY69yodVkBoUpPEuaOPy
	 tH1xIf5Bx5rNvBI5RacO1512XmO1szstFrQIJN6qHpduDD7c2T6ygXM/K0fIsyt4DwDji
	 d1Jcd7OEEqk7mCvmLHuAfVLE/CJzNrpK8R7x0T0ksiWCh1k1TjaMwlb6XH41WFy1dKQBV
	 lSUINSs3JUG7u05gdwldDtvQPzHqwkA33pXBwJmMnQlX9tkClQkSCge/6nwzeRhB4mcCg
	 886Sf4lkvwzx12HDKJ2gbxhw1n9wEaFYKFf3BsvsgaMw/ySsiIKVqiXCnnSmL8UE75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="kU/w4qbI";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8ED606A697;
	Thu,  3 Dec 2026 16:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8ED606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kU/w4qbI
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4cWL2574440;
	Thu, 3 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=8PAxY4YKsV0607C4T
	zZ7WTOisWO+XwdhBfhJ6f1LIGc=; b=kU/w4qbIfI+7VUBUmgyETmEScW9G6Ai+P
	SwKMUNdTDPNkO4CeqPbxOhf9UVYQY1vR4t/vmAZeHQeXQKcSCa8QGoDQqYcwKX3K
	3t+TzKE2StALZmw63PSDhrGbqVHcQucCAdEFsFufytyM8VPTRaxrPJHZaADVK5Us
	bF3Mr2JQHsyrhe1R6Qgz1oVwyXOQpnx8Hw1WG/Ho0UtMPUb0dqz5/k325Sh7qj++
	lRxkVsR4TIYJLbFEccQmy29tsbYKODCrscrgRKpjvIWdAVlYqzhEgyHRxHF6wt/d
	IHfPTfdfPGES6HH9oRG9IvDUPwkoLInQTPjyW3mV9QZjZwkr7/TWA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchyvjp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp1KG3799758;
	Thu, 3 Dec 2026 16:15:33 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq94wu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFTkw49742088
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5AECE2004B;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 38C0D20049;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 12/12] KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved
Date: Thu,  3 Dec 2026 17:15:27 +0100
Message-ID: <20261203161527.188235-13-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX738Nz72MU+BI
 AGXyocTGtle79UXe8mQpN8cpxvl/bNns7HbkG4WkAbnMNDgDW+0TT8Fo1ir1dCfsPIRxRnEfDhW
 RQCo793F9RJucg1qnux07RrWSm8JUVd8h2tCNqLPsbM2yN3Q1udv1sv5IpB8RxYpAOofoy/HX4X
 oGeZbQx1/LOs7hsQY54R8seJ7bQrpO0fk40RoK8eRLAygNRMqcpr+ZrgPY0hXW0aC56QXA9Qknl
 abI1SU4mEN2LyQhXYysRDrwXMDHezq/O24ZIYxL4omAdzSgHVcY6kuQH5IN+Oc9Z3cW/VFUISQZ
 rzoQYvsU6xTg5njJMcaHxTd9PGEuPaZTH+A7KrRuFH5UnTubqjxV6jYiO6fW6fZPSBCM2GLDGFJ
 KHcqceG+UtpOCGTWd//ySijJq66NQGybK2PBKSRdAHIv/uq+ZFXZt4BW/9AuMh9ynC58xTkA24p
 Vsosq9DVzPyuDLeQnWQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=ePVJgtpp52EJgN1FYG4A:9
X-Proofpoint-ORIG-GUID: FRyQV0eGC2lQZcSTbqucIXlDNqdX3FoM
X-Proofpoint-GUID: FRyQV0eGC2lQZcSTbqucIXlDNqdX3FoM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX1Bp54IJoYI0u
 r+LQ+aUwEvg4pKGh4FluE9tAALs8xsGX8PwDI2quKGDvq7RLAJiXrri+Ex+ZsKKfP7JyPjaymcx
 dUMa+6o6p3KitrS4fsQkvgRM6A+Fj9U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

From: Christian Borntraeger <borntraeger@linux.ibm.com>

Shadow gmaps map host frames directly and do not hold references to
them; they rely on vsie unshadow events from the parent gmap to stay
consistent. When a memslot is deleted or moved, dat_delete_slot()
removes the parent entries with the raw exchange helpers, which do not
raise unshadow events, and kvm_arch_flush_shadow_memslot() is empty.

Once userspace unmaps the memory of the old slot, the mmu notifier finds
no memslot and does nothing, the host frames are freed, and existing
shadow gmaps still map them. A nested guest (guest 3) can then read and
write freed host memory.

Remove all shadow gmaps right after the parent entries of the old slot
have been removed, still under kvm->mmu_lock and before the ioctl
returns, so before userspace can unmap the memory. Memslot deletion is
rare; vSIE recreates shadows on demand.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c    | 21 +++++++++++++++++++++
 arch/s390/kvm/gmap/gmap.h    |  1 +
 arch/s390/kvm/gmap/kvm_mmu.c | 10 +++++++++-
 3 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 79eae7e4dac6..505684ebebb3 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -1412,6 +1412,27 @@ static void gmap_unshadow(struct gmap *sg)
 	gmap_put(sg);
 }
 
+/**
+ * gmap_unshadow_all() - Remove all shadow gmaps of a parent gmap.
+ * @parent: The parent gmap.
+ *
+ * Shadow gmaps map host frames directly and do not hold references to them.
+ * Use this when parent gmap entries are removed without raising vsie
+ * unshadow events, e.g. when a memslot is deleted or moved.
+ *
+ * Context: Takes parent->children_lock; kvm->mmu_lock may be held.
+ */
+void gmap_unshadow_all(struct gmap *parent)
+{
+	struct gmap *sg, *next;
+
+	guard(spinlock)(&parent->children_lock);
+	list_for_each_entry_safe(sg, next, &parent->children, list) {
+		if (is_shadow(sg))
+			gmap_unshadow(sg);
+	}
+}
+
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn)
 {
 	struct vsie_rmap *rmap, *rnext, *head;
diff --git a/arch/s390/kvm/gmap/gmap.h b/arch/s390/kvm/gmap/gmap.h
index 8f47f29c89fd..eeb57493a649 100644
--- a/arch/s390/kvm/gmap/gmap.h
+++ b/arch/s390/kvm/gmap/gmap.h
@@ -110,6 +110,7 @@ int gmap_insert_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gfn
 int gmap_protect_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gfn, gfn_t r_gfn,
 		      kvm_pfn_t pfn, int level, bool wr);
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn);
+void gmap_unshadow_all(struct gmap *parent);
 struct gmap *gmap_create_shadow(struct kvm_s390_mmu_cache *mc, struct gmap *gmap,
 				union asce asce, int edat_level);
 void gmap_split_huge_pages(struct gmap *gmap);
diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
index 4e2da60b9859..cea38de7dcb1 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -105,8 +105,16 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 	}
 	scoped_guard(write_lock, &kvm->mmu_lock) {
 		kvm_s390_update_cmma_dirty(kvm, old);
-		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE)
+		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
 			rc = dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npages);
+			/*
+			 * The parent entries were removed without vsie unshadow
+			 * events, and shadow gmaps do not hold references to
+			 * the host frames they map. Drop all shadows before
+			 * userspace can unmap the memory of the old slot.
+			 */
+			gmap_unshadow_all(kvm->arch.gmap);
+		}
 		if (!rc && (change == KVM_MR_MOVE || change == KVM_MR_CREATE))
 			rc = dat_create_slot(mc, kvm->arch.gmap->asce, new->base_gfn, new->npages);
 	}
-- 
2.56.1

