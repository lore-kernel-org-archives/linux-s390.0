Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903823;
	b=WZcQitADeb7Y9OmjWStitRj5hnJ04uBPDZuGneN/Bzf8HosLl0Jinj+Bs2LT87CieEPs
	 eef1qU7r5GQVl5bkzGUnnOu2CTXBvPwtPFkt0fElMmLpBCgGkyxXlTAVxCcEUEt0uUiAa
	 rIiQp2cR7J/8bsGU4CwTM7QkEYctgSrn2rhl+jvcbtCkVtPyAfEB0bjAG572QljtmLcPL
	 n94nT7Fn7D1bybSKIy/0RJelrhGQZ6MYTQZxpWCA6XiThup7RJZX8S5wdEWij/lPtT/7U
	 bekvNyvFZhmnCooOS39fCA2Gk+2oUrHbKZ9wOuh96YtuOB5wS8BygxXRniz6iUTrulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e2WgayingNDgAdLkYn/uGsto9jm/oRtO25MWR+9CEC0=;
	b=Ajd6BOorjlm1hCYy/WKy30P3CLGn37HrTe5aUJ1E1IkR2PM0WV3apzdZQ3lX7ntcpP7z
	 xMoyacmO8trMAFFAuIHh+SydjHRcXjJCVdIMUIaRFoFEWG/CwD1GbzSQNtb17SLy4dYOo
	 whqQV1saRYYK6M25i2zOCSANOiTFCYyC5caZeNtrxjh8hZYCVQcoI+w5rqTHFU84ZgpMq
	 NnlfCRd+ky9et50Xa0EHUFpomCmqd01QVP2ibHeY8rE9o3+Pn00wWeIdY5dGOABiKUrcG
	 jIFuvSNJsVEXSUydvF0gfXNc7syya1JdpT4wpr2Dt8oKyMLn1/ESbOgA85z/ly7HAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YLKjv+PS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2AE606A684;
	Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2AE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YLKjv+PS
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LuXLv3495491;
	Thu, 10 Dec 2026 11:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=e2WgayingNDgAdLkY
	n/uGsto9jm/oRtO25MWR+9CEC0=; b=YLKjv+PSteXGa8RmJdZojG76vkUc10U7p
	QJgCiyjqnpFeSuWqQJyOxrYCyCvRdaXSnIFDQHkTVWYUQDh9IM+hN6co93dGbQyX
	mynwJUtpLpuBIxlx4FnEjjBPGCQFbjBT352nhgfubmhkRtI2SR2IqnU4PzDqFfM/
	ujk/LzCvthr63S9lElU+pX0ZcmotlziUEFScicRc0wNUYfpjlxurlu2DCPmqzJ4y
	232Ba05K4+bA0LTmgH6MQC1Mb/tKpIzcvdbsFBErJAm2lPVyIJ4zmmmUPRDqwzGp
	4LaO3n1apJa3dw93mNGf5luFseXR6M9GGKjFdIiFMpqJOUbiaKYGQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78un0qv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:38 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7EEP81052784;
	Thu, 10 Dec 2026 11:56:37 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6dked-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:37 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABua1d26870298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB4015805C;
	Thu, 10 Dec 2026 11:56:35 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24FE65805A;
	Thu, 10 Dec 2026 11:56:33 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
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
Subject: [PATCH v2 6/7] s390/pageattr: Add helpers to replace kernel page table entries
Date: Thu, 10 Dec 2026 12:56:12 +0100
Message-ID: <20261210115613.2684136-7-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4SfcVKN0JB42
 IOyQ7OQYsbivLEVLgyTA11XEqWt/9hrQKC6QewbVA9HrpSFdXIHJ7mKeAoDRudRSmcitGB+K5jI
 flJ9Ry7htDmHP4hw+aPCk9SPvYpY82bWetvsdPmmNrdE0ExLoAjmgPiR442i3QgRgcSMpCdtBxi
 kVfvR4yVtnBp9xJmkiYUhmcz/6S0d6sqNtwLLx74CpV9pFKWAj6cN8YYCkeq2slcYhOYZcgT7s2
 MHsrDynYEu32q8I+4pOBcqzedCfOjegS+/rqaFmGnGnGS6KBMuiT58IwPtZXP2VyLQuDplx43E3
 aKK9tGXJwGrW768mxThNFIxLAvkZjukSIymCIY0gbnTiGwh4SfMHeYm5+FbKugbKi92lV0JthY/
 pafToE1MST5gl3TyCAqPyLfmd4t70pVWE3yACdKu+/j+USFKnlbFAcxHUHHhY0KYrn6p6K8VlzR
 Y62JiqqKR1My1OUgqFw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a9376 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=SxT5cWqB_cYO2zCymNIA:9
X-Proofpoint-GUID: Y120Kw4hub2qn8Y8IT4seGYm5mJbA1nX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4TtBLymS+iRs
 DjN9/KyX0+XBzV7LElY2jrKgFsKjbdjZFc4vYBgk3ZWjKsOKsdErvwvEJ6OolyAtYfxB9OufbJw
 W/5sKKYx0a0GW1bpwKnlzXWWNkvjOvM=
X-Proofpoint-ORIG-GUID: Y120Kw4hub2qn8Y8IT4seGYm5mJbA1nX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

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
index 7b309c21f946..f7ebe667b9c6 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1721,6 +1721,30 @@ pmd_t pmdp_xchg_direct(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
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

