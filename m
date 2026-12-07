Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655726;
	b=D/44Ddxlw0tzl4+LH1A7DKTHpkySZQ95cfSrEPPQonbERepEz+pQA03zpcE++C53+Tpy
	 Zvj8zH7PWnhwTyFUuYm79n4A6F2/Bl/vecGWkkz6aPePTiP0SZSYneCjyWNhtjnsXT1jI
	 wy85kFf3hv4Nd62rlRsqz4Qhl/VspLhXP7yzmD4Sem8HpN5tJ0JWRNwHd3nkqLFu8avHG
	 C0SGYcQSsTKHtzyFjWO8+TZYIBXx8f6KnpXSF49W73O/J5Wm5aLWDjS7/azIVFD87GXfc
	 sXiSVpfjzqy/uQXeQ5B7XvmkrksTYIrKc+qReppcq4Qu5fitzCFdw08SGuDRo6iPfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrdZz57+lUUO1HmP3kg3s02ulgaM6qtFoZEAAXjJxNE=;
	b=fygQ1ajP3ldtJsOacoGMBf/WtgfE/BnSinjjdF7uNkkP7SYCMGJgWCu3WbwMlBzetxc5
	 XOxqfvsSKXWSJGUU/7fGxbeVmHk1JNbyIyJNGj6FMkp4NoO6jgKkPWIXPqsDrbNPTnz9u
	 f687z7ISyFg7nOsuO0NL1HZ7QBr6HhgHix/p4/5C+j6LYIr2d/owr8gwITduRdO0OLTyt
	 eH4cCWI21TcPgqu1i8a1jRACfnUT8TVh1IuUWDOUeps51NBqCeNlNROWpcau8zeAp8mWN
	 K2ZXF6iYywlsUXEv0S2ppU5mWvfwiVIOfOU+Ovg3S5tByCjThfGBQ4peMSrcr47Z94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SzMGKS1B;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446AB60A380D;
	Mon,  7 Dec 2026 15:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446AB60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SzMGKS1B
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUK7g1898660;
	Mon, 7 Dec 2026 15:02:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yrdZz57+lUUO1HmP3
	kg3s02ulgaM6qtFoZEAAXjJxNE=; b=SzMGKS1BHKfpY3QbUZi0jPxbxJFsVbJ3I
	N4sK0Rad9tfQKUFtQcZdH7CrxuuBuZKCJoVk1TjgsX9BQWy8W+pwVcOtnfnNc1kh
	27qul6zUm3w1Iqr3z/oKlYtCk/zWws4A+7e7wEAjoj/Omjfizqz+C+U19pdNoFyQ
	yaNjZrpIZ8IoR6/aMgOeCG1TVKwieReCoYwRCpBp4/Mn9f77B6FW021lQrcg/o8r
	/AzuO3Mmi6EBXCwE4W+4um0/Q73mdTYJeXHEwX994WHizZ6vfP3vc8lgdEDJVGZH
	Ze2UKd3a8fDzyixjBX1sRY553h1+a0m4w1HNdW2Dpbk+LXawCktIQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9er2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EC9Xr3471741;
	Mon, 7 Dec 2026 15:01:57 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5n7j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1uXP21758696
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:56 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 177F658062;
	Mon,  7 Dec 2026 15:01:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B385258063;
	Mon,  7 Dec 2026 15:01:54 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:54 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 16/19] s390/mm: Add PAGE_KERNEL_ROX
Date: Mon,  7 Dec 2026 16:01:24 +0100
Message-ID: <20261207150127.1701117-17-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca65 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2QPXFEUW8o2LLzz8VZUA:9
X-Proofpoint-ORIG-GUID: Z9NZoV_1cGqkLZeCW1zL43Zm2EiljIsU
X-Proofpoint-GUID: Z9NZoV_1cGqkLZeCW1zL43Zm2EiljIsU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXwu5f6uDZ0ORO
 nZnOqINCY8fDg2BBAKLe6lIACWkmWinL1PemO4iyi2F9bryicWz8IaNRlUZc/ipbPjTmPCJy6/P
 pa0c2aqfQe1/+FiglWeOHcnVXcUUo/k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+gNpBWQh7poi
 2aVlXDv3sJh4l+6F0A1jXd6Pu7RXcWv6E/a0/GhlNboyiyi2pQ8l+bKFHKLHvvpkLrDyHSzH0Dh
 1/RU7xkp8696O3P06LaKHTrTRGhEyRV1rUGwM2gR3oV6AdCnJM64ZGWiK+7QXBT9cN/anbcnrvC
 mpD86vkzdUg5sQviaqw16EDsHglQQpWJP2el9ifzOBm4eFbbIpY+kG+5QCYL6beu9SP3PqX3//G
 Ec6FHDPnHi4D1+DHTXKpjRGiIiY2TcN9rfUHRQbXAgZOYmxnyYdxY42ZWj7tSvGanyBdZDG2GEv
 9WW/avH1dM2IuwgAzZPqqsvlmaF1fvDKAPpf/m1YallbJVJNwLw1Th3VRzAUdzfxR6XTVCJEB3e
 JpJEDJ86z++a4iy6jywHZ5MmmA+Opg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070049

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
index ac7e84c8515d..c19c83978a82 100644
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

