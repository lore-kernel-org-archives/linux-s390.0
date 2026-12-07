Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655728;
	b=hXCV2IYXM8WFINk3cX73OlG8RP479VSG2+SOXkGj6AKmMEMXh6BCdJAx1M5psbNljZXW
	 3gAvCFrPLyOQPSlJA/upNbhGOO5kXdFl+FGpkjwFqpu696QZAx+bujHlr1p9ZOwO54aYg
	 UcGGFIOifRN1No/LTYQapigDMPrIdSWVh58I6wy87CDIN3i96x15ubmrT/6I9CDbgfQNW
	 fgJfPzkXWN5sGhB67HP5Do/Rotsz7p/cE0qjyrU9Qku90hI2rGNRPhOlIyHlQeHyWtRsl
	 gSuTaMgb7Tj0KfJxi+TZHvasY3ZgLPmTCnDpjm6ATCzG8dBuCr/8cbdKBabbarwSs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UtZKxJkBR7GNvebKx+DtFIaFcrC8MFCtk4f31dvuwgw=;
	b=RwBmOMvLLcXq6gU5z3CABLyo5DYw6olGbNPxKx6XhnoSAjufy97SPD0j6YPllMHmOaP5
	 XUcV5fm/y4I+Dh3/Sp1g0bFwITUTSOmkqRLnBxx+DnmAA1BFOD2GK4Fver3/bBNlAZAb+
	 F7CZI8ldvwSvKbEKemJe2tHJRhb6D5AYAz3wxk0+N68oQiFH8eKqeVJpilrx6XF3Z7PIJ
	 Gj/hVFPDbohgV5Qvn25Ew9WDrtPOKPnX8y+0jUckm4PJGPydGD6ADLFNBGPlQ7SNbfNvi
	 SlOj6mv5PMGoQAL/K4sVWXe4F6mi3DeFZ4I8IgxhGFjTKHFQsTzI5r8bDLBrhUpZZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ts4vKBb8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8D860A3827;
	Mon,  7 Dec 2026 15:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8D860A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ts4vKBb8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUbJx633182;
	Mon, 7 Dec 2026 15:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=UtZKxJkBR7GNvebKx
	+DtFIaFcrC8MFCtk4f31dvuwgw=; b=Ts4vKBb8YDq77lrH3xAQs67mvPZafYgc1
	SHlJgSn0BrhOffZqmcnFzgWh+obwhjFOrH0RDJOKSvAat1bpeoERFZoX2I87TlzS
	QhJCWpcuRS+3iHs8AvmT46oZMKF/UdgcDHX5AzhS76+avtnZCSeIxxQriPrS44eH
	Jzperw3+R2yUpy53tgl5A4Etw7msxXrKDP9pfBE2hZXDT27NtIo0N3lGt+sXGcaV
	ForJDO69r3evVXbV8xOdHAek+r5T4ayNo9Lmtx+5Kypkr8knGYgeJlKwD/u9Iwuq
	FReQKg+oILg/8YAiOp9jN+H6Vnr0h1KnsMTksrY4dIRaDne6cH+bg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ek8u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:00 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7E9P9f2395968;
	Mon, 7 Dec 2026 15:02:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnf79-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1xkS45220116
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:59 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5488258061;
	Mon,  7 Dec 2026 15:01:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0ABF58057;
	Mon,  7 Dec 2026 15:01:57 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:57 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 18/19] s390/execmem: Add EXECMEM_FTRACE range
Date: Mon,  7 Dec 2026 16:01:26 +0100
Message-ID: <20261207150127.1701117-19-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX/LPCiIMXx7sS
 hg/Vbmajg4DIbRPHzm3vcgPEaySOv8qabY7hdbeMNxg4IqGCs+cF0sTUkXKAMdMaGyJAIHGlE3H
 uZgNoK+dI5XXJvBHK5xxDgs37dFwkSOMWgzbit0dv1K9VBxoXJG6fZKWFzvGqHbCcwldBSjzot6
 ZmvZVrO6IKcjhYPugjH/3J9GGorZ7OjM17Vf1kOp02lWtm8ggCD/kL0a8gO2RAZSAUtrHOkyCx2
 ZNEh3gy9splCm9oQdb1vXPZ1EiPP2GpLW0yG7LI/T+nW8V1ozSCpQBttU5TzEj7aJcuTiXw89XF
 2n73bfgxPxGL10MdUcwTmynDPzd5bnOxMMXdY5aLIitf6fOWgtP98LF+GozpmOdMh3y/o81eIhC
 SRtd9VOzVS6IoF63KKA5KgasYGYLU66uvpqSW4r8KNDRyfOgolPYDsZeK2+FlHRocbOVY0WOyb9
 FmepYw12EHBEQ1MiuxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX5djNHj4LALu0
 Y8lmX003qE7czIff8MkiRezNxEGc4HMr4MeNgNS2eVa3gcf0gjcd4Br9gro6ZWxXosaUPjOvqgk
 CWPpPfVeoEOqess72Gvrx1jO9OhGJQ0=
X-Proofpoint-GUID: XInbBA8NqmLpc-8WnaCyGo2-t50x8_9k
X-Proofpoint-ORIG-GUID: XInbBA8NqmLpc-8WnaCyGo2-t50x8_9k
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16ca69 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=fgg5DttHiMOw1yuDZZcA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Add an EXECMEM_FTRACE range with PAGE_KERNEL_ROX protection, so that
execmem_alloc(EXECMEM_FTRACE, ...) returns ROX memory. This makes the
explicit set_memory_rox() call for the module ftrace hotpatch
trampolines obsolete. Remove it.

All supported machines support EDAT1. For hypervisors which do not
pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
alias is left writable for the sake of simplicity.

This needs to be addressed probably in common code execmem.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/kernel/module.c | 11 +----------
 arch/s390/mm/init.c       |  7 +++++++
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/arch/s390/kernel/module.c b/arch/s390/kernel/module.c
index 9ca7203aba5f..71eb35dabf29 100644
--- a/arch/s390/kernel/module.c
+++ b/arch/s390/kernel/module.c
@@ -28,7 +28,6 @@
 #include <asm/nospec-branch.h>
 #include <asm/facility.h>
 #include <asm/ftrace.lds.h>
-#include <asm/set_memory.h>
 #include <asm/setup.h>
 #include <asm/asm-offsets.h>
 
@@ -473,22 +472,14 @@ static int module_alloc_ftrace_hotpatch_trampolines(struct module *me,
 						    const Elf_Shdr *s)
 {
 	char *start, *end;
-	int numpages;
 	size_t size;
-	int rc;
 
 	size = FTRACE_HOTPATCH_TRAMPOLINES_SIZE(s->sh_size);
 	if (!size)
 		return 0;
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

