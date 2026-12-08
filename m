Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730217;
	b=ZI/KhUjU4k7kk6iF/XMMu4/BaVjeMKott9C9j+Ce4Dn916G6SajAGti1t6wxj99Ug32O
	 Eq534NBnA8C3XXcxcOpBalNlnGmuCBbg/L9h57V2sdxSIZLclj+PXx0Z8+nF3vSGHJbTZ
	 9RRuq6Np+Z309IDks9dpKMslUi29O83iRPe08suZX38QwvQoFU+Fc3DoQVi7P4JdR3O2Q
	 J0k92pVnslTpDCdjTqPvhgOHHKH30IWd4+PDZd6/H16nT0EIpjQX1oRpSr993/M5kNR4l
	 2fARyiXGtFfGpldqUcbihPIF9Djs0y7O1Nno5BbU/9BBucr2ho7WU7c68tBoSOFeuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0ZJyk3Oycfv/iNW+AC1+ZywG/NkyBHqN5nTtOAFYW8E=;
	b=ZcA2dC4r6F8FjcV4SDcteG1kNZdI7xqfVmk/xoIHR0bfaTz18gZvQxzfOKj3iazY+V+i
	 7g8K7wCMMxX9KpADOFvEwb9Hezi+3NHAJFYx4JuuyrvRQ3e+wAUIbH0ruhiCBiCkksi+O
	 7D+9rQ80cHTwHQFh/aZunRTS+gEgI6UQUE+Kqtaq3UOt7GfMKCj8HNlJ+y9+4BxC8mKVU
	 oKoV9IYHX/34f0ng6WsNYe63RTkbNASH0EsPc2oRtr+cgG/XQLBbaSrJuiQGxVzJB6aUU
	 waU1cc1vazWpos2CVgwgV5vQ9jKJofxXLbQXRd6xr00oavikUihqSvH+uqKB7nSzcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LWUUPCNQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100EA606A338;
	Tue,  8 Dec 2026 11:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100EA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LWUUPCNQ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BUAtC3274581;
	Tue, 8 Dec 2026 11:43:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=0ZJyk3Oycfv/iNW+AC1+ZywG/NkyBHqN5nTtOAFYW
	8E=; b=LWUUPCNQPzh9DDyLXJgLUmr39unVJueEGc7Pf33NYJD8ChfippXSlZrXo
	P6REbQz/s/grfTVCAqoWJeAeqp8m3bJ/aSGy3Kh/3PlMh4VEIeiN+GCUBWq6Re6S
	EmwO+pQOFErQsCsgGdeyKvcfcMVV5F9GnKIC2R0pugUa/Q3pjAzp2/VP9KEtzplo
	1KpjVEZB2AP29zCsro4E/aJwXQF17V8DLke+pYiXh/2bg5PTtT6zgwQn1hTBq7hM
	N6kTGSFA9gnvSySGPnxKGVdIhHH03HlxyS/mTKNdGkSDN3iv4unVWXDefxNEHLH/
	gqE+0mmrSHpq/bilkG+XBZsGzjOlA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnwas-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:43:33 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BYT9Q3966169;
	Tue, 8 Dec 2026 11:43:32 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjg8su-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:43:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8BhVQ327591280
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:43:32 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DACF358061;
	Tue,  8 Dec 2026 11:43:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB77F58057;
	Tue,  8 Dec 2026 11:43:29 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 11:43:29 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: [PATCH] s390/nmi: Do not forward service-processor damage to guests
