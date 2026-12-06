Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581792;
	b=feWQEWnEDLBh7iofxsg1j2swgoNegxEp9KAfYRAtR4YoScoRq1SQvMGHhwjg9ZwyoMv7
	 xfHIksJzuE+LjqmHwpJrHFuOHQDKVM1RdIcj68LF0yF/WENBD/0uAoQTpOziwZVceqMHi
	 EseWd+bIw0poL/fIL5DFIo1LeYBOJGcJtwKL2pWhtAIGxj9i7p64G4KKdl0O1rF1JI0aO
	 ohYLgEY7wG5x42dxxesJtdYRdijJTgFPP+pAlppP+ad9PBuTOrQgj/PW4WHrBHGNVbxGt
	 zlYny2eFfAjr8qBVYkZymne84PyNE7id+xISbrBu9D+Wm8zMx3SQNt2sPz6n+dZZCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UtZKxJkBR7GNvebKx+DtFIaFcrC8MFCtk4f31dvuwgw=;
	b=Ai/BzoNhIZkBYpVElvouBuZ1ve1zn8rPPCyKJySzUkCDdPuUkg196gB36RTURgPMLsn6
	 3bYF0YgWbw1vl2EB53ThrNJzUoyx/4d+km2C1SjiKowxojdU0DYtmstZhdqtQlPtpUCDS
	 UawVGUbKN97WKxLjfiteScEkVJ8QnMSCaEU0NJFImvAVNi2txggOdEgGD1pmpmWLu5IFE
	 rVcmZnXIIofARNrAQFeENMwwaBkDmZf/mjvtBuQ05mmR8jqfBbHRdJL2A2BvcEwaCGkb0
	 O7kF01AbL5grv56IhipgS20r8EHMSskeo3/lFURnJYQRtyQ5NS2YKOxpeeRN2JZ1oDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VyRLNsXw;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89270606A68F;
	Sun,  6 Dec 2026 18:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89270606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VyRLNsXw
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0Jql4057107;
	Sun, 6 Dec 2026 18:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=UtZKxJkBR7GNvebKx
	+DtFIaFcrC8MFCtk4f31dvuwgw=; b=VyRLNsXwu39JpkWxP2Q5CFHbh7cotJDLp
	4MdYOgZNdQbmP41LfV7yX1Zql2nD5J28clFCNWBATPQOyTVbY96zmng+BeMmpfcG
	9uV2ZaP3mWUUf4bWvEuEzSx4eG4JI9NuleX5gITas8lWPdUZXQ2h8P6TcyLNEdc7
	TXBTZdFooFKZpJde4Vrb4U3bKN/xxdkAWhAC5WRMMg3KY9QDjwSX9KGcMHbGM1GJ
	PMS7Vi347BhA8g605lv4B0pUL34ZiHI9QuV0hwfQmvjm2mmFYtQa2jjPwcFADfyM
	7obEemY6gIa7+VlYzCcFxRC4nHZmA+ohou4hs047wbqoZPNUk1rKA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c5f08-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:46 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnJLA2345955;
	Sun, 6 Dec 2026 18:29:46 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh297a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:46 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITj6Q28246600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:45 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2419958052;
	Sun,  6 Dec 2026 18:29:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B67895805E;
	Sun,  6 Dec 2026 18:29:43 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:43 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 19/20] s390/execmem: Add EXECMEM_FTRACE range
Date: Sun,  6 Dec 2026 19:28:49 +0100
Message-ID: <20261206182850.1758673-20-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b15a99a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=fgg5DttHiMOw1yuDZZcA:9
X-Proofpoint-ORIG-GUID: JBF_6EDw4biEBDWXJzvhHwJb-JDf8iWg
X-Proofpoint-GUID: JBF_6EDw4biEBDWXJzvhHwJb-JDf8iWg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX5RnuKWLAts10
 ve/m+2/XZee3vaCdaD+Rxb3TxkO501uZnMvOHsc0/qEH2JdJdhTttt3k68+GSb1QHQIo/6tyCX7
 fxArd05J34guNrG34iDRqPh21PjVAr8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXwyUNtLmWf178
 UD6TTG+B1+pw5Ahkzhd27+RtdtuLlMjOtz1iD4eXaKjNZopsz3ecoi9RyjQIw/FA4ToIKHD0gXs
 Wu4e5rFvcypUuhzx3LvRg3jEVXfH4TyxfVnufz/Bpewzvv59AgNpeo3BRSDnhLtTqn2lBi8ST25
 zajP4eUbwvunP10xVcdAsfWqgfkpkN7//nMPCg9Dxm/LRp3wGwUJFgS2aU9+oIvtAQKWe4kqvi5
 eNNMPqEZiWFq9IMWeUZVZ2KSCcF8w2XfBj8X1Q22Uxn0+PKd3qJN2z14Gt3mXXqa1HpUQGqWgU+
 A0pI7q3l9QlsDlxWdP5RDEn8OczssU2b2Z+RgSjSielkwo0XueOa7r2sfHAU5k9TGR5Dm82CpTC
 pz8Pj0uzwmWCJwo4W8KOB3HzUscAjHxX4HJWVBJEuysWc7IAa5ACjQNQ+mgasFDDmeGdlOPZB6U
 LTCL4qcREBj7dvhM7EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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

