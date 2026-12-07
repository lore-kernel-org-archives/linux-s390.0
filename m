Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655718;
	b=T1+/QIL+rQ/HP7pd0C/nKUKKhpXUa7mNe6adBNtnbdPRUGMJ65LRzV3v9ekhHr0V6yNI
	 n0Yv4I9CaQ20i/iRYp4KI1mC9YfOGTt/8GN5gU0LNllRBP90pGB3k9EiHdua7OZNYtP+n
	 AuXzjLJkczt752alF9IWVeXufJwP7/PPxC9Gq2jJWQbFDNZ1PLiyuHGURRvSAENQMVExh
	 YrnUj2PBYdhm5geWyDaU0aGQ+xrm5W/pdXT0d751q6av/bbEQ/Lu/X4Qy6RkbPIl4DJiL
	 Gpo1MAlXbhbZhMUX3HDtt18IMCgqBWlee2JhLJYC14PhGUvkEMv3jjfkxLxmlYJp1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3EEprKrK5reWG/fFuaOjgqy3l9BrYIsYfKFs8Tf39SI=;
	b=WTodT5cxj3QfvPC5l/wGOWRR7Nojyj2amXYEF4tnEMdXB0qjmG8PRcOdhBaAk1vAfByh
	 ATrmQmJdqb88aafvvVXB0a67e3AtQzJDrqPB1LtabqFggVUqi7Cx/n4pmyZfxmoQwvs3Q
	 uUZ9iRk+Jjng0o3Iu57zJaleJ93IDze1OswM9aDF15Fkefn6NlNRMBmJakQqVis2Q29hW
	 NuspfEUHWF6QRO5z/sm8ExZo4vCPXcP5sdELEEzFPZsA5g455HR3gqHiTnjV5g1tjUaEL
	 jL1l7KjyyVqZ12s6qUARxvoMwPeWEs6FAMVWtr8Oqc06KKHYlyVgSw5OQ63RJYsDKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LxMhpGcV;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1BE60A3803;
	Mon,  7 Dec 2026 15:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1BE60A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LxMhpGcV
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUFoU1924318;
	Mon, 7 Dec 2026 15:01:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=3EEprKrK5reWG/fFu
	aOjgqy3l9BrYIsYfKFs8Tf39SI=; b=LxMhpGcVZTr56+t8tcA6U1acUaPrUHf2k
	M6SVMvTvXNG9CKv5WWpCHE+3d49VKx4htKoJ5ABqei1ZCNPNXT61O9p6Ct4SRAMW
	d2g81JBo3R7l6Dc0TIwXDLXveVyLSwisisW6jKWHDhFITjoRg+gJ+OZDj7qimGF1
	xHocvwaVl3oU+avL+uBobsUKWF9HWAy6kKqd6vOpjJMMnXF8BpM7bgY/MwoFdYOp
	ZMoYZUyz+x4xHb25lilohiZDuJNemqJfas5REjWznXJ9/H+z9oPfLdRLns5sszwZ
	f4PGYXVp3a1Fg68N0EGXX+xWw90HpcL4jI0D4fg7jTCUNVlVWgEwg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdc8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:49 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EH2s92278308;
	Mon, 7 Dec 2026 15:01:48 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpnvmj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1j2T3801750
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:46 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A827E58065;
	Mon,  7 Dec 2026 15:01:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50B2658057;
	Mon,  7 Dec 2026 15:01:44 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:44 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 10/19] s390/pageattr: Add helpers to replace kernel page table entries
Date: Mon,  7 Dec 2026 16:01:18 +0100
Message-ID: <20261207150127.1701117-11-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX0DSRGJEG2cDV
 ixa36IEppJiZdsyYYYGZcfKLuPDuwQ7/+rRhusYigcfTpZS2GtssmNDpCeX3YWvx+UGKex/Gy36
 edVwZXiuCC5qNGVe8odGDfsMjd57QuktR1657Vfk884yEmX10O5rHydXojw3fg5olr0NzBzBdp/
 Dc1c9JDdPehe9b45ZubLxIoVuT6hCYpyrgv7DNznI9vr7ZW6KOaXDFNRh21Kzx3JXCF8MVRpEdY
 ZJKfQxdpwC4SLBVZ33u8PfUedW8HyE1LHJmuonVJa+JadR3IJuFvB+bxT+Oq4srBUE9CGBubbml
 JYBYFP1FRYih/GdW43Dgv4eCxQ8gh4utY5TjZjy1DNjbtMPpsN1C1R1iQ6KikvaO1tWna+aRy68
 ev7DtsNRmB02VJ8x44yNucW7i4pF+nzA7lvIbD09t9mSXlVdukG1B2TLhD26nrxwgyBaCg+CDUp
 atT5ts1Bg6qksDOyjEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX1X6SzN5mPYN9
 dzC7bGpTg6Zy5Y4lCnbgg2VmMvUEiE5X+uIGEPrkeql7W6z2qXXXJ06PKxC5vKIN13Y2xa09KYI
 zihKyxmMou4vcBtpu/KXeRRwSxj1OcY=
X-Proofpoint-GUID: wWbi9fzzpPOJEH3U6T6XWVast4ojiVjV
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16ca5d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=SxT5cWqB_cYO2zCymNIA:9
X-Proofpoint-ORIG-GUID: wWbi9fzzpPOJEH3U6T6XWVast4ojiVjV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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
index 6d771229b558..9d83fcb149f6 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1691,6 +1691,30 @@ pmd_t pmdp_xchg_direct(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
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
index 9ca30ed46179..ae9171d9259a 100644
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
 
 static bool is_identity_range(unsigned long addr, unsigned long end)
@@ -112,7 +122,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			new = __pte(pte_val(new) & PAGE_MASK);
 			new = set_pte_bit(new, PAGE_KERNEL);
 		}
-		pgt_set((unsigned long *)ptep, pte_val(new), addr, CRDTE_DTT_PAGE);
+		ptep_replace_kernel(ptep, new, addr);
 skip:
 		ptep++;
 		addr += PAGE_SIZE;
@@ -156,7 +166,7 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 		ptep++;
 	}
 	new = __pmd(__pa(pt_dir) | _SEGMENT_ENTRY);
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 	update_direct_map_count(addr, PG_DIRECT_MAP_4K, PTRS_PER_PTE);
 	update_direct_map_count(addr, PG_DIRECT_MAP_1M, -1);
 	return 0;
@@ -181,7 +191,7 @@ static void modify_pmd_page(pmd_t *pmdp, unsigned long addr,
 		new = __pmd(pmd_val(new) & PMD_MASK);
 		new = set_pmd_bit(new, SEGMENT_KERNEL);
 	}
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 }
 
 static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
@@ -248,7 +258,7 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 		pmdp++;
 	}
 	new = __pud(__pa(pm_dir) | _REGION3_ENTRY);
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 	update_direct_map_count(addr, PG_DIRECT_MAP_1M, PTRS_PER_PMD);
 	update_direct_map_count(addr, PG_DIRECT_MAP_2G, -1);
 	return 0;
@@ -273,7 +283,7 @@ static void modify_pud_page(pud_t *pudp, unsigned long addr,
 		new = __pud(pud_val(new) & PUD_MASK);
 		new = set_pud_bit(new, REGION3_KERNEL);
 	}
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 }
 
 static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
-- 
2.53.0

