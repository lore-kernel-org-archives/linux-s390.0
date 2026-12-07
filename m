Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655716;
	b=L61m8AcuDx+14sqRdbGKryQki37aJdeB/d6v+Do0Tyq3pnfeAFBnri7wQ35eK+OTb6qQ
	 0jL21jdONheZe7P7CXX9kQA6nA74jQKitg7bcFSOo/o9ki3QthsnlTUcaX9yUeSAuuZTn
	 uPdSZQTK3dpONGw+LaPFiD7cPxonXMc2cOaZBKna1WT3pJdoao/8qBUPLM6dQsXCFuXWN
	 wQfgROUjdw7r/gsB1rXlne0GrQz0S9cvxGf7/Y3mjnu2WwJu9puxIjWAxa0eHAdQnrCqI
	 JwMldTVR4PUVja/saAvGMMu6ACNW7Hk4oXCs78M0AAcjLF+4G+RxORPvgXnkcNkKbLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mxqzf+LLfGkK0muW85eGqRC91m62wZ8ymtA4N/iExuI=;
	b=yMJ6tVSutLU2czcTK86bGh8E/aJGciYe9StJu3xl2cFguE1FV66YnRtlXX/09KyKz8rt
	 qt8TFQ7EvBkN/tPRpreBY94pFVCx5xBXuiT2MxmImS7VtaLs0HhiCixEi1EVg7o8AZ0NJ
	 8DZD8JkBfPt7kGueOZ8hfU+XfE+akQPFjBG0vbnC3X510TK0WbJJysVsIyoxaJeSIHS7n
	 wayUpX1II8kIOUD5/eYOdZSzp52YYdOwFYVWZHfrUN9qc1A7RRDxtd7BN1Thg+5W1WwUt
	 n9mAswuZGib58XM3CskUfR2M4IOTq8xIRRIclr7zfR6gjV+g7ENcomc5sOHElnYDIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=glnE8zpA;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C888160A2615;
	Mon,  7 Dec 2026 15:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C888160A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=glnE8zpA
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AURhH1898774;
	Mon, 7 Dec 2026 15:01:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Mxqzf+LLfGkK0muW8
	5eGqRC91m62wZ8ymtA4N/iExuI=; b=glnE8zpAMD5iYCUvVeuEppvJ0XRxosCpg
	kPsGG9IdPMdhZyUG8chCrUi3uLYrv9mI1Wm1MTVo2d3leUh8G0ChYXYi1lKmQhuN
	LZB+ROKpGDPEF+aH+adUwTOg2DEAaeAtnGhRuZCWqJ2XoHY5SGMtYkBajepv78g3
	/0NhtAivlwcqegURJQMf/3ITep10WjOORbCXm4mj6yWdQ/D3eeipW5gTzSGSSS6o
	TdzIA+9IjQVeExCL/5HUadSnBDpc8GEWFfKu54jrBNncfwNmbGXHOEPXBhy+FwWc
	3fbwJP9bNTBKU/j+Lqa60mMQVSduAqetv2sE62+pBE1SslqWNsoHw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9eqe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:49 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EJntS2278362;
	Mon, 7 Dec 2026 15:01:49 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpnvmq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1mGI30016150
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:48 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA67E58064;
	Mon,  7 Dec 2026 15:01:47 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8C0058057;
	Mon,  7 Dec 2026 15:01:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:45 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 11/19] s390/pageattr: Use common helper to change kernel page table permissions
Date: Mon,  7 Dec 2026 16:01:19 +0100
Message-ID: <20261207150127.1701117-12-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca5d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=6dyvQ27te9DJMCJiENMA:9
X-Proofpoint-ORIG-GUID: zllBIXY6vejHApqwB4qZrcvaQilV4cse
X-Proofpoint-GUID: zllBIXY6vejHApqwB4qZrcvaQilV4cse
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX93ggTg6ex9wx
 CkurFVrNpqVjN94LE0TN/K4OyKr6WkAu8rXjN4LznXtTGL7rSefCKmk22XzmjqZtkcuyWdD+iVq
 NY+IrdhpCA61HLKPwVNETgmHZeYA6is=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX1QDQ/cObLWsF
 mRHTFJ4VulrDEgAE8ky9hG+Qb3mib8/rSybChDJalTpj7EBJQmKdppkpqZVAhpGMw7neylh9qvx
 Ij+1CzJ1v2pAzNbPFLU+DJ3cx1YACXlEKs166f7LPZxFROkaRlg+ZBiT7k6CuXf4hIlJ8seVG+X
 ziajWGJVhMalP9KI8nRFsw9kcLy7SgfNHkCpprwpbVziH+RWoYA4xgN7InFLZWzE3D0rK/I6zoX
 8Aj9wQsqO3iiM+gYede5AI+KSRMEALzO/xfuUzasjLHU7kIr02Xrq27UpAGvZ3BEVumDKq22MdY
 1euRxVC7Ho79FUL+t+jbHiLhwz81S46jz5qblEdm0IL+Iq2pCvE/5wsakgfLH35duLM0RKRJkHz
 QkQOD4EERZ8B/n55S8i6rgO5vL9Am0HzZJfwBVlimrqZrDoswAT5RAiexFsHNL0HyRSESR4j0fK
 5BIhhRzrDxlidI5CqQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Introduce a common pgt_apply_perm() helper across all page table levels
