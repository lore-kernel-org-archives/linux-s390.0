Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237438;
	b=Mp+79eQ+XHyitfvRKghkuFnGq+b1Lb2eG+ZWDtfzIRWEq7XvxkNY52xz1yI7ipvOLO4O
	 wdbRxybWKC0cZ//mh4iBTN8ySBGGFTtSoWWEd28V2UGs9EVIzIAlg/a6s8If4rJ23pxbK
	 hNsXni2xgsbdKZIRJXqfjRwDFb2JVwHGzw4vdM3cgzNbhl0qEdfN27aM7zsv0FzjGpVWX
	 Q9yexA9uk2pdrL3MR3Tw3MAc9GvztOWVp93PABhGA6MNLVTfO6VpU53NCj6T6c1NRk5gv
	 +0PoYVNlaj9X64GgklD5vgtWlUaa8O4Ri3cIwD7nGtt3ly6Tl95Qf6p6YIZk9hg6Lpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Vw1tiwcENJEdZk439sBdlhYZkRX/REPpo0mfPG/fUo=;
	b=2LjmunoMa+wQWJGrv7hvLgKKbCEnynYHznJGGUdi7Tw1UdL/VJmBTPldUAy/kv9LCy/+
	 IoNxN1j5QFeD2uGVGLHWiYdhU/PQHSmPbbC/LhVhfrozfjFnemmIQYJbe0DYRvTaqt1iI
	 t0xdvGypUYWk+5cNZuzEXpeOYirYAsqGJLQjb/iM2W9Hkam4ipfsuvnPlPXV/Mxyr6V6k
	 WVzohmwgHp4a/3MbfywmVbGdijOvFfsm1zRV3nkghwGltqbPL7ZkFvptjNfdr/JzUKcPE
	 DjznbOCI7pbsIfjie3p6boWcAa5PE5lT9bwWyUKRK0pSTeY8Z22tgnp0TtlGX6VIR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iHr31jjX;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26388606A68B;
	Wed,  2 Dec 2026 18:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26388606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iHr31jjX
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4hLY3754796;
	Wed, 2 Dec 2026 18:50:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5Vw1tiwcENJEdZk43
	9sBdlhYZkRX/REPpo0mfPG/fUo=; b=iHr31jjX0xr0o08RgO52ovHPAPLfWSHsl
	ooUk0dRZxDRNlJ20dYXHzLs+zaFVZnhNNyzV3QhuA3C1K96ruHQbvW6faOGLuaQp
	14kQZc2DkRfkRoPAvMyDzSlodh62iKvX7riNcg2vNNnayft8+6fSNxPTZQ8Qg9dF
	E3m758NSPdw1KrdpSRJOAhqNcqr2FaT2uLsHifM2wlxkmIE1J+VJ2V1gAvPqKkHa
	wXtEGf3Qf/F4NuT1JKFiCGl+4hcVQzoPbfmmDHi1S01bAZKqPVKgAQ+oaByWF7Td
	Lb8C3+iB7YFUwnJ1Fk6Kp+n8CyRG8Z94XVSJaLyuaJDdwVmSLFStw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtbf88-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:28 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7S2e737120;
	Wed, 2 Dec 2026 18:50:27 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fxhvy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:27 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoNL840501592
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:23 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2D15920043;
	Wed,  2 Dec 2026 18:50:23 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0BDBA2004B;
	Wed,  2 Dec 2026 18:50:23 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 12/12] KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved
Date: Wed,  2 Dec 2026 19:50:20 +0100
Message-ID: <20261202185020.241132-13-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Yc0W_APvVgq0bnBmRgXYyI_zjvhFL6lt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX//FvLcqaCjgJ
 b4HZendhOk0Ar+ZlOZG6DF2Lnq+kVQhYLRcHOUPJOTx5Ec/p/30zJAMHbUzngztH946p7as/CM3
 gze9djsHBgpSYF2uhBgKhoIbW5UkrrT12MMX967haTMFNLtiAHiGokzoMUP7bwdJp2ZPgz3PznG
 zSWBRxvLg59Ar12+ZJvpj5qK1ahk6lE6UaSR8VCxgt+X1QRgYDBTy7R/dbmNaTKwgqaciEU57OJ
 d3ljQh3hSbEgjGjawU5+n32/CHyIu50EkHNs6naxcoo6eoruLyQTIvRqPeqJiz+T2/btLbdvA3w
 4ot3944twjuuGDf/CZB9lxdyce7OpTbaOsR/bcKQgCb6TymsUtoU/YasJryRTfHEicJlfyCAFWf
 akBYImOsW7xgomyZbwz5KCaqKPf27cQ77OWhK9aZ35fIatXPD+dtLHGYAXt9Xx6iREoMxQWPFU9
 cWe4X4XUlohq/0V8UMA==
X-Proofpoint-GUID: Yc0W_APvVgq0bnBmRgXYyI_zjvhFL6lt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX8NgqZLyo0F+o
 5nA44suYjAOOQTWeGXIbVT0tYot6/Tff5R9FYVKrqItos+iV5vc2LDWrJgtY9T6QoacAz0mUDum
 XS/M5a7O4V9q4HR+d6OK55yNNYUfD8I=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b106874 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=ePVJgtpp52EJgN1FYG4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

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
index 437abb32d2c7..f66e23d6302b 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -1414,6 +1414,27 @@ static void gmap_unshadow(struct gmap *sg)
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

