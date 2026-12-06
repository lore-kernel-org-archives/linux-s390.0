Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581770;
	b=W4YNdVdiPuiTNa+YO7BvMSXW9sQ3cTqyvhMnZWbL7HJIv+mksKj6vRDoDQf/A67q6DrZ
	 b2u0fDQRRDVZACM/0ulL98Tvu5Hqcy4uZB/ivrc/zx/QRZ1WCrTcWhpmQrFHj5SG3aaOx
	 bMvsY/alAPnZDg6vkV/tbwMVd1aF7mGBthiO+624q5BEphzevJgrwpe1w5DzWKQRCFka7
	 qjvucKS9gX9FWL+3FsRd9Em/WbVyaStr+1UcIghX+fR4KXh88f8AhZa6mfi5OQnlCSlu3
	 pOrHjSXhNPz+EgImFxFrYfazAtgELkSDbIuvmi5hNf0IY8OeOOnFTuNrZXOydu5K/mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I6DN8i0TYS6U96/0u1kaZX0byEPx9UYhsMu9ENPrcFA=;
	b=19Mm8ijTm/eQ2urT2beQ2m9O4ail96Vn7kuFgdXJYE3UVcwtqMxJT92n1ugpue4IvVcM
	 nmCoVkAY7DQcgaSkhhZVAvnQbSEF4EeL9xBdw013RhpFW+CU7Q7KY8Fp7oKESOz5etf6u
	 w5+2yNPDwyFVZSs67uSemYcbscgwR4BXh3dzeakdIpP1C+oI9A/Cx4m/H06Du//nb4u33
	 f3SqNH3DyrqQduVGBWFXwEksH/3dT153Zu7kXuOh9EQ06bVpvVx51cJ+QzBWtP6iEfvrp
	 367xIWpoJvc+U4S295WVVbw2Xfk8YNyAN9oITW0xsi9faCbt5YvuLjfRJJ3iZMXYyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qTEtXBUu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A593E606A692;
	Sun,  6 Dec 2026 18:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A593E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qTEtXBUu
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0jHD2432465;
	Sun, 6 Dec 2026 18:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=I6DN8i0TYS6U96/0u
	1kaZX0byEPx9UYhsMu9ENPrcFA=; b=qTEtXBUuCV5BNayb2Og9ftKcISd7+Zxws
	B/6ky5mgf+K+AXSiR8wDiF6/K8K/mWQb9Hn2/rNC3Kdeo11O1zvpkKNvuSDqpL40
	iCYUKdRdlxEIwe4swXvWcRsimS1uX6vIsp8i5fPpf2oalHUZ1jSzv92tKMgMYp6L
	/PQQpLTWYkYwb5w+S8B8vPGKU/PKQ2gc4cMvgOPdOD/MVmsLBTsgiT3lyPdWXjRu
	5uOJWSncvwAyJ2DteVL5enwwWYiWqS3+UlFhuGiCfAK6cbG0gLy0o2SDKynbS8ic
	U0EttOQ+NIIElV2lJUu5fO+QaPzlVx6vXdjElHC3UgyhVInSWrwOQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qddyc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnHsg2678442;
	Sun, 6 Dec 2026 18:29:26 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk2bqs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITPxn31916672
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:25 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0201658056;
	Sun,  6 Dec 2026 18:29:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 933AB58052;
	Sun,  6 Dec 2026 18:29:23 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:23 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 07/20] s390/mm: Serialize kernel page table changes with init_mm mmap lock
Date: Sun,  6 Dec 2026 19:28:37 +0100
Message-ID: <20261206182850.1758673-8-hca@linux.ibm.com>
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
X-Proofpoint-GUID: X7bnn0E7emPcIk2BuBw-hpVftSt2PTRi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX5EVmAu7sTj/d
 9lLa5wrsR1Tkg8tLIkELBD1WRlAR8jORiBkO0iOaX1qEQ2dHEcwmmqYE4B0ZXgNa2Tvfgdf2GWF
 L3vG9olZHiUDwhcQypluHW6CzUnLgU6tdxyFP35RRZOFK7ddf2/C2GEHOJfdJqGfv/vw4oHrvHp
 LF+mGdBxnLbxTFtPO310776oUVbhQxm6JgjOUY7UN+32xEwNxTe0mvEJKru8Ufa0rj/GHdvrtkM
 9mqhhreyD/g+3RZATigE3SceydGXQYXnmIycDUNQ0v9KkhGbpLYxfNzezjXG+Wsi80iUBp04MvP
 P3TkRO/W+EAUMeThy60iQSiwq3BtppufxFpxYl6NA5q/IaKth82+hLTQvMJF65Ft7jnf62GLe1B
 BZGpYkRT0a7CC7tESdnWhJYg9W9SYZiTn7vrB7svnkUwYNAZPU3Y4EjbFC2mMpykI4GTUhcddc/
 sr4e2c44w3fQaKfnTuw==
