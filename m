Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294041;
	b=dYosanEaAXrNEuUvKIUNJ3wzAqOPMy+rxywpHNT/u8suAM1rTc6ToSWN7InrWvBV0cwr
	 S749PSidB1MCmFPW2NsJC3Oi2rYFuinvrhlqwFQhpek9/i0WhVwMPwMtEXddQCrLzdoRL
	 zjmDjZenc3s4oG/gDwRNxdHJs8IN11nTf+9vp6z8ggT0w1StAHz0UmXcd/Iem9x0M4GM7
	 ehfBvRKYP409gbOcyBl1t4Q0sykc54WBFkX6+qcLhGYNGdfz1heXljBjb6G3dWApD6VC4
	 QQ5w8AdCxEgoVuuvhaYrSZm9gQxWVsP8Oc9N33wWWU/NqPbfPA9x9SroIf4yrwlIPXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mWza6PpEy6SRrL46ouR4xTQy2c7BgJFmOqWWrp3Ur30=;
	b=O5exh2sDdiSLzWStisynkTtqCkfVWh3GeZCL7WX3JCgqNp0q16VAYgCs30+vtns+O+A0
	 oNUaMjEqItpNHMaPnCmEEv08nwrbco32Tn+75uny1/MXVGQeb9EwcFp69ZqITEsCmJgFk
	 tXDqgy9dI8McUGXSNAEup26WOPs3ZUiacfk0TfBDRY7E9TgU9L+LM/o9RNL2Z3YCUfWoL
	 z0QyR7x5cTvX8eKQpSi+QpRFs+kVMFEKDSpOnt0wRhFqPp7SODwEnBr3z+IFrGaDiPYTa
	 dYVCNXAvALrNhBjeLOByWcdl06d3i4L6f54yHJ5igzFy+FkqqF99swqjMu74eIy9iGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r15xt33r;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5522860A2616;
	Thu,  3 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5522860A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r15xt33r
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374fMM2737148;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mWza6PpEy6SRrL46o
	uR4xTQy2c7BgJFmOqWWrp3Ur30=; b=r15xt33rcbQXnezsL7YkehnVGkPKHhU9q
	0sVIBNZbQbApbtLcuA432/aUO+lHtarr/EOK/Wn6DUa/vwm2R+bHPQIK4NPnIgf1
	6v9q2hGnvjnowOh8qic/9EgJEDZuRPObe3LriOGdL2kJUQdsb8qx1vBPUs7ZFNRZ
	fibjGBh5Lq94d941wxcG1YISMFrUgDrdVvASmpHWDUzUGDyaFaQompq/40rJw9wj
	pFj+4cBneOyZAYEYstn0Y9gNgWr4eiVWt81kvqc3Bhfs9nVeKWIQoW/3SDB4wQbn
	yoXJ4xi0ynYO3pnjVn0HSs4PZALEs5V8zt6+PTXA9jKJD+qVneZKg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkuefs3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJELL406148;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w90tv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXmS631523476
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 107322004B;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E5F9320063;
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
Subject: [PATCH 12/17] s390/pageattr: Mark intentional 4k kernel mappings
Date: Thu,  3 Dec 2026 11:33:40 +0100
Message-ID: <20261203103345.1206548-13-hca@linux.ibm.com>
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
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=HWN7i2yJRyHktQOvCT0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX9kC5f237r6iw
 rWbmMVgM57FqgoOrlDAeOrSo0X11k2T09LZ38hGjNd81cWuQH5n3GMWXeXHFHLvJ+4CvjWPDiyU
 E7ZY5wF5V/8O77G7pOqPdJtk7f9mBJdmwgN4CFJ7pH+g+NS0XtsaZrchhd9W7UArK6BTDcDTMEy
 5CAtRZq9V5AtSssBYblI0Gf86eEBa1Aip+kmRAIYkyM64ZLt5d1N5zP+UJGdzl195WvuhkfWQry
 rZ/a/xYnrlQXjBCjKPPj0ze8hoM/vCe8TsxFxbBjV15lqDA7g1G7gUJtlKz6ZXLSeC4StwpBWKJ
 RhmAdXnpyR4l0Ad8k1AcRSKZsFmt5/GdmHeo9lhFF6GNGWW9ptQgNo+xAjRHepUadm0lR5JNdmW
 tKagpkChvx5Kz3rGBm9d421UQBl04PwALQHxjfaSmuXZw2hFCSDRBPasvd/KkjQ1yE615atSQVg
 VvgxcAx/BZHvHLow9vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX8nyq7uFocNc3
 JxG3P9TsvEFLvoUeKnF0Uj9HcfFoHrvfyY3qU5w+4XLBcam74bdseAIdNdVwy0e18W1DohrZx/I
 8sHa0eIhWknnsCdwfF5OuBosNXJ96ac=
