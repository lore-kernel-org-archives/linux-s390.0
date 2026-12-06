Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581783;
	b=00Ug3/2ot1E6t2TcIAh1zV7JBz1YYXv0mblUTvTb/BU4iapg7WRuaySoeDAz5h/zgsy+
	 n6OPVCzib1mUgrEmdLLUTPB2cM4V7y6rmtyw6uD5rw01eZnxc45R76PWZZ4JsGCwNZQV8
	 /FBaL7Ne+O+XKiS4vWXNaRb8WQzVy04TW+j88Rf6HR6zfBTGVc4ej4NrKY+gDj4KGnaHL
	 0teHst0UBHmJq5Kosd0BrZTr6CXJL0HnDCFGPfPmOwPiSIg/Y+NJztfQRNvXwf0CFNqUC
	 V/rM72AkErydtc0ZO70iD0MFs3jk3IEZuOrCEGI3rZ119TAouZL+HySwlxTrh9wG3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pd/bDCG3wEaeLNQPZPsVDq5gBXlXawq8aP2SXoRyOcA=;
	b=tD8Re66/4HFp23UQiPXiwVrTHcZ1wp87zfWyWpa/mG+WDHOBf+0Q7ewmuAXtLQWbFLkn
	 +49DigLViLNm84YVtKMY9ISA2nwWYGnCJqquCOtkj/FxIVqK6b5LQs+aq6ZlzUTnZQtam
	 XP4nJLaJkmSkuoKAFnWQcbwpNaw20aIv5zoPlJ4p0ggAmEo21l6ip0dPZWPu0SiHBllFa
	 DFw/jfVWJoJQB8B3JqGrdQILygLvupSkNUEoQZv3PlBPWSpmlUnFgXiwqRiLK0NYL8moE
	 cUgS9c1+ez0LgNrrIop/bBkNubyniPOhmfBfYsSxiJkMdf/jEzdmHuTkffqI/Nr9+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pTZmanTv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF44A606A696;
	Sun,  6 Dec 2026 18:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF44A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pTZmanTv
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0GWi4071021;
	Sun, 6 Dec 2026 18:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=pd/bDCG3wEaeLNQPZ
	PsVDq5gBXlXawq8aP2SXoRyOcA=; b=pTZmanTvizLMNi7MpaUX7+3sa3BKBgxYm
	9TZL+ojBx8jOdTzl6iXDVfL/b37FSinKKw5om8UOrKHgmJf7HutVSKmbwmxjabxK
	D5CYljIoaYuJCaNhhrEsMFKwhiu8fyhmyo7NassjOqBxnmvy8L2NESqbD6FuIJe1
	rY0GYCyK/sqRIzzx5ZEq0QObI1kOTohZY9lyi6D4IGGbWAzft/Ljzxfr3kEZzrac
	0AVTbwKEwkWRskFRPFdj6sGeKOpK9dfHgiNuMEQmsO90cPTrJk/qUJhrDeNgrOVy
	ri2jSEO3pCkTHw77hcg4fjOTkhhaXNMhCvZJwOkWAiO3eSf8/uclA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rwat6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:40 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnHmU521321;
	Sun, 6 Dec 2026 18:29:39 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavje94-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITcbt9896498
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:38 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6DC4D58052;
	Sun,  6 Dec 2026 18:29:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C01958062;
	Sun,  6 Dec 2026 18:29:37 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:36 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 15/20] s390/pageattr: Mark intentional 4k kernel mappings
Date: Sun,  6 Dec 2026 19:28:45 +0100
Message-ID: <20261206182850.1758673-16-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b15a994 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=iBsCQq9xyTuhN4SBRe8A:9
X-Proofpoint-GUID: d89q1t1b1APQrSXreh7ydiMsyzRPLSbZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX4unFnqAVTi90
 IEmf9uQC67/bLWtuuv4YDcleVy9cUW6pBxndef9HD0m6kDF3Wv6cTXgfI/Mf1N7wgR/R3eiifp5
 jaXbBN/lO879kUN6sdGJckApk2b6NBiTNC5yWQXnxwPb2zIRwHtkxQG1tRZS0kZFKYRoEvcuE5P
 6fVCijS4kc7TVl2dLUlY1G8JenPcpHzwB8RiBESTy3tAaQ7CMhpV85uUUeKS6cxrGGXB5YE5uIy
 u8R6ZwzFnyWCPp6rGX5x9mPZ50NhuZO+hLeQIHVZc2F/6cTOIT1k470jGY/1B23shVp2OIQr/Pz
 jc/F8nMBEn0ytJW4K+8uRB1ayvVJiaYh+r7zSrygTEsWOX+hDIkfKYyKbCPqjOUgLz4IQWWcpAZ
 hD3cZB/wufntMWuKT9HSir4cNWfmxKi4sfm63nvVQTu83gOAsH5L0+9STprxjLb0uAaiHQu5C0i
 yNKSrmUeUcJZkpDrpNg==
X-Proofpoint-ORIG-GUID: d89q1t1b1APQrSXreh7ydiMsyzRPLSbZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX19w3AJZfZ6Vq
 3BO48HIyvcuueKIxY0hObT0wlRiewY4+A6NHnYraQygBGi2hYPPDOtDhEE/cHVO1haW8hRZRCuf
 Xx1VYPhQKZcXPcPf0Ish3BS+m6sQOGg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060051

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
index 2c3cab30bb10..a529dee3a8b4 100644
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
@@ -662,6 +664,7 @@ int __vmem_map_4k_page(unsigned long addr, unsigned long phys, pgprot_t prot, bo
 	if (!ptep)
 		return -ENOMEM;
 	__ptep_ipte(addr, ptep, 0, 0, IPTE_GLOBAL);
+	prot = __pgprot(pgprot_val(prot) | _PAGE_KERNEL_4K);
 	pte = mk_pte_phys(phys, prot);
 	set_pte(ptep, pte);
 	return 0;
-- 
2.53.0

