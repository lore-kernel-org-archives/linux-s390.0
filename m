Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803476;
	b=Cwf+aG1xG9pSVt3aav1aSX8aDjoh8f9mt9R7V1OjmIrmMiCXlKWy7pbvEj4V339y7ITn
	 y/Ofp9UihAHyIR71eXfSlZ1rW3QHY9YMwCYnmgQIBkHP37BRf3UPezDdDIcqD4aD40pGZ
	 Ta8cVN8bGWcN3C/v0DjeVpiYyFitwnzTbyYAnNhtn3obScOwhB2n2Qaq5YcrprfMPuLFJ
	 UDWef8j1lC8XEA1GS71vwHawfYgJgCgsIQf6WLj3M8Hyf66lOmvqEdfuF8WVhelBgmar3
	 IfjJEd9O/ngucXfMQ9myn7Ix0Mzegm+M2CeHwosSc6Jd7IyZHfG7JmjBgINAa7aLNPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PShUuVlDRSgul2UBuctQcZBLg8wAp3esj3sCjwirc2g=;
	b=bfdlLIs1c0lpEVl46kzBxDDmvDKG6qOozvEGyy+8bZ5EaANbmwUX6aAKyxB+f6kuRNdu
	 5ZEP2BcgdF6XGpJNLnzU/iwhBcdBXFJbNON12+uqseWch8+BgHShzBfhhkBPTtO4VA2RL
	 txTwAX7E8piUjDKIf5YdPbmxVlTsBiu/TBkIIOsyBBJywELDN8i/NzZBTBv4qK1s8Mewr
	 BfY2voTvDDW9/wMEUvDSpAtpbgji4K43+syRelM7T2O8Q0HlyPQz15yE2EKVeV4aBI7PG
	 ECaO+bPuDC+uSIqLC/iaWzOHVc3m9773Y3wcD9gPqw+IEfhrBj0j3UoyPZh+9N7SK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vr1Ve7Kv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FA1606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 08:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vr1Ve7Kv
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980QTN3181282
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=PShUuVlDRSgul2UBu
	ctQcZBLg8wAp3esj3sCjwirc2g=; b=Vr1Ve7Kv0i2zcwFvWXPlCWvoRL3fB1GZk
	+Lr4fL6uRP1i3h7xo9Yg+UVZkJq5oITwVp0qw0M7uoVTMa17GaDMJYHxgYIUyzbN
	OtvfnsJB0H1LyrAOkC1hA7WjeARZQem2Jfd4ean2REiw10cxYkLnGQJWvzFJeXGJ
	lXFe9HX15DaIsiVFmqRXJ24HtDEGIs5dHHmgsl1AvwS0b3H0cF+TBw8akzTlP+Xz
	HfU6NyQjPlZat/w3+gBUkaUovqeKnk0ugDnUg9B68riAStj8lFF/lVv2nPymZslA
	SQiNhGCYUwi9vBO/efp6ca/OWrGWaMyVz8QuHqUYqo8L5vCd2vYpg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uek7w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YxQ9456138
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 08:04:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j68g3e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 08:04:34 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B984XSC19399178
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:04:33 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D15E58061;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4A07E58059;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:04:33 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id CB6B1160AEE; Wed, 09 Dec 2026 09:04:31 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH 1/4] s390/kprobes: Ignore per events from user space
Date: Wed,  9 Dec 2026 09:02:44 +0100
Message-ID: <20261209080247.2906800-2-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX8K3BrE4bwBUB
 NNNcSDICV350UHd7P34c0NvPFuHFHd8n7oo9RpOPI6RJklcTad+W02eD0Y1HvX7Fgyk6yy0YHIz
 k9Xpr96/cXOA0j8HPYxCfx/7W3CoZDwSdOXvCgLWCF9cso4ZaKqk7U7IJQ2vHoE4ySh5Bpj/9ZM
 BkaiNbi5eMVbwru1hPl15DGOu/tkgDUS4p/2nGUIYXhmHsnKNVnIDmCAlt9O0sDkMXWv4m2ExzW
 aDZWhNaV0iqcaIdyk3G5v/i1Cx6RPi8IWkYIPlSpufEjCIbRrRmIwBdUyoF+qR/lRN/jUWumfU9
 5igDlp5WTnLrZMg7LPlVpNKSAWVhOB/zvFi3wAB22IYIIpZwYMNelapViD7V43lk4ZkoEClAHhV
 zYY8YuQvlHTRa7YWOsnBLBHqRub3a66SOhAiSQZD7QuKikXdywlt7bTQc9K1UXvvpb9n4hlKSyX
 Wy17F1l3qpABcKAONYg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b190b93 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=8jvNfbTp_3ToBoMemLQA:9
X-Proofpoint-GUID: wlzN_WwS25cmQdOJYMPvvPjbBp41YVbz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX022BK6Rp/ygQ
 EFV0vK4gYnmR58t4xG+YUgR7PY54+yp8fa+i7w9Oz59/7aIH+AA0C6/90PcMNS4OwaZ/hvcMe3o
 r1mYoWkkiXfBEfmbVfBMKUBojrIZ6ZE=
X-Proofpoint-ORIG-GUID: wlzN_WwS25cmQdOJYMPvvPjbBp41YVbz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

In case user space executes opcode 0x0002 from an address that matches
a kernel kprobe, the kprobe exception handler assumes that this
exception was caused by a kprobe in the kernel. Add the missing
user_mode() check to fix this.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/kernel/kprobes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index e806b124e4ba..b30d4c6a00f1 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -460,6 +460,9 @@ int kprobe_exceptions_notify(struct notifier_block *self,
 	struct pt_regs *regs = args->regs;
 	int ret = NOTIFY_DONE;
 
+	if (user_mode(regs))
+		return NOTIFY_DONE;
+
 	if (regs->psw.mask & (PSW_MASK_IO | PSW_MASK_EXT))
 		local_irq_disable();
 
-- 
2.53.0

