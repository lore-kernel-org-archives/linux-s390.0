Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655727;
	b=dClRMWMA+glg3uTcjOitzzLZe3DoCqkf5HaDQiqoMwP9ymdJewDKdas/05Hr8vq+UCLc
	 /JYMmTpGc8B1SwOZvGP8aebhfdG4x1IdJLFdRv3ziwkteq/7ZWSCrXkC1RCCrto4z+4J0
	 ZASAUasXX8AbR/NJdgWPBHx/vbV3tK23QgLnTdyv2Nf5hFHUhGPbiVSlEK+BeglQU1NjL
	 CP63QH3lDFCr4oZAUU8jZ0+XCSexY/55Nu2hwUlvX13vqYGYOiOjYJ8j8nON+ov+N4/HA
	 w+JzXX4zKAf/gE450inZE4PQgtp59fMjpi2g1haYy/OBru4s0NGb84u9g7r3CIOrDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0DQ50UEO6ckYi4eDcr+EkaWjsvnXdlbFCi50+RLdmyw=;
	b=Moe8OUwyQQ29s2iP3TDaY//Ue3QFjffLe3l+QZSu+eWtjVE4yFotUubeQY2CRt6hU2gh
	 sv8NOjriRq7FSp23crzwXvk+ww27EIeq959OCtVunq8ms+iOo1StWBxfiUPfVr9lBDfwy
	 Ymj/lpspipFmAn3ZmGC/ftuP0MvtHsSBz+Etu7jrbSq5wFEAVheCXmBYl+XJMDUbdzUDq
	 iq+m8bUVqXs/LB8PkOYRl8R4qwZkgZ9cRsaghOLIFvY2RFWEUpvL/ZDjGWH8SPMSxrDOs
	 qVCRJBd5nylR1cdnxgH3f+pXtafSUpf83bz4IrqR3wAYRBfJB/+VieY2hbe3iFQV3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BbIE1h40;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486E160A2618;
	Mon,  7 Dec 2026 15:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486E160A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BbIE1h40
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUKJo266287;
	Mon, 7 Dec 2026 15:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=0DQ50UEO6ckYi4eDc
	r+EkaWjsvnXdlbFCi50+RLdmyw=; b=BbIE1h40XI6bGjAIWZ4GbOG0LM6Im/JYX
	PoUVySdN600EP0w9rqAI7mpYLbp+Gsqc6HH03C63bKyfSuw7+ZAxn3By8mfEoKPl
	QkACLoMPg7QBHMMq2eWAunDQz8wssxNNW64l2AlDYkNhc7UitE4XdLpEZUbro0d6
	g4aOUvmUWh2fphGd6vXkX4QaG+GzQ22KDqgH5p/ZwhX6Y6nBuVFAl8YPPQmclARH
	17ys/B1xIwUh0tK8hc9qz1G0wostTjn8RoxLTF9O2Q2G4X3PuI5y4NdKYSnw/sXg
	rdocAcGtg7XhKfwOUfo2OZWR7/kvO/C+ZIxUqlpCwb2UF5WSQF+5g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qheup-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:55 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EJYvZ1243123;
	Mon, 7 Dec 2026 15:01:54 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gwj3f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1qBt62849326
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C685F58061;
	Mon,  7 Dec 2026 15:01:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EEC05805D;
	Mon,  7 Dec 2026 15:01:51 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:51 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 14/19] s390/pageattr: Mark intentional 4k kernel mappings
Date: Mon,  7 Dec 2026 16:01:22 +0100
Message-ID: <20261207150127.1701117-15-hca@linux.ibm.com>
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
X-Proofpoint-GUID: 45wJNzzq8UtbGlljXak4zWhbAYgoGexd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+o+Dzn5rKTAP
 9+qZbXkHm66oyZ9Cl4Wl5ej7eJlsJ6TDPWXx/xcyWfKNO9KD8v1mss2pm/xhMbTkoAOjtNpVZEl
 RB/e6Y5xFb8fM9GUcl5BldvyrQm+voIxjjEUf680blSWvUXkB/PpwRWdBnCI5t6QOw/Cc8O2fJG
 qNhMUb93uSrh7UhDLzRNB7aqZoyirTvdma7+RtK9hKLRHxW/OM5LR5NmOZisqSxE0XT18D8hE0E
 O4SaiYZqQq+ErABzyQiRaTLBsD1uGUXU74JEHfWFnXmCJc8ragKsXzGEDjla+4ggS82u7XLt3Wg
 6Pq2UpIXsOuh3QCiVFeaFrVq0pHr1T/8fKDsOaxWemI2chUyWv3N8p4DT+9xw0QJ4oI/a431SrN
 DzkTfmsMsHfUN2/L2dxhUm0SWb6NhPEiSn5Q/E+khkco28/9qgrAU+uICi4tk3gJe5RLpCNYH4S
 wosezpGVA6fmksfU/xg==
X-Proofpoint-ORIG-GUID: 45wJNzzq8UtbGlljXak4zWhbAYgoGexd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXyfOgPKIcJcJS
 oLe9mtGAMT398A/x2eUcALm3xnUnkxMj9M2DmJa08pC5Ws+c9ZdpQy8MaYemzs3KXmj2ZHgYB1k
 P/ibLPzncRzjjkj9vg/wbDxyDeUXL6U=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16ca63 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=iBsCQq9xyTuhN4SBRe8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

In preparation for collapsing kernel mappings, mark intentional 4k mappings
with _PAGE_KERNEL_4K (reusing _PAGE_SPECIAL) so they can be distinguished
from split mappings and are not collapsed back into large pages.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h |  1 +
 arch/s390/mm/pageattr.c         | 13 +++++++++----
 arch/s390/mm/vmem.c             |  3 +++
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 48452f1c5546..ac7e84c8515d 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -183,6 +183,7 @@ void setup_protection_map(void);
 #define _PAGE_WRITE	0x020		/* SW pte write bit */
 #define _PAGE_SPECIAL	0x040		/* SW associated with special page */
 #define _PAGE_UNUSED	0x080		/* SW bit for pgste usage state */
+#define _PAGE_KERNEL_4K	_PAGE_SPECIAL	/* SW bit for kernel ptes which must not be collapsed */
 
 #ifdef CONFIG_MEM_SOFT_DIRTY
 #define _PAGE_SOFT_DIRTY 0x002		/* SW pte soft dirty bit */
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 14defce602da..53c50b8d91cc 100644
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
index 46a5ba2d3713..cc0d148e842d 100644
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
@@ -661,6 +663,7 @@ int __vmem_map_4k_page(unsigned long addr, unsigned long phys, pgprot_t prot, bo
 	if (!ptep)
 		return -ENOMEM;
 	__ptep_ipte(addr, ptep, 0, 0, IPTE_GLOBAL);
+	prot = __pgprot(pgprot_val(prot) | _PAGE_KERNEL_4K);
 	pte = mk_pte_phys(phys, prot);
 	set_pte(ptep, pte);
 	return 0;
-- 
2.53.0

