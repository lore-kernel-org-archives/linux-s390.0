Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581768;
	b=UBzMDHpQN3OnPqzpjY7cZqch9DI4s2B5pmNYAjALLoa7z2LOemVrtVrXd3qYZAUAInUq
	 TEZKLVuPD3usA2bGqxc+PvHyx841EsczCt6XhODAlCy1e0i9g/B8jeFhmKCD8I8pL9xxP
	 3mB6c0TJ+MYEIqhVaxWczjbUk0EkPcbNxfOUAMgPyfIsHHOUmZhnfEIqVxgrkFB2Tdr9E
	 jqBbT7k4HBwP5/G+bjVhrWwJNr586B+GR57jVKls/RNdwEZkmQBoG/pPQurCxFgPx/XKT
	 Ii/YHQmpkI/ohAsz8fpuTbSsy+PyICVcaTgev7NAOcbUrthaEFAhtRiKh4DhkgLEyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1gg1iqFD6AycpqzRtseQp1yO6iVNuugvbRuRBqbCCwE=;
	b=rKqHlhfC57+NFfs+gFAaHTh2GPYkUzd5V2JIyh5diMh7IKPq7ZMZCkGFaWIrikCRdQT5
	 f5IDI54Niq4DY5OW9igkuaM5O6uP+Kd4O7TmlGWnb4G/9XOxeXqMJ9FefUVgDCzwwTIUX
	 EpjV3+STJx3JeJtm5smW3YWE2vJtEX0uFkbMenVxhaOXQSHtiHBkS5B9U0cVpGoXVxxUP
	 Tm8NjbKDgdm3avssHf0LnIAKKAOAwQslFRHkbOkSEvBbbTRB4y4EoEH+Ak0RiF5F2zdIJ
	 SYBpjtUyluSn7BpNwqBpgQkcTteIkGqDs9X5t7tPwh3MbrUc+Fmib8CAQHMxULxZR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KggBNQ45;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF7B606A33C;
	Sun,  6 Dec 2026 18:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF7B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KggBNQ45
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H09Td2431361;
	Sun, 6 Dec 2026 18:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=1gg1iqFD6AycpqzRt
	seQp1yO6iVNuugvbRuRBqbCCwE=; b=KggBNQ45i2g26xPXCGoh6seg0LSWeUzqD
	hewVPWf80ou+aNyNHSCu+L4cH9GkClp9yhowRtudArj226xW+QGwb05R2yDsZn+R
	XJ1crTyL4vQ/oSPgdfUlbFfiYiOAoGnEcYkoYEsIc9y111vQLLT0hKMqSGvzWC77
	ctg6/CTNjhiNmhd1PAcKtd95GZHyxVdWCeeiSwSM4DUvoAHCqOGE6/qlcaAIimQJ
	HrAx8aY/BhDdsiGv55TUg5vvLfGOI+ogH48HiB9lJNYFnmEAe3Jfg7KYQUP9giF2
	QA0UILrBcZ3+EtPMbUvF8uqobXeP8wsdwBkjf7fAOWGndj/JIl85Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qddy9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnPlK2346047;
	Sun, 6 Dec 2026 18:29:24 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh294f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITN3E60621236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:23 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5087F58056;
	Sun,  6 Dec 2026 18:29:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E266458052;
	Sun,  6 Dec 2026 18:29:21 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:21 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 06/20] s390/mm: Show write-combining attribute in page table dump
Date: Sun,  6 Dec 2026 19:28:36 +0100
Message-ID: <20261206182850.1758673-7-hca@linux.ibm.com>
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
X-Proofpoint-GUID: kdIu_6FTiVUKMDCyGt_Cfn6zvd1_j5FD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX/x1BAqm6dNcF
 AiKhVx2gdzlvmBVVifWv2Gcy8KlJKJCB4s023AZ5YWSxl5JqqMAUZ5Uja2vp20V6rXa9/whdVuD
 L0YlV6uC844CCHiY42i/6hlm9aMIpToe6Q8EdOIrz0q2W/rj/Y+cEDA80/Sb3OcVcMaaABnc6Pn
 0WLbylheh4E3/ZWPR7wZ/4vlG8OSfRN129A7Ll5+NVI4uvpBKQ8yFZjxT9aQ3nNYf1iXUlfEZcS
 Eu6W5/H461CdldH33K6/15czPqe/oYeD0U6xdekZNJeDqbpJnmN6sFXMq4eAqRyv+U5rXOYgRjn
 3/4X+Ye2WdY6OB55PXaG9HAUupr8k035i44tS2VI0ToKqX5B0MzYX0UEvz1pI6RgRMXV6h/vstI
 qOP0GNNU0HAWF8f8oYjx2keEmZ6kRv2zZqjMp/ZupPCbHJmPu+eT5+zqXm5riLCuCAFkATFt0dn
 LY0ahCZIqfcWU7t88mg==
X-Proofpoint-ORIG-GUID: kdIu_6FTiVUKMDCyGt_Cfn6zvd1_j5FD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX185gMdPEY+OG
 cnF5/YVSV2bcf9n/+a/6cxRAe1ZlXpS2NRWv7BruYnNsP4q0y+ENSRRBj4Jx1BqnAmCo82nLFH9
 aZBUJRWGH4toMG12pu6BKQIEv/I0v7g=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b15a985 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=_UQm_b-UhG1tG7iwE9cA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

Print "WC" for mappings with the MIO write-back bit set, so they are no
longer merged with otherwise identical non-WC mappings.

Tested-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/dump_pagetables.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
index a23a0bd4d8a8..c3d7f49d0b09 100644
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

