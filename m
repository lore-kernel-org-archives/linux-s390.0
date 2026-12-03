Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294041;
	b=D36Hsu3pmHAHtBNrZgrskyE8YVtIHLdICi0myZqQsR/kyJ3VD/3x4O567MhjTQO224SW
	 0vVaDeuaHswWSiqQ0kMZUN+TepDTjg5Z47f7OriUHP6hyqeMSkFmzwBIGr7PHh+9o0EEy
	 liiDZPGKvU68I2Uff+oMm5/0LHjfh2D1BQNbxblqxSXOfkweNuSnKoB8WVJfpGb1uYIad
	 n2I74DmWM3aAGudeBfkGjZHa1zoLO43D5Yh1VciL4ZoTrwqATXJiobkc1ikLrTjoubPCA
	 +oAaY0O9g/tKGjVTK1PuMskN+Lx5Ffjbjeo0sHN8P4HIp6IoGxr3n4QrwJP5MWc1XLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XECPkogWfZ2L1KiG3YFB4UWALvk1ZwBQS20Ny8J8PaA=;
	b=2k8uePLX6Kyj6Ut+ArF2bieLF7tj5S+1pKIHv9DIK9RzVcvp+m9yMjOHG9m+DWMBz87B
	 3HG5iSqYx01FiO/f3jdYR7sU+XMMsp4BAxn3DYuzaJRSYZCBiProLeGswQnyBNwhA3g0H
	 whGbIuhw9JKFkE3tmxe8cVlez+XfUcrTr5uOlrc3mCINxj7u4Y9IdCCvzizYdZW6ThFJP
	 5BIyDjI61KgQ8plGdnW7EYuTkWlXKRO5gWrOkpgVSYnO9zr2qZcLqeJFK+vZYkTGiYyO/
	 TBEQtYPx1/c2C0cBGyM+gyOlelC7tUVCgFBCubJCxfmQMh2XKX6h4cvNndGluWonKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LRkOreCe;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4346960A2614;
	Thu,  3 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4346960A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LRkOreCe
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374rmm2737306;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=XECPkogWfZ2L1KiG3
	YFB4UWALvk1ZwBQS20Ny8J8PaA=; b=LRkOreCe1EFR3zY5SvXp2hLDNIj4x5qu+
	Fycs07SzzzCcLlV1PIBe/HJDdY8U0oipTwhK2J/MUraUKd/kMizUoacQQAqmBgfZ
	p5+3bY6MzBSizdn2Bg5xz9uuDsHPam3b7wjIVa0WVTaS0TlCjntdMfz5bsDw2m+h
	qXgyCZutmVDOGI3hNrpKaSgKrkvTYkgnjDbgbhrDMIJiMLSt66/CiYX7Kpk+nBkk
	IJ95xdZe0xBLsnbDrq6LvS/veeVmFmHi1nBlFtSueP44KNKwbWfaYMVWOoIIMfj9
	Qd+Ua/iL06QVFFYR/7xYRr4M1SgkHrSgjs++lkpDadI9nKqVIK62w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkuefs4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJEdw289230;
	Thu, 3 Dec 2026 10:33:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gc0d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXmQo32572092
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 32F3B2005A;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 14C3E2004D;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 13/17] s390/pageattr: Collapse kernel mappings after changing page attributes
Date: Thu,  3 Dec 2026 11:33:41 +0100
Message-ID: <20261203103345.1206548-14-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203103345.1206548-1-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b114590 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=taHYzAmbKbU3wB60ag8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX6VMBY8lRRJA0
 +/tow0fW/FCSwa52ctm3WXCfyrXZLpC43Gv4NISKSlw3vIBtfKn3PZGOKR+9021inEyELu5PBel
 /7u6rHlT1hQ5cjBxjHYLLsuWHEnkL0NL1Ik+0VolZPguwKWy30DJJN770lHD2meC6HBM9CdGjlA
 mFFqblBucc9V4k2lc3evl7T1OQnqhw6ZLAA01WL8T0bMXqXkGfNtuItxmW7t8It6lrqQpc9+uA6
 t1nTfUtLFdulc9xAFiUp5xyZuqTLxl8GZxMt7K/puQiOUGArFDf5acPUf4FAk+I3jh4+8CSbSZx
 lYMdX9ogw5FdLmBvPznAcMe/3/dudeg7s4uOazX5/QWiprSGq/QSXnq+bpYpHpKZ+mj9jf8WTKp
 KsQorYEahbGvnhTMFZtSLiljEAJwa2+pKFYVCfLKhsnN5NLDz2JZCLRDz0Wc+57ZV64nRjSRtKU
 D3o96qWLZxbG5A5XPJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX03Na5NbwMn3N
 fLpLH9NUtq0c7g28bwroI/ijYQ4kuAoxHzSFIIVtbBimCKOCnQN0OxDQtwxKXxG4OhBLnUBZ4Zf
 rNzjADG2iKfUFJqk4gqOkGqa0k2qluY=
