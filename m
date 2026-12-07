Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655713;
	b=XHuJBzyuN9HMt6vw6bAcxcdEJQ+0I+UgTrz9nRBDGt7gT2fIN8TOgoByYpF+c0qyRVcy
	 Cqb+Yf2vYZNpxqcUkphVGtCJicOi0ftASKr1FrmV8YFp4zeOZ2Z5v70KHL20FkCtUNgo9
	 0VjIRw2p8BjWE633HsHZyv3sERxgxUpqvmPuBgpflnacwZUX/eQ5/yBzMxMadbxgMYMyf
	 UrIB1PV6+DBXGTJOMfah+T7VO8RYkkHEVDcuRjU1yIyKy8Eq+yYzBf30+kA8GwysQLM8q
	 /7Vc6H3djmKF0zGIu4MHNEIqZPOYBDe0I59DDuZWeTSQuB4fz4ROpevO9GcpXyg+rfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cLAkRGlKUwkd1A2r6/rGEvWALrADkxfJUg2ctgsRULU=;
	b=YdTx4PKCc/ImZpJR9eVsTVB3qXMkrETibo9DdguMUX0zJ0FIMSAtZIj/CEqO5MKVuPQI
	 WZntC1aqicUTH7xhr2XQE+yROhp2oqCDnhEpw/6GyNgoc0TcMidRBt8RQuy8NtTmm65Vh
	 n+jpy9DirjgcQR40zjR74/xoHQ+iM18BNWogE+60hdliN3gExi41rhijiF01qIbCG+S/Q
	 o7wwm6SaKtpMj3B4K2NF/o4HDg76ktdkQHfrld3IRY+1LaZ3pfIBZL4s2rSiPLOx2OeDY
	 vLUwysx43uPF2pjB4FDYvrWOPLoKLVEVl2LnJWz5eTvlUan+X5+aujsb3/lCLwGyEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AF5njVAS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96507606A33F;
	Mon,  7 Dec 2026 15:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96507606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AF5njVAS
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUIx91912642;
	Mon, 7 Dec 2026 15:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=cLAkRGlKUwkd1A2r6
	/rGEvWALrADkxfJUg2ctgsRULU=; b=AF5njVASM0vloyEHAGcuuslzjqwQJErDD
	7KOGiS8VOYy0OHs4Ow0tPELa9yCDHyKD8ZZxx1urAeeKTxn0rHPEwymA+ovKzEB2
	DPtoC/Vo6FecMdJLZbr0AXbpSqqziVrp4HLiz/h1/4XowLmzxQwj2VEgQxPRTQbx
	0RwZJfDUixG9Phwz7AwoA2oXLvxo3/XouRwhXrDRcQBZoQiGCKE1mQnR9/UEH3PK
	dznIeTSsIClci25pi2ubQxIBrMtfXC15f4CefShIoD3lUbuZ+ajaBT/xGVYwoVkx
	+As3C3bw+lJmOYbJ0jTeAzmN8bG7FCoNLLaWGxtrwFHyIBQfiP6dg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s19s0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EBntR1641811;
	Mon, 7 Dec 2026 15:01:34 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavnt9k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:34 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1WnS6750788
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:32 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D48C58061;
	Mon,  7 Dec 2026 15:01:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34F1D58057;
	Mon,  7 Dec 2026 15:01:31 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:31 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 02/19] s390/mm: Avoid __va() and __pa() round-trip in pmd_pfn() and pud_pfn()
Date: Mon,  7 Dec 2026 16:01:10 +0100
Message-ID: <20261207150127.1701117-3-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16ca4f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=sZztinUVo2fRXGtIz6EA:9
X-Proofpoint-GUID: kzZyOnFYSlAgFotFBAy9VCGEuUVNZ-fV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXwDQJx/e7iSBY
 hUaQLV/NkVK54+xcvhlczZQ6I6pRLPnxe6apfF3hzoFARLXVl6GyICbYIaGa3m1Vmx3Alnb6dFu
 +B/RnUX1D2DyywEpmbGnZQOC+Bm9d1vxBAg/Qmmagrr2m4/9X6PB6DMi9sgYQ1hiCocxB460mPp
 P7IVDl2605ItBkH0FhUUYayOhDdG8+OTG7Nj7u0e4prcRES8/gTONnqYhkduUUlNp/HERKMedj9
 x4fGQmf9xRnXqVN7ICEAZlSdwLEnMLvf3+Zz3WDFTl2+87mYOkcykBbxrfb24FQxKlI696Vnc1/
 GXJR6emjSIPfLu0Wgr+ehcvLuN0ikEOii4GfCiyya36OWfkEkSAw/ApKve6Bd9YPa/HEr02c6s/
 zC5d4BzMlfItkNY5FMiCbdP6QHAvmQ==
X-Proofpoint-ORIG-GUID: kzZyOnFYSlAgFotFBAy9VCGEuUVNZ-fV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXyhDIkAetoksD
 dZl4AjndP4JO2RA6nasHlT9TP5u2Yp0t1HahBP60oTtYyyIn5so5GYf4BJ2AWu4IMexuI3Lt5dj
 AYWrK/aSYwIKPGK/PYsm8+KeAp6hM4g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070049

pmd_pfn() and pud_pfn() convert the physical address from the table entry
into a kernel virtual address via __va(), and then back to physical via
__pa().

For non-RAM physical addresses (such as PCI MIO addresses), __pa() treats
the address as belonging to the kernel image and computes a corrupted
physical address.

Align pmd_pfn() and pud_pfn() with pgd_pfn(), p4d_pfn(), and pte_pfn() by
masking the origin bits and shifting directly.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..6d771229b558 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1393,7 +1393,12 @@ static inline unsigned long pmd_deref(pmd_t pmd)
 
 static inline unsigned long pmd_pfn(pmd_t pmd)
 {
-	return __pa(pmd_deref(pmd)) >> PAGE_SHIFT;
+	unsigned long origin_mask;
+
+	origin_mask = _SEGMENT_ENTRY_ORIGIN;
+	if (pmd_leaf(pmd))
+		origin_mask = _SEGMENT_ENTRY_ORIGIN_LARGE;
+	return (pmd_val(pmd) & origin_mask) >> PAGE_SHIFT;
 }
 
 static inline unsigned long pud_deref(pud_t pud)
@@ -1409,7 +1414,12 @@ static inline unsigned long pud_deref(pud_t pud)
 #define pud_pfn pud_pfn
 static inline unsigned long pud_pfn(pud_t pud)
 {
-	return __pa(pud_deref(pud)) >> PAGE_SHIFT;
+	unsigned long origin_mask;
+
+	origin_mask = _REGION_ENTRY_ORIGIN;
+	if (pud_leaf(pud))
+		origin_mask = _REGION3_ENTRY_ORIGIN_LARGE;
+	return (pud_val(pud) & origin_mask) >> PAGE_SHIFT;
 }
 
 /*
-- 
2.53.0

