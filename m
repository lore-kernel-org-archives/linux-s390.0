Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638025;
	b=pSWx99cE1/zk+C9GYsOeYYE4W7vR+V2xsz29NwX4yjjfmuFQuTPI5D5ESnLZorxfl6WK
	 jtiXWjKDfSHWvtpEC2zlQN0MfzUlx4UI6eNV8QZww9srH+P9z1Om5UfrsSntiCD06ulM+
	 Q/EpPAKUuYbZ3QWcMTWpp9qXbj32a0dOB7Xc1vfAFJdy9/LPYmqqARbAFnME/NOyuO1n9
	 xnqINpCbNjDLWcxp/smcWM5ZOISgxZNEdBKUWKdcfIOUs418fHXDb/i8THbpFBgDTwD6t
	 u50nde0+KMJRAZUHTgOhOyb5uSddYSjTc6gaEnVTqJilSFEfwyXdba4n+HPN8Qn4Hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fg1eRZlqg8AtHSz2z2fCcinpRdh0OAp8Cld7mIrdyPo=;
	b=V/Fdu+eObRZbUGX7FhtYNwpbU6KFC+XDrUqQUDaZqK7oVep7FYd6BmdvtB0HWM48kEBS
	 Y8tHuIHBvSZHTbiKdEOS37y1CDPeiNYOwfZifCHp/f6O/Dw5CFXRpRJsA7BJSS0OSFa2j
	 XCWv8d31Qyfdis49f1Q8/TiKNUlVGDW0JTCH6r7KBcvD80Xn133WKNuOH1PytkXs+MmDx
	 KDaOE1tNsYJo/9i1/mtHxlpW9Q+x44jJ0ApMK/ly65/4w8tXMCGEOaACdUHhPfVW+vX7B
	 whMwsEEMGXX85lrFUCpP//vjYa69jEoOvFYDG+0JpE940QtAZaBt9THCHJfftGI845g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Cz2HWc1I;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE0A606A332;
	Mon,  7 Dec 2026 10:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE0A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Cz2HWc1I
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770FH01501043;
	Mon, 7 Dec 2026 10:07:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Fg1eRZlqg8AtHSz2z
	2fCcinpRdh0OAp8Cld7mIrdyPo=; b=Cz2HWc1I3aOYGxdpijGrTCkMnfcraCP2l
	LYtybt+JEnFqta3d3zeVOfHJ06nWwpNrJh6eyxC34RVibnOZhLVy7dVSLXXhX5Su
	Pc1MNXc/jxH9Kmch5xguyWGgFFJPPPT9KxvfP/Vq6NrHA/YmhaAgzLwCls7Oe7AM
	odnCjOHKIjoHwSHCF3UC6uRNMlcqrH7hqYDSg8Qt4rXyu4imtDY+xMb0p+4WX5Uy
	ueUncKR2BaHDtkOKlFvJm2g1l7xvVYarHOTnHh++tk6CKlOYm4o82wGe9AxgdZII
	QaC3Gdqw2ba9hq6PcUq57ahNeTJ3MrD35SnHKaBQKsM1wEgNdFJHg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3r4ga-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:02 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nOct2150022;
	Mon, 7 Dec 2026 10:07:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmbgt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:01 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7A67Rf29229578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:06:07 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 43BF958059;
	Mon,  7 Dec 2026 10:07:00 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF3F35804B;
	Mon,  7 Dec 2026 10:06:58 +0000 (GMT)
Received: from b46lp25.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:06:58 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
Subject: [kvm-unit-tests PATCH 1/4] configure: s390x: Fix out of tree snippet builds
Date: Mon,  7 Dec 2026 10:06:09 +0000
Message-ID: <20261207100640.826596-2-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207100640.826596-1-frankja@linux.ibm.com>
References: <20261207100640.826596-1-frankja@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX467x7ySzNVOF
 PvdTsgf+kZzQi4fEck1/nx+AjQ8DscwTMbtlSof+fxxmaWB0uHkfyqU8i0yqjdFHa2HlRihCQIC
 A1XeycHtImX/ZOR73CdmZJtOdnq7DU3DgPhAo0ECC+lQK5ASH3ZTbFThDQw7hPg+mYOHi9ZLH2r
 ypjA4Y245k0p1nYAaB0k3Vg0MBzekld+XfA/WwnMs30qol3TyBHJcNzzpfRBwEUywEPjf2s8gzg
 kaiA/JlobdgkYdhVSxe72tfW/62IrYLLZQtOHXC6dvuKMEbiGh1L/LgDjNGXeASRGiLZh1wrbxi
 wxNlrT7owVExwmGhuGwFiXtThCUoZGHy3XRoW/UGxZtLEWnptpcmxw2HhhPE/E0Chz4G1esXz0u
 lWm8jWo2oBaJ9iwu73qIGlzokH4m3fyowyFxxrA8VPfOGhtXq1HohPoJW5SHEYXC5qdgx/wy8rf
 3aXPvtsRPlzkrcxR0pA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX1Q6X6gpWYEJe
 mYoKqZDoHE5YcYotgWerAwRxBCuxGmZA0FkTLMBF0AhwStQVWQ2rR2b34WcKufY9Inlww5zstFo
 5qtaABhlr7VYrIUy6DA8LC4tcBsp/nI=
X-Proofpoint-GUID: -x8YDZxs-Td8kX1lSxOeU8EoJ_sB2pwC
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b168546 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=Yljez7EirlRpxtw6E2gA:9
X-Proofpoint-ORIG-GUID: -x8YDZxs-Td8kX1lSxOeU8EoJ_sB2pwC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

Seems like the asm snippet directory wasn't created for oot builds.

Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 configure | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure b/configure
index d5ca7af3..c54ec3b1 100755
--- a/configure
+++ b/configure
@@ -449,7 +449,7 @@ if test ! -e Makefile; then
     ln -sf "$srcdir/run_tests.sh"
 
     if [ -d "$srcdir/$testdir/snippets" ]; then
-        mkdir -p "$testdir/snippets/c"
+        mkdir -p "$testdir/snippets/c" "$testdir/snippets/asm"
     fi
 
     echo "linking scripts..."
-- 
2.53.0

