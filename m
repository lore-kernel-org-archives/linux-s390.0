Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655719;
	b=vXUsu0HJA1M6BbvBW1rt+PGeoWVRB+k+oOt+M5fv92xlP3wHaDwSuhWWiSlE7Iyh4lcu
	 WQwVNidoOkQgvTSFFqqSg4LZ/a4Vu9YB8OcnoIDkxHr4081aUzVTegk8rSo1mk7n58tCx
	 8gAiNMPdjmuIkEkp6ueUh1hWOjVEFGewqm/XSPkm0BY/ZjlHh195m7vjSYE1Vtss1foW6
	 wbYucDOooBf+caxbY2B6pMHgRG5iK2AzY50dnumAuE8y/9OSS3Gjz95NTAOa6eSo3pAGQ
	 3zJGw84IsQFdsO0Z4S5rQyA+EitA4Ith1mF3CwrE3mBweDHXeLQLhDP4Xqti7gV0heA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JLzVq/q89SzPNovbuRR6CbSX7m8GP6HfKg2AkyNDXGw=;
	b=BMNQZw28Br00Zk1KCleEvGDaOanS4R2AQFdcIX1zLwLMdqn/0Clo9l5S+N2xU7ULT+Vy
	 Tk5rdfEyqb7ByUGVMD2HRws9+BgVfQPeqww36/T0MaerOmHbwA9nwwwBG6oz9Lelpv4N3
	 a8dPoPYqhR5ErwuL0rPovjrbvBrLgbTOxMDUXwiyG3ESU5C5ahtvCIp1Rs6L9+liAIHpO
	 gsqxKMHuAIXD1tBf1KzXN7L5rseZsrJ8/3Ksl0e3/RAYGdkaW80gt5fE7qD+pgpv+dzUH
	 EOnWBnP5ZVbrtoAxeot/yglp5soV7XWH3LA3tEu4MYveyWtG+v3ZvVn9BOLktjXVQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IfsWiqVh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B436C60A2603;
	Mon,  7 Dec 2026 15:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B436C60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IfsWiqVh
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULLc1898705;
	Mon, 7 Dec 2026 15:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JLzVq/q89SzPNovbu
	RR6CbSX7m8GP6HfKg2AkyNDXGw=; b=IfsWiqVhLq17AoXQmVWr6pC4VIthEoANp
	bYK9h4Zhf/TAUSNq8F1SF/+IRCMyB/2Sws0S3CrkVVsvJJBOJd8u/FB/oLDtpJ3T
	+twbtHtuNVJlSW9YokMMpBgvsPLhQudxO88Isn59iKI7KADIdZWXyMKTY7KMhpcH
	Ht8xNk7cC8kd5v71LPzUq9rmipnn4S+aGnlIDDVmtQev1Nxd+T6H33pyYSkee9ya
	BaGr9uaW/HHztkzZQaBU2I6xbehm/mdlyAY7p9z5zZSNdrnP8/3ZHgzU8Le4ilIi
	SzMKvBBv/SkW0N+oicAj9HA921ESlzqxzl2QvlRzjAeL284Nw4CaQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9eqk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EQXYN1242977;
	Mon, 7 Dec 2026 15:01:51 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gwj2w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1nG318219752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F6D158068;
	Mon,  7 Dec 2026 15:01:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 312BE58064;
	Mon,  7 Dec 2026 15:01:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:48 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 12/19] s390/pageattr: Avoid splitting mappings if permissions do not change
