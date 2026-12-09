Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812733;
	b=tsMEAlW4jT9i3u23NCw+xbnSFEekg9+mrQEeL2iYbC2vIWjJrg0EGTVs/1v6mHQcYQCf
	 SbBvUfD9gwzRMTkT5MbleOdb/l/1Zm0jsoI8m4Lkz6fXIF6GK+7+X+crEBitgoOF1xj8g
	 EL4E7Fmkx7CaNhkKj2h2jpAL/nGw85QJgBNY41tJ9OxzYsF1q98iXnlFpyw+PgUjg2ua2
	 m5hUY1gor5KAZJW5G0KCc34ZtD6aUszMzCX+v2bSTS69UgUu4rlcsPRlEpbQhM7wNlhBJ
	 w0ij59x64KyraEsSW7BKv43utxZhwwfJjHRfY2v6K7iVPuwarsGMPd72P4I79c0TgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dfaflLdxCAISN9oZPQsE6JKH2W+b/BBdswHH6MWtTb0=;
	b=hH0cwWkV70vlvk/LuVG9wOl2PuS1ot4pTwt+sdqjmmxs34F2ll/mWhHniwExsJhzECwA
	 VIqduyRcnmIWf0BkWMmCdp3gf+xbDxwmQUouVMeY85aYRDYqAYpZRQsWnnd8+f9IYe6dG
	 h4Qnb8wuFsWqGjL8IWlU77qcpbVVGZwJqikwv+YR0800+5XsTMvBZGWyBTnmABSaTy+6n
	 qHC+GenxLijtIsPvoN2Rl+dvegzIMi/37z+aAhHT8JYvZOL0BPeedlN/uIVCLa6XiYXay
	 /Nc3WfxB4ad2fhX9GVRkMdp22dQFsQRfQBUUj5gyystUa/Xi7ZzCGQUYgerZNRXx5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FT5CuFXV;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50E7606A335
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FT5CuFXV
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUH2Z3495345
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dfaflLdxCAISN9oZP
	QsE6JKH2W+b/BBdswHH6MWtTb0=; b=FT5CuFXVa/5mQyJKyJT2nbt7g2G64YcfQ
	b3QOIv9fSLhtOuPoya43QoPrfNDPUMnprkK4XiClhP/weEhs9n2sPdsR3Jf8UWie
	E+WRFuqE2IGj3TbjkhKO75bxLJQExLf26LfFuKjvKRr2kJtcMqaUfZlJpIv/Xjii
	Fv0pr+/nyAtcOq4do6CaV65l1wk7jIlHa5xuPezV8KkHHrgURo93zQNbbVSA8QAJ
	ThP75tzOZNTjQhfY0YaH3a3kltdIsmltUSGz5lGFK8R6GxV3Aop8oBYsj5iBBgZN
	WChASNPz7R8S2C4gD0fTu5SlEmZRsu4NSoZDX/zehILnbQfcLIYEQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uf6t1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYKjV2500670
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehednm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Acm3W31982322
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:38:49 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AAEBF58061;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F1735805F;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 4835416140D; Wed, 09 Dec 2026 11:38:47 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v2 2/4] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Wed,  9 Dec 2026 11:38:31 +0100
Message-ID: <20261209103833.3954749-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX9LsleptcLfMg
 l+dIXem99dEYvkphail8P0L+ZfykecT8LgY4wnxi+/K1lKkE6sj955mmZjeCWeV2jFerNW9ZiTn
 fC2AGHh1deaxfDHWePc91FMCZd2mp1sog4nLQyiV1p9fvNu2/wSXeSnvzvrz6glTZRs/VmuJG5U
 nFYEUpm9Ib38m+6244Q30xY6cutQOdxQ8Tdgi91bbzRI8X1pDuDVEN/8jZ7JbgTHSxrPEBpLRs7
 2IFIrceU96T8WWVMid7JBqtEivcQpdG2PHW8DGpFFXiMh7XUAVghLYFPsRPAevuAw0O1WocOrDN
 +ukJeJF9wsrnBV6OzWBp0Vx6mCxGETv+AekgG4KzQfiG3yCXD5LIBxpS45W1caIxU2Rg6WwV6N6
 0STlM7LJy+k0ULbh3k9H+si3G8dtaUtw1mVfnSC2cV7YravNSJyBGyF/Iva8xYCNx6zQo0fseQR
 iGqMWjCzxI3uYNz7UkA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b192fba cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=2kLtqvpqW2ZPDt8pB0IA:9
X-Proofpoint-GUID: R8PImGcYifNwoZBYVp_W5p6hBGKQJt24
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX5Y6W8r01rkpU
 3LAejeJ7R/Ojw2t2Y6G0qqKGHfGGAVYJ8N8Uw0PnSKbwywWYiBEt2R63v45p2sytglSnqvuxdx7
 kIuA9rGrlb37hRGls8EhVpBVBtaqjeg=
X-Proofpoint-ORIG-GUID: R8PImGcYifNwoZBYVp_W5p6hBGKQJt24
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

Fixes: 4ba069b802c2 ("[S390] add kprobes support.")
Cc: stable@vger.kernel.org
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

