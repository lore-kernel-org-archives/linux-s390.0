Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294035;
	b=2xebkMZYmLLNx/rSiu540qME29bdNRyEUHlscMhkE2pQshm4vPlAne1KWBxHqBSiDG2q
	 TEOA88i8HWDcvn34Atr/AT8jdT7YhUipJuje2K04Nij6Nzm5lQdrrLtq+EaXMU/1s2iTp
	 PRDfYmeJ2EvbTujEwrKvRnv4vhvJg9rGaE66phYkDptEPQLFpLnumYt7DhPOZ1gvo5C31
	 Pz7dWbBGoZ4yua/j7ZMmLv8aZknTW7+saIDDZBL0TSQJhouUTR6KRdDecRxjrXhaSyu/L
	 2Ft5jYyvPwbYx+lmdUw4m/p6rFLw6AJVCOvCYCnoKaczljdyUVfqSOu0TNqIjqpXNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aGs54IyMKPD6TPxFK9YE44HCX5EKzgemKt9y0TF/2nI=;
	b=JUvEPPipCMZ5E9+p2+oua5hUSYFj9CjQih0uJOspI8wkmhjldA7j91kygsdyOh6zwo1o
	 EkevpmrmTgrixLp7ishAczyyWPSnfc5L1k7+RUNUePXOH31ffLTJZt0A5dUO4qUTcCTnK
	 I6NjeYXnSIQ2RTiNyzcSINQcfAWw0R/8TJgQWwNLl96cAorXJSyfb6fh9WK2Ult3212Df
	 PWXFUqN1EIhFv/VrSU6bccPkG4yeUyCWRuPpoEj0FpUNL11plCL4gaWHRyzzcJ14uKh//
	 KuBnEyZd76ZaHbiVcgS3F3vyjrJunAg2/t/Qp9nh8779Iau2PcTO4kkc7CifPMxfwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nQpeUNC5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB71F606A68F;
	Thu,  3 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB71F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nQpeUNC5
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374iAe1098715;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aGs54IyMKPD6TPxFK
	9YE44HCX5EKzgemKt9y0TF/2nI=; b=nQpeUNC55f1JkfHugBPSSGrOPqztkyQ3m
	hOaBwbJVTcDoF03xJGfuvS5QtkoXHfxoAI7xPY5XFw4nZ6IHOKtNhJaeLbiUAgal
	fnddCwkVqT7MdEhTbcO8ZsJfZfhjFXxTOJpv924xQLrhAFbFfPzXxvARSlAB641p
	VkqwaIlzXG/nzzpPLVrBjA6JIQar+Z8CYqUhbqnAYxZx+YFhK7EnoOCfUiC0imFE
	Uw3bcGQchYT9Z60JVthrjHYF8WuauBKct3fmHItI4YkAHj3/AYoEeu35WHQCp0Fr
	DsygZBDANo98w7I/k0NfyRl2YQZrv3rGDZK4eOESnIAUSx7FSJM8g==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtee9s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJND8406255;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w90tu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXlxZ50397678
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE00D2004B;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9FF5B20063;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 10/17] s390/pageattr: Use common helper to change kernel page table permissions
Date: Thu,  3 Dec 2026 11:33:38 +0100
Message-ID: <20261203103345.1206548-11-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: dpesmbsrSJBrkqWwKkEeDm0cwP-FatZn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXyi/YFm/DZLjZ
 DhBdCjNcqoOut/CTbKOBL29l0zVPdSh2NGwj8m/LNBfkI8VAyPLOGfP3+DKdTyQ9Gwy9TcUIDCa
 9JdxC2HBXAGKEVTPztLb8DDM9I8sYMg2D9Caa/qTUFArJn9eyZ16RcLtQTjZdWncVsn3iSAnTfK
 wtt2lT2mWIZF7I20vZ6N5b2O4kSbNAEevWettbpTnCbHg4j64gXPZb0i+yLnw9suvAlZNtcGWiT
 TTYiN7Fl4bvU3ZAi3+kS7QnFqJnzRVU2jyKeY3gk0OABhHv6yzTIKpKHExMQ+hN3W0pkp/JEKwt
 PRUbcfeB9iOdO1QPfuACped2gqrjoivabD4NXsvtDw1lLLZWA7ubMAtajJhuF4MGIxu1HYjbuGe
 4rPc/Vh05dNwj8PSjync3Fx9pL/GReBt1suttRAD14WCM5odd9MVFJoshRGE5bkhZPI/XXKRUAD
 BGm6pIDSd0ieGb2Ro4A==
X-Proofpoint-GUID: dpesmbsrSJBrkqWwKkEeDm0cwP-FatZn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX2fXWM7A8QsEF
 nmT01nGfWvT1+BYQf+gJ1I3v717CqtCKUR+EvjEHARYgblHivmEOtzJf2c2d46EZrrA/Z+pFIhY
 oOtG9pHMYUSjD9KNlwGox/1sGDpsLUE=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b114590 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=59mswOMwS_pIX94Q7D0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Introduce a common pgt_apply_perm() helper across all page table levels
to modify hardware bits directly, instead of using user space helpers
like pte_wrprotect(). Make sure software bits match PAGE_KERNEL and
PAGE_KERNEL_RO.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/pageattr.c | 126 +++++++++++++++++++++-------------------
 1 file changed, 66 insertions(+), 60 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index ae9171d9259a..980f32bea83a 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -93,6 +93,69 @@ static bool is_identity_range(unsigned long addr, unsigned long end)
 	return addr >= __identity_base && end <= identity_end;
 }
 
+/* Page tables have no table type bits, use a fake type */
+#define _PAGE_ENTRY_TYPE	-1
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

