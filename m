Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655731;
	b=E1a64grRdhG+WLTq+051J1T7/++BzUC7N2LKTWOMyi6f2BRLCs//3Yoz9uOllIBQr0j0
	 joNqC3yrY9UP3l/ZuW4Jd6hV03sqGxopD51FxER7OQw+oIJi5+vgD5Vje/KugxClxNJ5L
	 Cm3Ymp/CywALOor6mP2MuS1ytfo3B1nKtnQzVoSC3hATR4luXalXfk06R1pRbXJIBuyVX
	 zLtf5a4iAYy2PeM6LESXfA8AjX1MexTFnkLHDXvidSKHAtpUhG6X/EYdoHdBxzayGwrzm
	 GxEqVP2yERMb3IKnCqCTnQYMEKx1HxmUn9yXC724LTrHOVvup9h3VW4fJQOeHIlB1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ODNPW9w11rZwTr6iYb4T6Yqh+6ksBcow+nyOcZg9Wl8=;
	b=xeO6mNBymSA+miDsiOCToe+GDWkN5YIghJTxI1pefsvRK6BIvaMTgMEze2gRODTcMyjd
	 LdNiD9EeFF7Q0QEwn5aU01pVsnRLso0clwIn4xAKdeDx8lA+i6ydIfZdLIu6bdj3iaZmP
	 ayl89Yf6vsZvSt1JSEsWswzMI/Yzq3dkLuNphR+f4ABG9mktiK5TE7Kz5SAz4w6qsc2Os
	 DDwz9ZK0xfyL6OooPHqCqZ7wVEYr5Vtog2nFj/eWosCqAO8xHdbkYLSRPVsbD5sw/ytdM
	 QoXFkjuvGSHXntuIIuXPowJAVhwm980PW/I35h3QTjdg7ba+Zhtv5iqS7YweHwQ+w0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cKhzTp9F;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D0D606A6BC;
	Mon,  7 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D0D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cKhzTp9F
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUk65633551;
	Mon, 7 Dec 2026 15:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ODNPW9w11rZwTr6iY
	b4T6Yqh+6ksBcow+nyOcZg9Wl8=; b=cKhzTp9FQTE+i39k/DAADxtio60Q6iBnE
	YClGPAVE/y7KsUJEA5O7jFqHR+rH/XwjrtE3q2ajRdERmGiRBP6JmpPat/t2KU4b
	nyV+1ULB7F52ieA70h6VVba6Y7PEQZDezq/KhBMMoqK8DHvTmsqyGHGGKWDw5OKF
	QHXNBLgy6LjKis5ROtobsZFOZgx18kY7EhFnK9PvcGf+s9fRF5rmOLxOIoqMWvvo
	23LMLHoIyTTYiRRFLcG18c6u8Gc8zA4QoCLPDhRyWCX4M+0Sro/j+lnoP+g1brqQ
	ckUOZJCbwK5G3WsnvqeqMj0jOJkQB7GXvtxr/tjlMB7YpqUwCVwRg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ek8f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EM8pG2395952;
	Mon, 7 Dec 2026 15:01:58 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnf6y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1vkG19857984
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:57 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B019258062;
	Mon,  7 Dec 2026 15:01:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57FC158061;
	Mon,  7 Dec 2026 15:01:56 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:56 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 17/19] s390/execmem: Add EXECMEM_KPROBES range
Date: Mon,  7 Dec 2026 16:01:25 +0100
Message-ID: <20261207150127.1701117-18-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+LLpWfDfakDb
 iJBjPiTP4/c5koKIx2buhZ/VCNqlcc98RSlZ90EbugfgMzAck2H2Z5v5Qeh4OHbgh4E6N/tWERi
 CtENs+8Y9Nf9J9RTZOn1wWqoBd9ZGht6lepdzK8JJuEVw4CA2/u1xpOQ+UMstc68qgbQERtPGUq
 yoxQrN2gXfHNK9pu/KAB1gCsMIy1xIxXSBcdww78aNMwsGFkP/v3VjiuZc1DihuYFlXaZJIO6dA
 HPWDFZI/gmjJAa8/L1/N6rBbD7f8jQHOpBsPo2izLtBJbkcMW+JtSD2xCa4otymbmoyCFkR0LZj
 NLbSPZKx+AVre1fm6B+0sFmRTh1ERa+TiXW62erZUPtbZT9e1k9dtTkNsCMwbANt16IryHoZ2lW
 FyaS53d9kAnMxff4TFCzx34iT1QgM4fyGZNdMi2i452kmzAUPC7np1Tb3VKbHc9EfUzpyLatj9E
 7pLUmk5ChYV127y2FaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX6mkMz5kmyWnj
 rcT9ANF5Cll3XRIQL5QKw3tr6GRLiJm1Ian+gd8Jp425wfnNSdqF2mSXesq/bOn9dx0efRPdP76
 U2UmK1W9tykLG8/yXDC3B05fo0ktbxg=
X-Proofpoint-GUID: LXXubZDA06BD3wvNqDQwICAiA2Io9gMO
X-Proofpoint-ORIG-GUID: LXXubZDA06BD3wvNqDQwICAiA2Io9gMO
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16ca67 cx=c_pps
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

