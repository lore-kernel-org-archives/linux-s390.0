Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581767;
	b=5de4pVCxiblIZTX+JesN6LWhwgxy4S1l0u6JK/pbwBlBnse+Z7IdMWfFj9CSlNz0EJgn
	 F1AnMpyszVdzJ3Fe/NG86GgRRxuhHg0I9FMz6GR5bYcit2t2IJLp3F2NurjBRWvZb6j1D
	 D+PfPUZMegoDdhpXE6vvfBUvO3c3u2IgohEJ3RDA1102pa5tt2idZkfiAxVenSlADieA0
	 EdCDymN7cPtayUS2A3+lwK//l4Lgfi7C24S2SStm69GYDp7gs7YSVJ8YTMFUD0pH+VnK7
	 2xSPzqqbNy1UUGEopX3EyFXQ7bWPvsKwYXw9b75Z1A1c2tGqrmWm2wMHzkUIiHbzc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qlNOsJ/Wsrwf2wXBXHEZwiai4jCS5rVSfYuCG/vB6wA=;
	b=Cn3APmh0rtDMzNBh+N1y1eGZmsnzvh59KT38hAPYGYxC3i6Ez7q9Ex14lMRt2w9JPKRK
	 KgZRkj6ZJ6YOYffPoIGPgXT1OQvtUrbGy+WP8iFsCtVEFMsNsKSCrCUrRzKNwjC7oMKBV
	 vG+V5X9Nw/FlEgZ2vLpS8P8J/Ls6eS8cf4FwNhs1xgGVAbGoTam53xeE2bVuxb5VCOb3z
	 GgklYBaB9vH7vEV8NyI106l8vmw1HVpeG3Tsx/GhiP3d8GVzt1ZnkciB3NFPKZ1LKfvN7
	 J5UptSvjnIcpVaqh8ujwE8cIW4EpLaITj9Ihyrx7ISwkj9BlyJ8UZiF3aCAwq6s3QnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n8K+zfAb;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57990606A338;
	Sun,  6 Dec 2026 18:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57990606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n8K+zfAb
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0LPL4071060;
	Sun, 6 Dec 2026 18:29:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=qlNOsJ/Wsrwf2wXBX
	HEZwiai4jCS5rVSfYuCG/vB6wA=; b=n8K+zfAbFTOSJ21w0QLsU/ZBJqq8s1ppz
	9gGlDECTFosp6JN7M5Pnx3ytOF6JfNoc6QPhGiyAVPkYJV48CGY4UUNTvEZcA5hJ
	uR9cO+70GfDeIMioScqnkETdDx/kYWJqdFUiTEcYteKlNGw0ackKUKD8Dg9Z0Bbj
	hZBAJazTv+eWbp/cnScfj5uq0Fum3SiZ9gqAPNaPvYu3ZoWnSuoCQjvJUtzIzFCX
	ePejm3nEAVCIUhQR/CgYDdOhsYXOU3uNdvcWqUzz7J+4KyksxvEWYV+HorQPWkp6
	ZstpR3I8PePBywd9mewsx6bzcRMM/eBxhkXdTTKeJXsgsVHGdkm2A==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rwasr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:19 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GngEp1270019;
	Sun, 6 Dec 2026 18:29:18 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxj2vw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITGBV25625212
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:16 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 903B158052;
	Sun,  6 Dec 2026 18:29:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C56C5805A;
	Sun,  6 Dec 2026 18:29:15 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:14 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 02/20] s390/vmem: Check return value of split_pud_page() in modify_pud_table()
Date: Sun,  6 Dec 2026 19:28:32 +0100
Message-ID: <20261206182850.1758673-3-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b15a97f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=YguhFkPm2p2FWY45CW8A:9
X-Proofpoint-GUID: zQR2Szh4-FYv62bbXsvlxyKsh4soMa_O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX2FU5ko06lo6R
 0+ucKSm392/4uP3o6Of1s99Qmwc57SmUZTSWo+UG9pLNgRoFKHx/Wn3tHYI7Fffo2CJwIWgOBGB
 S9Xw8z3EWkQLwhu/0/cfguQ+QbNgozwAArBigrVwJywUsdt1s9hGuW/IwWhNVxr08Mv8gZTOFQz
 jLjLEyH6lStCaYqqdVtgDQa/1zt/8ZAqMeWrge2ErhwsnsdK2MC+fJrDOqw1uPwb/dCHOF+hc+J
 xva0zDvcrcDJNTqP7u35s7S1LGBlJtZzDa5pSXgjuPEKoxFEvdURwCSS8i4nS/HQbYGhRMI8yD5
 HVe8QJd18/sV0wiQOrqcAs3BybIqdGurl4ripNWxvHc6LYEowSeXqtBfaikZjtSnh3qQAA3Wdzg
 OhnC5fKP1AAm1+5g0L3J12nCxislSkZ7RtVSQ9ObUfVGs6RAf3bvYu2XdxqiZoBaHM6FKoOefzI
 Jqn95aZTKxHMuzi87kg==
X-Proofpoint-ORIG-GUID: zQR2Szh4-FYv62bbXsvlxyKsh4soMa_O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX4NJy3Um5fmXc
 6d8AV3G0SCapE3gc4HtxqM/Bm6G/cxMyW257ZCYn9va46h2JCkKXFfKCq8jsjT86xbq1cqPAKnd
 W3AU3nXOpFr8BPgK5KFQpGi5WAszrGY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060051

modify_pud_table() ignores the return value of split_pud_page() when
removing subranges of a 2GB large page.

If memory allocation fails inside split_pud_page(), the 2GB leaf entry
remains in the PUD. modify_pud_table() then proceeds to modify_pmd_table(),
which treats the 2GB physical data frame as a segment table pointer and
crashes.

Check the return value of split_pud_page() and abort with -ENOMEM on
failure.

Fixes: 6a35d02fec5a ("s390/vmem: Support 2G page splitting for KASAN shadow freeing")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/vmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index 317bd01dca86..53c0cabfba43 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -337,7 +337,8 @@ static int modify_pud_table(p4d_t *p4d, unsigned long addr, unsigned long end,
 					pages++;
 					continue;
 				} else {
-					split_pud_page(pud, addr & PUD_MASK);
+					if (split_pud_page(pud, addr & PUD_MASK))
+						goto out;
 				}
 			}
 		} else if (pud_none(entry)) {
-- 
2.53.0

