Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830011;
	b=h1lEdKGa/1t2VvkH7nhDPvdEu2Jm9m8ZEty9Nrv2qFYk+jldOCjF1VLRLSx3mRgt16oW
	 1VhE2l7bUDZMd5uO4NLsQQwTax+PFaQLvpmREtzjltp0C3zf02JxknHQz78rQESsN0VDF
	 wAEQWvGnk2HZ2MqpLNcuq7UixOdmoiVbFT8oJJAu4j/yQOE8DByul4P4umzCkh0wtg5+P
	 mxrhzUG2QxoslGWu135n3YKvzwUdnwJtzLKH8QMBlKUpUhqt45fuuOQkDx6R2lqg5KeK3
	 etPUeXrrLeIK21Pq5KiXKKh6GA3x4gHTt0Uxmqn1yOJy3UdJVDOuOS4cftgI+bQotjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fEi384ui3meqMZ2XsC43JsTEqW7tpJSJAijMXG2G6qs=;
	b=Y8SIPvb3OIOIb51CKEsRjRrjBnqY2HuWLfOAr/tRLG0+rgrobhdUWPEpaAnQqaH93X2u
	 jWtoy8CH9CmwtCiPjyAIw6BGhydxQWciax1ZmqrLqK9Gx1JMsbc5y3jGYMs0PCRIu/Ck+
	 HbjN/juPR6qTsGJzZlYt5E0OKc4TH8h+kMTiiXtTIWCon78ea51Zdr7BTfxbUxLFTW0SX
	 nmv4nvWHH94hVNHxxoETz8UulS+6LU3oUidzWIgZ44T6LVyd1XEQEvbS2/V8/AAkchobE
	 d4iTc/1oBqQTa0BIb+Rki4h4SCz3kdMAonDtYqQ/W9knokLFGgjDtHuJjfkdAFzUM4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hz7OkLmV;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80CF606A334
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hz7OkLmV
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUUUD3495272
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=fEi384ui3meqMZ2XsC43JsTEqW7tpJSJAijMXG2G6
	qs=; b=hz7OkLmVstCSWMhlIystScPte8ohLasLfQ1oj3HvKIgf2thQcA/0sezYQ
	igRKxaLyZ6Sj9RolkwIx6AcJv2E64hrwNOJ0Pa+AX3is7Rt2alVPgvcErpvDd2nl
	9Y03NBxPNX2klFepBUWmC7j2DnSNADi9gQrpg1NnhLvEyFtx4gnNqEVtsfmIYfDB
	eDKuX1POit2NIC09p07lNXVR7/+hHIzLDa5EEh+h9p5JuoA6x8EBHP1eQOIC0hHf
	AYO4H2w650o3/siHn7EqO0I1GS/l+Bl56qPUa2eeiLUd3EMrxehiUGPoD0eyIHO0
	4+pYo2tiWLfSI/amvRYFzoFYVS+Rw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgssx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FPdYB657084
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 15:26:47 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69w3x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 15:26:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FPqba25100866
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:25:53 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E0FD55803F;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B411958056;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 15:26:45 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 78960160EEA; Wed, 09 Dec 2026 16:26:44 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v3 0/4] s390: Few kprobes fixes
Date: Wed,  9 Dec 2026 16:25:40 +0100
Message-ID: <20261209152544.2118975-1-svens@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: wygEQ4yB0BNuQCfx98LOeEmiDXeIaZAi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX0tVbcLHU1bs5
 x2+a2jWJ0pqfM5lYdIVsLb6nGJd5g9oCmCSm41dsVr8UhxjT9p8Fe1hwDEySndmnvORo0qYBW6X
 HS4QVthXMxE57o5kpCh5kNIp8P+8etOOlZ3ZmJRh6XRtsJA23vGPdZ6QmBBuOmhrQZZFeLkq3ww
 M9hLj5AnHUYaqcPu717wdtjH2WVAYHb8W+45bDJNlcB/jmFZ8sDMj6a4Ie3yDurHqVUFYUrxs6P
 0a0LRepTTpGnAG/4E+8M/jkgvjEakEZEkdg8papU82CETqND0R8WDU9sqvYLcALmrvkVshbPF7T
 DQCLzz4TFd2iYzIyCTPzfrNkMAnygLNw40CdYLs6FbidMzzFhwPIrCY4E52qSBtDCY9ZynpSsJw
 jkhqtoqlrEP7Wgl4AuUrQ2mv7v1HoZEkrpMhmcKLMXeTgt8W/F33CwWQHJuVTfnLLWPZ5vUfBBV
 PIeDDPzezfvjWZaTy0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX9F0WuRtMLoCw
 c+tJlNIQiTfPW1IEaD6RBALFTkD5FZPy9QHg0V8J0jxKXQxvwMr1uYhRIaQFZotGrkiKwreusNi
 MIK7ehiqgYoFDjMYpM0eOW1Ljr/SWMk=
X-Proofpoint-GUID: wygEQ4yB0BNuQCfx98LOeEmiDXeIaZAi
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b197337 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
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
 definitions=main-2612090056

Hi,

this patchset fixes a few AI findings in kprobes on s390. Mostly
recursion problems, except for the first one.

Changes in v3:
- add Acked-by/Reviewed-by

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