X-Proofpoint-ORIG-GUID: LSXhjW09S1NhN9MGLfoUIx1JdhMhTXvA
X-Proofpoint-GUID: LSXhjW09S1NhN9MGLfoUIx1JdhMhTXvA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030040

After a successful set_memory_rox(), replace page tables with 1MB
mappings if alignment and permissions allow. Support for collapsing
into 2GB mappings is added for the sake of completeness, although
this cannot happen at the moment.

Like on x86, only ROX mappings are collapsed. Direct map aliases and
intentional 4k mappings (_PAGE_KERNEL_4K) are left alone.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h |   1 +
 arch/s390/mm/pageattr.c         | 119 ++++++++++++++++++++++++++++++++
 arch/s390/mm/vmem.c             |   2 +-
 3 files changed, 121 insertions(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
index f5adddc10946..9754085399b9 100644
--- a/arch/s390/include/asm/pgalloc.h
+++ b/arch/s390/include/asm/pgalloc.h
@@ -167,6 +167,7 @@ void pte_free_defer(struct mm_struct *mm, pgtable_t pgtable);
 
 void vmem_map_init(void);
 void *vmem_crst_alloc(unsigned long val);
+void vmem_crst_free(unsigned long *table);
 pte_t *vmem_pte_alloc(void);
 void vmem_pte_free(unsigned long *table);
 
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 28f1e5fb8e01..0a22f8c7bbe1 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -389,6 +389,119 @@ static int change_page_attr(unsigned long addr, unsigned long end,
 	return rc;
 }
 
+#define PTE_COLLAPSE_BITS	(PAGE_MASK | _PAGE_PROTECT | _PAGE_NOEXEC | \
+				 _PAGE_INVALID | _PAGE_KERNEL_4K)
+
+#define PMD_COLLAPSE_BITS	(_SEGMENT_ENTRY_ORIGIN_LARGE | _SEGMENT_ENTRY_LARGE | \
+				 _SEGMENT_ENTRY_PROTECT | _SEGMENT_ENTRY_NOEXEC | \
+				 _SEGMENT_ENTRY_INVALID)
+
+static bool collapse_pmd_page(pmd_t *pmdp, unsigned long addr)
+{
+	unsigned long first, expected, prot, pa;
+	pmd_t old, new;
+	pte_t *ptep;
+	bool ro, nx;
+	int i;
+
+	if (!cpu_has_edat1())
+		return false;
+	ptep = pte_offset_kernel(pmdp, addr);
+	first = pte_val(ptep_get(ptep)) & PTE_COLLAPSE_BITS;
+	if (first & (_PAGE_INVALID | _PAGE_KERNEL_4K))
+		return false;
+	pa = first & PAGE_MASK;
+	if (!IS_ALIGNED(pa, PMD_SIZE))
+		return false;
+	expected = first;
+	for (i = 1, ptep++; i < PTRS_PER_PTE; i++, ptep++) {
+		expected += PAGE_SIZE;
+		if ((pte_val(ptep_get(ptep)) & PTE_COLLAPSE_BITS) != expected)
+			return false;
+	}
+	ro = first & _PAGE_PROTECT;
+	nx = first & _PAGE_NOEXEC;
+	prot = pgprot_val(ro ? SEGMENT_KERNEL_RO : SEGMENT_KERNEL);
+	if (!nx)
+		prot &= ~_SEGMENT_ENTRY_NOEXEC;
+	new = __pmd(pa | prot);
+	old = pmdp_replace_kernel(pmdp, new, addr);
+	vmem_pte_free((unsigned long *)pmd_deref(old));
+	update_direct_map_count(addr, PG_DIRECT_MAP_4K, -PTRS_PER_PTE);
+	update_direct_map_count(addr, PG_DIRECT_MAP_1M, 1);
+	return true;
+}
+
+static void collapse_pud_page(pud_t *pudp, unsigned long addr)
+{
+	unsigned long first, expected, prot, pa;
+	pud_t old, new;
+	pmd_t *pmdp;
+	bool ro, nx;
+	int i;
+
+	if (!cpu_has_edat2())
+		return;
+	pmdp = pmd_offset(pudp, addr & PUD_MASK);
+	first = pmd_val(pmdp_get(pmdp)) & PMD_COLLAPSE_BITS;
+	if (!(first & _SEGMENT_ENTRY_LARGE) || (first & _SEGMENT_ENTRY_INVALID))
+		return;
+	pa = first & _SEGMENT_ENTRY_ORIGIN_LARGE;
+	if (!IS_ALIGNED(pa, PUD_SIZE))
+		return;
+	expected = first;
+	for (i = 1, pmdp++; i < PTRS_PER_PMD; i++, pmdp++) {
+		expected += PMD_SIZE;
+		if ((pmd_val(pmdp_get(pmdp)) & PMD_COLLAPSE_BITS) != expected)
+			return;
+	}
+	ro = first & _SEGMENT_ENTRY_PROTECT;
+	nx = first & _SEGMENT_ENTRY_NOEXEC;
+	prot = pgprot_val(ro ? REGION3_KERNEL_RO : REGION3_KERNEL);
+	if (!nx)
+		prot &= ~_REGION_ENTRY_NOEXEC;
+	new = __pud(pa | prot);
+	old = pudp_replace_kernel(pudp, new, addr);
+	vmem_crst_free((unsigned long *)pud_deref(old));
+	update_direct_map_count(addr, PG_DIRECT_MAP_1M, -PTRS_PER_PMD);
+	update_direct_map_count(addr, PG_DIRECT_MAP_2G, 1);
+}
+
+static void collapse_page_attr_one(unsigned long addr)
+{
+	pgd_t *pgdp;
+	p4d_t *p4dp;
+	pud_t *pudp;
+	pmd_t *pmdp;
+	pmd_t pmd;
+	pud_t pud;
+
+	addr &= PMD_MASK;
+	pgdp = pgd_offset_k(addr);
+	if (pgd_none(pgdp_get(pgdp)))
+		return;
+	p4dp = p4d_offset(pgdp, addr);
+	if (p4d_none(p4dp_get(p4dp)))
+		return;
+	pudp = pud_offset(p4dp, addr);
+	pud = pudp_get(pudp);
+	if (pud_none(pud) || pud_leaf(pud))
+		return;
+	pmdp = pmd_offset(pudp, addr);
+	pmd = pmdp_get(pmdp);
+	if (pmd_none(pmd) || pmd_leaf(pmd))
+		return;
+	if (!collapse_pmd_page(pmdp, addr))
+		return;
+	collapse_pud_page(pudp, addr);
+}
+
+static void collapse_page_attr(unsigned long addr, unsigned long end)
+{
+	for (addr &= PMD_MASK; addr < end; addr += PMD_SIZE)
+		collapse_page_attr_one(addr);
+}
+
 static int change_page_attr_alias(unsigned long addr, unsigned long end,
 				  unsigned long flags)
 {
@@ -428,8 +541,10 @@ static int change_page_attr_alias(unsigned long addr, unsigned long end,
 int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags)
 {
 	unsigned long end;
+	bool collapse;
 	int rc;
 
+	collapse = flags == (SET_MEMORY_RO | SET_MEMORY_X);
 	if (!cpu_has_nx())
 		flags &= ~(SET_MEMORY_NX | SET_MEMORY_X);
 	if (!flags)
@@ -443,6 +558,10 @@ int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags
 	if (rc)
 		goto out;
 	rc = change_page_attr_alias(addr, end, flags);
+	if (rc)
+		goto out;
+	if (collapse)
+		collapse_page_attr(addr, end);
 out:
 	mmap_write_unlock(&init_mm);
 	return rc;
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 56f88fb25784..05f31ac599e6 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -73,7 +73,7 @@ void __ref *vmem_crst_alloc(unsigned long val)
 	return table;
 }
 
-static void vmem_crst_free(unsigned long *table)
+void vmem_crst_free(unsigned long *table)
 {
 	if (PageTable(virt_to_page(table)))
 		crst_table_free(&init_mm, table);
-- 
2.53.0

