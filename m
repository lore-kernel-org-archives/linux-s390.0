Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830016;
	b=5Yy7b+nLkiV/et8wMznA8aQN6B6TNm6LSHO1CwN9m9FhQk4wR1k81NyhLRy3j2BryNIK
	 xYCIyTBBcQwvwADCNNkiajGZuWsfOhbhoOR4grAchfdFRlv2vLei1xezPFt/dL30lnUoD
	 YRpYE7qSxEzUayGnfTk3G+6QO2YGIVou6cV5xr/SPDsWVF1Lr6oYCOv7rR7vEPn0qHgCA
	 bleiTmEAIW99VgyBAOW+OOeHUMuiRZsFfQ2tiXpglfkLeVbOywmjQxXLjaa3O6hAC65jH
	 7JHEBhIYis2kWwSVxEs55BxjZ9IsjoOIsj70N/L0rG3i9z3rOJGfYCziy1xvps8S5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5cs5bT6qf4DOHTsOYm4KBfq/hFZXgKhyy3BhFDjgj54=;
	b=xUoJNTT66DL4Psn9jCrpa0qo8BVqIGsZOJWbhaqlRmQ0HXzKOLMsRubsw6Ljk/+E6P3G
	 CCKJkeHClF5D8aJ+3QUZjGHnzvU5cRXGzOvGfwyaV20vVQOP17wqPQHlTVNjeZI/jYARX
	 Rc2y2zyRJ0j3DlTiUI0PReCMDd1ht/OnrXZOUJH5Hd5okVeq2xnmqVcjcgXjpFFVXK11K
	 /qJILU/gzvTCAA4Y60i+3Mipuvlbm6Q+pNpr3xVyOYxJqRyOu6F+KnW5tM+4RJmyaxggH
	 DsM36qohMXCpkL5185P07OtWl7g0iyllj7+DRGhTLfTE9YYPgf+vXlP/WNsp1MNuEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=toifabnR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80E0606A682
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80E0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=toifabnR
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUgj63495366
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5cs5bT6qf4DOHTsOY
	m4KBfq/hFZXgKhyy3BhFDjgj54=; b=toifabnRM9ILDNCb3nzJ6+lrLoMLKgd/q
	fXxoLPekLz6sAu07wZZKBcQT7X84SyV9J5PyBgtFn5XfpBH7qkcoyI1PBA6BP3/i
	qgnXBUFKFIhIONmwuhLihLpw5nR7e8EztO3uLD1Eb4OUTpWocWqE5ka1BGC2dKcI
	yZxaxooRSEmIQ+rKm6IOXq1z4dgvg9UeKPlRh25MdnNYusP1u9/pC96Vo32v9iqC
	KfzRQUvH9DmVurR5h1ddNmhQlx6hk5s2IwXbsauoWekyX85vaa1yz2w/wPwMy7/R
	p0tq7BnzEfLSFa+wVOJiSpoFQKf9miyY2MthKpp3cctEX5uie6iNw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgssv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FMaRW2820179
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285uj2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FQkKH3277572
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:26:46 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 251E25805F;
	Wed,  9 Dec 2026 15:26:46 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E6F7D5805C;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 7C3B71613EE; Wed, 09 Dec 2026 16:26:44 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v3 2/4] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Wed,  9 Dec 2026 16:25:42 +0100
