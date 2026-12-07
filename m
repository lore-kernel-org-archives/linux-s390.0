Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655702;
	b=szkzobpViU0BheYE2KSgec8angky2q1XcSRBukP+zoouTwTtTpeurpVem05Vl4g7RGGa
	 d/Q8fA2E+r/PBvLglkE6deiP8nkEyVMUrGWTmIZp/570hyI0QlHawCLZINLjHj8enKru9
	 zZv3b/UttPKhzctK4kAmy3SUBs3inbp8YpeUPWB7Opwa+9FS1YtUrD6GXVUr53QIcUyYh
	 gD4U0546fDR5P8whYVYuyDI7fCFWQx8xoFCdudmFQ+pVGgqjiQmkOsNvTUXwVvl6nIDIc
	 ceYbwoK+hSRMUzJDDX2CGAD9w6DQxr0SH6psn+EUGq+FxJwx9Q//mJmKPK/FFHL91xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wu4VTt25LJcNNUpxus7kfDwr6N7J4kG1Evtrv6tUq7I=;
	b=k8Zc0vC/p2+D2qIpJ8eKEOv/vwbAs29zF1eKRh8Xqda97dEic0c+N/qE8XvX7KgURLPI
	 omMNIgt1ehjPh+AACrQkhBNorYAKWtOaZWJ4sEcoqHqPHbUJdcXFHQJ/56PuTsmqtoStb
	 thNyAwXDFyzX1/DkRMeHMl0rrtfS6/Iy9wWX5VCeNrjHYOfpXJLv7SRvrhNSASaDWlRxX
	 I/LNyNAkGB/gl9dzjEy+4bjYw9ftvGeZM2kElmGVYNmo26QMR1zG4BoWfkaZi6MMFiC/n
	 Y4Y4ugYopur2aD23nDKn69a9QEiHbuVtS8J5CMJObeb1BdK6GCzcTbyoIvW3IzYGlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TmMNmUMq;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98837606A332;
	Mon,  7 Dec 2026 15:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98837606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TmMNmUMq
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUR9L1924719;
	Mon, 7 Dec 2026 15:01:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wu4VTt25LJcNNUpxu
	s7kfDwr6N7J4kG1Evtrv6tUq7I=; b=TmMNmUMqi9olabjifE+coVdsBSMQHcVhI
	S2v3qIP/LMWaGZVGVNm8j+0PpOdCsAU/nkBCCrG5ge1in38XVqIksUMCdF/eYxkO
	PP/iDYdIw+z1KLqhL0w0PUhGSBz2FWem6bZJK8h0iUMvAKsMwSIripgngaLW/kh9
	oIS2FbRD/eLikin9kSsj/evo7d3FWznVgd7nEqvzz3Lge59onPJNcz5HZZQyn7pU
	3q+owfXYhuUfVlwY/yIymS0to7LQPKNB/e6gpvVemp6R0KqLPIitHBCMg84RLYqm
	zcTFnX83e3fpX2cL+IdPRLEVfw+ShaGtHjh22tUpJt6FdAjbw686A==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdaw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:38 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EROt93471744;
	Mon, 7 Dec 2026 15:01:37 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5n53-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1Z808586236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:36 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D662A58064;
	Mon,  7 Dec 2026 15:01:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E06258062;
	Mon,  7 Dec 2026 15:01:34 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:34 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 04/19] s390/pageattr: Only account direct mapping in direct map page counters
Date: Mon,  7 Dec 2026 16:01:12 +0100
Message-ID: <20261207150127.1701117-5-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX17hQiy67Ph2f
 aauKFqGPpyubwI0Rgxln9jOQibgrH3DXEExrbKUsvTfpZHHxG2yPhml1Fr6KJc6Vye/CL33wH6e
 7kYOrqOMdxeYHlQFOqhlbLANTgz9QWx1v3FVRDTfe6Cdc2EWtZwwZ5TP+JJAaBQ/0jtu8SjSyV7
 CMnnhizJdcuePvSTYQD7HLvH7fn/vCjWdSNwrhxRC6LwmURTTNCOnKum29aPw7gnNFKyjfSLy4T
 cKxps4eabDiBhFcoJHDJEdDHkJ5v9xjmnwUNcJM9GI7ip87DP2H7ecK0Fvm7cEjsqO1TwWXvAzz
 DQlu21gZFeKm8MJZjXGloeDjMulZEiEw3RGZty4PCNOwvt+S3j6DD2UhAHzKghMQaB+g6gRgTLd
 myHBXCWTgzXMcKuk3V+bGjDei8w4WEXkY1P/Y+zNnRNVyyqyOmUsMgd7SaI6cnbSwkC7fAN8P0b
 esjBiKHsFD1mCvt/CPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX500/znkfUN7d
 1hGnZQzEfLktHxineW07e6ZXjZj2rg7e8hgS1SMt9kHAJRt6+YdYx+jAVyFV0bGENCsCVozVqOo
 BJE5VSDpesQkTddAWXwrx6xXlNZXVrM=
X-Proofpoint-GUID: gc1Ya6ChvDfCpGO2ASNCm3Tr9ADvQOoS
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16ca52 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=r2WVgzgfUFiIfXPrsqUA:9
X-Proofpoint-ORIG-GUID: gc1Ya6ChvDfCpGO2ASNCm3Tr9ADvQOoS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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