to modify hardware bits directly, instead of using user space helpers
like pte_wrprotect(). Make sure software bits match PAGE_KERNEL and
PAGE_KERNEL_RO.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h |   1 +
 arch/s390/mm/pageattr.c         | 126 +++++++++++++++++---------------
 2 files changed, 67 insertions(+), 60 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 9d83fcb149f6..48452f1c5546 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -310,6 +310,7 @@ void setup_protection_map(void);
 #define _SEGMENT_ENTRY_NOEXEC	0x100	/* segment no-execute bit	    */
 #define _SEGMENT_ENTRY_INVALID	0x20	/* invalid segment table entry	    */
 #define _SEGMENT_ENTRY_TYPE_MASK 0x0c	/* segment table type mask	    */
+#define _SEGMENT_ENTRY_TYPE	0x00	/* segment table type		    */
 
 #define _SEGMENT_ENTRY		(_SEGMENT_ENTRY_PRESENT)
 #define _SEGMENT_ENTRY_EMPTY	(_SEGMENT_ENTRY_INVALID)
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index ae9171d9259a..7e1e99329598 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -93,6 +93,69 @@ static bool is_identity_range(unsigned long addr, unsigned long end)
 	return addr >= __identity_base && end <= identity_end;
 }
 
+/* Page tables have no table type bits, use a fake type */
+#define _PAGE_ENTRY_TYPE	(-1)
+
+static unsigned long pgt_apply_perm(unsigned long val, unsigned long flags, int type)
+{
+	unsigned long protect, write, noexec, invalid, mask, def;
+
+	switch (type) {
+	case _PAGE_ENTRY_TYPE:
+		protect = _PAGE_PROTECT;
+		write = _PAGE_WRITE | _PAGE_DIRTY;
+		noexec = _PAGE_NOEXEC;
+		invalid = _PAGE_INVALID;
+		mask = PAGE_MASK;
+		def = pgprot_val(PAGE_KERNEL);
+		break;
+	case _SEGMENT_ENTRY_TYPE:
+		protect = _SEGMENT_ENTRY_PROTECT;
+		write = _SEGMENT_ENTRY_WRITE | _SEGMENT_ENTRY_DIRTY;
+		noexec = _SEGMENT_ENTRY_NOEXEC;
+		invalid = _SEGMENT_ENTRY_INVALID;
+		mask = PMD_MASK;
+		def = pgprot_val(SEGMENT_KERNEL);
+		break;
+	case _REGION_ENTRY_TYPE_R3:
+		protect = _REGION_ENTRY_PROTECT;
+		write = _REGION3_ENTRY_WRITE | _REGION3_ENTRY_DIRTY;
+		noexec = _REGION_ENTRY_NOEXEC;
+		invalid = _REGION_ENTRY_INVALID;
+		mask = PUD_MASK;
+		def = pgprot_val(REGION3_KERNEL);
+		break;
+	}
+	if (flags & SET_MEMORY_RO)
+		val = (val & ~write) | protect;
+	else if (flags & SET_MEMORY_RW)
+		val = (val | write) & ~protect;
+	if (flags & SET_MEMORY_NX)
+		val |= noexec;
+	else if (flags & SET_MEMORY_X)
+		val &= ~noexec;
+	if (flags & SET_MEMORY_INV)
+		val |= invalid;
+	else if (flags & SET_MEMORY_DEF)
+		val = (val & mask) | def;
+	return val;
+}
+
+static pte_t pte_apply_flags(pte_t pte, unsigned long flags)
+{
+	return __pte(pgt_apply_perm(pte_val(pte), flags, _PAGE_ENTRY_TYPE));
+}
+
+static pmd_t pmd_apply_flags(pmd_t pmd, unsigned long flags)
+{
+	return __pmd(pgt_apply_perm(pmd_val(pmd), flags, _SEGMENT_ENTRY_TYPE));
+}
+
+static pud_t pud_apply_flags(pud_t pud, unsigned long flags)
+{
+	return __pud(pgt_apply_perm(pud_val(pud), flags, _REGION_ENTRY_TYPE_R3));
+}
+
 static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