X-Proofpoint-ORIG-GUID: X7bnn0E7emPcIk2BuBw-hpVftSt2PTRi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXz7Vb0EuzyNTj
 eakrAExg9l2XB81m9x0PeV74cakOmggMIAl5eV0OGbcyxeqtd6ZVffvMo8KxApGy34G+4V67g2q
 83ydWeeXDDuHkZK+ngIDSTK4do4eHpc=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b15a987 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=u9nP73iaI4DkIvZyqU8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

s390 serializes kernel mapping changes with two unrelated mutexes:
cpa_mutex for pageattr and vmem_mutex for memory hotplug.

Both modify the kernel direct mapping, and can split e.g. the same
2GB region-third table concurrently, which can lead to an inconsistent
mapping.

Use mmap_write_lock(&init_mm) everywhere, and drop the old locks.

This also matches riscv, loongarch and what the generic page table
walkers and ptdump expect.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/set_memory.h |  4 ----
 arch/s390/mm/dump_pagetables.c     |  2 --
 arch/s390/mm/pageattr.c            |  6 ++----
 arch/s390/mm/vmem.c                | 26 ++++++++++++--------------
 4 files changed, 14 insertions(+), 24 deletions(-)

diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
index 036295215a1a..b453dd2d6a8e 100644
--- a/arch/s390/include/asm/set_memory.h
+++ b/arch/s390/include/asm/set_memory.h
@@ -2,10 +2,6 @@
 #ifndef _ASMS390_SET_MEMORY_H
 #define _ASMS390_SET_MEMORY_H
 
-#include <linux/mutex.h>
-
-extern struct mutex cpa_mutex;
-
 enum {
 	_SET_MEMORY_RO_BIT,
 	_SET_MEMORY_RW_BIT,
diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
index c3d7f49d0b09..21eb1243c9d2 100644
--- a/arch/s390/mm/dump_pagetables.c
+++ b/arch/s390/mm/dump_pagetables.c
@@ -250,9 +250,7 @@ static int ptdump_show(struct seq_file *m, void *v)
 		.marker = markers,
 	};
 
-	mutex_lock(&cpa_mutex);
 	ptdump_walk_pgd(&st.ptdump, &init_mm, NULL);
-	mutex_unlock(&cpa_mutex);
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(ptdump);
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index d75817d80b78..9ca30ed46179 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -337,8 +337,6 @@ static int walk_p4d_level(pgd_t *pgd, unsigned long addr, unsigned long end,
 	return rc;
 }
 
-DEFINE_MUTEX(cpa_mutex);
-
 static int change_page_attr(unsigned long addr, unsigned long end,
 			    unsigned long flags)
 {
@@ -413,13 +411,13 @@ int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags
 		return 0;
 	addr &= PAGE_MASK;
 	end = addr + numpages * PAGE_SIZE;
-	mutex_lock(&cpa_mutex);
+	mmap_write_lock(&init_mm);
 	rc = change_page_attr(addr, end, flags);
 	if (rc)
 		goto out;
 	rc = change_page_attr_alias(addr, end, flags);
 out:
-	mutex_unlock(&cpa_mutex);
+	mmap_write_unlock(&init_mm);
 	return rc;
 }
 
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 53c0cabfba43..187833d24b4d 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -26,8 +26,6 @@
 #include <asm/set_memory.h>
 #include <asm/physmem_info.h>
 
-static DEFINE_MUTEX(vmem_mutex);
-
 static void __ref *vmem_alloc_pages(unsigned int order)
 {
 	unsigned long size = PAGE_SIZE << order;
@@ -514,12 +512,12 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 {
 	int ret;
 
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	/* We don't care about the node, just use NUMA_NO_NODE on allocations */
 	ret = add_pagetable(start, end, false, altmap);
 	if (ret)
 		remove_pagetable(start, end, false, altmap);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 	return ret;
 }
 
@@ -528,18 +526,18 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 void vmemmap_free(unsigned long start, unsigned long end,
 		  struct vmem_altmap *altmap)
 {
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	remove_pagetable(start, end, false, altmap);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 }
 
 #endif
 
 void vmem_remove_mapping(unsigned long start, unsigned long size)
 {
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	vmem_remove_range(start, size);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 }
 
 struct range arch_get_mappable_range(void)
@@ -561,11 +559,11 @@ int vmem_add_mapping(unsigned long start, unsigned long size)
 	    start + size < start)
 		return -ERANGE;
 
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	ret = vmem_add_range(start, size);
 	if (ret)
 		vmem_remove_range(start, size);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 	return ret;
 }
 
@@ -653,9 +651,9 @@ int vmem_map_4k_page(unsigned long addr, unsigned long phys, pgprot_t prot)
 {
 	int rc;
 
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	rc = __vmem_map_4k_page(addr, phys, prot, true);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 	return rc;
 }
 
@@ -663,11 +661,11 @@ void vmem_unmap_4k_page(unsigned long addr)
 {
 	pte_t *ptep;
 
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	ptep = virt_to_kpte(addr);
 	__ptep_ipte(addr, ptep, 0, 0, IPTE_GLOBAL);
 	pte_clear(&init_mm, addr, ptep);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 }
 
 void __init vmem_map_init(void)
-- 
2.53.0

