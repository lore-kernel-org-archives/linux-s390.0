Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581787;
	b=AFLx4d5qedM8ICpD5IvRHKUN+8IzMEJVvDC8+SN5yf8pGhPsL7q8HbS4DnB/luXXeEcB
	 CAI8EIFGC7rlZquEOkdfmf5q1WilvkLpm+RKw9mUVk94PdmCf13FwSYy8HubHNpJTOhOO
	 zCagpZUXh5/qcfqmig9pWBCiN2dmHCAVBsquFtHzB65a/l0VHx526e36dI0gbRl5Y/bab
	 6vQ4165yFUL7AyBDIVhTOHdUrNKnKsczJFlrxxe8YlR4z1GWBn8VYGyz8/pRrkRr3rtcy
	 zaLchbonG8xNShU3DLiMpJWJR9RVIFflXpRgQG0A4acSk5KEihK2S+yn4g2KTInpgmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ODNPW9w11rZwTr6iYb4T6Yqh+6ksBcow+nyOcZg9Wl8=;
	b=tZQtxGZSdJeEKtdoOvpsfhBxp1n3pJuR6yZPgp+zrBYWFygSHwFaRJP9xq087L+Zr0Zg
	 4lIERWmW94KSAhg3zB0hUA0ELsWz5iEwy6//TwBYYzjJNc+HK9jWb3CwKyWKXAXS5zlyL
	 ag0hy5H49+ZE8GOBUaUkeaGhv7qsNGXhBzoAtKoy+fgvG35G9UiU9kGk+gUFP/1dDDqlw
	 fvyKNSc1aGct7mmjbC95v2PF+fFJ9RfMiurATbnuu7sx4HeU70+9jEPiTC2UF1XGQ/O9+
	 lMceyy8VAdpzq5vKcIg5fWOaQSp9GJdNwdJkGFz/J2DZ/dHZf5YwsUMbHeifvzYjpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cB6hSXst;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B60560A3804;
	Sun,  6 Dec 2026 18:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B60560A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cB6hSXst
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0BXs4088353;
	Sun, 6 Dec 2026 18:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ODNPW9w11rZwTr6iY
	b4T6Yqh+6ksBcow+nyOcZg9Wl8=; b=cB6hSXstOFQ3gzTzX+1NMcN67YNzIZdKj
	+CxwiPKy5PLhF1bxQ1r4hK9kuImPszm6gGRis9BfA3BFp8ES9OR5a8oI9+cPhuYB
	6d/ZrEyxbtecDzUrTKP7fzFsAxHb/Al5WXvh0TNxrVeATK7Ybx5/71pdopF3RGT9
	N3K2+z2GpI/BbXg+QRiLEO0vX7Ch1FWtfleQNGmkcTi5uhMqPxgBQsZu9CUxY39s
	xqgxlewz/9eQcvPolrcsou1Dw2x2+/oBK6nQvcdial9GiF+NwPzHVIDjKN8p1QvB
	fI/DZgg3Kl8JACzY7Tny9IAo4UBvKjbhi+epSgTCrnbvUjrdAkNGw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3nc67-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:45 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnEZ81157298;
	Sun, 6 Dec 2026 18:29:44 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpjg83-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:44 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITh5S15401540
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:43 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73DB15805E;
	Sun,  6 Dec 2026 18:29:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10E505805A;
	Sun,  6 Dec 2026 18:29:42 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:41 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 18/20] s390/execmem: Add EXECMEM_KPROBES range
Date: Sun,  6 Dec 2026 19:28:48 +0100
Message-ID: <20261206182850.1758673-19-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX/FnPQRys+BwS
 C+carC+1z+wdclcvIhGes8E5/XMcERX7l8dlQTerSU8ag1v1QF9zUWrBwl/b3JIMzn9eRw1/MSu
 8exrQXlKxJb/Gs00kZgHspSTbhx8v3xUPaw9W7ca7uYuGrfpUXBeu/KZPMxZXP1JM6Bn+sWU+jN
 SP8HrbX2cEkfjCVqMAMPx6v4DV9BhElzFSKx1H9BrVFzWynEv1XHPtsZdATbX3+oNylBPluqIVS
 5Qx4ODLHUpnJkoUPhCIj+jz0/5xAgwujR6d1T6cccAz6Y5rrFqTjOjGnGyZO5l8nOknSJy5Vg1u
 kMS4JqgIE0r3lrTDIvTZEbPDyqdCMKgXnyBEy3aTFXw+g63c33xQxnDwouKemxSXIZBdDWV0e63
 qqSCuzzF3ZEzFzqkN5DnzVJXAnOKlTfX00QqliL4a+s3cpG5NYu2lPGSuvfPk8+JDGClS9+Bu7p
 T7rkpkXrMiE3rReXxZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX9WKDZe3Q/ueG
 a7LPD26f2nwbrXGbI5rYCqV0DWaKaEloGOdbIo9MdQg1bIqp9d83tw58j6TFv7HI34XuTohf8AX
 gC/vKcNyJAWDxtnq+pMJ7Scr8uyqzcM=
X-Proofpoint-GUID: PjVihLWkRYQDfOVCabhbmYPbmPCwE0aP
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b15a999 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=fgg5DttHiMOw1yuDZZcA:9
X-Proofpoint-ORIG-GUID: PjVihLWkRYQDfOVCabhbmYPbmPCwE0aP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

Add an EXECMEM_KPROBES range with PAGE_KERNEL_ROX protection, so that
execmem_alloc(EXECMEM_KPROBES, ...) returns ROX memory. This makes the
s390 specific alloc_insn_page(), which calls set_memory_rox(),
obsolete. Remove it in favor of the generic implementation.

All supported machines support EDAT1. For hypervisors which do not
pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
alias is left writable for the sake of simplicity.

This needs to be addressed probably in common code execmem.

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

