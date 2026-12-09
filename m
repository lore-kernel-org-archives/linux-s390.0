Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803478;
	b=4H5Sz98YHsNETvMkpjdBl1RkywuN0hRhUIlvRPMuk1ZW1+Y5bYbgu3j0LGH35KVyKjDe
	 U4O/oE7J6I8LXnzrvMrpTBL2TiALD4D+sJak/ieIlJ6JdrfGrVfwWFVeFV95Inmhphdwc
	 b6i0ezxDVi9isJnyk5zgrMu9OKNn2mSsKGy4OZ3ukxLPoj6O2ICevKW8al3n4Qf+iLPti
	 s2nCpTwkQOj3lsR/7nZMRfEjMt4J6olCvE5fEMaspPhyRUPDzpkFTfcnCbPkY/FfyUeKC
	 Zn+FSJrbbWSJ/tw8Z16r24SI3q9FmQoESfs7rH0VAnn/P/7xL1SxBLNP5urJIvLjZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/62tGfhvsh/abcKgl2E0KPgVVifpr/uxCwz97V1un44=;
	b=Bg+EhukSlBcZ1AfOxDr1/7+zsyXYrf0V4RtkbBUIH2ifWcisDvtanRSlqidg7zDqIw11
	 JPqD48KDr8yvryMDwQLGM8jJHoRSlakbintIVAiwniK8llJ/1fxm5lJLM8LhJNtGwAvNT
	 MxystOhlJPnIw6gZksQb19AKjNOKV94rf+XBisg9ZxbzcD6NPvulKAmEyPYRYYYipJy3j
	 ATkzO1RfEcW58jv2iKepcJ/aoE1e3V7KmrYlLGIcTK1B1gKLugIJcgyZc8hh7IiDnNFzx
	 YOAmmYybjUXIaRoG0UCjvloC6kIllXja/SuovPboishACZJlUBVxF/rPQKprqz5peXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JFmHr4td;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC32606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JFmHr4td
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980Cmb3334464
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/62tGfhvsh/abcKgl
	2E0KPgVVifpr/uxCwz97V1un44=; b=JFmHr4tdpMcv1Vtm4T7wlD7kJxLYsyh3h
	QB1neBbnGPt3UJ9BXQH1aSmm+E2+5NEzr0JH6XuGOmJAsLVwnU41syRpYmW3eYqN
	g0yxaXlIXSpSlbYArXCfUv1kZwAvNcBVlinXXM8s1GzBcZy4SDbpawUiNSyj3epQ
	3ZUo9QzCaE/NBDMK+wY/47VfYPNRSnjWaIWpNXZUQadT8yfWFWVPHNK36ITuFvEE
	VzEvf0fwQNIcqkn3JBBsPZb38yXxdKS3lt8d26Qo9C5+an9KDbysl005eA3gqLLm
	vHQzv7LW097ql4rBYh5jdBLoptzZSUwJHVnlAbNUXzKoQi4O/l1Xw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43am9k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YiLw1084981
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:35 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjm1pt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B984XVS60293378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:04:33 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 818225803F;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E02B58054;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id CD69C1613EE; Wed, 09 Dec 2026 09:04:31 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH 2/4] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Wed,  9 Dec 2026 09:02:45 +0100
Message-ID: <20261209080247.2906800-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209080247.2906800-1-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX996R3naqTNh7
 tX4MyuQmT169XL7LTqMzYRq70KK4B7lYWPO28PMLf8CcmoO4ARv1AqzGnwHhUGSMRGxvYrjKxV+
 /takY2y8mmRyU7p2jvzx+jRnC1oXzDAb1IZ6L+5Aj8aD+HHp5HrgAZ8lBoGOwhtXXUP/SBEElJ+
 EIexoEZPrdLD/boKVxt6eSTXGmoMFNyiPwg0aCqG2xKYWAuk309ka6MMMXBhDlRMwDl33mkwo7C
 edG4uKC9t0jbkh8zBsrf/d20A/R8MEWnGd0YHUzspivL3WeHVrN4G3l5D46OQTG8MN8qu8S1Ni+
 iFyFWdnzLLJKmZo8z3ugC4c8ThDWB5UCbMW2gGLAZjavEGGZEi3XZ3xlZvvz9wM+3Hj+TBLC+Fa
 N59sAEH72vlks/kq85CZdNYmrSuU/n0OUEHuAur88nWj5q7ycG2JjxrMWHQKOao3PjXD0eFzeDB
 XDjFHRB+odoaCN+ydAQ==
X-Proofpoint-GUID: _sHKvaDn33j2OuIhUdQp86gEiRNQJGVA
X-Proofpoint-ORIG-GUID: _sHKvaDn33j2OuIhUdQp86gEiRNQJGVA
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b190b93 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=2kLtqvpqW2ZPDt8pB0IA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX7TbR4GF9gXXZ
 7EzadaqK2M7ze/TWh+DygiqvXlEAyrcZshwH992e3ftWlQasjouI1iH/eSarVWvRnMI2jqkgvNX
 25euLjQa8V9pEvJY7SJA+9qTKnHn8DQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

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

