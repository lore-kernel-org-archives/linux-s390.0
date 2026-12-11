Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998774;
	b=VUMIgq3JFtWc+2ZWy7vs/GEiFRY2ZRn5EioAmnfVK6exhfuiNAyM1mXmIpzpUUGWINfF
	 /XER09goCHXEJdyq0mCM2SFgqp9A4pxbsy/GHdmXZbg8rs0PBs5swsdLGopN7qATYKYbo
	 XB894M26O2Pf62j4VmsLNl2LxyK5QtKsx4UI7Kb9ty2DPlHaAqPRv1yK/N9zic70i20tg
	 8EnjRb7d65fOTqWd89IgCZgC9rKSLH7HE9N7ZjIk1DpvAnOS2h2pOTcw25hZ5rid3qlCC
	 a0YmS4yKn0oRULCKBMVbaWOnrpILYhqM076FO7/uE6ao4Ew74CHznefj1G5ArIS1Q/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I89qG1LXkhN08ppR2w73y4k2NROFa5GYUfX0VjYe/3E=;
	b=pXy/Ad1wJFDBb8R1/pX91bP7VjF1cwM+iDRBAsfan30ykctDKH8/6GDbFhZwtRkd1fig
	 l69RVJGNgYrMCI2oMZmPRVKgq761lsolNA3b39D2P7TlSx3TCrg8xxgcsOOkM3qdY0PNX
	 5zfQjGx8+KgSmExAOpo5R/mLINirzpGkg5Hpv3prJUiXbZHYmeksV0smdrS/ZazQ+91Q4
	 JWcftRD8q69Epg5YPy+GypKjnFsiYmizcI0KAYeXw1RyqjvIJbwDq8qgjRYtv4dP0mZAB
	 3ZqDKKHkLBTZq7oxzSkLTmbETBUm41YJXzDlQS2yhk489Cw2sYmN+Z8y9kSBTmcZVtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UgPzfKMU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6579606A32F;
	Fri, 11 Dec 2026 14:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6579606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UgPzfKMU
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90Ofa925960;
	Fri, 11 Dec 2026 14:19:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=I89qG1LXkhN08ppR2
	w73y4k2NROFa5GYUfX0VjYe/3E=; b=UgPzfKMU9+PkSvtXfHgBNMqASyRolW00a
	lhYzLFK1I1GfM+G3iD2eOWx85bp27qnz0gij9t/tjCV2IQWoy5+y3h1bijzzr1Wv
	eMOrVpxhF2Db50JxWKTuQqasDvM90yhJX3B4bsU+Xs9U/BWT0Ndz49I+9OUA9C1D
	m51FFXV5m5UHrSVIPfNGsKDAU0h1hBQJZIP7ahXG+LSBwmt19gkjU/DAL5tO5LGb
	k+Jx7Y56aRtU2D4VcbyKMSDlD7I6XEJP+63DankzRLOmUXJwqDIJGsFFxqMx5hVi
	FGgiuNGlXdAhVUj5NvW4hj9Mw3xpVevYfCb+2aEh3nyXjO+isjydA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uu9sc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:30 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDkZPY268262;
	Fri, 11 Dec 2026 14:19:30 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhed0x3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:30 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEIZnw27656868
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:18:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A041E5805C;
	Fri, 11 Dec 2026 14:19:28 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CAE335806A;
	Fri, 11 Dec 2026 14:19:25 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:25 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 5/6] KVM: s390: Prevent leak in dat_set_asce_limit()
Date: Fri, 11 Dec 2026 15:19:10 +0100
Message-ID: <20261211141911.286908-6-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX1pTR4u2u0MHk
 6oZBGc2HrB3UN5RrnjrQDYaMRLMNMs1cBw4Y2kyZWWNEg7LW//kKp2dLyPYyM0hlQlmxO6qHYi8
 234kNn/nRhNw5g4xV2EVXpgQ3MuCHnWtTZEV3Kdi+ZaB0CrvEQ8zoFI2nRkro+y7s2J5Du+QBIG
 fbqGiX8EhQvecxVeJgoDSfVXHXe5nyhZQ0dLkURy3B7Gmza3xt5/IuQeeQap1ixDisFOo67pH35
 brthkkJJJyCzsNSpTFrhF7zBdK8Bz4nm+tnQaH1DkEKYkdkh7GJ+Mfqc/5URHrj5rQddlxxDmhb
 ivlGX/4N6jcaC9AF1II4Hh5+INpPk2Olq701bFHcjCXzwvktahO26VbqtI64armu5hys7g1MIea
 gMNwTv8QQylBVTz4Dv3Ah4uUpymC4DaHt6Frwg7rRrNaeaJnd8FmeHmBudSbgmcCgoswItMpiQb
 AafTMQ0aidCxPT7G0+Q==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c0673 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=4M4S7eHyrjQ_lpVBuW4A:9 a=vwmv-qQUdbp8eo_L:21
X-Proofpoint-GUID: zYza8SKQxWOvHBsRzghohUmqcEwLjfwb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX35fsO7Nue5UL
 NdTkib9p/6smp9hAEfwYPQsvlPEbKW0DYGdXFtIieywZP/ffLxh9YzLSAPGsZLLo+r5I7w88HWA
 ZNEblXgL7tGxahVFpX8VXtx35IdvFZE=
X-Proofpoint-ORIG-GUID: zYza8SKQxWOvHBsRzghohUmqcEwLjfwb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

