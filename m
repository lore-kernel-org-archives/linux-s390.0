Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581767;
	b=HBBbnhw619kfu6LSOlif+E/a0dd1Bo+/bOxcpb0Bzn9DfuvihioDl2RdzRfD/KONcGQd
	 C1J9pUfbc1EIDneFEWT+nEx95Kl7hyeNeDGPjCdZJeiHFLDSuGI/9yb8DuW0RG8lLp5a0
	 jAIbc9eJGQQyrFmTPK8C3GGCkQ+p1Ts64qdU7Y8U/bKuCTo7C+KkijqpiSL3AHE6tIVgy
	 PN1ke8/84JnC8kdUXd//KAbCULgwSCFiz8FmQBvX5sJqX4QuYaZUDWBNZ0WnfKnAh6d8+
	 cA0s6ka3lPiPzyGjaoYV1v2EURo539DoDKskLgMx5gQhYSD6z/tC9Nb1/L1GvcErWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLAkRGlKUwkd1A2r6/rGEvWALrADkxfJUg2ctgsRULU=;
	b=P1auXeyj+ZYEqzvqta59zwvvkLuNLg93tx8tBeuc6L0OPfw8/dtDj8LJ5gLCCT5+dQI0
	 3wTLAxBHECW5nBC5WbGWXEN2ziBysGbCjlRsKy0Av734I6u4R91VdqsunrNPPjN4GB+vo
	 8gnisksIQLra1D3eMqluwW90sT6SBVGydwL0+SpMm7xMHnaFUqNdL6hfSxWMbwiv+EjwB
	 2Qz26r9ZofraWQu+TBO3XgyCTpxXsHyhizMbZ8NqMZ3rxbRZIGStAUVYZTu0MWuAT8JdO
	 R+FaR+64wy2Npm0YuDTQPGrHoZ4d/7WbagJMvB/zdH9mgw4Io1sfdwShrqtktqkEUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bn3Z7pnv;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67586606A31F;
	Sun,  6 Dec 2026 18:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bn3Z7pnv
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0972015895;
	Sun, 6 Dec 2026 18:29:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=cLAkRGlKUwkd1A2r6
	/rGEvWALrADkxfJUg2ctgsRULU=; b=bn3Z7pnvS/GSW2g7cBR1p/6Y/q27shL3u
	MvMKagdLQ5mAJSmjXWMlSqaKXnV9INJxlS8jEELE2eGcIk97enjJaZpVuH1A650e
	AIHNH+L2Ad9uJsG+yfBkAdFAQn+IYbuXl4OzsurQ1orfF9hTZqvguTTbmzQ0BaRT
	sxK1cnRC9hk5CJgolbmG7XMqxavML1K7S0aBhr1TZbExv8+vOAJXJyBr7jW5uP7Y
	G8Sh/8UrtJBOWywheQYoCNpoXC1ByCIwIAKltVB+r8fPKz++XrkD72x+jl1LtSsU
	MTXy67dgszX88+VY/aNnrIqTgiWAGsDXicpGMJ4p8AbH8CauPHQLA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42weaf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnYPH120779;
	Sun, 6 Dec 2026 18:29:19 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gt64t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITIMV14222064
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:18 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 40E7758065;
	Sun,  6 Dec 2026 18:29:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2B3F5805A;
	Sun,  6 Dec 2026 18:29:16 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:16 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 03/20] s390/mm: Avoid __va() and __pa() round-trip in pmd_pfn() and pud_pfn()
Date: Sun,  6 Dec 2026 19:28:33 +0100
Message-ID: <20261206182850.1758673-4-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXyxc0Hw6RfL18
 jAUtrtXoFspWn81+31jpTZaLlRvG7qCdrxcAxn4s/arQLexnmncLWWuHCXApsKb9QmUE5cMt5a+
 XCddgQVOfNhZp+KE5OOh2Sem8tICA5w7jqZiaFZOZUB5pHip0jFkUgEdGwUNglkLAFvu/tkodBY
 nZD31P9zMJIReFlOacqopIEUcIBOv0GJPuIMyfp02GQ/cclVLUGWlgYq4Sro6zIRQswz7O4X2kc
 OtRB4GG9NiMHYVAJM8xow4Ny5suRJVdvLdYf6rYJsWNkUwaCvvhLXgkX5URRb/hRf37Wrzkqjp0
 7M2KWT5n3LcpfocKiD7FmwQB1RbEsRXaO0BKF9ORfCISmV+DebScu7iCSSEmw7XBIGUkvPBsBzZ
 xeXDT4AcEUJ2HYreH8uIqvezzlEmTSFpw4ilOkz7Ycp5SX2k7OckJE/8PFLWUehR3sJTwaJBDuq
 z/AaHzqs+pv1+Y2jIlw==
X-Proofpoint-GUID: LkHT_3H8MgYEZCT8UMOogh9ogV-UgieX
X-Proofpoint-ORIG-GUID: LkHT_3H8MgYEZCT8UMOogh9ogV-UgieX
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b15a980 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=sZztinUVo2fRXGtIz6EA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX9ZOC5KJQcDqf
 oIGK3D2pa8MF7xhF+Pz38RQuBPW5Kfm4oZObQexmCBVBcrefO7aPPG4GMw+xkXWsAGxzZ/aVDCb
 tK6Cfw3vx39SNazTbeJ2nO2nPXHRHxQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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

