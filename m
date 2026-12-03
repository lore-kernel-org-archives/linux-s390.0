Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294034;
	b=wwZDusNqN7vnAhzL+6X1MFNXQAF7t5VzUnEmZK5RNEMPSgzs2DZ8ZexuWVVFWJu0OtD/
	 DxGj3Q2OL9O6wjV5idi8tq+JH72VieUpoHtErIGCNNiE5V8ZVisZgklHlp/iEPA4DP2iI
	 dVguRer/HVVqKOe64FvN2kEIlHApnxuFDrTvkXxrvLrz7Wdj2jy4BzoYVWIHbtKS2OJjC
	 Hxfj1X+IS4KZqCU+25fnu7FxW0+9lH3KgotmglJlXSOo5hxDVC22T+1GurQJVfkhH+0KC
	 B9rJqGkhPv+p40yzeNGgiGl6SqXbfrbX5qRWrNmtPu4Qb+z5Y1kQilLlVGkk5lFhuSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dAA1qGr9bWurruTWhfyoXd33kx/cO2aFrd9uxY+r6B0=;
	b=JfLIWu5Ylyq97GE6iWBEl9k0vACNNHT8fVDMF+3cd5M/0V49q9amfAbr6RK+Z3af8c5l
	 zZ02paT9cQuPawi6m4dgbbxRcCiswRFE0P7ZE6QLsyVqdIAahEQiAkuZs25xr0bZdZZk2
	 +AaEqfd8Xsa5ul/aMrvMn/IEgaDZPidSxCX1jq8fxlDRmKhKMzVBoiF3Uh8NF6JnIZkx/
	 uYpCQRHaXdwwaft8kyFRsW6HR+oHPpyKZu/MIAFuGru+wogrOEyUXTvkgYYE1w9LRBc/o
	 56hmHR61OVzJiJOr8wG6yk5ewUqpSXRYJB4Cf4fJPZInnQQXxw32Cy0XSGOptTiL1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XaCuQGsp;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E7D606A33A;
	Thu,  3 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E7D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XaCuQGsp
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374g0J2872425;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dAA1qGr9bWurruTWh
	fyoXd33kx/cO2aFrd9uxY+r6B0=; b=XaCuQGsprVxOhKWJJIK1YdV54nizs1Byg
	nRY2ef2qQoqjQHrj1gaLi3JA7x7Cxza9fQVllI4i4xstxysfiSx1sK3E3zT25uxA
	camTkn5X6b363XqW26TTs5wUoD1f6IdeCmJtlf8oLyT/EGFVR/9wLFU1VgPvZtx3
	z1P55RPWecj4x7rA4fk1/nFqAfMfpkXIXxnAm7NpDlyaPQhfNXUOOfKRCNhFhBKn
	Pnehy+p1ssVIa+QIbOdLMt6MXYYusffVu7ehusUWMFLCTbTUhbCIni8YGphesM/i
	thRRmOuCBFR3QkOfr8exKpe+zacrBtq6gxmImiowVfokiTA3xG5qA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46g1b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJIG71469317;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv7fh4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:50 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXlwT50397672
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F34882004D;
	Thu,  3 Dec 2026 10:33:46 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D513C2005A;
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
Subject: [PATCH 05/17] s390/mm: Show write-combining attribute in page table dump
Date: Thu,  3 Dec 2026 11:33:33 +0100
Message-ID: <20261203103345.1206548-6-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX88dyb60UYD6P
 4wjL3He5VQvbBktMnmNI5KN3jB//V1Fa+dyFHjygzUMu+KxOZEXUZSCN+zfANz7kjGHWN8CrZDg
 MxDEoUZaG95aex+mVOfXjRm31B+AAYA=
