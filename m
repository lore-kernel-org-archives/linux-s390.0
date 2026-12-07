Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655708;
	b=DaP3tbFTvqgyVv0GW7Jw2nut+6JoXGLO772grK6bGQ8H6+DIrvsiswlNn7f0uHgOROeV
	 tv0B91xsIEor0QL+vuwK2QOLD3iOrfWV3vhiCe20YB6SvqTJmSjanHasiGppBFZqYM1Cc
	 DDxM4t/+NlcyKZF0YMEvvm9hm3IcrwyxuCq4G7uIRm+NZ/NRFXcY3eS85IELN2EhBSRvC
	 pGqn2aQyVvaZjCdjzhPyKxezK1m1kK3aHS7PVz4KxVBL8SKU2OuuKm53kkHbE6HslzxTx
	 +afZYO2QDzqHVKihVQ+wDED0Dfuq2aHxkEF7jF45kkjhplRA6E7+CTzHI/tgv+PkJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1gg1iqFD6AycpqzRtseQp1yO6iVNuugvbRuRBqbCCwE=;
	b=AQMeuLdW1RKGvQeuKpUyMVOLlUGAwYon9nwaHRKzZwgypQY1lw0G98N7mDe9hU/iC5jU
	 8BePJzvzWCbfI1LQ3in35rVFU45NP11dAPIZ9vHyyrHocvgliP0HV1BAWIkvlUqwYCx6O
	 OLRLEhWLZl+NRtQXJQTP6Io3Vv3TWvxwFyp94KhCnSIVRx+5yw/FKljOn0QfCiSTtk2k4
	 vVnGiS9IrSG5WYWF+4QfWTDLQucCeMEwJ2aC8F/XNgEvP/QYOtR1rQ1trN1Zi5qo8pDVH
	 UzKvmF0Qd0jgZ9JCYZ2MqrFEX0xmxG45Ul9Ci9cd1fJAimSBAOEnp/AoosC154Dsi0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tiYdTpWJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7B4606A6A1;
	Mon,  7 Dec 2026 15:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7B4606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tiYdTpWJ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUK7d1898660;
	Mon, 7 Dec 2026 15:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=1gg1iqFD6AycpqzRt
	seQp1yO6iVNuugvbRuRBqbCCwE=; b=tiYdTpWJSsm6plDH2PRiC+rHijqJUkaMk
	WWpCDT5tqOC6LwtFDhTT9pBuvHfAHgwGxw2anCM36J9k2BSkZiUwykyBZlQB1vqp
	dpehzlKBSNJHx49XZkrVjKAUx6xnt1N/ez2TL9uB60m/lV5z2FuwIv0i1jd0mO/v
	ERVl2IMVGi/p9RP4kfiqb8hX3QRFS/wYakcka+MV6aTx9EBUBSJR/jlngpdYNwiS
	n5lMYhNj++bqb0PbxAIFqCd1PyHShmYzaUjCuRzieRXPNs7gPTgP+wWCU9URm5hI
	LEz/7djud1gAvKXvB4ObcLL5kRA8fmurOrYQ6hnEStODi4ZeBMakQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9ep7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:39 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EOGIA3798873;
	Mon, 7 Dec 2026 15:01:39 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5qxq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:39 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1b6552691290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:37 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B59958062;
	Mon,  7 Dec 2026 15:01:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2315A58057;
	Mon,  7 Dec 2026 15:01:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:35 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 05/19] s390/mm: Show write-combining attribute in page table dump
Date: Mon,  7 Dec 2026 16:01:13 +0100
Message-ID: <20261207150127.1701117-6-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca53 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=_UQm_b-UhG1tG7iwE9cA:9
X-Proofpoint-ORIG-GUID: pYTfpLb6b5yNaMmdsb4vNNATgTaFcYqU
X-Proofpoint-GUID: pYTfpLb6b5yNaMmdsb4vNNATgTaFcYqU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXyUbvBQHeScJn
 t0+c8R1s513Rz1Die1QBa9O1YuGEdkktWs9eL1TPfVB5F4r9xRLtMRqW9TbgvOP3EBP2GoDOTTX
 XRZJHC7cy+D2XqMaWutYZnH7ZWk4N08=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX7U25OHY/63DT
 I67oJDe7R1Z8cpUg/pGJ1fCr8tvLtgATnAEvs8kVE0EEGlMTq6ea4KNeh7RBs6rmU3x7kHaqf/M
 7ixcB3iMG+hKDISw+v0Bze2XnubOU6LRkk9bAmInkyyCu/oYRH7BTeDpXjSGLgF+3KcfO3BoR/t
 kxlHESkORGjkx4FqfeBa0LiqAuLykC7BPTLzZSkGzg62QF+jA7CFgFmggQ1wZhOr2zulPNjm8G9
 jCQt+FgcFjQanPKLpXWY3/scqEnsNqvpLv590Lp1ajdMASASNlnNsD5RegpmhMG4JlO8dG31qOB
 izbAZWmWf1GxYpQ2S04R/W/00XpnNPCeT2t6sXR53jwTVZ9djnkElQlBR/JjrP7g4dq9yK6HxtD
 3/0uNSAs15BagfK2wKXtTtH/T08QsSOnB+SvL68mW9tyJCH/eqY/u7ulXDqI0VeCXjpiONpOG8N
 5N0qoNmoQ5ddydl/TJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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

