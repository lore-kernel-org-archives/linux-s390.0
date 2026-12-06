Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581766;
	b=1/HwFFb2YyF9yHneoHbXRquUqyi1DdmTv2I5DrU5PBWt6SC8+/9WLanS1OsJhI5rh78r
	 zK4agXdboCax/YYXkqQG3nfO0ydjLzvfdiz3Kf/lfzP42psMWHaOBzxIY2P/wlTyBHtiE
	 4P91nIcY9ddXNudreWia+6rkrHdZU2f2njPY4Rj/mE68Hs/eve+YcvYLJxUtGZA1KQTPy
	 tPfVbG3IcvwdeimOFo639gMbRBw7UIe0JwNAV4edOqFK014FUVzjH2Z0pfCwwvP+aX88P
	 yVsfxWeUsherHYYeQ5pLgawsg9kMoEE3cXK8jBB/CXjiIJ4al7OJSOD7rfTJi5Ov9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wu4VTt25LJcNNUpxus7kfDwr6N7J4kG1Evtrv6tUq7I=;
	b=lPZwvfef5WLIYVbPyrRfMicSrF54lt5YVCPrG1F03kiyHhGo0VYhxMMTA6NqZ7+H0qmD
	 21VXH3OaDlmW+pOK3t5tnAtf6iNAFF1UU6eGpEZDZiL0mWwLMKy6t+U72pg8yCtDWtbBz
	 4ZU7RQ9OcNid2P64emfzlRUZPS9hD9bvvhObgdVCP1E0ApGa44XlMH6NdBt7Tk7yOiblf
	 /Qvwi0T6+xOGrh8TheYMg/zc9feZk3hiI/7MyKc2UnyVUpGdf003RFD+j6m2Ox+d2uFMX
	 8IY3lXkn+GDdezFgU1vsfXGDmSjOb2dUyeT1jdkMdAokqkz4ru7Zv6UY4M94XFavMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R6JtCb2v;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FD5606A68D;
	Sun,  6 Dec 2026 18:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FD5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R6JtCb2v
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0Ld14088465;
	Sun, 6 Dec 2026 18:29:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wu4VTt25LJcNNUpxu
	s7kfDwr6N7J4kG1Evtrv6tUq7I=; b=R6JtCb2vk8XNZZ2wlorWS69EXun8ddP7z
	TifBQBmDi6SOJjI2FXqauIabnQqq7BUcCMy9Hlr25qh8oFmkNa70irfwaEAiAkWX
	Qxn4ahLyGwgtOc+zSkkmba4u3GG9q9PzrwgpJNC8Du+uEMyXQZLdeqpGXCJsnOuc
	J4Wo6n1ehFP3GmoWGFo/knASmOThp1kBHqhzkaq5jccws1Qpvl/fjlid5a26ZGXM
	9+7mK2LIy6T6ntpCsgA3UHdg+9ypDY2/YHDNxt8yQJScLqU3wDNL8u7maQRW0pfr
	RhxI/yAxwTkrCqgqdsvukLzmk0x0ElcCtMu5+f4A48+/u/XKPr94g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3nc5g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnegK120906;
	Sun, 6 Dec 2026 18:29:23 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gt64u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ISTn454591898
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:28:29 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9FFF05805A;
	Sun,  6 Dec 2026 18:29:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3DA9A58056;
	Sun,  6 Dec 2026 18:29:20 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:20 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 05/20] s390/pageattr: Only account direct mapping in direct map page counters
Date: Sun,  6 Dec 2026 19:28:35 +0100
Message-ID: <20261206182850.1758673-6-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX+enSeIuJwnU1
 qabuSoyO/5EUY/VQUvBpdj0vVcs3dF0qmYEqEQUZrYmTE/FUV5NSqPg52P0YiM0lPVVoLGj7Owv
 KTmfAp1hlomXNgApTEILIWmEtB6TF3wE5MB1aa82L50/Qn0RpQ+VqFl4pcR2bODteaLGaXiybQ5
 Irt8xSzLdmvzJs/yneKEI6EOKQ5zz2ebqH42ujt4d1FfaqMC2EO9WYh42/GhNB8rLMdlF7eFRR0
 iDUvRMOr9uKljRHQjMSOQ7touucq5HO5StyyS63jMsYbdCW7gJ4S9rACpAmWzLTOktN6SYeD8ZZ
 O7Nt1xYLyQWZGhPHzb1UjM744yP+q5c87cmlo2t2afh9Jw/+knvE6p4ln250OElxMtIO56J+Kb+
 j5lXYZAkJ0qpdg6asvU6VnTMmxq7rwAfiI4/r3NX39bRU7uFCWR3McgmXgRlkwca2B+xWa8dji0
 o7gjuY2czaYb5IXBjHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX8JXJ1OFsY7XH
 112eI6ysYFwn5DWVtTXPXiN6zRHQmzb+te2EBqA/MUQNGtqrp0o1NInj2GwVmLPOANHgfC7xB8J
 uX138cRUgGcuFF5liLUvnEjpEu9/AIQ=
X-Proofpoint-GUID: z8fltRgKTNcdCPHMk8QrrWwYnlZrZ9UC
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b15a984 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=r2WVgzgfUFiIfXPrsqUA:9
X-Proofpoint-ORIG-GUID: z8fltRgKTNcdCPHMk8QrrWwYnlZrZ9UC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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

