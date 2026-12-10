Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903825;
	b=vsPCXJKsqnPcS+NiZyw/LNcKienpPifL8i3D/EXOU50HqqnzrE1B1ygnYhV55tcrxdvM
	 0qTKMHP4a0mn4wcrpzBWHlD5Y8BunXeVrif9ri8lEkpAGM65wCyEbQ+9ZnF8+zwcxEHy+
	 9RD3g0OxbXJCD8uDhMxIOgbt9xCqI/JlOvoJmbiT+XK+sJBs4wskOj8ftKMHxlUDkKp/6
	 XL1GJiyFdH9iUZLsmQ05vVcYfOkqdneRbuLwuKL8LWbccfHNd0ZbfdD7H2M3lphJ37SDH
	 JwQEiVTUyiRr2Ln6HrnPKHug4eBjAhDidr2TzPWg5tKQDPExXJuzRSZNUsEAXw1BhHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N+3GYSK/csOmHSTH5zEjP0UnPA+5CkV5US3fUJaf5ig=;
	b=xgBfkD0VdEYrjNcOutVpFgtcrOe0/HLo2p7nQk2gV1yollGwoGGd4gM4tYcyZx7sW0lt
	 EgN8MCgTDs7xFxR5odj1/G6YgtNX3LNYvTTflCqiB+Mv9EwSivkOCeG3qVaK6TMxcZuOc
	 2MZ9ZnRQSVT9MH0jr/m7JWnGiQIrOvpKfGJia3BRA8fEqH+kMyWU1XZiUqSNeoq7jNsO7
	 TUHls+5EEFUqFa5+PSRo3vWhkt5UpJ4URBPHSpyr6X7rT7Iz9cfxQKwSwhbbmTOlzSOux
	 bT9xqIQLGLFlCE1yWltxE63SMPiR0YeCYa8j2ha6EQxnUuDLPWstxaEgQEwDME3fEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tl9gYaop;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B10B606A6A8;
	Thu, 10 Dec 2026 11:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B10B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tl9gYaop
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5XUb1073257;
	Thu, 10 Dec 2026 11:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=N+3GYSK/csOmHSTH5
	zEjP0UnPA+5CkV5US3fUJaf5ig=; b=tl9gYaop7TFepNqGioxL0UXmdRjPbX9pj
	FNiiwyDRypPGHKgPx+P8eOgphKCG29BwkjCU2BY3V/oxRy/ZmmWIzM0oTPQx9cV5
	NiNpP37YwfAzwUuOd5OxsXNaZUI5XSpn38fDXAOFNdai12C1yX2CuU4jrmdDXpfW
	CoW7B7v8ep3UKhZ1vmHGiDDLpU84UzSU0OIGjPwP7nkn+LRRibhkyDEbSebUfCGx
	I3XheYqgYR5ZCO23rtTfpw0NweNHlzvES1czGrSmQowiHoLAXcIShj0euPlHoLA0
	3x17JhaVizaNSFLJxkbnftxx5hvioG7iYv4dzFN0Ihb14io+WCZLg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43h30u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7FKWc656036;
	Thu, 10 Dec 2026 11:56:35 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84pxgn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:34 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABtdoO26608182
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:55:40 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7E1D58051;
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 109495805A;
	Thu, 10 Dec 2026 11:56:30 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:29 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page table replacements
Date: Thu, 10 Dec 2026 12:56:11 +0100
Message-ID: <20261210115613.2684136-6-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX9804kzU7iLhB
 f1YEXKiSDK6v44Xe582q6nnsXikEQLsb/VTn/x8VkMv0CzpX4E4+sg0Vmkv3jA00cc4fSS5KVtB
 VjVyZ6JL101FbhvZ60vySREP2g67nbkaaYEdFedADMPVm22gVMTpzPbrXaz9w/ejRWVfDR0fMdf
 NbiAM2MxQlZQreOQeYoef2jpsdGsmqGsYBGQhjAEV3sfMg8Hmi5J9N31kW1bRN9ZvoOkDuV4DNw
 XTxi4CSa4y5KQaLVGh6aecgZzoc82u7A30bdqCbu7ywG3/wm4qLmGPrp0EoyXhcQQXKTDraaktE
 qHLA1USNDPoyeYiTbohOFW0aozacNAD6ulQ+Wlq9Rn3E1MwkcenLVAVmSxAXao++mi5Eivjte+B
 mqQ2g/dRjBDeFeWsSTGvbmv5sTVNxI8m8dSFJ4vNoO0TTUDOGw1Kmt7obnP+5AXqJ3Qb/WSLhjA
 hGPX8YIok/kveAvUq/Q==
X-Proofpoint-GUID: i-BX-lgs6XeZfZK8uHalYxhx1GDmOWz6
X-Proofpoint-ORIG-GUID: i-BX-lgs6XeZfZK8uHalYxhx1GDmOWz6
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a9373 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=4E0il4Xp6kO0EgcywMkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzmf5gkwl9LbL
 wGqad7I71jo51e6c4PnvcmcKhXNV+fNip/e40QkpwZlaAnZ0IgP1vfg7jj31WFTpMjE3btWKzts
 qVfKHqze6009XPgECuHMwZ63t5+QQqI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

The HVO code replaces live kernel (init_mm) page table entries when
splitting huge PMDs or remapping/restoring vmemmap PTEs.

Currently this is done via pmd_populate_kernel() and set_pte_at().
However, architectures that do not permit direct valid-to-valid page table
entry transitions need to perform the replacements differently, e.g. by
using special instructions.

Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
helpers for this purpose. The default implementations preserve existing
behaviour.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index b3d0a5c0127a..bcb58eed656b 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -21,6 +21,32 @@
 #include <asm/tlbflush.h>
 #include "hugetlb_vmemmap.h"
 
+/*
+ * Replace a live vmemmap PTE with another valid entry. The entry may be in
+ * use on other CPUs, so an override must not leave an invalid entry in
+ * between. Architectures that cannot replace a valid entry with a plain
+ * store must override it.
+ */
+#ifndef vmemmap_update_pte
+static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	set_pte_at(&init_mm, addr, ptep, pte);
+}
+#endif
+
+/*
+ * Replace a leaf vmemmap PMD with a page table mapping the same range. The
+ * PMD may be in use on other CPUs, so an override must not leave an invalid
+ * entry in between. Architectures that cannot replace a valid entry with a
+ * plain store must override it.
+ */
+#ifndef vmemmap_update_pmd
+static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, pte_t *ptep)
+{
+	pmd_populate_kernel(&init_mm, pmdp, ptep);
+}
+#endif
+
 /**
  * struct vmemmap_remap_walk - walk vmemmap page table
  *
@@ -79,7 +105,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
+		vmemmap_update_pmd(start, pmd, pgtable);
 		/*
 		 * Modern MMUs allow overlapping TLB entries with different mapping
 		 * granularities only if they map the same physical address. So
@@ -223,7 +249,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 	copy_page(page_address(dst), page_address(src));
 	ClearPageVmemmapOptimized(page_address(dst));
 
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	/* Ensure updates to @dst page are visible before vmemmap_update_pte(). */
 	smp_wmb();
 
 	return dst;
@@ -261,7 +287,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 
 	return 0;
 }
@@ -278,7 +304,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 
 	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 
 	return 0;
 }
-- 
2.53.0

