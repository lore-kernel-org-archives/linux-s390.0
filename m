Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294040;
	b=tkA1M4B2iR6GdyO47GV2bN/0DMZqjPCsDsE+sg2pwlPqWLCyVUt0YffknBbWXYOKiKrG
	 +zXV5IqYsz/PTmrFttxFYFD49b+v54BJJb0zR3s3sr834RizKaN8vc0Wly3UjWBd/wPPJ
	 gtIgBe3tlbOW0syVDIpjpGR6foT2jbpR1r3hxXtpe8cTBDjH/Wk7ZEW5iQ2xoxXIhOW9S
	 3G8lNnuxsv+/DGeGToV0dGpR7RKiR8uCBj5LRnxpePexX1hlcPHYt6asz58mZY79fB0RF
	 lRZq/RcS64Rr94aut+wnWdDQobNwyZm8tpp415GpXlo9k1ElYNLAIX2U/VkIIHzp+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wu4VTt25LJcNNUpxus7kfDwr6N7J4kG1Evtrv6tUq7I=;
	b=eP5PqInKVMo5UKmSUj/9nCvHuW085ej03Gq6bm4UA++a45E31O45YkZHlTE2uMA/CBB7
	 m1JK7H1SerdobhfD4P3qX97Pl4NDVTEc5GJ/nj0DEGcEAAOz7LWG1GtsURDshEtwt2bkG
	 oC0yttmVTEW4juRXe48ylIYxjOEha8mw2lFGGwPTlO2gWWkSRI11OzBTyEIBV/Xn1Mmnu
	 vwa20Ul7H9H3gWX3aXORF4GRoR8/YYRYaIG25lVhcgvcm+YLGyBTiH84kqykpl6HWuUDP
	 0g95HgCeB33H7iG9MGEvzHJB1Y3WvqNioM0v1liUbGsdFuN6tA93XPZAM4yEGFJ5dIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E0thS2XQ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509C1606A339;
	Thu,  3 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509C1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E0thS2XQ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374snJ2699920;
	Thu, 3 Dec 2026 10:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wu4VTt25LJcNNUpxu
	s7kfDwr6N7J4kG1Evtrv6tUq7I=; b=E0thS2XQsYpAshEMdFo5Y6DCxbCuArbP2
	xrg2cI5ww4FiSZ8DBBcGrHXcTJSXJ0um0XVU+fQDA+hy8XMj7kn6Dypi9mZKalZa
	6CB2jOcEUzoNXNh4qd9/4kEgpohioM4ROae/No6r/DGJR1mfEWMnk8lBfNuqG28/
	3eKA0YuRI3s5T3p4CnbLmFxHCvDWOgiqez+v9zgwtPPLIOJ0Rq4v7JaUTxnF4Z4y
	lJe4XeNGLDhWh1tpX/kkx2DA7PBHi4vNSFpPkwbmFLq2+T0ERnJSBRlpseh3ncfe
	n1kv7lksP2AhKVE505a4W4zztkRBiliaMhYAA8r/NTaV4OvgnuXTQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uveas-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJLv51784740;
	Thu, 3 Dec 2026 10:33:50 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0v3j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:50 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXk2641681350
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:46 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D0192004F;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6ED732004E;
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
Subject: [PATCH 02/17] s390/pageattr: Only account direct mapping in direct map page counters
Date: Thu,  3 Dec 2026 11:33:30 +0100
Message-ID: <20261203103345.1206548-3-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=r2WVgzgfUFiIfXPrsqUA:9
X-Proofpoint-GUID: bWasxUzBlzg18rcmeBTE2CoKgDqPW2qt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX8NHApu7XxhK9
 RwQvjyGFkPQNJ5BZs+E43/eVZOLNqnW6apSG7U2N4tIsqTgddhmZnNxaRwSIebhvqiVLqQExrnO
 qXIjxLoGKRpEl/TQ0vsPn+H9D0SgpyI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX5h4ljoVxAbT7
 m+xrirPcvMmqmXsZs3Fg9Qm9GpI0LYQkkzVl+zLopsJpbp8qINLkdNhAgylXk2Zx4HM1YLuynu3
 c9pz5/A57wIbU5gGj57w5vKuEgBEaXacmJyHdvW/VnGAUOW/MZh3j6s06jNAdY+MXUOvkSP/LTw
 JZct3pkrcxMSif/+qCaZvAc0Hq4P9fA9C7zIOoxvWBbH+6wb0D+kR3l5IG0vF5+HphJzHOnJSYB
 Fc3hXW3sXbkmyyBhm6XiayXPW2F4Apm/K4xLmAWVE2T0xrDdPL3XNNUetsr+cdvMY7eT5FADOdW
 yE1Bczcq7nN2D1boNcfl0arrYK79y8RJMxA4Im00md12FVr/XZGsHb4smW5CkSVxEIvxbAkIOqt
 Xw1/BPWMW9OiNVP3UZt2JD850Z5aDJGhLn/JSty8VEbjYrr8SEFkxMIBpGdDIMp8y1kQr/i9ji2
 ywvUQxzBIFN8kxRyDNQ==
X-Proofpoint-ORIG-GUID: bWasxUzBlzg18rcmeBTE2CoKgDqPW2qt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

The kernel image is not part of the direct mapping, however applying
permission changes to the kernel mapping via set_memory() incorrectly
update the direct map page counters.

Fix this and update the counters only for addresses within the direct
mapping. That is the identity mapping and the range up to max_mappable,
which includes mappings added with vmem_add_mapping(), e.g. for DCSS.

Fixes: 693d41f7c938 ("s390/mm: Restore mapping of kernel image using large pages")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/pageattr.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index e744a61651b9..d75817d80b78 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -120,6 +120,18 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 	return 0;
 }
 
+static bool is_direct_map_addr(unsigned long addr)
+{
+	return addr >= __identity_base && addr - __identity_base < max_mappable;
+}
+
+/* Only the direct mapping is accounted in direct_pages_count[] */
+static void update_direct_map_count(unsigned long addr, int level, long count)
+{
+	if (is_direct_map_addr(addr))
+		update_page_count(level, count);
+}
+
 static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 {
 	unsigned long pte_addr, prot;
@@ -145,8 +157,8 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 	}
 	new = __pmd(__pa(pt_dir) | _SEGMENT_ENTRY);
 	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
-	update_page_count(PG_DIRECT_MAP_4K, PTRS_PER_PTE);
-	update_page_count(PG_DIRECT_MAP_1M, -1);
+	update_direct_map_count(addr, PG_DIRECT_MAP_4K, PTRS_PER_PTE);
+	update_direct_map_count(addr, PG_DIRECT_MAP_1M, -1);
 	return 0;
 }
 
@@ -237,8 +249,8 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 	}
 	new = __pud(__pa(pm_dir) | _REGION3_ENTRY);
 	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
-	update_page_count(PG_DIRECT_MAP_1M, PTRS_PER_PMD);
-	update_page_count(PG_DIRECT_MAP_2G, -1);
+	update_direct_map_count(addr, PG_DIRECT_MAP_1M, PTRS_PER_PMD);
+	update_direct_map_count(addr, PG_DIRECT_MAP_2G, -1);
 	return 0;
 }
 
-- 
2.53.0