@@ -108,20 +171,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 				return -EINVAL;
 			goto skip;
 		}
-		if (flags & SET_MEMORY_RO)
-			new = pte_wrprotect(new);
-		else if (flags & SET_MEMORY_RW)
-			new = pte_mkwrite_novma(pte_mkdirty(new));
-		if (flags & SET_MEMORY_NX)
-			new = set_pte_bit(new, __pgprot(_PAGE_NOEXEC));
-		else if (flags & SET_MEMORY_X)
-			new = clear_pte_bit(new, __pgprot(_PAGE_NOEXEC));
-		if (flags & SET_MEMORY_INV) {
-			new = set_pte_bit(new, __pgprot(_PAGE_INVALID));
-		} else if (flags & SET_MEMORY_DEF) {
-			new = __pte(pte_val(new) & PAGE_MASK);
-			new = set_pte_bit(new, PAGE_KERNEL);
-		}
+		new = pte_apply_flags(new, flags);
 		ptep_replace_kernel(ptep, new, addr);
 skip:
 		ptep++;
@@ -172,28 +222,6 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 	return 0;
 }
 
-static void modify_pmd_page(pmd_t *pmdp, unsigned long addr,
-			    unsigned long flags)
-{
-	pmd_t new = pmdp_get(pmdp);
-
-	if (flags & SET_MEMORY_RO)
-		new = pmd_wrprotect(new);
-	else if (flags & SET_MEMORY_RW)
-		new = pmd_mkwrite_novma(pmd_mkdirty(new));
-	if (flags & SET_MEMORY_NX)
-		new = set_pmd_bit(new, __pgprot(_SEGMENT_ENTRY_NOEXEC));
-	else if (flags & SET_MEMORY_X)
-		new = clear_pmd_bit(new, __pgprot(_SEGMENT_ENTRY_NOEXEC));
-	if (flags & SET_MEMORY_INV) {
-		new = set_pmd_bit(new, __pgprot(_SEGMENT_ENTRY_INVALID));
-	} else if (flags & SET_MEMORY_DEF) {
-		new = __pmd(pmd_val(new) & PMD_MASK);
-		new = set_pmd_bit(new, SEGMENT_KERNEL);
-	}
-	pmdp_replace_kernel(pmdp, new, addr);
-}
-
 static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
@@ -221,7 +249,7 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 					return rc;
 				continue;
 			}
-			modify_pmd_page(pmdp, addr, flags);
+			pmdp_replace_kernel(pmdp, pmd_apply_flags(pmd, flags), addr);
 		} else {
 			rc = walk_pte_level(pmdp, addr, next, flags);
 			if (rc)
@@ -264,28 +292,6 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 	return 0;
 }
 
-static void modify_pud_page(pud_t *pudp, unsigned long addr,
-			    unsigned long flags)
-{
-	pud_t new = pudp_get(pudp);
-
-	if (flags & SET_MEMORY_RO)
-		new = pud_wrprotect(new);
-	else if (flags & SET_MEMORY_RW)
-		new = pud_mkwrite(pud_mkdirty(new));
-	if (flags & SET_MEMORY_NX)
-		new = set_pud_bit(new, __pgprot(_REGION_ENTRY_NOEXEC));
-	else if (flags & SET_MEMORY_X)
-		new = clear_pud_bit(new, __pgprot(_REGION_ENTRY_NOEXEC));
-	if (flags & SET_MEMORY_INV) {
-		new = set_pud_bit(new, __pgprot(_REGION_ENTRY_INVALID));
-	} else if (flags & SET_MEMORY_DEF) {
-		new = __pud(pud_val(new) & PUD_MASK);
-		new = set_pud_bit(new, REGION3_KERNEL);
-	}
-	pudp_replace_kernel(pudp, new, addr);
-}
-
 static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
@@ -313,7 +319,7 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 					break;
 				continue;
 			}
-			modify_pud_page(pudp, addr, flags);
+			pudp_replace_kernel(pudp, pud_apply_flags(pud, flags), addr);
 		} else {
 			rc = walk_pmd_level(pudp, addr, next, flags);
 		}
-- 
2.53.0

