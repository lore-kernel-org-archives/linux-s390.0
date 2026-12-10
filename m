Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903815;
	b=HssOvb16LlZVSPJ5VfhuYb9qGAmV1KY0SG3GkLNa+RCJPUDFV/lQ6RwwHKc150Hz6N/p
	 V2mSiQFDzMGSiqsdvAfZ+52km2QEqUgLYH6psXuvwv7FCsbXkV1968zfvPEphNWBHNyQc
	 k9IDX7cn0QWPrCf3FjvbOJ462G6iKfeRD9EBj7ToKEPPbFgJuYMcHrRuOJzTX/0hEHbAT
	 FqDw/3WCnNebV4ocq0N3x/0vYEkrFy9F77kcfnGoTTjR4mHL/0yn0bURoPO19HIc4YhGU
	 c8ZSOin8kOnFfwihfj5eDmc0CB0U7lkpOCS0OleZTSHhPun+2aMWClOUB2L+/J4FaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wb5f3DzR6hHB1fAvl3G2fflUiYdw7f9JKH2h5L8R90E=;
	b=5OdKBUMLDQaXn3HMDC/sTdH9G9DdSOz8Db1kVfPUOXMmXzbB0s7UTcaq1EVcyEhonKUU
	 5l9UCAiyALzbOEHmdYdRFbF/jpryaGic+HZbB09xx07SwkglMSuRrJ+xlHP9ALJ2ELa7e
	 ZtCHLQc7Qd+JG3qI0h4agdvcztWvaganKQqBDcsHgbeXazDis45ZI3BPW8BCzprTQ1uyM
	 WZTL/0ENSsNh3moyRTNVFfx8U+oxVSp/73iYFfuugTUYGLc51D7OdryzAi58JqDp1Lmrn
	 OcIDPZNLl4DqhW4ve44rZ9tkyBDcvS/tKln/cD4WLv/xFPaZxkYoZVWLtOnPtuW5sKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EXqlkfiJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363D6606A32F;
	Thu, 10 Dec 2026 11:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EXqlkfiJ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5XLBm2475163;
	Thu, 10 Dec 2026 11:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Wb5f3DzR6hHB1fAvl
	3G2fflUiYdw7f9JKH2h5L8R90E=; b=EXqlkfiJ81u1rce/TH2zWBdwT2/728C46
	3Uv6JbtTiyXRBGsTySPilCXqOESf/cnQS060bv3YuwO3EbmuVYUc5pBnfMtuet3w
	ZYMKMF/bWUn/dNbnBrc9fotR0FxAbaQzLexNcDzT62uG6sd4M9j79aosq/LZMC+h
	+mzid2F50DRaYULfZAghLH0qiqeStOgSO2mLJi9gMVdpfWNaF9AhBE+bcs66iRlS
	dZ6S7Znd5WZURhAmkfUjM1DHdreI+nwbm5m43TGEiEIdDWBu+mhv+vZ+dGkmDYtn
	+Z5fLiK87S4CiMeWnnpcX4HffZVidQOuqQoSWSN7DB9pW+W51CYKg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r1049-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA75DNr3523609;
	Thu, 10 Dec 2026 11:56:25 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxusphx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:25 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuNMb24445666
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:24 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B9235805C;
	Thu, 10 Dec 2026 11:56:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C02FA58065;
	Thu, 10 Dec 2026 11:56:20 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:20 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] mm/sparse-vmemmap: honor page-table allocation orders
Date: Thu, 10 Dec 2026 12:56:08 +0100
Message-ID: <20261210115613.2684136-3-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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
X-Proofpoint-GUID: uAVfrkdUFc2wRRV74TJlLEsa9ooRFWqt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8DjOmmw04b8A
 SP3wx7Uy3r/InfwX/KV2MRSdhzGbDVT5BPqnCrvQR/Xrz4uTYGRuPOBsNHYGCqXzVdEEKpmzlUe
 D4QT2jdmy6Wju/MVsMxiSmLGmfXJUlj/E24Fe/uwxyf2aZOYyjOTRSzwE6jSoAv7bGts8vLTtji
 36KG41PKF29CpqymtzAjj0G09HwhDQRakPFEShi34AlTD5jto54/t5BucGFpWtMHA2f9cgKu89v
 4VxC1Y5P0J9S4xl3Vj3vhcmUwDcjlC8hHYn5UkoX3FHje0NCFkptntEjE/jEr654bFIH6dOptGd
 1kJmcqRt5kurpZHplvAEiiSISQ7AMl47wshlBWuBiGMSWS74mGhLZWeJ7wnjduWNfIOloxUQLSv
 lgemQm3Vwimck8zQfmMf2pfJ4Fj1I+ZyeECSFqTNPCXO1HgZ2DoWz6VaRuU3mXh+bp0//nwGl/0
 IvlxYcA+ZeeipGzp66g==
X-Proofpoint-ORIG-GUID: uAVfrkdUFc2wRRV74TJlLEsa9ooRFWqt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6RYZGGCM9XUo
 l5ufL/id6vS69gP3NNs8BgQTh5MpMNUhikVlkBJb+gIaF5Gncdetan90HP6VL0D9ow8DzDgexTx
 Oyv2fIKwh3JKts9CaurJjh8LmPoGLQ4=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a936a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=_KGvZBt0Qj6BdDrs_fIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

From: Muchun Song <songmuchun@bytedance.com>

The early sparse-vmemmap page-table path allocates one base page at
every level. Architectures whose intermediate tables occupy a
higher-order allocation cannot use this path even when they provide
initialization hooks.

Pass the required order to vmemmap_pgtable_alloc(), use it for the
allocation size and alignment, and initialize P4D tables like the lower
levels. Runtime allocation continues to use the standard page-table
allocators once slab is available.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 mm/sparse-vmemmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..310951f4ff3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	return 0;
 }
 
-static __ref void *vmemmap_pgtable_alloc(int node)
+static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
 {
-	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
-					       __pa(MAX_DMA_ADDRESS),
-					       MEMBLOCK_ALLOC_NOLEAKTRACE,
-					       node);
+	phys_addr_t size = PAGE_SIZE << order;
+	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
 	if (!pgtable)
 		panic("Failed to allocate page table for vmemmap\n");
 
@@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
 		return pte_alloc_kernel(pmd, addr);
 
 	if (pmd_none(*pmd)) {
-		pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(0, node);
 
 		kernel_pte_init(pte);
 		pmd_populate_kernel(&init_mm, pmd, pte);
@@ -354,7 +353,7 @@ static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int
 			if (!pmd)
 				return NULL;
 		} else {
-			pmd = vmemmap_pgtable_alloc(node);
+			pmd = vmemmap_pgtable_alloc(PMD_TABLE_ORDER, node);
 			pmd_init(pmd);
 		}
 
@@ -375,7 +374,7 @@ static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int
 			if (!pud)
 				return NULL;
 		} else {
-			pud = vmemmap_pgtable_alloc(node);
+			pud = vmemmap_pgtable_alloc(PUD_TABLE_ORDER, node);
 			pud_init(pud);
 		}
 
@@ -396,7 +395,8 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 			if (!p4d)
 				return NULL;
 		} else {
-			p4d = vmemmap_pgtable_alloc(node);
+			p4d = vmemmap_pgtable_alloc(P4D_TABLE_ORDER, node);
+			p4d_init(p4d);
 		}
 
 		smp_wmb(); /* See comment in pmd_install(). */
-- 
2.53.0

