Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812734;
	b=Cexggw49dRlID0E+VXAfmjF+bW2sfjHruHBUrK4H5QRH3ymNKTgT58RJo3WL+G86SYU2
	 WllpxlgN/aLM0Xt2OosjjbvWa+VmSWvjMBukGqzdmh/1hlJXoYlb0geuar8pAfya6E6ar
	 QGlGeHsItSnavJkFV4oZIQE1pyv4UWkJgEMaQqSXRfc2lLw26xxSMwmgQT7oOvisGNKtp
	 DrNCO36iMVjMm4Jb01rqL5gg7hoHlaB85ni1ENAL+wx/YiggOTsX4erYi5GLJAbrl/rE6
	 y9ei+C4gV8TT8eNjEek9Deu4OGeVQ4odAmkv0zJIMJmHIdvM69hdT6UeNn7reY9Oxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zbdehxlnYSwaQhMM2wKYW6onQJMb4QgwP0ne9/Y2WnY=;
	b=akubnf2B7e3a2INQpVNqVp7sWK7BFBL7L2mUkxRStNZcx7lb/o6GU9L+2xMwZEdEANrR
	 Kl6vD2bPtTxURTFAX/HzknvBe8o5ZUYG33nDR461x+KhMIuBkAf08v77I3gqx1/IFs1fl
	 9/KSWfvOJuyR2sqyBeKhlnyf9d53oDj05ND7pel4oVRrLh9coD0f3zeb0+8q1VP+QWrnb
	 vBMsy25heNqSCaHophcwpQ6Q096BYjPrAgBViBYOEZ7HALd/CyozYPCmoxQkmiQTApeby
	 c4l7HeFPJ++xRlKwiBXhhn/WcupNanTuYRsNpm1Ml5xvMcitCocr1ip16bpGGWwK7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jDNQm3R+;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9D0606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jDNQm3R+
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUU1X3495272
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=zbdehxlnYSwaQhMM2wKYW6onQJMb4QgwP0ne9/Y2W
	nY=; b=jDNQm3R+jT10bWSnrPAcpcrW5OPhiiAXbzKuY3GSH3nloC4EkEPHkOcw0
	oShg9gTWgaGweBWNROdlgYwgGg/SJwtpCaAUvzQ6F1hmajBLL/zL4rX6zMnaoJTW
	ueUU5LrzGLo3napjQugEbvlVe3kiP0rQon/ZxFUyNFcO3KIwpvaZ2/y3OD/zR11U
	3V2tGoQi1+Ah8kC1aOuddFOCAU6zjOOuMD0SN5bl58Y/XsKudY7NmrBT6lc807OJ
	teKIHaqCX6U/KUVZbMCMwKdmjOQjkw/RXQSRneqouZ1SMIEmDeWzKe5yzTKlwQ4Q
	121xzDI9Zeue1YH5DfiQqoiN8l59g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qfmpq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYGmI264939
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:49 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84jamk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9AcmGM27460302
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:38:48 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A9BDC58076;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D8D458072;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 459191613EE; Wed, 09 Dec 2026 11:38:47 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v2 0/4] s390: Few kprobes fixes
Date: Wed,  9 Dec 2026 11:38:29 +0100
Message-ID: <20261209103833.3954749-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: oWPGCFgT-lKOTAw5UEUU6KixrIQPD5cG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX7Mt+27u2UjXP
 taVGzJ+a2QjsCWiQLIMo8YvfrImGjyryzOL9LgAV1nLBDlnIoDF8KGwaXVkMGGgX7GpvY3H9C/0
 PYg7PVIo8zGa/dgDDuvdYM3gu2YyUXEIvvY5uayh7ZtELj1y7OQ3yBp7QGXWZWnzJqPywmL4mDt
 zNh4aBTmEAL/rjHuseA79BrmIW4daFJF7c55EMu3+AntXYFCziVj0iElFmfUMl2NCJr2U+UoYdH
 RBOqEL59kAgpm8U/umB6lrgPpKZul2l6lqko97IMTYCS2TJaqYW7U+FKnxN90D1DDrk7/01cTWt
 mFVgWfMO3YgtwHeNukHfhSNH/oOB6KrR7H0AeYRIB9IsqfO1l/XCSjxfsiYBm/MgDeQqLbyne5g
 4fG7CRrv7BVET+XoNbBA7V8BU+cOV73MTXF+HMUSQ3wffTBbOvyLT5Zkp7dO/uNVGvDpC0lqrJv
 Lpst1jvZThxXRE1n4WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXygFsr07R2xMD
 8SwhWU8eipsxHStZs6SjJu3KDIX2D89AsjIvsMvqCwdsFrbcnmh5WLGyPKbljG7cXdZ1zOqt0++
 jgelyrHnB3FccK17LMBb+jMiGmD1GRU=
X-Proofpoint-GUID: oWPGCFgT-lKOTAw5UEUU6KixrIQPD5cG
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b192fba cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=MpuDktjA_8r2J7jRwnMA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

Hi,

this patchset fixes a few AI findings in kprobes on s390. Mostly
recursion problems, except for the first one.

Changes in v2:
- add fixes tags to commits
- add Cc: stable
- change subject of "Ignore per events from user space" patch

Sven Schnelle (4):
  s390/kprobes: Ignore exceptions from user space
  s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
  s390/probes: Blacklist functions to avoid recursion
  s390/dis: Mark insn_length() __always_inline

 arch/s390/include/asm/dis.h     |  2 +-
 arch/s390/include/asm/kprobes.h |  7 +++----
 arch/s390/kernel/kprobes.c      |  3 +++
 arch/s390/lib/probes.c          | 21 +++++++++++++--------
 4 files changed, 20 insertions(+), 13 deletions(-)

-- 
2.53.0

