Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830010;
	b=ZiSP8HwDpdzchGY7q6CGiKvVOozdnFHEM1/qhMlqy1I9HNk/XCbLMYJtnakatg1aheFg
	 OJbh/eoLmjLcyYLtsEAamlpQxPUdc3OdLwrNldvk57JhpnDl2PgDApd+fjenv+s0J78pm
	 TeM28galHnpIx3VkRah0Lrp1z2MZTokO7DwUXfV6S+zjICqpo3QRF/0uoDem9oWa/pccx
	 XWMgKD/K+dLyUKuSPO7EiXREmfm0TqsQIrzf2V1ANTV+5I4w5HjoBiAtbx4LEzBtU7T7t
	 D1sre//UxyMxfvgSiawWvhzo1RHI6bJu66p+RnxtSzDhVBmzB+u/7IYw92M6ifvaCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Swlmuvr0wIIiR0LwKntsjZftIvTQ5gL216CIffQdyTQ=;
	b=W5FccqGZF9P5a103LrKiXRNT5iNkSYmVe3INBAgy/Yxy/D3OXA7Y6AQUKs8fk+we17zf
	 zy92TefaXY/2ttc3UZDZy+YU7rHk4xuemT+PPjBmIMgFNU81evLzyEGSFPsHosif5YvBR
	 3NDTKXewHJTwqm19rzlezcZrjK7YSSkj8vzmoiUY6dcIR+lHsnKK87p4qfbG/e0QwQgJL
	 g2A9FH4FUOvla3m6IzTaRNI7XHWx+5YLD5Hk/En3yyxiV1rLZq+kkf9FPxmx8lhvwHnn9
	 eD/GShatKbpfr19/qFbFbU/GTsKPslzJT5aUh4VCnwet2OsMcXTGfIrzSygiV1/zDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dCgfTSFd;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE8A606A691
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE8A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dCgfTSFd
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUfxd3495359
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Swlmuvr0wIIiR0LwK
	ntsjZftIvTQ5gL216CIffQdyTQ=; b=dCgfTSFdnzC50i6AMyFcufwFVfqE8UMQn
	6/NItWickOJiNtI4n5DKFz9JotWNV9dLpkYhE2xc2W8Sq9RpLovQktZjpI6y7VhE
	3c58KTS91y4MHyyK1FzRb5DlWHneRGIGvEok2N3bOJPmfap5guGfv3u8OxTgQnAw
	WyxD2kX50ElVg/7aLa9s6yIYR9Z7GRDqXrF2F5ia6cNG3TdyFi7p59mrtYV8aUR3
	PWL+A1kgM7ZHZdeoaACqCLf7Iznw0CMpfrPOi++/Zi6+agflN3QC5nupkPKR20tL
	RxWvkTXLdoFrVLOlLv9AGttFafjJSvDsEfbbBivhNB7yZuvAp6R6Q==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgssu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYLv92820236
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285uj1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FQjtU26608174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:26:46 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DAAF158068;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD9F35805D;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 7E115161405; Wed, 09 Dec 2026 16:26:44 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v3 3/4] s390/probes: Blacklist functions to avoid recursion
Date: Wed,  9 Dec 2026 16:25:43 +0100
Message-ID: <20261209152544.2118975-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209152544.2118975-1-svens@linux.ibm.com>
References: <20261209152544.2118975-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: TuUXjcLPyEnBivu7OLUNLUvLDQ4EH7He
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8cHvcBvZWNC3
 P81InuqbPAakjym0MOs2afynm2P1TzYCdZsbx9epBHMy8flyYlTq7BUapI/Eqrk8vKT54D51Pm4
 MPiSP6PoswPc4y+t+uRgG4CbvYiJ6QtNBMAV3UrKWzKK91QGdKarbSJXfe13qgoMEl8XCdU/Mlq
 PtYMpKk00L84OlruaIL6zNVOlEfSxCnKpyYfZqBpvg++NuRnKqcDRrtKqfyhtc5FXQJRyfuYmOJ
 kGJCGZ/2ToC12z3Lit7x8a1aRHqKu5/yhGTIetQZpGiDB2LlEFXbnkgc6EKirFZubivbuscsKrq
 5ThSlSm++l5Z68VHpt5CfUcXaGOCOgWBHlg5+1dWazY3f5688UIgQij8JNBQ3L8/S1KGSmGEkTl
 tcVlwrqU/j2O9TeBDDRXQDTuonuj0Vk807uEGb8JEqnvn89sbgUg6wRE411ZqjcwVPAYh97PzQM
 FWQ7fG9N7I6qv9VHS+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX39RYAjtu6B0E
 QfrltIMoxLCu3oYiWXlO+Ahcrrai5dy3+xhV9Ru3/kOrq6y/jsaAwYV/OdIQsatp/aKzmiqOqXW
 S3YuEY2sZ10K8Aw6nWDARrW4gP+907E=
X-Proofpoint-GUID: TuUXjcLPyEnBivu7OLUNLUvLDQ4EH7He
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b197337 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Jbty02ZX1N2vOtlHY58A:9 a=0lgtpPvCYYIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
probe_is_insn_relative_long() as they are called by kprobes
itself.

Fixes: 975fab17399a ("s390/uprobes: common library for kprobes and uprobes")
Cc: stable@vger.kernel.org
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/lib/probes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index b637326e22c5..4b2b9b880397 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -125,6 +125,7 @@ int probe_get_fixup_type(u16 *insn)
 	}
 	return fixup;
 }
+NOKPROBE_SYMBOL(probe_get_fixup_type);
 
 int probe_is_insn_relative_long(u16 *insn)
 {
@@ -170,3 +171,4 @@ int probe_is_insn_relative_long(u16 *insn)
 	}
 	return false;
 }
+NOKPROBE_SYMBOL(probe_is_insn_relative_long);
-- 
2.53.0

