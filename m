Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736775;
	b=AqJigyQ8wzt9/9i/UNIe0MEXlEl9f9zGos69NaTPqX/sYIPDu1nFOAxl7WPc5nbsm2z0
	 p+Z+Vv26Z8KVfecoqdiwL8FancdLRRsaoWew0j8Y+b4oRsUfwXzOCbLi0QqWkvTfy3iRe
	 BMHiiMRZctEuJk8aVOUOgGd2lbMcIqwT7ViWbEEMO9E7PKs7HO959XukYPmQxU94vaKUi
	 zEq64MT2pzXg7VFkzcRgK/DT2WZjtarWgCXVuZFda021yAhLDL4ER2jodFcRFCx3HvGCO
	 ifgy1TeVWp3+z52RIcJwV2b9Yq1Wci5IWi7Ceav2tIe5qd5YbQEQ9+KzGkxkAgzTVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G5XjIUVQyoLDjaEtD1sig/HrCseNqZ3VkUQJJBfOkP4=;
	b=hOYRC80CDHImSyJClJjgtrCPU7YuZwI5xYUzyF9i26t0dcGmpiSCf4ohKupQ8U1t3g6s
	 uTJQ2m5Te0e2QruoaVig/O/eohiswb0oVdTYLHDs0LuIMWnEpV+i9DCvj6jV8/pBkQ1sS
	 Qpn0y3cBcLDBEXy2y4tZZ+JKeiVTCpEF2rO3+6ORjWjZUAx1sytJkQYUtaGX6aPg/Fk7y
	 7GrcyBmfQ9jvRpuAkX027HUSJO7D1yuP3NUCrVOcWL+UGGXpjnm74yLb4/GuiYqRkL4nX
	 XAzkQZ4/DIsgu53+R/x3Xqi7o0lWvJZQHlJwwuc2ohraKtSykY1jfhbvBL1EwnOqtfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="G/8UDegC";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BD0606A31D;
	Tue,  8 Dec 2026 13:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G/8UDegC
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEl0848661;
	Tue, 8 Dec 2026 13:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=G5XjIUVQyoLDjaEtD
	1sig/HrCseNqZ3VkUQJJBfOkP4=; b=G/8UDegCwkIUGu9yWhc3kHU1c7BTGu4Ba
	aqSvlN0hMbdxK8Y3BhqaNhMVH7AmJ1ngGIJhUfuKRVQILGMKy8VTlNVmTzbR5AAm
	7A1r9TkMhb5soQxVS9h62+zpNddqNd/mMajwNmmDqYlwSOVPHxYEvt2BcqcQ3b1N
	n4TGjbGFcga90FGmUNYfJQwyRfnx/MoUj+3Ka5zwEQkU/hIiQF2tmP02R17gIIN8
	AfvH8us/kwORFxgJXMihljveTLoV7vURt+JZ3PE2z3N3l+lhLYADrHITxSpQN1no
	Xf9ymnVBAQl9yHZLRanymQ36mwwDo0x4N9GvQBSBlNaPyfJYmtPoA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uajmj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYGL81365644;
	Tue, 8 Dec 2026 13:32:26 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280xwb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWPUf12124718
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8344C58068;
	Tue,  8 Dec 2026 13:32:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E88CA58056;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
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
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements
Date: Tue,  8 Dec 2026 14:32:17 +0100
Message-ID: <20261208133219.1559914-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX7ZhMKmuKMtkY
 Gd9mJvz/OJh2/wiJ5m7iuDeMzS/sWo0kkY/kF9Py0IkjL1VPVfII5H3N+16gRFDlIdyqqvjve6N
 qg6nis/VlA9SHu3901f6ugTVRFe4zGrwgY4Ng1KCbTdj5rvWrLFWYhl5RC3HgGSMRw+6W7A7hSN
 03imJsZV6O1HWurGgVzkcNoRBiehExQkDBXXJha9TXn6Pgl52oT0YRnBP6DSWBLzV5eIFv7sGaQ
 OZkyLvfLpvq+gYmQeeurBkVOsQtxAaE0uvOtHpXXph7HCDlFTDF5JQWFoCzB5MdL1pkKAL0fA+4
 n62+lpujNmbEoA/oHo9RwVLvP3jRoFLmmSKX5u1EstHjH0DeHeN8RjPmKYCz33rn9/1iGRkDcwp
 wmb8upElfEXTXV+iJffwDfm8FjwBUYxRdluufSkEfWq2YoUS1WbAMGQ6cwrWrmRPF/wgYLHB6v+
 PWW0F7LM5ZhjuBOiMuw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1806eb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=aP4BmJ73HYCavh8wQ3gA:9
X-Proofpoint-GUID: D2NbYQNZRrw8HAeOfFkuTQ8O7vORI43R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX+ddj7NfAkwDt
 myPt7Ad1QleJuiVPhL3f5fTnQpyMBi739YI0M0fZZaoIBz+pexYorMhMlDfW9n/mpabxjB7V7bN
 ReJb6S7xqSIUzFEXImKGxCfDlH/TSow=
X-Proofpoint-ORIG-GUID: D2NbYQNZRrw8HAeOfFkuTQ8O7vORI43R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

The HVO code replaces live kernel (init_mm) page table entries when
splitting huge PMDs or remapping/restoring vmemmap PTEs.

Currently this is done via pmd_populate_kernel() and set_pte_at().
However, architectures that do not permit direct valid-to-valid page table
entry transitions need to perform the replacements differently, e.g. by
using special instructions.

Introduce overridable arch_vmemmap_replace_pmd() and
arch_vmemmap_replace_pte() macros for this purpose.
The default implementations preserve existing behaviour.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.c    |  6 +++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..654486210ad6 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 #endif
 #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
 
+/*
+ * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are called by
+ * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page table entries.
+ *
+ * Architectures that do not permit direct valid-to-valid page table entry
+ * transitions (e.g. s390) must override these macros to perform the
+ * replacement correctly.
+ */
+#ifndef arch_vmemmap_replace_pte
+#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, addr, ptep, pte)
+#endif
+
+#ifndef arch_vmemmap_replace_pmd
+#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) pmd_populate_kernel(mm, pmdp, ptep)
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 9aa8af5c8856..8e2b7744f3e9 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -84,7 +84,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
+		arch_vmemmap_replace_pmd(&init_mm, start, pmd, pgtable);
 		if (!(walk->flags & VMEMMAP_SPLIT_NO_TLB_FLUSH))
 			flush_tlb_kernel_range(start, start + PMD_SIZE);
 	} else {
@@ -231,7 +231,7 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 	}
 
 	list_add(&page->lru, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, entry);
+	arch_vmemmap_replace_pte(&init_mm, addr, pte, entry);
 }
 
 static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
@@ -258,7 +258,7 @@ static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	 * before the set_pte_at() write.
 	 */
 	smp_wmb();
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	arch_vmemmap_replace_pte(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 }
 
 /**
-- 
2.53.0

