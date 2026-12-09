Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803478;
	b=RWF8pqj9pINhJPIHOnwBWK3eBlZGJttVdPG403lcPYpyUl+A1VBL1CruwVRN45xxP4vE
	 Xuh0umLx3b7wY6Ew8NdgZlUNQRmtxgNjL8Ilj6479ZdD8yyWHuuIJcoM6aS4rNRWbTuEk
	 OFTplZMrm22OuEOMhGgMU+e5pBeMOa8bF94O+vq6uu5qQBndAvbLMb6ZUXqrKFAAUZzPx
	 Mm2zAOZMBf3jeF/6hpfcTEL5rYutPc/LYMyesoZrcz4RKfH3eHf0l58MA4m1T5C6sk+dL
	 +fsM9QFx5M22/xSbp/ZTpBEBw2/V9amqpCeHptGUZvJ8BH7WsvaROg2VWcZtqQ9kmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xa+86Ysi8Ew0xQTQ9UOwN5NrBfIbcN730n1ZYzo/dFs=;
	b=CmxUXUwk8fBSUVecjaED4VLZx1eXWVJS/FfUM/8tWe+Pz1O9YBjD8G4ASFCsofL+UkMq
	 IugN0h/hFCrkOadg3xQsaDvNlxQdTy5JU7FL14jvSSvmHHHj4GZHrOMu1NKHvGRIxHX8j
	 uvgMUa2Zz/PPS8zEzd6OhueWPsiC8bh/Qp4zDPAQcAZB6e+RRtZt47Qbx+CZoCsVLhQY/
	 180eJ7X1yz+OOvN63CCNA8wzvJ3pchVOrsuth9+rp6un74pAwAodznS4oW3enN6uHomE6
	 J/tmSrkks0qJQh6Rm36kDe6sqHjHyg8PxZVC1CaxEc9Y6UAqsx3ak4AdhR87IvWqmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BNHvhXPE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC92606A335
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC92606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BNHvhXPE
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980CDg3334471
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=xa+86Ysi8Ew0xQTQ9
	UOwN5NrBfIbcN730n1ZYzo/dFs=; b=BNHvhXPE61dqqIZVHzQoQIh4kLxuUEHUb
	GN+VaXEq6uVmDsQsQ+vaZi7nuymF6YJqt81zFdVIA28LQFcJWxYPuR67u8LV2Cj3
	Qm3dtaanF4brPAN2FmXMcSrZjUf9yC2mzWa6FXgv2RgW89uPhsH5b1T94Zk7I3ST
	0pm1ptmuLDH0EBbXwCXVLLVTyf60JBUD+nBS7k8j48FKYskaAuKySmqZpViV4rsi
	yA29feh5v5W/SM5FtoTWGx5zJJIro/w6B8UIdQ9L95P5UNRh7TFmXM8rRHLKGvXE
	1+CpB8/1gh9CgXeNw+09jdS7dMk4df7cpOzwvKYAvT7vjXOlQcDRg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43am9j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Yg941214624
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6kxnb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:34 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B984XEt24314576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:04:33 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7830B5805F;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4684D58053;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id CF707161405; Wed, 09 Dec 2026 09:04:31 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH 3/4] s390/probes: Blacklist functions to avoid recursion
Date: Wed,  9 Dec 2026 09:02:46 +0100
Message-ID: <20261209080247.2906800-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209080247.2906800-1-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX9Rfc9NIGV9JJ
 pk1IAS1qHhEw6Yx+JkF7ZTmrBGthdmS3lIzXTQurc+6eh+y4SLadWfWgpVnEyNeup0j2JZHlnQT
 /kSapAWjz7uAHf0zp3pyZore+GHeUzBCxuYIYdZSd2vjIxbrJ9GIsG0li4fg2JArHvo8dcekNho
 jnjzZMSDmVF/JE437AhKvQ5BktKvaU0NBDbIjQe/iuFaf3dk+7tPCbuSCQ60Hb2O0dU+9emBqjN
 b1sseShRcWLw/K2VNiQJTRuIIiAirQWb5+k5LKqKHrQSjRyyOMKRM+34V2ZvvELw+73YBhs7rIx
 N8SvXCXmf15UBfZqFYRHaavRrb43VfeYiK5/rwM6pzI/9QqhMGQCtF9UFzVOyZ7Dr1TV+/5Ob+g
 wT/576v15frBvBGYSQE7VbfHFMqN+IowS/wb059PSRRpZSM3CpfwWRSqn/Xwk/lIrntPDBH2Dq4
 lMTnH7C8MtuE9b8oJJw==
X-Proofpoint-GUID: -CBTUu3apWnlN5ZOq2yasgRdH8j8QKCq
X-Proofpoint-ORIG-GUID: -CBTUu3apWnlN5ZOq2yasgRdH8j8QKCq
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b190b93 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=Jbty02ZX1N2vOtlHY58A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXwwndpsmqt05o
 8sAurxDtnfnlBe/sQdxHtLIiISiB4BH457mJfdNz8Dq9XGurq0qOIAOTMIpto03PdWvq1sUKond
 dkIECcrE0UNUuYxnmYlV3dRGUc/OZZ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
probe_is_insn_relative_long() as they are called by kprobes
itself.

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

