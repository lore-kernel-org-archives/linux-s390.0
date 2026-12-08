Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736783;
	b=Icj1Q8UnrbD4xeHQJHZ+MXMRChNosHfpkKI/Xk/NkWfpd5W3vG3jJjhDhDezr8Q7TSni
	 G8rFFOnHwWEqXKbwL90JWmCAeimPctjnbKf+gQomUIJE9JHCHsf6pXdUlOtlTZqnkLZkn
	 XgWwHH1RNrNaO85Tb2+ab6r1ip/iDP0YUWohJcAAhMA/yQfF1RP26Eh2lc08VLi93daWJ
	 +LFQt7DbiOZuJjFI/dEDFTwNNidZY4bnMnEdlM81YALaRaHUDCNHV2phf0W9ChsdLS8G2
	 D0Cr87/QZIIJQ8fvsqqH8Ww6rRFfatCmwxgEH3mWV1MtiBeTuyyuTPASsBgNC2P2M4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+URSypvLKuA5LDR4DsQfDBMYtkjviduXLSziu8/mVWc=;
	b=hYxCj0xl0m4tjYszOy93Qz/G8SZ1nqEu+Mbyi+kUHAA4b2k96psUvZp+ruKsMvVp/A8D
	 ycuqkACRpkt+ydgw+M6TcM2/qMGSpwQdIByo6zplO3TKbZkCdJg1IenJ/brYxWnbMEKR0
	 QxTsURtOkb8wQsH1ipvgiocpueOh3ysKAhaJdP6Hd/BNlYCkpApXhsddR/W71ADs0Og8U
	 dazDDHWjYBMckMrx40pAKHIXipnB+IH6ylLcjwDUTrI/1t3TelqnBM7yrgr7VzRvLNw2P
	 JnB+SBuqXf4xvtxO4GpAip2BsdrGqdLcohlkIjIEe0OpYZgMsVW3xpLkZTBVFrqXliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=d0Bur3t3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E95606A33B;
	Tue,  8 Dec 2026 13:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E95606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=d0Bur3t3
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEuc848658;
	Tue, 8 Dec 2026 13:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+URSypvLKuA5LDR4D
	sQfDBMYtkjviduXLSziu8/mVWc=; b=d0Bur3t3iGStdLs1/IA/wjPMfQGpT9ZDa
	UUoM32/3n1R5imPzNWAwmiwbnf3HLzfsn6u0YXdtVGnnfj4dzUaJyYu7ssxioSeu
	nIA1xbbnl7OhGbj4ZRzp0KLTUw0CRSIgv1+L9t3y7yfq+E9ZLbkigxL+4nSWNB24
	wmnnR2Ab7tHFMFYOFBBosieLIqa58lKppHKVIx/2wElorJksYHCqUuGOGv5Pe4tJ
	uHlaG3bu/AGGbyZeAKmGk2NxM4AvpbVE45DO7ZBWmou0NvhABJK2otiRu2dcUBlQ
	e84RKdK0xUdrCY3qkEyrFVOn9tsbtfRzZvTubHh+eZwV5c8CIBjBQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uajnn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYJxC3008316;
	Tue, 8 Dec 2026 13:32:31 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2awv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:31 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWSjc27984606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:28 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6773358068;
	Tue,  8 Dec 2026 13:32:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C562A58063;
	Tue,  8 Dec 2026 13:32:25 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:25 +0000 (GMT)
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
Subject: [PATCH 2/3] s390/pageattr: Add helpers to replace kernel page table entries
Date: Tue,  8 Dec 2026 14:32:18 +0100
Message-ID: <20261208133219.1559914-3-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX3nTzr/4pAOYf
 5mzhFaK5h0tjWT907XAejKAd5yG/cIscGIgdGIcsN2GZPzv+didhDIXmp9MvHY8rmMCvb4wNg7X
 z6275bopN1ujTC1BRX4K2TDc0INhZJfnkuMjkC1TwIiaCpho9Jb+0Bp4Rp96Ew8nC0ZqeOm+sCq
 JG7Go5XGZ1525+uIx/pu+u1UHPPAZnae/xGhPaBkus6mN0ThVm3unNn4tO5M2FxVNGKR6FJnte3
 Ppnbw7lPgbTmB6OZ5Iub+HgzT/8MByjJJms7lUbpnGh/3vto9PNLLTz057kEN4CbpQ0oQVeQmE6
 CtN6ZyBHHzDCaSVnQtn+mI03npc17pJbZ7x5kAU+RwtBFEVWXAyTlB3GMmbu4L2zvnjR4Uzzd8T
 FjVNH2lOmhVFTWXS2BV9BPf3I/KIYr4rUc2S0T8bHir7geC2pxSrEUNotOhRSNssfyL/qMhpPWz
 9mLSEKLAQCSnW+XP8CA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1806f0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=SxT5cWqB_cYO2zCymNIA:9
X-Proofpoint-GUID: TvO-Rt5n-_JqmOAZlLUEumI2zNeY-EP1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXwvlwNd6vJyi7
 zFFhnRhpqe0rokr0NTo+FyCPOriwskIbP3ROtP1NDxpriRVGgX+bACwdYjk0oiN6yYfm4PpNtxZ
 KzjS2v4jAaKmfeqFE3k/lFT2Py3dmJI=
X-Proofpoint-ORIG-GUID: TvO-Rt5n-_JqmOAZlLUEumI2zNeY-EP1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

