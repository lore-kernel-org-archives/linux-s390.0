Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294035;
	b=1ruLDvFafvshCezB0irLkdC/piOKyNschGJDPvEJAObvG4M8X7H2KD0KOVVKiLVnYQNN
	 CX/7pYp1mIrRtvqXHw6I6rXU9zKp+iIlRhUVzQ1fxm5MPUvlM/iHOXjVWOna8qGnXG1te
	 3o6iMvdoeQUAkFZdzuTuDT6C2WFXOVEGwSWTuEAvqnU9acTVg3kBnd1gc09ABnQGStQIG
	 X2wUa/cUZ4klbBdZmnHu0V6t6A9VFZbSeYVnpHy8sHG+lMH8iLGzkZDOGqiKsn480rNtC
	 I8MDLhI7SF7rmeBy9+yUSJDxJzE6i/5KLw+ukwA1YDh4b//O7u9IrJS+RW3G/3yXoFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/zjjhG9jVihThUI8QWuqmF9Y2L26HT6MetLmWvVhIlU=;
	b=rNuvPBsv2CIgYjHMGy3I7LcYLJyFU9IzPHZuEzK7q8IB3XGnxRbsoniYfJbvxPkb/O3M
	 9sTckQw7VYibi+ouLjeX8IHf44BkpdwnOJtvffQiHBDkRCrXXODayleOgXfDMvqmRre6g
	 0W/V3pS1zSPUoNBxRH+Nk+bgxm1FZ+qui9ZGV2GdXD6Jvvr9y+j1/iN2tVzoP0C9Vtm3R
	 2WZj4YvPhv48y/D3c61ZekcqvXRpdPYnhbPi0a4d+ev4qhJWcAk8+Tf1IWhCEoULmcn6p
	 EIEUEhudeQ/yLOVehJDiHxTHOX+XkPMEb9eXu16QiCnRLKxTbenJfhWc/yPlmxNMMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sPffb03u;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99EF606A68A;
	Thu,  3 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99EF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sPffb03u
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374WJt2872240;
	Thu, 3 Dec 2026 10:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/zjjhG9jVihThUI8Q
	WuqmF9Y2L26HT6MetLmWvVhIlU=; b=sPffb03u2JyiPxIjCXdSUlgSHbhXYU+T7
	mIw4uo7DL8WauFWwz09pEC30vLDYLcV/jtVMHC7orU5G7672X8Dzcdm6VcQEp6EZ
	NUBnZYzy949/EF6vraUIO/exO4q83Yl41opWLM9RGijNQJOXJ6BIrT9RJANLY/AP
	6tlX+xMiipMl5eQniK+WhR22iInACjGZ27uo/iYEQpfhjGY3vVjez/FECW6mb7r1
	4wYr9bLAPWZLY2sUSaqye98fN2t4bBYYgYp3Fbz94cdhMan9zbc8Cmj4TkPzn5h7
	5zV7eNoPy2g4sLFOSilZPzL0WqSKPROIP47mDGURst3rQuGIMjicg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46g1e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJG7Z3433151;
	Thu, 3 Dec 2026 10:33:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq818a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXmap8323402
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 558CA2004D;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 36DF72004E;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 14/17] s390/mm: Add PAGE_KERNEL_ROX
Date: Thu,  3 Dec 2026 11:33:42 +0100
Message-ID: <20261203103345.1206548-15-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX5qXZ/g2Gu19J
 Xdv8DFSpdyHLbCFTzM9uTHvqEUOerqxP+2+zq9KzTiDVSoT9uLsIKaFiGYoI/ECdpA8oSg4icBf
 xkmUE1mhyQciXZmzDLFvO14MJwzGoqQ=
X-Proofpoint-ORIG-GUID: KOpwNP5Lvi2Et1ImPi-kgcjgo19jyoJa
X-Proofpoint-GUID: KOpwNP5Lvi2Et1ImPi-kgcjgo19jyoJa
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b114590 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=2QPXFEUW8o2LLzz8VZUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX5JnC74fKlMgz
 gEzy1sgbd52pjuGCD1RkGodMNXoOM43578tZvbvmtL2BXYOmtylFCaMR65FbUeHSoXfJ2Wx5mTe
 nf8dtGxONautrZoLlu38R+ccctrcUsZmH4I9TSNippqjnigvGVsbfyvmfvUo981TDMeoAEXZVtQ
 TbggcvbTqtiztatnjCi3xt3dJHehYd+tbYFrMyL+JLJTVZ6DK+1yMtS2f1/okU52AwjddzmKF3T
 fUt8TpViGAgIDS8foClgSk0gzwgn/elO2jrHRVIS9QPuYaIxYiB4M8o/AU/ahnaNM+gt8ya2yeN
 RFVe1Jass2mP9knFQYE0NwS95tG4t9+mGbN8HFOV+qSw+U2ULjUycP338cUdMeaA1m9HQ11t1Ay
 vBlegBaFlfAo3Q5GJGl2BaJCFKWyQQAPbQ282m1PUOMfKmPWXWbO1kLQ2fHfmxteKJ7tBagnn30
 3h3eRRfxfzTMOQzpXAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Add PAGE_KERNEL_ROX, which is PAGE_KERNEL_RO without the no-execute
bit, i.e. the read-only and executable kernel mapping that
set_memory_rox() creates. This allows to allocate read-only and
executable kernel mappings directly, without the need to change the
permissions afterwards.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2f21ce7b545e..52ee989ac88a 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -432,6 +432,8 @@ void setup_protection_map(void);
 				 _PAGE_YOUNG | _PAGE_DIRTY | _PAGE_NOEXEC)
 #define __PAGE_KERNEL_RO	(_PAGE_PRESENT | _PAGE_READ | _PAGE_YOUNG | \
 				 _PAGE_PROTECT | _PAGE_NOEXEC)
+#define __PAGE_KERNEL_ROX	(_PAGE_PRESENT | _PAGE_READ | _PAGE_YOUNG | \
+				 _PAGE_PROTECT)
 
 extern unsigned long page_noexec_mask;
 
@@ -445,6 +447,7 @@ extern unsigned long page_noexec_mask;
 #define PAGE_SHARED		__pgprot_page_mask(__PAGE_SHARED)
 #define PAGE_KERNEL		__pgprot_page_mask(__PAGE_KERNEL)
 #define PAGE_KERNEL_RO		__pgprot_page_mask(__PAGE_KERNEL_RO)
+#define PAGE_KERNEL_ROX		__pgprot_page_mask(__PAGE_KERNEL_ROX)
 
 /*
  * Segment entry (large page) protection definitions.
-- 
2.53.0