When dat_set_asce_limit() is called to shrink the address space, the
first entry will become the new ASCE, and the old highest-level DAT
table is simply freed, meaning that any child tables reachable from
entries other than the first one are leaked.

Creating and then destroying a small memslot will leave behind
lower-level DAT tables; if those tables are outside of the new smaller
address range, they are leaked.

Fix by ensuring that the new top-level table is allocated, detach it
from the old tree, and recursively free the old tree.

Opportunistically simplify the code by removing -ENOMEM handling:
dat_set_asce_limit() cannot fail because the mmu_cache it uses is
guaranteed to be full. Also add comments and documentation.

Fixes: 94fd9b16cc67 ("KVM: s390: KVM page table management functions: lifecycle management")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c  | 58 +++++++++++++++++++++++++++++++--------
 arch/s390/kvm/gmap/gmap.c | 12 ++------
 2 files changed, 49 insertions(+), 21 deletions(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index c3cef509a7dc..9fc5c85eb109 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -102,32 +102,66 @@ void dat_free_level(struct crst_table *table, bool owns_ptes)
 	dat_free_crst(table);
 }
 
+/**
+ * dat_set_asce_limit() - Adjust the number of levels of the DAT tree
+ * @mc: Cache to use to allocate dat tables. Must be full before calling this function.
+ * @asce: pointer to the ASCE of the address space whose number of levels needs to be adjusted
+ * @newtype: table type of the new topmost level, one of TABLE_TYPE_*
+ *
+ * Excessive DAT tables level are removed and freed, missing DAT tables
+ * level are allocated as needed.
+ *
+ * Cannot fail if @mc is full.
+ *
+ * Return:
+ * * 0 in case of success,
+ * * -ENOMEM if running out of memory; only possible if @mc is not full.
+ * Context: must be called holding kvm->mmu_lock in write mode.
+ */
 int dat_set_asce_limit(struct kvm_s390_mmu_cache *mc, union asce *asce, int newtype)
 {
 	struct crst_table *table;
-	union crste crste;
 
-	while (asce->dt > newtype) {
+	if (asce->dt > newtype) {
+		union crste *crstep, *dummy_crstep;
+		union pte *dummy_ptep;
+		int rc;
+
+		/* get current topmost table; will be recursively freed at the end */
 		table = dereference_asce(*asce);
-		crste = table->crstes[0];
-		if (crste.h.fc)
+		/* get the crste pointing to what will become the new topmost table */
+		rc = dat_entry_walk(mc, 0, *asce, DAT_WALK_IGN_HOLES | DAT_WALK_LEAF_ALLOC,
+				    newtype + 1, &crstep, &dummy_ptep);
+		if (rc)
+			return rc;
+		/* if it's a big entry, abort and return success; should not happen */
+		if (crste_leaf(*crstep))
 			return 0;
-		if (!crste.h.i) {
-			asce->rsto = crste.h.fc0.to;
-			dat_free_crst(table);
-		} else {
-			crste.h.tt--;
-			crst_table_init((void *)table, crste.val);
-		}
-		asce->dt--;
+		/* go one level deeper, making sure that crstep points to an allocated table */
+		rc = dat_entry_walk(mc, 0, *asce, DAT_WALK_IGN_HOLES | DAT_WALK_ALLOC,
+				    newtype, &dummy_crstep, &dummy_ptep);
+		if (rc)
+			return rc;
+		/* set the new ASCE to point to the new topmost table */
+		asce->rsto = crstep->h.fc0.to;
+		asce->dt = newtype;
+		/* detach the new topmost table from the old tree */
+		*crstep = _CRSTE_EMPTY(crstep->h.tt);
+		/* recursively free the old tree */
+		dat_free_level(table, true);
 	}
 	while (asce->dt < newtype) {
+		union crste crste;
+
+		/* allocate and initialize the new topmost table */
 		crste = _crste_fc0(asce->rsto, asce->dt + 1);
 		table = dat_alloc_crst_noinit(mc);
 		if (!table)
 			return -ENOMEM;
 		crst_table_init((void *)table, _CRSTE_HOLE(crste.h.tt).val);
+		/* the first entry of the new table should point to the old topmost table */
 		table->crstes[0] = crste;
+		/* set the new ASCE to point to the new topmost table */
 		asce->rsto = __pa(table) >> PAGE_SHIFT;
 		asce->dt++;
 	}
diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 505684ebebb3..7f0273960e17 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -130,7 +130,7 @@ struct gmap *gmap_new_child(struct gmap *parent, gfn_t limit)
 int gmap_set_limit(struct gmap *gmap, gfn_t limit)
 {
 	struct kvm_s390_mmu_cache *mc __free(kvm_s390_mmu_cache) = NULL;
-	int rc, type;
+	int type;
 
 	type = gmap_limit_to_type(limit);
 
@@ -138,15 +138,9 @@ int gmap_set_limit(struct gmap *gmap, gfn_t limit)
 	if (!mc)
 		return -ENOMEM;
 
-	do {
-		rc = kvm_s390_mmu_cache_topup(mc);
-		if (rc)
-			return rc;
-		scoped_guard(write_lock, &gmap->kvm->mmu_lock)
-			rc = dat_set_asce_limit(mc, &gmap->asce, type);
-	} while (rc == -ENOMEM);
+	guard(write_lock)(&gmap->kvm->mmu_lock);
 
-	return 0;
+	return dat_set_asce_limit(mc, &gmap->asce, type);
 }
 
 static void gmap_rmap_radix_tree_free(struct radix_tree_root *root)
-- 
2.56.1

