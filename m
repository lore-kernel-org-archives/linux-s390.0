Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386268;
	b=2zA55mAXE5XZN0r1UpynFOVrt6vpFcJepkQ7HzBrFPBv00e6lY6Vwb0ZrhJscQKS1o8M
	 L42Zhf6+rslxovtxl6SPObeK9BNZ6BX4MpZldC1caKwqcXOxx8olbZ5L49UfgWvV9dzuT
	 MMKUnEENTsrBb0maYT0TKlwDmsaEU+kx31KaWPQrdOEf5V8wuB04MylD9iRMECoN4djw/
	 j0VqpmgWHh5YQXrTag+U/8D6jZBmLHlJQYBp7leryjmcYj7RRYAp4mySLT0JK4k7z7+pv
	 x7/PKrlvmxT6GdNJSH8I1mCHfH14zmkachFSvjmySpSC2XDWH4yxTYZfaR8eXQzgRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OVOIjH0ERrxsUBevRwFvaPa9IfF4D2Knxlojkd4QUyc=;
	b=kRdYFC+B7lr4Xh9C2GfMIfMcD7f3VTwb2uZoElGDlmBN+K+zaIUxwtaeUYcV0fA0i4+G
	 fj4/Br2bH0PUZqlU7hanaa18xumkv0rOG0Wm3gC2SXJQ9WFgLydjZF6LG9cveKHKdAbh4
	 mP4BdmAjfCj9VFM2KTErs+5djZNefVkP6v4V0G0h4dAs0JPu+/X04CgRSmlv6SeBqX+Fj
	 gs2s6+Kny4h9ftZpnq4m5DdlHxsJStDysLxn4oysnI5bcbna4TSMGX6xE7E1hwbYiqXZj
	 CbNVcZOPVtVr425WECbEY9d+HrDZO/oCsVLZ6qqEmHf02sJTBxXIS9POhMacTzrLAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nYH8Ztsk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9CD606A322;
	Fri,  4 Dec 2026 12:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nYH8Ztsk
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYWwW2008321;
	Fri, 4 Dec 2026 12:10:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OVOIjH
	0ERrxsUBevRwFvaPa9IfF4D2Knxlojkd4QUyc=; b=nYH8ZtskY/UZ71onbJlhxI
	LCRN1rJR8IJG6Hb8dA1GE7BWq1lEgFZTQpKsBw7aF4/EoF0WfyLDBJ3BBoi8CkVF
	zCcknsYWk2a5mBDFHaTDlkU6HTJUk2iwnUCsU38L77LCvMMI91JafPD9ei8I4CMB
	L+OjBWfe4KQFW1Zk/UzO01troyi1WZMkqD3T9HYolj9awFYus3X5nDXTicedKqV6
	g4MeBPEqZAq4SQXHqgWx63FTv0tnpOOPB54pTLgBPSb1tmtBOYAbhBFiuK1uvPRm
	h56pLhuImXJFApgRm/9vcJ9M5+fQt85oHP/2wU8nw3TndAKvmtDiZsQfevE5gCAw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesg23-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:44 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJI5G2050949;
	Fri, 4 Dec 2026 12:10:44 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cr64-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:44 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CAh3P15925898
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:43 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB29A58052;
	Fri,  4 Dec 2026 12:10:42 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6ADE558054;
	Fri,  4 Dec 2026 12:10:38 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:38 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:22 +0100
Subject: [PATCH 10/10] s390/perf: Recognize SAE guests
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-host-irq-v1-10-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3350; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=zZ4Dfea6dcDOBpmkAgcGwzCfoT5liaVag/DNMVxIfhY=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2MkrlCDIzYyzL07t+2Dilf9GWrQJZvPVzzw
 dB5cCy0d2KJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtjAAKCRB1INbdJPJK
 J3j4EACuSTWtkOQM0HKgx34xJv9/MHA1Jbw0XtoGxZDDiodYCKEOdSzW/tPmD2DH/u/44/iKa2P
 2MsFABxr4RThjn7TqCiYoIxxSChOXESIeUrYcUrtiY8Qs3Elk9Adkr7JtNb2vL+4q826L3ulsMU
 EYo+h5zD8fvMBimpQInWyOmfDo0pOHzoH0oFJL3/JocA7rOau9LuPXFCLJqomJyEfrjMT56bCu9
 W6uQYeDk2L8FR1YOqsFafU4if2sC2YmK+bhFQXc/wmvbFlObVVHLzIWppV7uzT9FnnbNL2gqQrt
 ctRRvU85lA42TuOhbB7EEFNzdCFOrxAuYBRwvdN3I90xVROnvHZxLcvh99qnYuJv9CG/WfsPfJ9
 UIruqauDXQjQixZOsJJtZDRYyp5JcLqnO3f+KsrmA83fubhPjcQV5vrCZmZsC3ZKpXXKI2jJXdP
 YRCA14OASWnmPxqDyROq7xfc0REXgYbBhtXb1QWlZ277ls3/8UuymRkkVbusApkN1NdK7t2ZYLn
 ZmvWwD6AeJGLt94BdncQ/EYkhA8qU6LxX0UG8HQMJvNdmgHPHBA3WhpGq0JmSZgyL2JMVYiZkqU
 eSZkkfG5YJNkrOx3eM6vv+qEpr820hMm5sYZz2+JzT2EJPhn5TyGlQD6QiEZ8N0meQD6e5Tei0n
 IJTY3oZS0nsLr3w==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXwaC6ZblxNbHQ
 VcCsnxqcyF7052ytskL9Ad5g8eg7oWwZes5SdvTabcWW5gU52fl7w4ZPA9Zpp27sqW8LprdAss8
 VfmRqJxC0zZpaoBA9NKmnt5JompyGOsfO2t2xyWxC/3x3KmxDjlyUkglfPPDpyvOwAoofLSc764
 2aYdjEjLz3s5X610zGMKOYh442OKgbO8+IlQeL/2YjdJDjuPr3rtDNOQsn8u1/BxRhbFA+Fh5Gx
 WmntgwkVV49m30slaTcgwcM1BPuyfAdwEuApWJCQ1y+5UiPXZox5O3ThivAATUocGo5iOOdEYgx
 gdz8utM4HM2kvbMLZYZSzolB4aVp4Ci6LZv3HHjyPkz24vVPIOyyIK5bIKLpU/fC9qSo8ULxtqY
 Q/daCp2SE8yKuRlQ66N8df3B2jBoL2sA33TtKxMrdO7tU3gfISxX6Wdsa+1eNoQIUJSIIlGKWRb
 Hb+sytABSd/QWGhgpxQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12adc5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=qKvjKpHGYVZSVLtM7NIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: R7hWHIVmovY5_q_-oagqtBDb4QgaUPz6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX9ISxzvNkd+UR
 xwfF+7O5iqGm1UwVeUF8Aa2dEWrx3/4DKzjLl5m2pEicd6LbRLq4tKsS+Wu+i2c7qCfD0uy5LVl
 wvHdjLCtmLzmRvW1950GmwJZCar00k0=