Date: Mon,  7 Dec 2026 16:01:20 +0100
Message-ID: <20261207150127.1701117-13-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca60 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=iuxj_QcxVdRGy6IOoPEA:9
X-Proofpoint-ORIG-GUID: 0F706270iX4XVxz1ZqyenDgRrcVMnshq
X-Proofpoint-GUID: 0F706270iX4XVxz1ZqyenDgRrcVMnshq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXw/IExT5vW7Aq
 M6ByYzmNOTdVGJC+qrh6a7um42yfA3ILpd+uCJgBKTs7nIIKE+Cn1DcxKNjZzk1/Mw2KHKuh3qb
 rYkDXwJM/d4qIf8X6aDafR9tuKiWXn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+DNLC21me/6A
 fENKBcjzGRqGOA8P2woEOQc/ZEj+lSSE9tbTQ32sntAmJ54nm4OkIUdBJWHHTJEXS6qI1r3DL86
 rl6GdWay9FpYJMizzblMStsCvc8Nvtk/N127ueeApx6uHk73MREpgJl78GPhVYGpllNzCFiz8Ra
 bBbRF2wWf7I1jeNWViXW2gdD31guKnk6yOBPerwea4qLsS6zcPAtmq+8PCC9oeBPFi2Bts7ilPD
 sMm1KUa/n5J5hmhsw+oYj1ol5YHQL73ezyQ47YtgU78gfPOcC/P9H9DxCQfA2N9JKxjt6YT/8aP
 OjHhaJBMkfvpgDYJszJ7n56g5cdnEDCw0BW2k0x01AH4tfgqBOxVHTWvYuMNDXod7VpRyGeMlzb
 dVZoRnGGLZigHXO/xmsVoWf1oDQVk4Jt8lHVwvZt32kWcFbOa+6aPNoZWeauhic6juS3QYlwlRu
 HTgPyVT5Pyd95NwTfDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Follow x86 and avoid splitting large mappings if the resulting
permissions are identical to the existing ones.
SET_MEMORY_4K still always splits.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/pageattr.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 7e1e99329598..550b8bad60cc 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -225,9 +225,9 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
+	pmd_t *pmdp, pmd, new;
 	unsigned long next;
-	pmd_t *pmdp, pmd;
-	int need_split;
+	bool need_split;
 	int rc = 0;
 
 	pmdp = pmd_offset(pudp, addr);
@@ -240,16 +240,19 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 			goto skip;
 		}
 		if (pmd_leaf(pmd)) {
-			need_split  = !!(flags & SET_MEMORY_4K);
-			need_split |= !!(addr & ~PMD_MASK);
-			need_split |= !!(addr + PMD_SIZE > next);
+			new = pmd_apply_flags(pmd, flags);
+			need_split = flags & SET_MEMORY_4K;
+			if (pmd_val(new) != pmd_val(pmd)) {
+				need_split |= addr & ~PMD_MASK;
+				need_split |= addr + PMD_SIZE > next;
+			}
 			if (need_split) {
 				rc = split_pmd_page(pmdp, addr);
 				if (rc)
 					return rc;
 				continue;
 			}
-			pmdp_replace_kernel(pmdp, pmd_apply_flags(pmd, flags), addr);
+			pmdp_replace_kernel(pmdp, new, addr);
 		} else {
 			rc = walk_pte_level(pmdp, addr, next, flags);
 			if (rc)
@@ -295,9 +298,9 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
+	pud_t *pudp, pud, new;
 	unsigned long next;
-	pud_t *pudp, pud;
-	int need_split;
+	bool need_split;
 	int rc = 0;
 
 	pudp = pud_offset(p4d, addr);
@@ -310,16 +313,19 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 			goto skip;
 		}
 		if (pud_leaf(pud)) {
-			need_split  = !!(flags & SET_MEMORY_4K);
-			need_split |= !!(addr & ~PUD_MASK);
-			need_split |= !!(addr + PUD_SIZE > next);
+			new = pud_apply_flags(pud, flags);
+			need_split = flags & SET_MEMORY_4K;
+			if (pud_val(new) != pud_val(pud)) {
+				need_split |= addr & ~PUD_MASK;
+				need_split |= addr + PUD_SIZE > next;
+			}
 			if (need_split) {
 				rc = split_pud_page(pudp, addr);
 				if (rc)
 					break;
 				continue;
 			}
-			pudp_replace_kernel(pudp, pud_apply_flags(pud, flags), addr);
+			pudp_replace_kernel(pudp, new, addr);
 		} else {
 			rc = walk_pmd_level(pudp, addr, next, flags);
 		}
-- 
2.53.0

