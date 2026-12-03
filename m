Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294036;
	b=F09h1udpwkIKOToPHC9baJo1WEzpi7LzG4M/guFnrJ5DSSZHdwuzDyoyupxnKnhPTjvL
	 2UrZBH8WC4aiIyIUm7S8+l4QqeKxLeUWTcGeyj8lxtgXcZSdL2Md1j6Z0lsQ+S/lCrNWZ
	 Xs6yUnKXuE2Q9p8bot1ZohTNWbN3fxXv/VPT8rJGFAEJG1WhkNgplgBaokF+3Prb5K4ST
	 ZIHO/lbpfPhfbyFhNZ48EXwe5GFpL3VgroS3lbIgXlxaDxnNBPReHMq8BcEmXhyiY8t1h
	 OhpCg3VjaHc33g3JWqzU2ARVofBFYanUj4ndPSnrrv6NJGVReKsSny9uBFV/75UU1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g6+O/TuWywkPdUszTUb+8JxRyIOIn10fLtuME7uQAAU=;
	b=csb05MYOY91qNEypzVdcrl10EopSP7l0EJDZIe7CjxS8ZSnD+79ZKnFRDyRPmSVPFV5y
	 Nl/7kdNBJJM8a0vG1FC+sq1T22BafczQjb+75F1DTdj9XBazUS3CxnyLZvM4+JZZqvthM
	 zoH9JB5jHuscvKVrXLPyykTM19Qv+x726We+BjEwIgKlA7hMw0dTXvTQA8hFWotWEptOH
	 hxiof5trO8nrdzqQVqfEipmH9wFoelJZ4rb8BvV07DjJi6/MJ1s7NmfG+/QnHj6Cq4/6w
	 sKmk6zEG2knZ3+OZ8M4hOwiwRquwbX0gV0IoeaQYMkWSOkHq5LH/dOyb6WaETFG1psw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ex1Wqy0Z;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4737606A334;
	Thu,  3 Dec 2026 10:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4737606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ex1Wqy0Z
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3752OA2873333;
	Thu, 3 Dec 2026 10:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=g6+O/TuWywkPdUszT
	Ub+8JxRyIOIn10fLtuME7uQAAU=; b=Ex1Wqy0ZM9elhF7Wl7jfTzqaxb6fgCpAQ
	QirOPbgXsl7MwL404YHWkcM5jB5f54r0CM99EJiSNoSwITEKWdpxACuLsSWH11Yo
	+DMKDHOGFIANjFrunOhh2F3cLGobhg7/w9JVjy3H4vOsyR9brtvl9s5ZIoTshD58
	23aRndkMNs6XhanjKMXzBSpA6lszU3eLJ4KGBoAJZUt6H9JT/rJbqXGSScThplfT
	da+myR8NGyRAJ07FYvJzOoiL17SJmabaD1gqjhR8yg6Dio+yGZ9O8vBhTdwm3qWk
	LIQqbNF0zL0RE+wlIV4SFGFnE6bppl7C1RBb/UFvJITeb5NGVMAZQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46g1h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJCDU1784673;
	Thu, 3 Dec 2026 10:33:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0v3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXmto32047640
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 99D502004D;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7AE562005A;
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
Subject: [PATCH 16/17] s390/execmem: Add EXECMEM_FTRACE range
Date: Thu,  3 Dec 2026 11:33:44 +0100
Message-ID: <20261203103345.1206548-17-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX1nKodal79rdn
 cAFMosHB840dlWE5/ga0mlK5bYzmq2ijIbZ4HXoghlESWS88Mif6LMhbYscWQ4oOlgo7KAEwNB8
 jvGKGoiRSbue4ENS4VdyTdZfamR8NV4=
X-Proofpoint-ORIG-GUID: iuWex-aipl7TXCWzvY2mKmbChDEvLBIM
X-Proofpoint-GUID: iuWex-aipl7TXCWzvY2mKmbChDEvLBIM
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b114591 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=r-NJmaRy0a8vJH7Q9vUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX96j/6podyV2g
 f+pokZRnyGg8Gs82ritx67qhLLwvX1suuDEIu66rEcGox8iy9KlLeBE6VhJvp3ncEPu9pAm32/Z
 0HroqzwaD94GNytvaj9/Nl7YeyuKGsmkXGDM9MYjKFwrT9VXG3cFbFRjIp3B7fxKAZhXpTmpVL7
 zyCjLH19yY2pDxydnG7zezEma0T3x0wAhF2vPiV+1Yn37orfPFl7aWSNAsFty1GefYq1qIhkwM0
 g5ks6C3C377GNI+Vlv1nMbcQcLDl3xdtW/xQn6dRmmo8yqxboPD+QEnbjlkzAfstX64TSukW5ZV
 0g7zVUcPXdzmPB+1ECmgeR6+wCNdXU7MAFuZLGnJmhLRQvDxSzIXHqJov50cw6PeX0yIUdJoHXI
 b5HVmXPZWgGVWcOE/TJG9KA4iV08COAqil4yn0R+UIfp2GSUQM50bvQsxA0fYIYQ51BsD9VjXs6
 SQ8uecp73vxO3hWib4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Add an EXECMEM_FTRACE range with PAGE_KERNEL_ROX protection, so that
execmem_alloc(EXECMEM_FTRACE, ...) returns ROX memory. This makes the
explicit set_memory_rox() call for the module ftrace hotpatch
trampolines obsolete. Remove it.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/kernel/module.c | 11 +----------
 arch/s390/mm/init.c       |  7 +++++++
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/arch/s390/kernel/module.c b/arch/s390/kernel/module.c
index 8538d8b53a32..5ad84066aa11 100644
--- a/arch/s390/kernel/module.c
+++ b/arch/s390/kernel/module.c
@@ -28,7 +28,6 @@
 #include <asm/nospec-branch.h>
 #include <asm/facility.h>
 #include <asm/ftrace.lds.h>
-#include <asm/set_memory.h>
 #include <asm/setup.h>
 #include <asm/asm-offsets.h>
 
@@ -473,20 +472,12 @@ static int module_alloc_ftrace_hotpatch_trampolines(struct module *me,
 						    const Elf_Shdr *s)
 {
 	char *start, *end;
-	int numpages;
 	size_t size;
-	int rc;
 
 	size = FTRACE_HOTPATCH_TRAMPOLINES_SIZE(s->sh_size);
-	numpages = DIV_ROUND_UP(size, PAGE_SIZE);
-	start = execmem_alloc(EXECMEM_FTRACE, numpages * PAGE_SIZE);
+	start = execmem_alloc(EXECMEM_FTRACE, PAGE_ALIGN(size));
 	if (!start)
 		return -ENOMEM;
-	rc = set_memory_rox((unsigned long)start, numpages);
-	if (rc) {
-		execmem_free(start);
-		return rc;
-	}
 	end = start + size;
 
 	me->arch.trampolines_start = (struct ftrace_hotpatch_trampoline *)start;
diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index 062b2b5325af..0cac76ddb700 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -338,6 +338,13 @@ struct execmem_info __init *execmem_arch_setup(void)
 				.pgprot	= PAGE_KERNEL_ROX,
 				.alignment = MODULE_ALIGN,
 			},
+			[EXECMEM_FTRACE] = {
+				.flags	= EXECMEM_KASAN_SHADOW,
+				.start	= start,
+				.end	= MODULES_END,
+				.pgprot	= PAGE_KERNEL_ROX,
+				.alignment = MODULE_ALIGN,
+			},
 		},
 	};
 
-- 
2.53.0

