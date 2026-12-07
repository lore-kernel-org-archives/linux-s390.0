Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655728;
	b=210192SjChocGS9rNEfsODKDxtl0f2E/cPNvDjKxnkF3X8Stgb2FDuRpnkWJQU+JuWIN
	 i+piGIJpQociAokwi6iXMSIGyI+1wcKk7vF3uY0hPGOeYFobfi7SxF3BchaPRokrG2ZYy
	 0w4OYsOzyjelA9XJozyBHkmpeVB0UcgkH5WEkJJzcR76blVvrawv4raJjPMxVdMs1UV2W
	 bWyKAKnDKpnrcinjfjzphqtk5UBW0tqd86UKrLh3a9B7ZKJ+rW5EECuYJfR5GhB+/Y7y1
	 gCMAEYiNqz97qGNg+3EMTe2vpYmnOzFp+6YqrZVVYin9IXjLzSaGWKslbwJ86O7+RSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JbVAPHKP+u1rEg936QGhPLdbNAwJRhTQHpCz2Zocglg=;
	b=PLq+RGHF/+F/Ql3u95giodJbH/R0HgU9bJCc3x+qnO/d/kk6OXeSYRiWzTP/r9xU0mZF
	 QR+eUa/9i8PScJMXupN6SiudPSitfiS+CUcr8dNuiu6lt/sv1eeQYzGi/wv4qdp97j3W4
	 dytwMOwNtG2EClaKb64jvfTU21ERfC82TUJAVHvzmfmTs+4ULpWdZg/csMobFnxf0Dfof
	 d2Tgd6Crdhk2UFmZo7k6btptZFSf0vmywdBy2hjWQHU7Pf7koELb48Mlmlzqy4h5D+FWu
	 FyTXYxkr4ZrFR9yeJZj6/Noo2PaD2ft9gObm2IFhET0ag6FlXzsHZM4EynPUZBrdsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kueh7g2G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3920660A262D;
	Mon,  7 Dec 2026 15:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3920660A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kueh7g2G
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUFic266173;
	Mon, 7 Dec 2026 15:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JbVAPHKP+u1rEg936
	QGhPLdbNAwJRhTQHpCz2Zocglg=; b=kueh7g2G8PfLS2Ak1GknqVqn+MtbHAOrl
	TcKHQy+PlFBMKMSU4z9Awoyz0WM/9mLRLYyiDIKgVZewFcaNr5IE7Ej685Q3TCS5
	WO4+F3vWPleFSobMyxF2UbzwqHsTvySUdaMsAAGfhLPn9xJMxA/JbCumHX5SIGaQ
	pWh6qpLU2lW94Q5Z/Ty7NGlMZWCncD8VN78mwA6zW+fMq/15hmfXSW1wRuINuLIg
	LdB4dxMZ5fLNX6tf0dEjHGslsU7t4dLFsEXZB0aeHFCQbFWNuI46uMSjr9HXY97o
	hHzIpsJMjNVCC+U8lGk0xcNyEW/Fx7g+mX+aDHRdRkVqc2imX8U3Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qheut-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EHLfh3471736;
	Mon, 7 Dec 2026 15:01:56 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5n7d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1sQs30147250
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:54 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72ECF58062;
	Mon,  7 Dec 2026 15:01:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1350B58057;
	Mon,  7 Dec 2026 15:01:53 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:52 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 15/19] s390/pageattr: Collapse kernel mappings after changing page attributes
Date: Mon,  7 Dec 2026 16:01:23 +0100
Message-ID: <20261207150127.1701117-16-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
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
X-Proofpoint-GUID: YgA5JjwCLBPu5Ys13Dycj4TWbdFQGvPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX4PDa3ebUQNhp
 tOELkX5WVFzoYlaW2rIwBxF8wGNVNo7W/jjkeI8BS6Vs0P49dB/Okjg1Icl998otmKJdskkOQCe
 CLggekFoT+hlFKweEwxyqgSokEFXXYYucnSaK+68qEPbJ+t0C/8Er080ueBWv34Mmye2Wup4+LC
 AAFWDzZMr+sb6v1yrLWAbvzjd+5vbaKTm8Q7jRqQ35VYA76aezjPjAwzZI+tQK+kLK7WcGV8MEk
 fU0cczcTRYcbCOU0RkjVfIhG/jilPYNAxI9Ue8Lcc4wuiU+Wa1Aq2dhl69Zv4LAdSKQxPygLzrC
 zWBvJxGCLjylSuVMW3i1zlvTPL15O/MaEDy1rSBI6Uybhizc0svnVEr0aqGwEZ1Uy/MyrgaH194
 OkOFd+ir3w5QNDidq/yDeSmTO9cE+Sqr/xtpGTIyyH4g2rMb7uKpyTKXVIjIaAhpVaZAC8kuMLP
 5crX6lTZ6RbgUX1JNSg==
X-Proofpoint-ORIG-GUID: YgA5JjwCLBPu5Ys13Dycj4TWbdFQGvPo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+LD2SW8bLJca
 movSV6GM2KIxs8llUO+1OIEUxcmZoV60be8Z8jcCc1z+66a4o6zEkoDb28ILfp91vV8gKoIljIW
 XFYifI+ExxY9hPMSvvftsTRbVSbEpMo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16ca65 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=taHYzAmbKbU3wB60ag8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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
index 53c50b8d91cc..3f4b05eda0ff 100644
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
+	if (pmd_none(pmd))
+		return;
+	if (!pmd_leaf(pmd) && !collapse_pmd_page(pmdp, addr))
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
@@ -436,8 +549,10 @@ static int change_page_attr_alias(unsigned long addr, unsigned long end,
 int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags)
 {
 	unsigned long end;
+	bool collapse;
 	int rc;
 
+	collapse = flags == (SET_MEMORY_RO | SET_MEMORY_X);
 	if (!cpu_has_nx())
 		flags &= ~(SET_MEMORY_NX | SET_MEMORY_X);
 	if (!flags)
@@ -451,6 +566,10 @@ int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags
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
index cc0d148e842d..af65d40eccf2 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -73,7 +73,7 @@ void __ref *vmem_crst_alloc(unsigned long val)
 	return table;
 }
 
-static void __ref vmem_crst_free(unsigned long *table)
+void __ref vmem_crst_free(unsigned long *table)
 {
 	if (slab_is_available())
 		crst_table_free(&init_mm, table);
-- 
2.53.0