Add pXdp_replace_kernel() helpers which can be used to replace live
kernel page table entries. The new helpers avoid having to use casts,
and passing non-obvious CRDTE_DTT_* constants, when calling pgt_set()
or pgt_replace().

Replace all existing pgt_set() callers with them.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 24 +++++++++++++++++++++++
 arch/s390/mm/pageattr.c         | 34 +++++++++++++++++++++------------
 2 files changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..a4ad6eb361d3 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1681,6 +1681,30 @@ pmd_t pmdp_xchg_direct(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
 pmd_t pmdp_xchg_lazy(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
 pud_t pudp_xchg_direct(struct mm_struct *, unsigned long, pud_t *, pud_t);
 
+unsigned long pgt_replace(unsigned long *entry, unsigned long new,
+			  unsigned long addr, unsigned long dtt);
+
+/*
+ * pXdp_replace_kernel() - replace a valid kernel page table entry without an
+ * intermediate invalid entry and without stale TLB entries.
+ * Return the old entry.
+ */
+#define DEFINE_PXD_REPLACE_KERNEL(type, dtt)						\
+static inline type##_t type##p_replace_kernel(type##_t *type##p, type##_t new,		\
+					      unsigned long addr)			\
+{											\
+	unsigned long old;								\
+											\
+	old = pgt_replace((unsigned long *)type##p, type##_val(new), addr, dtt);	\
+	return __##type(old);								\
+}
+
+DEFINE_PXD_REPLACE_KERNEL(pte, CRDTE_DTT_PAGE)
+DEFINE_PXD_REPLACE_KERNEL(pmd, CRDTE_DTT_SEGMENT)
+DEFINE_PXD_REPLACE_KERNEL(pud, CRDTE_DTT_REGION3)
+DEFINE_PXD_REPLACE_KERNEL(p4d, CRDTE_DTT_REGION2)
+DEFINE_PXD_REPLACE_KERNEL(pgd, CRDTE_DTT_REGION1)
+
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 
 #define __HAVE_ARCH_PGTABLE_DEPOSIT
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 80e834e8b8e1..a2e26369af60 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -51,14 +51,23 @@ void arch_report_meminfo(struct seq_file *m)
 }
 #endif /* CONFIG_PROC_FS */
 
-static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
-		    unsigned long dtt)
+unsigned long pgt_replace(unsigned long *entry, unsigned long new,
+			  unsigned long addr, unsigned long dtt)
 {
-	unsigned long *table, mask;
+	unsigned long *table, mask, old;
 
-	mask = 0;
+	old = *entry;
+	if (old == new)
+		return old;
 	if (cpu_has_edat2()) {
+		mask = 0;
 		switch (dtt) {
+		case CRDTE_DTT_REGION1:
+			mask = ~(PTRS_PER_PGD * sizeof(pgd_t) - 1);
+			break;
+		case CRDTE_DTT_REGION2:
+			mask = ~(PTRS_PER_P4D * sizeof(p4d_t) - 1);
+			break;
 		case CRDTE_DTT_REGION3:
 			mask = ~(PTRS_PER_PUD * sizeof(pud_t) - 1);
 			break;
@@ -69,11 +78,12 @@ static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
 			mask = ~(PTRS_PER_PTE * sizeof(pte_t) - 1);
 			break;
 		}
-		table = (unsigned long *)((unsigned long)old & mask);
-		crdte(*old, new, table, dtt, addr, get_lowcore()->kernel_asce.val);
+		table = (unsigned long *)((unsigned long)entry & mask);
+		crdte(old, new, table, dtt, addr, get_lowcore()->kernel_asce.val);
 	} else {
-		cspg(old, *old, new);
+		cspg(entry, old, new);
 	}
+	return old;
 }
 
 static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
@@ -102,7 +112,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			new = __pte(pte_val(new) & PAGE_MASK);
 			new = set_pte_bit(new, PAGE_KERNEL);
 		}
-		pgt_set((unsigned long *)ptep, pte_val(new), addr, CRDTE_DTT_PAGE);
+		ptep_replace_kernel(ptep, new, addr);
 		ptep++;
 		addr += PAGE_SIZE;
 	} while (addr < end);
@@ -133,7 +143,7 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 		ptep++;
 	}
 	new = __pmd(__pa(pt_dir) | _SEGMENT_ENTRY);
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 	update_page_count(PG_DIRECT_MAP_4K, PTRS_PER_PTE);
 	update_page_count(PG_DIRECT_MAP_1M, -1);
 	return 0;
@@ -158,7 +168,7 @@ static void modify_pmd_page(pmd_t *pmdp, unsigned long addr,
 		new = __pmd(pmd_val(new) & PMD_MASK);
 		new = set_pmd_bit(new, SEGMENT_KERNEL);
 	}
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 }
 
 static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
@@ -221,7 +231,7 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 		pmdp++;
 	}
 	new = __pud(__pa(pm_dir) | _REGION3_ENTRY);
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 	update_page_count(PG_DIRECT_MAP_1M, PTRS_PER_PMD);
 	update_page_count(PG_DIRECT_MAP_2G, -1);
 	return 0;
@@ -246,7 +256,7 @@ static void modify_pud_page(pud_t *pudp, unsigned long addr,
 		new = __pud(pud_val(new) & PUD_MASK);
 		new = set_pud_bit(new, REGION3_KERNEL);
 	}
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 }
 
 static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
-- 
2.53.0

