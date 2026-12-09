Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830012;
	b=fsIsEy56IjYWI9TkzJLM5Xre4N5XMwZDOkCThSkQfAsKNbyGnC5nTD6KMACHZGuMomwk
	 Hm0HksaIdEBQd1fVulIgz4f+dj0SsRiln9nx0V8axYF8cakJqAqSh3Ya5AuX+mAB7nwfu
	 NvQfewB4BoGQP57wa6wvnG97SysWs1UeN4IMdXStLGNCvoySRxZOY9Zaxfbb+DOt6duCj
	 W6qUVgd5EVUQvZgU3B4bcRNCKiuBl1kPGZ5rRZUehdTPkUNz/wPd5/HN+n3RQNpfEVtGQ
	 wL0+fU7bXCKZ0yikQf/MI3SJI8dPuNJnMoQhI8tblK+2cYpYHTh98MLqReRHK/uhnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=My2WrM19aG8uCB/cjCJ+5muTZYQRDNat9EZ8QKbfmt8=;
	b=OQRMU/R1RoVoqv5b7qL8qoQy6+46gztSR+V9muMaVIaNMYUT7El0UT+yOMhaCsrKRWnV
	 n+MVR7VgCGwGLpVFkbvQpYa9TJ02G9W1Ma9XPW6TM/mNRQ7NC8E+YLlly2V+r281I7sp0
	 6GIIhUMcZKtnFbnvKT5v0QsYuFtEnbKA6JHSY3rmkg7GZPU0oV8J6pS3QrHHNyZvSt1Qr
	 DykcKa33sibbXZA2N0Ysmdz8LSzzGUenrDlIYwv7hOxTYh+9qy7dhW5aYtahHCHD0RPYR
	 sU0DLpKpodsvy7VAELHkmxOaG2VInlYjeXvPxg+dvywSo0PPobMUhKZMXHbqb8T2J4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h4Q3pd7f;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8515606A685
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8515606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h4Q3pd7f
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUTvS3495501
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=My2WrM19aG8uCB/cj
	CJ+5muTZYQRDNat9EZ8QKbfmt8=; b=h4Q3pd7f09g7mzCRbmp6iCUS1wWm8ksD6
	/rF17XSG62l/v/RBnMSO86ikpUfnyZPx4F4jzQMqBqgkLJVIInsDpJfmzt+oluly
	09wX6c57l1GdUQz8+yeT85EvxbOsulUXC2cwmTOsqW/38FufCenzPNjDGG42QKBo
	p6JKVMTYGWVyuyi4MzPeGPbJnYaLGktAWPsMVIRahkm2FuLaRPU2G4TM6GMnkIQm
	8BKH9h6Ir6WR/8plbEyytmnJ5NmfMzwkZjEQUZ/O095Kislv+47zmPd3waztaNBz
	1xjuYBs4Ks0dhT8aBJ4j4Tuc1IUbtHeWXOD6oY+8eV3snDQCEK/oA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ugbn4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FLoKq1284968
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjnfe0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FQkMJ29491832
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:26:46 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37E5E58056;
	Wed,  9 Dec 2026 15:26:46 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 033B95804E;
	Wed,  9 Dec 2026 15:26:46 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 7FE0F16140D; Wed, 09 Dec 2026 16:26:44 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v3 4/4] s390/dis: Mark insn_length() __always_inline
Date: Wed,  9 Dec 2026 16:25:44 +0100
Message-ID: <20261209152544.2118975-5-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2Ia/wZxAndEQ
 cjt9a2HrZMSQnt8zCTnDpJgWGaV1M3IhVUWDsdT0yZGd+nSoiNbK2KVcKK6jXptWbzaVNPjaJRS
 SXsibMBhqUTZrrzTy5gKjRBAkUTAxEYuja6aoeCT0hEBHD/BiY4mihjmRkw3ygQH3mx55Fg3oRE
 BYXEUe8/6U/tQZcVqoOBV/FqUNVIpiDxqIXgi1laP+fkaVWURadX/64bVFJcPASG379nptnTEsa
 dwk+0/XIua6Lpl0aSxEyOkXbSJoWKb8stoU6QTA94sorf9QEpJpgJ6vFp/cyJbOHI34j3BbS7PO
 4kL2Ezh9Q95hEz2wuHkO8+tFIIEYpZW53GToLvSgB99za3nSMEL4mq/4PIrLNHOEEgHvW8ewgiH
 QlQSbacfArDsPZstQwagtgpGpSWEx/+ptzcA00YU9GPiwZ+gBgSsrLtGuZiMZPEx4lHARvfm96G
 NoKRlh8p4++o9QczmqQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b197338 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=eYyN1V_rRMaoUnWyYDwA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: k0AcUZAWiIz1DQYovPxv3j-iEu52dVQA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXxnKA/+AzSupz
 m42szjiXkEJce0Rs//UHVH9H1YrSBZa/RuX2EkRLF9Lkhc2m05ttDgIWArnEwx4nUxfMKdhYsW2
 wFPibDO/vY1KU/v1VlV+VqgXp372Nuk=
X-Proofpoint-ORIG-GUID: k0AcUZAWiIz1DQYovPxv3j-iEu52dVQA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

insn_length() is used during kprobes single stepping. To avoid
recursion, mark it __always_inline.

Fixes: a882b3b0676f ("s390/kprobes: use insn_length helper function")
Cc: stable@vger.kernel.org
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/include/asm/dis.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/dis.h b/arch/s390/include/asm/dis.h
index c18ed6091914..3118ea7f8337 100644
--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }
-- 
2.53.0

