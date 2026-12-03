Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294042;
	b=atBJBz3+XvK/dSN6hHaCvMmv3t2brshgGdwa4Utynl6+ZigDtFGqb44QEGm97/OtR42p
	 bnm4gu9o/EGPGxTQp2hThMIonmjO1nJgeBx0BJUes/IBQn+FgjQawxyYSky8LWdAePYK/
	 86p5nxt1jL45AxAe4SJfmib3WCbddx2+phSVvYDyAMawqSsUA9XKgbJfDo1DhPPpmzi6Q
	 EjiRRRUDbyEBGVMdWKIVYkXSS99QA5897gPX8L2KFenc6XroJ0GjbtsXXRPukN9vaqm7t
	 veyI81OpLPn013NGxKz5+Ry9zesbXidvfvzikjnLLQ5ZzwSONRSO+CEKLey2w5ruiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6Fkk2wNuhYhpaJp0pzgkz11v3D4cXfxUNJO/jkuyLB8=;
	b=kO91CV1373tYxJ5TD2Ibwm2/feSFjdKSEXEldEnhzwREUOr1Jsb6CSNUc3iYoUopBbgV
	 wLUa4KvCN9Oh+3Qft5W/tAKSp0U18sq+C5dcEezdHyoRdSP1Ks/dkQKD2Cbu6gNo8jMqg
	 RFCpnzXdoM/DU+4/A1K5+SF8ENlgSCLnP98PUozQ3ShhRb97ERpJK2QtZ2VdHRvc7KT+9
	 ntrW19+Ozfvu5RcIEp8WqjjeUUXMPlWPkxhgBs6AMqmKh4zw7MeSbH5R3hEq6XWC7AKyY
	 ub+VoHS8ZT5W/bfriHHOC4sIn3xS+R8K72NFwnf5wh0e04mr+U7E3cxS6GAX+ZNG7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QU+Eb81L;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0C360A261E;
	Thu,  3 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0C360A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QU+Eb81L
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3751GR2700086;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=6Fkk2wNuhYhpaJp0p
	zgkz11v3D4cXfxUNJO/jkuyLB8=; b=QU+Eb81LIY2Uquo9MVRJ0MnyW3WtOJ1X7
	HMINTGQfpqoc/qs8N59k2Ht9tQbGVwahFVcHkbfo8nEcJ+Z7FQgDpoLT2eP/9UN4
	lZClseHT+sfuh6TojEJ/d5RIsZ1njM+HdMvAjZBHsOa0vmlckv/kCKsKokSAA2lq
	tSo4nBNEp2JCtakvRuBY+x/I9d4Df29nR0gwBfUer2DXwKq0Cy8u0UYEukPi2YTw
	cvuYm/wtGFeevPtSZAwHoh3euuDAZDUoajbzqxspEVxqx6J942dwVoPdv8nmz9Ir
	4GNAJ8AeBFn5qCxdQM6CjP3O9fWZ8C6OAXXAGUBWhrShpDW6i1jXg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uveau-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJG7Y3433151;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq8188-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXm3L47972640
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E184C2005A;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C2B842004E;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 11/17] s390/pageattr: Avoid splitting mappings if permissions do not change
Date: Thu,  3 Dec 2026 11:33:39 +0100
Message-ID: <20261203103345.1206548-12-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b114590 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=iuxj_QcxVdRGy6IOoPEA:9
X-Proofpoint-GUID: iTYH92MXK7YXDch89gY_S8-sWyUgtDFf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXwPwwsXAyAU6h
 4eeNFZqIJlL4bn+gvUAtoNFT4jzqIv5yTUszvCSrfV32ZhZe3eNLRYOT3tVwmoS8Np87rSWV3BK
 xChl8bqcr5Yyaalr7xBiAToAJZPhkO4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX8K9Xwi+Audtb
 Xt9FX40bJ8pp+jbr+0B+9sW5CU9PuUMAP4HTFmrhYDUY76ekv3dtjJ6F6eHTumA58qRZOZP90+y
 uv8ezAu5ADqEDIGMfmHPZBV/uvTke8uOvlYgKqB4kdUT7B0NWqzs3aM4HhhJWFIHJFDhfsoPWbv
 7ATFFzbIXEj+x9Y8dRis+zjPTfMBBsyg1rBgcwmtWcReDfzH9MB6+vI2uDlHfj6uWQoH7+2VJDo
 jn9Fy33dM97YjzoP881YXhZWyf9dJj635OqqEj7j2Zimi33g9Xf/lAJOQwPqms2prVVGrnCKbjY
 +wu6yOlQya1PgUFoKVo5c7J1em7ZMcM0OPIU8VPvLDo9K6uH1EEUwaK4YptPPb4DYGJfaKB9hC+
 23g2U6vKbK95l9PfM/2e/LMY6yrkWCGQxTHtnhVSs7OBtqG1Cd7uTS0savaqX6xiiu+jYeXV25o
 ZsoLkmBdC1zKBCR/8+w==
X-Proofpoint-ORIG-GUID: iTYH92MXK7YXDch89gY_S8-sWyUgtDFf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Follow x86 and avoid splitting large mappings if the resulting entry is
identical to the existing one, regardless of range alignment.
SET_MEMORY_4K still always splits.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/pageattr.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 980f32bea83a..2b4c574da474 100644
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