X-Proofpoint-ORIG-GUID: YZAEpTfGn7lRSd-i-3SBO5ZEXj4B1p0x
X-Proofpoint-GUID: YZAEpTfGn7lRSd-i-3SBO5ZEXj4B1p0x
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=_UQm_b-UhG1tG7iwE9cA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX69tGPxJUocbm
 YnQmj/rH9jb5NIVDp3EPFJda6ULRzh9QwsYjTM1jCTsTXtHPygu6GU5FuYL3s9khMqwvyxnyKc+
 5uXSjZwy0E5scYvdHiqTqzLIUk3MHOlpE+hlwtwlbPAr5IkN27xiy+HkB50YywViidYtOwrgl9h
 hQ473rL/X/HvQ+/ubD4IwX04QmvN4eq5fKJPbpLUnVl1oo5OMYOmG+yRfbbd1khfj8YxrcrlFDV
 3Nwxu3vm7pmCLezBYeK3idIGBRdZ6VPMCnyCj9xy+A/0wL0ajRcwy1Bm8U2e/LGIgr0qfiVkETg
 VRHBoiWK+ZPz9KG5R5ngAwzXXx0XkSt5vBHn2IvvyoekXjm6ZhKKRpfEfkdUYh0X9OxI2pKfQnP
 t6s5AU4igm0Dwl5Ksbn4qPJ7Xe/Qx+Xahf6p8yFcANPYVn6etVUEFpC2HmnlTCJ89z72dtGTLYv
 JOCGZiiPZL4kjYzN/dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Print "WC" for mappings with the MIO write-back bit set, so they are no
longer merged with otherwise identical non-WC mappings.

Tested-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/dump_pagetables.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
index 7533dc22e0e9..21eb1243c9d2 100644
--- a/arch/s390/mm/dump_pagetables.c
+++ b/arch/s390/mm/dump_pagetables.c
@@ -31,7 +31,7 @@ struct pg_state {
 	struct ptdump_state ptdump;
 	struct seq_file *seq;
 	int level;
-	unsigned int current_prot;
+	unsigned long current_prot;
 	bool check_wx;
 	unsigned long wx_pages;
 	unsigned long start_address;
@@ -54,7 +54,7 @@ struct pg_state {
 		seq_puts(__m, fmt);		\
 })
 
-static void print_prot(struct seq_file *m, unsigned int pr, int level)
+static void print_prot(struct seq_file *m, unsigned long pr, int level)
 {
 	static const char * const level_name[] =
 		{ "ASCE", "PGD", "PUD", "PMD", "PTE" };
@@ -65,7 +65,10 @@ static void print_prot(struct seq_file *m, unsigned int pr, int level)
 		return;
 	}
 	pt_dump_seq_puts(m, (pr & _PAGE_PROTECT) ? "RO " : "RW ");
-	pt_dump_seq_puts(m, (pr & _PAGE_NOEXEC) ? "NX\n" : "X\n");
+	pt_dump_seq_puts(m, (pr & _PAGE_NOEXEC) ? "NX" : "X");
+	if (pr & mio_wb_bit_mask)
+		pt_dump_seq_puts(m, " WC");
+	pt_dump_seq_puts(m, "\n");
 }
 
 static void note_prot_wx(struct pg_state *st, unsigned long addr)
@@ -92,7 +95,7 @@ static void note_prot_wx(struct pg_state *st, unsigned long addr)
 	st->wx_pages += (addr - st->start_address) / PAGE_SIZE;
 }
 
-static void note_page_update_state(struct pg_state *st, unsigned long addr, unsigned int prot, int level)
+static void note_page_update_state(struct pg_state *st, unsigned long addr, unsigned long prot, int level)
 {
 	struct seq_file *m = st->seq;
 
@@ -114,11 +117,11 @@ static void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 	unsigned long delta;
 	struct pg_state *st;
 	struct seq_file *m;
-	unsigned int prot;
+	unsigned long prot;
 
 	st = container_of(pt_st, struct pg_state, ptdump);
 	m = st->seq;
-	prot = val & (_PAGE_PROTECT | _PAGE_NOEXEC);
+	prot = val & (_PAGE_PROTECT | _PAGE_NOEXEC | mio_wb_bit_mask);
 	if (level == 4 && (val & _PAGE_INVALID))
 		prot = _PAGE_INVALID;
 	/* For pmd_none() & friends val gets passed as zero. */
-- 
2.53.0