Message-ID: <20261209152544.2118975-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209152544.2118975-1-svens@linux.ibm.com>
References: <20261209152544.2118975-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: M0VCkV026WRUO1Y8XqLdpxiaWUQ0zyZB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXwSVN5/OhVsLk
 Wci9xZnx53NeMHtxm37xRKudvDzSaVCA8a5DlEgzp+JbCG/c1rjVDQRphDw2QMRbm68WTzmHHzF
 nFoOYZFzC7Ojd47Kl042I1V4187zdU58W7ZpbuLZK91aKzroVvPc1OiYeQ3IkFqSSXhwpJyJ2gx
 wW1a1T3PBsy42vibCAbJco+Nn4kJ7VhnAZpTihIKR4G5Hqe7fcvnp2scY4EYHUszQVmwCtbX+4K
 zqXNnX5ciWHmnq2WNf1sxPpj7dL0tOi2yqRKmErC/Kykbu9iCo29VeIqcF6tC1DTHB6M5vgPjzw
 ArAUmRCDe8cDHPJiRiUFjJuIkE3H4MvxI02A8Zc0YlLCLA/leZEvqwtbuA1xsxMEF+xYeqnG391
 Ot+SnTW0gQHhX9SJbl8kAqNkCSuq08rols2j1BZPtfaKhn/n5bGQSmIAAOrb20ccGCUtf2s1+4C
 Lusfls9vzJ3m9d3T1Ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2Es+WcMDIst2
 uXo3TzerUNydIEZRs+iDxv2v0eTRmvAAld7ZreI+3h1gef56TiGX5EN8rAfSd7GJI0CXhSPetUB
 C8Ryj9AD1fh9S15bwKtK+dKZgqWXHS4=
X-Proofpoint-GUID: M0VCkV026WRUO1Y8XqLdpxiaWUQ0zyZB
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b197337 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=2kLtqvpqW2ZPDt8pB0IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

Fixes: 4ba069b802c2 ("[S390] add kprobes support.")
Cc: stable@vger.kernel.org
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/include/asm/kprobes.h |  7 +++----
 arch/s390/lib/probes.c          | 19 +++++++++++--------
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/arch/s390/include/asm/kprobes.h b/arch/s390/include/asm/kprobes.h
index 01f1682a73b7..048a7d52d6a8 100644
--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -20,10 +20,9 @@
 
 #define BREAKPOINT_INSTRUCTION	0x0002
 
-#define FIXUP_PSW_NORMAL	0x08
-#define FIXUP_BRANCH_NOT_TAKEN	0x04
-#define FIXUP_RETURN_REGISTER	0x02
-#define FIXUP_NOT_REQUIRED	0x01
+#define FIXUP_PSW_NORMAL	0x04
+#define FIXUP_BRANCH_NOT_TAKEN	0x02
+#define FIXUP_RETURN_REGISTER	0x01
 
 int probe_is_prohibited_opcode(u16 *insn);
 int probe_get_fixup_type(u16 *insn);
diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 66221ec16822..b637326e22c5 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -16,8 +16,10 @@ int probe_is_prohibited_opcode(u16 *insn)
 	switch (insn[0] >> 8) {
 	case 0x0c:	/* bassm */
 	case 0x0b:	/* bsm	 */
-	case 0x83:	/* diag  */
 	case 0x44:	/* ex	 */
+	case 0x80:	/* ssm   */
+	case 0x82:	/* lpsw  */
+	case 0x83:	/* diag  */
 	case 0xac:	/* stnsm */
 	case 0xad:	/* stosm */
 		return -EINVAL;
@@ -26,10 +28,18 @@ int probe_is_prohibited_opcode(u16 *insn)
 		case 0x00: /* exrl   */
 			return -EINVAL;
 		}
+		break;
+	case 0xeb:
+		switch (insn[2] & 0xff) {
+		case 0x71: /* lpswey */
+			return -EINVAL;
+		}
+		break;
 	}
 	switch (insn[0]) {
 	case 0x0101:	/* pr	 */
 	case 0xb25a:	/* bsa	 */
+	case 0xb2b2:	/* lpswe */
 	case 0xb240:	/* bakr  */
 	case 0xb258:	/* bsg	 */
 	case 0xb218:	/* pc	 */
@@ -70,13 +80,6 @@ int probe_get_fixup_type(u16 *insn)
 	case 0x87:	/* bxle	*/
 		fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
-	case 0x82:	/* lpsw	*/
-		fixup = FIXUP_NOT_REQUIRED;
-		break;
-	case 0xb2:	/* lpswe */
-		if ((insn[0] & 0xff) == 0xb2)
-			fixup = FIXUP_NOT_REQUIRED;
-		break;
 	case 0xb9:	/* bctgr */
 		if ((insn[0] & 0xff) == 0x46)
 			fixup = FIXUP_BRANCH_NOT_TAKEN;
-- 
2.53.0