X-Proofpoint-ORIG-GUID: KgXZa2jp2B8jbnHCC635-SasOTGrMP1F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

Recognize interrupted ARM64 guest execution for perf by checking whether
the interruption happened in an SAE guest.

For ease of implementation, duplicate the relevant arm64 architected PSR
bits, since the s390 kernel has no access to arm64 sysreg defines.

Values extracted from: arch/arm64/include/uapi/asm/ptrace.h

Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/kernel/perf_event.c | 62 +++++++++++++++++++++++++++++++++----------
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
index 606750bae508..00464fbe33ea 100644
--- a/arch/s390/kernel/perf_event.c
+++ b/arch/s390/kernel/perf_event.c
@@ -18,6 +18,7 @@
 #include <asm/stacktrace.h>
 #include <asm/irq.h>
 #include <asm/cpu_mf.h>
+#include <asm/kvm_host_arm64_types.h>
 #include <asm/lowcore.h>
 #include <asm/processor.h>
 #include <asm/sysinfo.h>
@@ -33,31 +34,64 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
 	return (struct kvm_s390_sie_block *)stack->sie_control_block;
 }
 
-static bool is_in_guest(struct pt_regs *regs)
+static struct kvm_sae_block *sae_block(struct pt_regs *regs)
 {
-	if (user_mode(regs))
-		return false;
-#if IS_ENABLED(CONFIG_KVM)
-	return instruction_pointer(regs) == (unsigned long) &sie_exit;
-#else
-	return false;
-#endif
+	struct stack_frame *stack = (struct stack_frame *)regs->gprs[15];
+
+	if (!stack)
+		return NULL;
+
+	return (struct kvm_sae_block *)stack->sae_block;
 }
 
-static unsigned long guest_is_user_mode(struct pt_regs *regs)
+enum guest_type {
+	GUEST_TYPE_NONE = 0,
+	GUEST_TYPE_SIE,
+	GUEST_TYPE_SAE,
+};
+
+static enum guest_type is_in_guest(struct pt_regs *regs)
 {
-	return sie_block(regs)->gpsw.mask & PSW_MASK_PSTATE;
+#if IS_ENABLED(CONFIG_KVM)
+	if (user_mode(regs))
+		return GUEST_TYPE_NONE;
+	if (instruction_pointer(regs) == (unsigned long)&sie_exit)
+		return GUEST_TYPE_SIE;
+	if (instruction_pointer(regs) == (unsigned long)&sae_exit)
+		return GUEST_TYPE_SAE;
+#endif
+	return GUEST_TYPE_NONE;
 }
 
-static unsigned long instruction_pointer_guest(struct pt_regs *regs)
+/*
+ * Duplicate of relevant arm64 architected PSR bits.
+ * S390 kernel has no access to arm64 sysreg values.
+ */
+#define PSR_MODE_EL0t	0x00000000
+#define PSR_MODE_MASK	0x0000000f
+
+static bool guest_is_user_mode(struct pt_regs *regs)
 {
-	return sie_block(regs)->gpsw.addr;
+	switch (is_in_guest(regs)) {
+	case GUEST_TYPE_SIE:
+		return sie_block(regs)->gpsw.mask & PSW_MASK_PSTATE;
+	case GUEST_TYPE_SAE:
+		return (sae_block(regs)->pstate & PSR_MODE_MASK) == PSR_MODE_EL0t;
+	default:
+		return false;
+	}
 }
 
 unsigned long perf_arch_instruction_pointer(struct pt_regs *regs)
 {
-	return is_in_guest(regs) ? instruction_pointer_guest(regs)
-				 : instruction_pointer(regs);
+	switch (is_in_guest(regs)) {
+	case GUEST_TYPE_SIE:
+		return sie_block(regs)->gpsw.addr;
+	case GUEST_TYPE_SAE:
+		return sae_block(regs)->pc;
+	default:
+		return instruction_pointer(regs);
+	}
 }
 
 static unsigned long perf_misc_guest_flags(struct pt_regs *regs)

-- 
2.55.0

