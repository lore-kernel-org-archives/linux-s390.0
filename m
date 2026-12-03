Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294034;
	b=kkr4sdRAiUyuAT5HFK2fv+GSYyViB5/0Gcfn4/gb6Rs/7E4w/p3m2J5pdoGFBuUgN/DI
	 6z/EtTJ9IK6Ci/KgLOVcERIGpKYTugz5NWXDjgyF5WOuaCYON9Awlfa4mPa3sFic7Qezx
	 JX+rm2NzTGwMxbbiUdroM/t+QfhZatYgHYTNd/jDdtSr5s5mZbq4fdDpAhRRnkio3pThi
	 xTuxxvLDGupVWRl+wYUnpqd1gYlSkk7/eMmxUfUxHp71pxkyfCN84SREaz6EjWwhj/TqR
	 Ylv05xcBWwALbY7iSoRtkao4T0gJsWIsdIaDMR2Q/5xGLuDMSo8n8fvgeaF9rEyubkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VN8aUj8XNWxQrDY1VHoYASuDB6I8Bljfu9QZ/wo/wUA=;
	b=kBK+g+WFzjiDsL/Yx1Wxj4eDzIs9LBhLDv13XmGbJ1s2mM5FHIzPD4HSRD6qnupnDpQW
	 11KFenZD1WHxkOkoK0HggCs4odna+2vclKzRNXDnnsuGdXBG3022fegBUHBudMO44CLMT
	 qkadIXGeQF/2uSptm602kVEh4hV8ij0gNicnMcAU90vgZAr1rzmmATtuG6PmALY9zUpm0
	 XxkFBPI182b97/mf0cYNifYEaa5YOeh4YS4oHiT/yRwS7zi21EPfA6ezq7MOsLhWbQfuf
	 a4qFjsbtNOzGu3XZPPg5Uv8yM0BPPsr/H8SLC95M1vVYJqyIBjA5q2cT8tutuwbVpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T1prSg5K;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9018606A32D;
	Thu,  3 Dec 2026 10:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9018606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T1prSg5K
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374ivh1098765;
	Thu, 3 Dec 2026 10:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VN8aUj8XNWxQrDY1V
	HoYASuDB6I8Bljfu9QZ/wo/wUA=; b=T1prSg5KkTJeProm5Pz41j6LTKROnSU8d
	aDlkOJ05xV4zy31RBgV+R1LpdRarqA+ecCGbnmhQqi79QkG6DkSZM8kHoVX3Kvq3
	RVh+JhsDhnEi5MiTIJKIMvllzXz51SCMVloeB0STtqZxHvJJvR5dQGA/7RbPvOlT
	jNHMuib2r1LcV/shNS7mS39zpKnU73a8PnXl0zn1x2huLHg7xsHbG5AOOq1hKDGE
	W9igsZ5q5aRI8EghGDR3U6bCYgYuiFyd/ocvvKaZmqHziG/DtYRKOVXKIYdxQ1ze
	wAS1BBzSWyVgbN2Qn/hzKgmR5AEAMh78c3DRYjwcXpYkYqx2hUi6w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtee9p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJIHo289297;
	Thu, 3 Dec 2026 10:33:50 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gc09-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:50 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXkcl48103924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:46 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF67D2004D;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90FD12005A;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 03/17] s390/mm: Serialize kernel page table changes with init_mm mmap lock
Date: Thu,  3 Dec 2026 11:33:31 +0100
Message-ID: <20261203103345.1206548-4-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: t5w-uBBHKZFqDWUuS2lNi80QdPyNnUSe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX0p3pQO5nSrDR
 VlqV1ybSeIKdVH32dFMgAOUg4TD5ed8Ke8jq+ApUwX5gyJNMZtkqeu0uJRIpU7G23AqFRZpg+cq
 TN0OTrZZbucB10o/g4CJxTbGGBJnTGjv+l9O8SiWrosM28405zZNvNlziT8scx1NrkjoIcM1FME
 Imy0OvBVc3bIyS0+bPu1OS4yqArk5FZgOsBCXfbOsnZSlpfwSIo/UiZ1WEzr4ekFxlPJENGnHat
 cAhY//nDcQLTvcHAwbiw4WzKhCg2vq0CJWqFRAZUD1uBfkyQHVLsAJzBRPR9PbLEaWy0D7qpSaz
 F/xqALCw/pPvINo/NrBoqPSCXH+umzAe+C/6Lllw4jivL3zC5PWXFB+G7H/nmFwYm3MFlIClyDC
 tC658xOHwYHRrlsB6Phq6CMMQ4OF8efwnqjNG2mQElz+0eRNGW4Mq8xAgIYdsgvWOcrTw3lNSxh
 SyqEhO3N5WkduAgdv+A==
X-Proofpoint-GUID: t5w-uBBHKZFqDWUuS2lNi80QdPyNnUSe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXxQBhMwFWpN/l
 z5ZQimSevR4XLvYfeUpUFiPVQKrtxYKkzM4BnFdOYssdjgSbkaEIZE0mt/kZoDBByTyR3EmDw2e
 wwaz/YrCjwYK0jUUg4EaXODqtF9aY84=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=u9nP73iaI4DkIvZyqU8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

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
index a23a0bd4d8a8..7533dc22e0e9 100644
--- a/arch/s390/mm/dump_pagetables.c
+++ b/arch/s390/mm/dump_pagetables.c
@@ -247,9 +247,7 @@ static int ptdump_show(struct seq_file *m, void *v)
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

