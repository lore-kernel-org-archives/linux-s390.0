Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581780;
	b=PSPvzTKTA0YA+Fmah08mA8NRp+//nOfVkFcVsfWbOLKDx5g8oW24pV5YdO9rbse4pxw2
	 sbiN8fBeI/JNQTTF/l6on3AgofveZkalO2nwvqhmaTF437/+7Bkcxr187FkdY9gq/LQRf
	 QkgeO4ts4ZXwYncZsedCh3m9nc2EoK+D37rnEzahD54APitnOfCMP6p3KE6pvg2oAFExR
	 uQBiWDvXT+nhuhv1ZOF9tWWtvTw7T5Htq2nraIpXBARMnMFLRE8Q6xRmDKf+Lx5+IqrnH
	 I3KeSVnXQ3YEB/4fM+N5pE+H2JzIMWTR9JIDL+Q05iIS43Pt8IeH6zfhiU4cncZkZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JLzVq/q89SzPNovbuRR6CbSX7m8GP6HfKg2AkyNDXGw=;
	b=boo50XLOv79gvsDWE2gQsLchVP58qTjfgLgmjr1F0mw5BvMy/DZGPXzIuPAqB9Tfw5Nb
	 kentSsDOOmEsQ0B1ER7veOh6PCM8tE9l8L+3zikw0JrMaR8gckxUn7nr9sw0VVsa+1rRv
	 4//zmCAow3SVKQaAgt4zxKowDEHcrYsQ5HwHjuUQHS+IuDlUxQgI5i4hQt2etTZD9sqV4
	 /zISBxvR7Yo2VU00H6f/MeNAhqUzgUVmO5Lzgjkk26GkBQrFjfTB/nitoyEoI20Ts1Wno
	 0vUJAtLw9M8RwMQsxCixQa5UYjQ+IW2mNiYg6hUxUO6GuUPPYMWejdCrlEaak/XnsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WA1a41Zt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1BA606A698;
	Sun,  6 Dec 2026 18:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1BA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WA1a41Zt
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0Gv54071006;
	Sun, 6 Dec 2026 18:29:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JLzVq/q89SzPNovbu
	RR6CbSX7m8GP6HfKg2AkyNDXGw=; b=WA1a41ZtIxBiZGp8/TGG7t2kWz1IEXdrq
	vkjXNQI72Pvnd9ouby17PJbRoQFj2gpoDVcgSyptQDAkx5eFnXycifDP+eCkFXV9
	199nLPI1SoWhrc/Sr0SN7FKJLd2gLSXYzPmT0uuaNHPF4bza2a0hBJoz6kcNN0nd
	+V3GMimOkNyQt/NL201chxu1/Q6/VIlkAQH6iAT+1punCUPmBG5OYgAkfyuptJ1G
	P8Gjk7zig1BNtgz4st0akXGwY3GJlIHeCOLM0vCE2vkUqCIaIv8UMWKb3mVNcmE4
	d7LPGM9X2zSGl2HMoYwq17DodZSlxLRf69wqJEayRrXnqvfSWKFhA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rwat4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:37 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6Gnejx1270000;
	Sun, 6 Dec 2026 18:29:37 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxj2x4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITZrP41484962
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:35 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 18C9958052;
	Sun,  6 Dec 2026 18:29:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AAAC65805E;
	Sun,  6 Dec 2026 18:29:33 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:33 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 13/20] s390/pageattr: Avoid splitting mappings if permissions do not change
Date: Sun,  6 Dec 2026 19:28:43 +0100
Message-ID: <20261206182850.1758673-14-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b15a991 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=iuxj_QcxVdRGy6IOoPEA:9
X-Proofpoint-GUID: O9dEARjRlc7KG62Y7jV_0q0ygX5dvAx1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX4zW/4lUjWUiB
 I91FL9sGjENHKmVl48/tiro88bK4NsHJCMXSQJYJX297p5KLmAVPpk+FDNhVmrldo/burvMQWPj
 muOVkGPkhVTXBrqfjEgZinmWPmmOcyz/I6NKyujHZSyKNC42WKa1yMYyheEjJBbXwMJ+Kf87O9w
 X36VFA7zwu/ephHufgfwKIO6yXQ1mQn7YXIpXGtFFFezbbaPfVvE1WB6FFIHQ0kDmuRRtYV0ren
 WjbuLTHg/LtF5/3Ztd9MHOR3dQtNwRFmGPhzbNBSS1oFOib8Wwrew6WIpMpw0tVxDoQBJe/+KWd
 ruxX9CtzLnLP/Pg6P05MsUmnLh7eCCfbQ/57JZLSAV3dL/bRE4scKc2B9ekJqwZyIP021VqStk+
 j7geAb8l7gn4vVkg4Uelm5tQIusu7F/86a+BdrzmJzJrdn7a8+gOAN8nCUqbHIR4lkY0jCfE3h5
 fRlFMjAEQipvUTcaxag==
X-Proofpoint-ORIG-GUID: O9dEARjRlc7KG62Y7jV_0q0ygX5dvAx1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX9MXOzWnLWoTL
 B7kGXHrX2jNm3cf34YIIXgaKd4UNYdyrXJ8wUXGKQSQmn5uFQfPUiVLoANQvF/feD5WE0/GiYTX
 5dQJSaA80X16D3sJBfT9bYfI7/GNYls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060051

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

