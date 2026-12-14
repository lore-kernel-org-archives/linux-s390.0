Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273310;
	b=qTbSD9psgJV9dMB3qI36lseBp8ekUf8OCAnESqfTJJw3CUM27UUoTs5caEXNiqwqyNfl
	 6AUELali4G5bnI10E3NV/ex255LY4DvMck8aQ0wh3yPYJ6mD3doJNxwQ85b0Ww1uhPOxt
	 WyYDe81ncfCUz+XGXYZAqqygtIdxFPg2yIzb1hSdX/MliyvMEn3Hz+DEEKoviygp1UO3b
	 wxYRolg0aKFtjCgQcRwWS0HUjnwuUVcFAQyh6cwkfF/J0R6z7MVDNGOEqe773trVw1Wt3
	 GHvmpuDir2JNjScpBTtOqXNRI5BLcTFMmSwn2LttlMeGDFcrUv2k2L2fexIoo7gdLdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5H+TNTggx3zmGVHtcKSQl0bDfqvp6HX6TrdS7eaPlfk=;
	b=Gp20iMBU/KqK+ugF83h2IAS+4tOeVPbpzNCl9o6kYgU5REiVsWUyUxuzstpF25UMO+m5
	 r+fivkO3dySQt9k4TRwif0p3+O+gQE2gzDCP7NcwFQoIw3FRidLNxm841SLR3+M9aIwfJ
	 uagzJRLXxQY6AWpg8D4bFU3XYHCB35OsVkfTpkyinaNPJnFGuP1JPFv/bIrGTKP1Uw5Z3
	 8FvTxSDlh0LlqlMLI8c/5gRCN65riNsgrthf5Sj7wsHizD4nweKCcZfKe6dgeUmGlvbwW
	 +IBie+zGhuXvbz375FEHbgdqgV8GNQThB2ec1KyfDMxnp7k4tLKrkso5hl83X5eO3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dJuquBnX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59F4606A327;
	Mon, 14 Dec 2026 18:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dJuquBnX
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUP4n2164579;
	Mon, 14 Dec 2026 18:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=5H+TNTggx3zmGVHtcKSQl0bDfqvp6HX6TrdS7eaPl
	fk=; b=dJuquBnXvbT/EaZqIXNCglq5pzTxRjVdxd2bJGbHOibIlDbhpsQhDXgkk
	6IaHBeGAPkLURWv3vnP4PMazYZh5EjrdlgYqTktZkPFvJlcAMs46ElwH3ySD+unb
	5F1mqYYN6fgDSnJIrB7qCcz/NYrH+u+yu/6CzEhmfHrMeGh2LYD/izAsdMGuYSGY
	pZFkSmcOts3TokQRa+hnZs71itmJ2Q2Qa6dkccHqkyxUbQF+lFIg9WxMv+DEpWDZ
	8eOdI+HvaJpraMzZTFzSh5ga2wMpyGPIuDA/XUW7KDSPalGS+QUFvxOW74tEdeUY
	oeDRtZGthae5mNySRIHMrV+X4TrJw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmadu2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:35:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJgI31144953;
	Mon, 14 Dec 2026 18:35:02 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ydvab-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:35:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEIZ1Dg36176214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 18:35:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 55A645805D;
	Mon, 14 Dec 2026 18:35:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 330A358054;
	Mon, 14 Dec 2026 18:34:59 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 18:34:58 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Date: Mon, 14 Dec 2026 19:34:58 +0100
Message-ID: <20261214183458.976462-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2036d7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=auK_vw826HTkpJbyJvwA:9
X-Proofpoint-ORIG-GUID: jEHI5-gsl7OImbWf1zYAI9SzhmZaD7F_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfXy4Nlamx2+Aqp
 gMl6ZBlEcvyqpup7dH9CCrrEC6SvVGerOcDnmhvX5DViaRxo7tPYbM2UcxQEtcfgniR5JayizTw
 uvrZovBsHXeK/qPnxD37UoMLyEtNmUA=
X-Proofpoint-GUID: PFdt_HKAEJ5_pmHWvUO_s8KJfMhjTkM5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX3E8a0lhX1Cox
 oV7F52RBB+L8/+Lc5uYJG57Pia+lTRwZLtTcGTwzRKkDBXz+dbTg7a2fWHGVearrQflrNcyDSh3
 cbuNjBBH7SRIgULFBObS8kuj6eQuAnxuhBedVNWjCrf0jGwodowN6LSFxC1wMA3cKd0VeB5wYwf
 dwmgCNp8eiDHWerWcSS8OlYr0NET897vPq5+/Izd1bCglb3yY+b8V08szwUrsUyFNYWA4m5uBT6
 OLQAqVSSH+t2+VwomgYvlLwnzC0vLPXEcZ2peciQfqHv9EStvg/0ydCVCRa3CybsZX1rLutf/4/
 rlw399hwgrpa7AaF3XE2k2SNWNOeS4XQ6HJGHiI6n+8kWxl+9zroDw6vBVleRV6WwDcAut/EtjW
 UyTLPo2zFI9VgCak2OLAWejunblt8QRj3yfrkSs4aLzHFyqrBPg4MqJUwBBKZFdX6rX6HtheZYa
 ufvzlAxXaz3HaTTBFVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140073

Reading /proc/kcore calls vread_iter(), which walks kernel page tables
via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.

Concurrent page table modifications, e.g. via set_memory(), can lead to
use-after-free races when page tables are collapsed / freed.

This was reported by Sashiko [1] on a patch series which enables large
vmalloc mappings for s390:

"
__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
live vmalloc and module areas through read_kcore_iter() -> vread_iter()
-> aligned_vread_iter() -> vmalloc_to_page() without taking
init_mm.mmap_lock.  Live initialized areas such as BPF program packs
(alloc_new_pack()) call set_memory_rox() while visible to vread_iter().

CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
__set_memory()                     read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)          aligned_vread_iter()
  ...                                  __vmalloc_to_page()
  collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
                                         ptep = pte_offset_kernel(pmd, addr)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(pmd_deref(old))
                                         pte = ptep_get(ptep)
                                           <-- use-after-free
"

Address this by acquiring the mmap read lock of init_mm in vread_iter().
This pairs with the write lock held in the page table collapse paths (e.g.
cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
poke_vmalloc_pages() when walking vmalloc pages.

[1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/

Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---

    v2:
      - Switch from mmap_write_lock() to mmap_read_lock().
      - Update Fixes tag.
      - Applies on top of mm-stable.

 mm/vmalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 24ec24580f13..f918a0dc3ec0 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4912,6 +4912,11 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 	if ((unsigned long) addr + count < count)
 		count = -(unsigned long) addr;
 
+	/*
+	 * Avoid use-after-free by concurrent kernel page table
+	 * modifications, e.g. page table collapsing.
+	 */
+	guard(mmap_read_lock)(&init_mm);
 	remains = count;
 
 	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);

base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
-- 
2.53.0

