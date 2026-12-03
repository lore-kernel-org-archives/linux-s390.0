Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294041;
	b=GSuhp9Ia/Kh693jBxbG4i2hxmUbtcCdlFm4SIo5l9fwkI5FAlKTY0U8KGMI9o6eu/LpB
	 vnTKTjyk3qJP/n5J+rsLyrPqhE6j4bEVqo8gJxwVven2DgzguCsdTiJz7ys6wCChMmrki
	 gb5QZNB2wLsouMvPUc5f3AbU5EMFHm+VrZB3Q274nuxk1xf2Km20y2yQY/mkZfIqxFi42
	 +QOXYuN54MwzmqX730EFkVGh/jcvu1yUuMMCG5xU5wAIF47sxwsmbkgYLPARigTZM0f8i
	 jPCKieEEKS4wWEJOjimMnnViiIgNCPxDN0y7v/JR7SPWgQIbcv1pjdPm7LkwRDmHeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WWRyGOrFPRcVogdS+yFCvkxNlFfFxRIxr9qIhYT+y6o=;
	b=GaMjYTJ5++OACNYJbewA6M7UHFhxdfQn3tk55FpKONtNsNsmRnvTNpBiy4o7zZSJnwQH
	 HyA0vEoj1l5oOd2x1Oq8rL25Noiy6gtkdFISwlAYLXidY7DYkSM4nTFHs76ewOrKWewq7
	 bgR8+X6gYAbesTrvcGvs8uZGLYPkE9mNkK5NTG8x1i+v1c9qfLqg3Dzz7taYVgAo45huh
	 C8AYmQtSeoZ8qcOG5QY2bzOh3oOVDqtsAkRMeixG+d5oca4q+R4oQswPFcpW2iuWmuBbo
	 9tT5eWq6VNp/7Y8SBmbN8iQVKenIZ6LzhDl336So/DoM1JA86Wewj/e0ak/f04BUZwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LrQw0CTk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FAC606A33B;
	Thu,  3 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FAC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LrQw0CTk
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374pB02699877;
	Thu, 3 Dec 2026 10:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=WWRyGOrFPRcVogdS+
	yFCvkxNlFfFxRIxr9qIhYT+y6o=; b=LrQw0CTkByRgec8qCbHmOSrHCJrlPCtJX
	8cNgxGtIwc3BtTYLhS+5JPlL+qR9kxso/yhXaDc3rvu5JS78/wYbbgn4bhMrRvTG
	q7fvodSUIByPprF+WK5EZObjx/FQt4/7zjiKTJzBvKsRwYZnzya+gVMPbmzfgz1N
	oNBly3hxXCdx0QBByaYYYYZjBFDGSCJhVmOobXheuQlXWgGx+MMUprq2j5hE9wBj
	df6tG6BezxDM7ktHUA7t1ZunG02uMznNCyrNINJ3ky+6iVDJ5OTHEze9TU0O+LRO
	h6kxkOoECoRHop8yQPV5LxwuyhX6sZJezGgKesO0plOnkl4IwjXAg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uveax-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJEqG1469297;
	Thu, 3 Dec 2026 10:33:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv7fh8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXmGH32572094
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 76C582004E;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 589D52004F;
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
Subject: [PATCH 15/17] s390/execmem: Add EXECMEM_KPROBES range
Date: Thu,  3 Dec 2026 11:33:43 +0100
Message-ID: <20261203103345.1206548-16-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b114591 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=fbxGYmi4lHmiu3_RZewA:9
X-Proofpoint-GUID: 20_5yq3EakpHB4PWUFbc48_p_BWcft0e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXyuSRl2OZtqTl
 VGUNDnw8yhvKg6f2ZBCTyWN3mHgnz3bMozeSLumXtOjVFtGde8+ESF+xOhjGXeasTNlLRNsgp26
 1RrhdUD0ZuqiW9solAjzOUyNjRiaf04=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX5fTSq9c75WeU
 9nZQiWHbrQBGVJ3T2Eeg2NyOQvyqNO8yeUDublAcGS0KEYqNwtuNujOs9c7bNEVeE2y4peA/qgZ
 a9LH/YplkDVcPCiEzsSg1RS+En/jaucjwaBptaiplhQk1FOLGhAVmnJen9C5dk82kWe+9tMZHM4
 FWO+8B26XXa8kB2p1IFKk25WXAs/mvX9rmmPvKOJ/ksDyPGXqIiEFNbqYc2SjDcSrtmpRwmgouq
 lBXBzeI3XLZCXl3yshy7B/04WSF/MdKXDSWmMMX9Up23NJlowe9FjCvsuT+9Eg7Lr1CgqYo7Eht
 edZJYL8UYjM0oUtn3XP0aH9u8uqtpzoI1i8vT35TtDa+amjHO1rffgdEDX7mfaDTKaokB25iz0e
 AkboJhCoN6p9g+WDKY9nCAV5gAyeR9nJOlohQg4RLvMFCL2umml7fNTWetZeEGNDy1olvtdB6rW
 v9hfBbxzWMR9ZOzxQ+A==
X-Proofpoint-ORIG-GUID: 20_5yq3EakpHB4PWUFbc48_p_BWcft0e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Add an EXECMEM_KPROBES range with PAGE_KERNEL_ROX protection, so that
execmem_alloc(EXECMEM_KPROBES, ...) returns ROX memory. This makes the
s390 specific alloc_insn_page(), which calls set_memory_rox(),
obsolete. Remove it in favor of the generic implementation.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/kernel/kprobes.c | 16 ----------------
 arch/s390/mm/init.c        |  7 +++++++
 2 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index 9bfff628c9bf..d97fd3b9e3db 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -21,9 +21,7 @@
 #include <linux/slab.h>
 #include <linux/hardirq.h>
 #include <linux/ftrace.h>
-#include <linux/execmem.h>
 #include <asm/text-patching.h>
-#include <asm/set_memory.h>
 #include <asm/sections.h>
 #include <asm/dis.h>
 #include "entry.h"
@@ -33,20 +31,6 @@ DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 
 struct kretprobe_blackpoint kretprobe_blacklist[] = { };
 
-void *alloc_insn_page(void)
-{
-	void *page;
-
-	page = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
-	if (!page)
-		return NULL;
-	if (set_memory_rox((unsigned long)page, 1)) {
-		execmem_free(page);
-		return NULL;
-	}
-	return page;
-}
-
 static void copy_instruction(struct kprobe *p)
 {
 	kprobe_opcode_t insn[MAX_INSN_SIZE];
diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index b9fd795cf788..062b2b5325af 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -331,6 +331,13 @@ struct execmem_info __init *execmem_arch_setup(void)
 				.pgprot	= PAGE_KERNEL,
 				.alignment = MODULE_ALIGN,
 			},
+			[EXECMEM_KPROBES] = {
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

