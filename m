Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830014;
	b=heWMf7VTjnEZ1fTAYB09S6Uq+f+OLqahV4F0igg/WdtGgO8CceQEmnHZs0HM98EcfA1W
	 hG3ny+maadTylb5Kp3RKRZkR8SGMSstmrZo7uHzEIUIHc83+7XSWrRL5MLIJp483oNziF
	 uiwV0xH8YtFdvSUsBB/VgPTWLGkK+6ZE1fjffF2/yd2U+WdD0448jq6nVUUNJqM6cc/cD
	 BDpqPOkC40D6ppNKp2Bk+EWz97cjhyvaHUK496vYvH9eiNkJnW4pXDh/w7ZPm/AQQ13T1
	 1BRsz1bwVZUUkHWaw4kOgRPpDH2Gt5E1ULhjUuuVw8IC72/hquknSsY62x+ffRunm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NOnlRaAQDos3FQ09mRUAKTLZRr8DZ0azL0cAukpmuVw=;
	b=ZvBOOIiZyiLujfyKVnYtyZ74e9mGFHcCIQVzFkX0jrKXB1+sm2SmQXC6S3GK0uJB26IE
	 T1S6mUSv/IDF/XyE4paNDmFFBoyk0Em+vecLossMzZPToZSzqpK6AHX6HoOArODB+Zxqn
	 DiVNSf9HH4vlPspIUYqwtswMH5/Zxatl8byNkirodQn0YNm+hBEneaIFBZn1we22QZdEh
	 EfhzLEAFx43EzeOZWVs/GN9qIfTOWSdKQa5gt0iKAk8aBx0E/vVWJWagy/aPtBDCPX2Q+
	 vpSe6I3sYCm6Xle8ZOhXosjReNI0X2m6teogRkDzL1+1dUS5eGJoJK2ebQ3KmbrVkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GZR1omZM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD06606A68A
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD06606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GZR1omZM
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUfZ53495358
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NOnlRaAQDos3FQ09m
	RUAKTLZRr8DZ0azL0cAukpmuVw=; b=GZR1omZMELVQ4eLrmMTlMi5wgNUIPQUhQ
	jc4sMMTY3gYHTxtch84i79kDxwQ5N65dbuA6QUHjkzv5NU+L0PBNorUTr6p2yKjP
	ib5HBH/9OIWb+a7y7s7uDe4O4kqM2XNvX/42Qb6jDmBCr7EZg/JLD8Eg1ozPQZSa
	6qoeBWLAJ5o0gTLzWMXKrW92uMgKivKrWAPbmnsHwqtoXJaWtjQSO7GKPBnA/Nab
	svBsCmxitJiP3g3PN4R8hFFCLMs3gbJnJT9P2lxmxUTGGs0RjVwjCw9K/h2WSR5Z
	eA0jv7LLDjYmrkEDozEJB09/pFIrdu3JZBazqGqSOnJjx25TEHB4A==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgssr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FLl03265117
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:46 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84k7eb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:46 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FQjSF30671450
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:26:46 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D807958067;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AC8BD58056;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 7A793161387; Wed, 09 Dec 2026 16:26:44 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v3 1/4] s390/kprobes: Ignore exceptions from user space
Date: Wed,  9 Dec 2026 16:25:41 +0100
Message-ID: <20261209152544.2118975-2-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: lK0MLIf4fnJLxpyLroQ9oa3czQdX2MGO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX3prBtN9xN0E/
 81oLbjNvVhcVaVHldrExSIh5EZw7QCa3jBSRBGxEiBRIWAoHOVKie/xlxMpQi/3vyke9/Bi8sGQ
 nzlojmZjRciS5jBHMkrQqL7UJ+HIsUN+cKvaWB8S8xFfuIPV4UtLt8CtuQ5CRCoF/ikepVLiwQd
 HGQ/h4sSnCRMwxs9oUqEFvZpTfokBhrMJYJvdjGvyaCHdXiuVqdu3WMQ+qaC5iFo5tghvxXWOdh
 4Yh/5IR/jUTDKdOSGGQMdgUzoNiCQv2NxQKP9VKsI7bDJLfnMcuYHcY3xdrR7yLpWQL1ZDDS6dO
 JNUVyB1dNjDVDuuW+QCrR3JL7LaV/V7zRvDYoaUoR5pDKkoEnzms2Vb9Qukvi83IePKicrmLE+N
 uZNPK67lNxgHHbmIXJj7CEpzKZbUc8lxEDepVFUaUQK0QsilTV1bbeWIyBvU1AotskEAxDjr/Ny
 UBsGeD+Dz18khy58kEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzTv0+xTF97A5
 ZXTCzcPpahFEFmRWbC0krbX1YBUG5vOkTO5y6vzf2nc35Bu+PLhNaWLoSduN2kJbaslThqp/QkH
 RrxRpsGFsz4tYuhZAlwmzs75C5HJyU4=
X-Proofpoint-GUID: lK0MLIf4fnJLxpyLroQ9oa3czQdX2MGO
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b197337 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=YjR7snEgfU6f4rChTIsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

In case user space executes opcode 0x0002 from an address that matches
a kernel kprobe, the kprobe exception handler assumes that this
exception was caused by a kprobe in the kernel. Add the missing
user_mode() check to fix this.

Fixes: 2a0a5b2299b9 ("s390/uprobes: architecture backend for uprobes")
Cc: stable@vger.kernel.org
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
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