Date: Tue,  8 Dec 2026 12:43:29 +0100
Message-ID: <20261208114329.592843-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: YUj8qAM2w1Vg-Zo-LE5upFKKdSRphCMy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXzXX1uVCsEr8Q
 8bBQQf41c2aJauYAMfcgqghLsiJUj0+cynjqJxGAh/o3Y9UgigTJV5E74RPYH5BQfpjfqWmcXc0
 eDNzh3ky2VxgPKrD6fMdSzHgeYW4WmxE4ikqcinbqVaffI7Yr1DA90eHURR5RM4loIRUr6CzOiS
 fq3xKuANSQ9OZPUyKE/Zg/AlFKTVTwqpwuHnC1VtysjjX3H/srtG32OxnGtaJYr9Wov7IaxR28G
 aafPv8adXhvZJENVN5g9kqv8y/Q3hBJdTnAqkNeuuc2Q7eiF/H8/Cv/veKNfhU7uGRI6TPYUzRr
 pIH0eKUBxJc2yu2NSKiDFuCX15VztElwtlMBs7XBByi5NtbofGUdEYvZG7v/dWysBpk3LkxHkX3
 fC8ZT9O81dppPlI6zj9KY5dgDeVzSpJY+X4LNBeffUH49OZClyrAnHnqdpppH5pzdvSD18a9uAu
 Gns41XFEqBS1hsMWV4w==
X-Proofpoint-ORIG-GUID: YUj8qAM2w1Vg-Zo-LE5upFKKdSRphCMy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXyvLUQj5NUkCq
 dXQkYqRZ+9rM1v/2YKmXRwomEmQj5Stotfg1kG7EMOuiQ162w9vJAxsNaQu7YONzWfNQ6XfrXTm
 +lsnKuAq41CM8q4fYDgzdLShvqE0emc=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17ed65 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=A947MQ8GpaI5ar9py1sA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Service-processor damage (SP, bit 10) can be made pending at all CPUs in
the configuration and refers to the machine's service processor. A guest
cannot do anything useful with that. The host already handles them or
implements the virtual service processor for its guests.

While at it, update the comment so that it also lists channel-subsystem
damage, which was added to MCCK_CODE_NO_GUEST by
commit 546dde823a36 ("KVM: s390: Fix memory corruption by not reinjecting CK machine checks").

Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/include/asm/nmi.h | 4 +++-
 arch/s390/kernel/nmi.c      | 7 ++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/s390/include/asm/nmi.h b/arch/s390/include/asm/nmi.h
index 7919b2b9ac9cc..e03bdca28f106 100644
--- a/arch/s390/include/asm/nmi.h
+++ b/arch/s390/include/asm/nmi.h
@@ -22,6 +22,7 @@
 #define MCCK_CODE_SYSTEM_DAMAGE		BIT(63)
 #define MCCK_CODE_EXT_DAMAGE		BIT(63 - 5)
 #define MCCK_CODE_CP			BIT(63 - 9)
+#define MCCK_CODE_SP_DAMAGE		BIT(63 - 10)
 #define MCCK_CODE_CK			BIT(63 - 11)
 #define MCCK_CODE_STG_ERROR		BIT(63 - 16)
 #define MCCK_CODE_STG_KEY_ERROR		BIT(63 - 18)
@@ -34,7 +35,8 @@
 #define MCCK_CODE_FC_VALID		BIT(63 - 43)
 #define MCCK_CODE_CPU_TIMER_VALID	BIT(63 - 46)
 
-#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK)
+#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK | \
+				 MCCK_CODE_SP_DAMAGE)
 
 #ifndef __ASSEMBLER__
 
diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
index 56a15edc65d71..a734054d043a3 100644
--- a/arch/s390/kernel/nmi.c
+++ b/arch/s390/kernel/nmi.c
@@ -479,9 +479,10 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	}
 
 	/*
-	 * If there are only Channel Report Pending and External Damage
-	 * machine checks, they will not be reinjected into the guest
-	 * because they refer to host conditions only.
+	 * If there are only Channel Report Pending, External Damage, Channel
+	 * Subsystem Damage or Service-Processor Damage machine checks, they
+	 * will not be reinjected into the guest because they refer to host
+	 * conditions only.
 	 */
 	mcck_dam_code = (mci.val & MCIC_SUBCLASS_MASK);
 	if (test_cpu_flag(CIF_MCCK_GUEST) &&
-- 
2.53.0

