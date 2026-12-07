Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655712;
	b=rXEFpF5yfU0ls8t9Rm9RynNSHtVqIfEXrD0reznJHYnucnJhlfG9nLcz9z/BC2kZoOVW
	 soJ3jrgWhFSw5pRbmU8Zcq+1pNAEqxT4dFpXWqS11piqhXfAxzkg85ekF7bc6mXwLPHHU
	 1XDUnHwCLBLkTZMqWdz9GW1KPXjrG4nreZiyzwckYSMqOcqDWxaLJdZRG883OgWUwAu7b
	 Tpnqp93j2jcAPYCYkPvGX6DFcs39RFtadbmvznUjUVxAsEWguPYq+dj+M6Nq5s5TMGM67
	 yT94lQlDusWrmtVMZCUMKmHlAtZQ73qOpZ/utGsZKSyD876WWOkyurePhO5qCMZJTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SxLR97Z6k94+TXaEEGIT30By8gFMFuGYuRfxnzmTC8Q=;
	b=UMH6wka8hYU+rAGsb7dfZw1mUI+2nwzL+5MB8quSKDqrnOWuaC9uo2sWbfoVtRI4jlQ8
	 95uSFfOfcpLDSVBNWydeQPySC6XEltmYi2q0BdGuVnIYzFXAzs0k8T40vnvAyt9gjFVoc
	 KCg/pYN5VyYiPpXBoiyBi7BC9xfD0OXuY2ZYqqJvA31MLzTXUWna7WAuFgpazBHkxicVw
	 EjLAi1gDOIYVgGEsO01yZYZxqXiP1xl11TRBjMvRF8UM7za23pxT9ZoqrylI91Tt0CdHq
	 TWM4szeyvMW9icGg+GsuEr9bMclg7e+u0IrUtDStKrK0ou8Zfjwp/7azcIwiODK0irg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LGDvlhjO;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC7F606A6A5;
	Mon,  7 Dec 2026 15:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC7F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LGDvlhjO
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUU1x1898826;
	Mon, 7 Dec 2026 15:01:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SxLR97Z6k94+TXaEE
	GIT30By8gFMFuGYuRfxnzmTC8Q=; b=LGDvlhjO+r2ZC/JQeEN0Cmo8msq7yJs/l
	Q++8Yhw+F/u7qX68t82h9vOvfu6rgozTZgsBxLTfOTp4b/C2+xP2Vs0+2HiNKP++
	uSuw5JOL7QxaZEko01EshX/1WtsEprAATfBwMJPKf0H+kZVYnmNRByH1JzNNpkIG
	o0ydCRUTxxmh25HyQlNuN330D9A0xVuDRIZAatp98X0RA7ad3UUxfMu6RkSyeq4v
	pIeY7+C2L4JUv58Nta2qX8A0pDXa1y/bc3ebQyiMz5ahL2BN6xbn9BXNCVzMITDp
	PbERPXAcyPwSscf2gIOh5ZtY7hFO3i2U3uDL2UVVUHzB2XwZomxhg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9eph-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EGWeq2395949;
	Mon, 7 Dec 2026 15:01:41 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnf4a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1dOH27394754
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:39 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 182E958057;
	Mon,  7 Dec 2026 15:01:39 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BC3095805D;
	Mon,  7 Dec 2026 15:01:37 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:37 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 06/19] s390/mm: Serialize kernel page table changes with init_mm mmap lock
Date: Mon,  7 Dec 2026 16:01:14 +0100
Message-ID: <20261207150127.1701117-7-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca56 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=u9nP73iaI4DkIvZyqU8A:9
X-Proofpoint-ORIG-GUID: tLydHBnMZ2avZJtbDgkGEkk2uv4Qj2Lf
X-Proofpoint-GUID: tLydHBnMZ2avZJtbDgkGEkk2uv4Qj2Lf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX8Y9Vsl9lS0VV
 kZy9mIP2gYFedHMuAyJd4GAtIHSe0DHV2ejSQ3pHg5z4av0BGRYkUpQGqChJYvq0MvCplRKGlnT
 3xVuZNq1OxOCEzybpHfVwVc5eQBGSvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX5RUrvhu/2dWQ
 polAppLAkx4Bn1HIoiCG+b83HsNuGw0w3/FjQ+7b1iIzIOcTPjc6eYMwwhqb7aRRbx3YgwiiUwv
 TTwSHuk/pK7Ywl7Fv604BEfS616coILqsEbHBlylLoEspOcBXrPI4kdmUuJQFY+2L8u5kaqHVRl
 URJ6be0JLeJ6D7x//YGBivYNRN+8+P4sAVKr7AUgtaHeO/kNZhkLkG/X5M1EgpGMzjmUKtHVWPK
 QjE/o/Lr0kvnYfYYuAZoV2FKx3f6ZJQuePpe+3b8jCjedKlDyrKQQkB/KQd3izICNxwFEeyU957
 4UmLejaw4L4Q1Cw656FNYS2K7aruBiKQtMH6xLo+79wYAXoCt0TBMkMTc7HNROlAtys+Nh7ClM5
 JGONAosmWTZeWnGrHe3RW2DkyKg2GQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070049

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
index 317bd01dca86..66071085f5a3 100644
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
@@ -513,12 +511,12 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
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
 
@@ -527,18 +525,18 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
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
@@ -560,11 +558,11 @@ int vmem_add_mapping(unsigned long start, unsigned long size)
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
 
@@ -652,9 +650,9 @@ int vmem_map_4k_page(unsigned long addr, unsigned long phys, pgprot_t prot)
 {
 	int rc;
 
-	mutex_lock(&vmem_mutex);
+	mmap_write_lock(&init_mm);
 	rc = __vmem_map_4k_page(addr, phys, prot, true);
-	mutex_unlock(&vmem_mutex);
+	mmap_write_unlock(&init_mm);
 	return rc;
 }
 
@@ -662,11 +660,11 @@ void vmem_unmap_4k_page(unsigned long addr)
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

