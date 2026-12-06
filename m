Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581784;
	b=PTYo13HuEXS/cDW6UkMUIGPmaeypJ7jZ6RsAauUpTIEl2gSSjeSeTFKA8GLxeqShORXL
	 Dkfy9tgJHS1VYvGmTxe3JjmEC++wSiMbiMAsN+M3VV4XBvov5+xx2Y7USA1WmIURMxGpA
	 RwsEDH62zDFM/ehQjzztOB6KKO8T1SL4hXrZO7nvWMhJGaVoEEupNouORiZm2dDRO+Tkw
	 b//4gpndq/x36+2AcyXHLzSG94ucAPheT8Y2OjHylE7/YKzIoBC4Ak53aOC3Wf5ywOXVL
	 3wc3V4yigTCCl4aZ5BdPrDMQwOnQiDNoOXzZfItsjPqXaWmj3jyImRvkU2M7kQGt0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VXaHE9AdKRpgIjrq0acmnPf0V3Tw+Vzeo1fQhbWrgac=;
	b=CASEr4kbsbXpRJLuf2d10Pt/EPRzcdjCazOZpJBKXj+6P4qg9B2vuWZ+xIAxp7P5B/84
	 bX/ffQgaXZ0P7BAcNHGbYFOzLsLo5hgB97r1L8bck+SZZ+hLRcbbzfyB9lTP1dXuE7h70
	 JIJvAvZ5j6E+H+kkJx+bhX7FQszwaJnWt6FlM/eb7ib82149VTeElkNWlMEkeTVBDT7Hu
	 0HgOC5aH9MMPzp6jIX7xzKXLct7eTriCHZFowi4ZIHgOf8xw2wi4vX+lGiVS6E1rqnVi6
	 7GQwsvWGOJfRr6OCeZ7bxuktq3mlAw/qS8RcOTLe+gbOQLhuaf+XN7mJneYK3MTfEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GJv+pQ5m;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7888606A692;
	Sun,  6 Dec 2026 18:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7888606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GJv+pQ5m
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0DHJ2431587;
	Sun, 6 Dec 2026 18:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VXaHE9AdKRpgIjrq0
	acmnPf0V3Tw+Vzeo1fQhbWrgac=; b=GJv+pQ5mPNRm0baN94ujICqnpYbvfuBZw
	RMgPWQf73an5s7A4lXa4+NxiV9KUBPWb9AWdIWhQe0QKh4cBfpQpip9HL34JOttn
	L1BA9zGtv9V7EoI7G+IcgSgFjVaWUVdGzotWbPHWhqMiP9xvUlvyETyLrB5kS2a0
	pWyJmmsZMYcpjpVCSEE+YIttmZl0iDfFikdwZamt/KVeparDSJLofN6+/J4sUgbl
	uhLYpit/AYqIjhUdYPzjG9wmWz0kaPymc9oH0lIPqfuN8yHpLlNgkiJJM7PWXtSS
	v1MP5JLxPBB+0BJ1ukjeQaVLTjs8IZMROVwnWsTK0qpjI7YZKeUjA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qddyt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:41 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnYqm120774;
	Sun, 6 Dec 2026 18:29:41 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gt66p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITeUb17564366
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:40 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EBA05805A;
	Sun,  6 Dec 2026 18:29:40 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B075658056;
	Sun,  6 Dec 2026 18:29:38 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:38 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 16/20] s390/pageattr: Collapse kernel mappings after changing page attributes
Date: Sun,  6 Dec 2026 19:28:46 +0100
Message-ID: <20261206182850.1758673-17-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Proofpoint-GUID: oujg41290HZoY_rVt41ELBNEVdbgVpgt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXzz82RIkRdknu
 eBLyT7xYMMCkHfnkWUimI9Eh4d5k3TacnfDD0jo23b8bApkbqCent+lq20ipyMRPug7zWRglsLq
 Mp9EqM0r/oi9oTFef74JjGkK2d3T5I7sCsn7GFhM052YwtMdFV81lRuWlDkaOtti9O7RWW+6HlU
 9MvaAorvI5ZVOxfYloh2FOSN1mPLvmVE75CAzWImwjpOhlxtExiUc7kJ0Jf9n2er2wNts2m1hC3
 eUBnwr+D3ll5Bn5CNWV6biJD0L3Z5kuwh6urWnCyDADruqYv8CjQIF5A2WaGvpv9aLxgSrVu75d
 9UcX+Ssuf+v6yzQKxmxTkSvKj51x+u5ETXnno83kxzOD7c3ThNfKuBJvgTxXvPmIAig12q5Oaao
 l1IluXNxu6gydqMKnOczr6M5fnETBeVxXii9SFx848RuPB6JXjzq9fzoQJMW+BcjlfUqmetxM5I
 QOabzQsRJIJHK75Hr0A==
X-Proofpoint-ORIG-GUID: oujg41290HZoY_rVt41ELBNEVdbgVpgt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX2kpFIUWbGE1h
 i/bDBjLd98e/+r+PvessNKDL5bae5q5VBD1xvxLpxI2Lcn42IkqVVAMxrOLmzzpZ1iBdnQcD3Sq
 Uh2vXu7Xmprx/sbazXli15tYPT+zpPI=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b15a995 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=taHYzAmbKbU3wB60ag8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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
index a529dee3a8b4..0d3534e8bc13 100644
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