X-Proofpoint-ORIG-GUID: mdsUrdIvWwdTDqR3ARwVZOLCzy6W5S-2
X-Proofpoint-GUID: mdsUrdIvWwdTDqR3ARwVZOLCzy6W5S-2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030040

In preparation for collapsing kernel mappings, mark intentional 4k mappings
with _PAGE_KERNEL_4K (reusing _PAGE_UNUSED) so they can be distinguished
from split mappings and are not collapsed back into large pages.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h |  1 +
 arch/s390/mm/pageattr.c         | 13 +++++++++----
 arch/s390/mm/vmem.c             |  2 ++
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index a09055f3eb58..2f21ce7b545e 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -183,6 +183,7 @@ void setup_protection_map(void);
 #define _PAGE_WRITE	0x020		/* SW pte write bit */
 #define _PAGE_SPECIAL	0x040		/* SW associated with special page */
 #define _PAGE_UNUSED	0x080		/* SW bit for pgste usage state */
+#define _PAGE_KERNEL_4K	_PAGE_UNUSED	/* SW bit for kernel ptes which must not be collapsed */
 
 #ifdef CONFIG_MEM_SOFT_DIRTY
 #define _PAGE_SOFT_DIRTY 0x002		/* SW pte soft dirty bit */
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 2b4c574da474..28f1e5fb8e01 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -106,7 +106,7 @@ static unsigned long pgt_apply_perm(unsigned long val, unsigned long flags, int
 		write = _PAGE_WRITE | _PAGE_DIRTY;
 		noexec = _PAGE_NOEXEC;
 		invalid = _PAGE_INVALID;
-		mask = PAGE_MASK;
+		mask = PAGE_MASK | _PAGE_KERNEL_4K;
 		def = pgprot_val(PAGE_KERNEL);
 		break;
 	case _SEGMENT_ENTRY_TYPE:
@@ -138,6 +138,10 @@ static unsigned long pgt_apply_perm(unsigned long val, unsigned long flags, int
 		val |= invalid;
 	else if (flags & SET_MEMORY_DEF)
 		val = (val & mask) | def;
+	if (flags & SET_MEMORY_4K) {
+		if (type == _PAGE_ENTRY_TYPE)
+			val |= _PAGE_KERNEL_4K;
+	}
 	return val;
 }
 
@@ -161,8 +165,6 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 {
 	pte_t *ptep, new;
 
-	if (flags == SET_MEMORY_4K)
-		return 0;
 	ptep = pte_offset_kernel(pmdp, addr);
 	do {
 		new = ptep_get(ptep);
@@ -172,7 +174,10 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			goto skip;
 		}
 		new = pte_apply_flags(new, flags);
-		ptep_replace_kernel(ptep, new, addr);
+		if (flags == SET_MEMORY_4K)
+			set_pte(ptep, new);
+		else
+			ptep_replace_kernel(ptep, new, addr);
 skip:
 		ptep++;
 		addr += PAGE_SIZE;
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 0436b81d9bc5..56f88fb25784 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -189,6 +189,8 @@ static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
 	pte_t *pte, entry;
 
 	prot = pgprot_val(PAGE_KERNEL);
+	if (direct && debug_pagealloc_enabled())
+		prot |= _PAGE_KERNEL_4K;
 	pte = pte_offset_kernel(pmd, addr);
 	for (; addr < end; addr += PAGE_SIZE, pte++) {
 		entry = ptep_get(pte);
-- 
2.53.0

