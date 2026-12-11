Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014399;
	b=cpSY3v8Htqxy7JC2VvXA+RXqzCpIUVwxwHLfXt4XLpgsHD2VyC6A34iGLdnd0+rBia8B
	 6jic/d89z41lq0jhjRBB1NeaMMZh45nPEjJNLDWEm2LEwztp0ZrKannU6NcmNTcZNxyXH
	 djtxakTQquuT4F6ogpQBpFRRw2XpDgo3GBDKrEq7hgKIDrNUskn9KovLyqqu6h9AKYo83
	 vQVwHXDxIoHN27oEpJtUhOkV5SRISgTgIAdzdGmRYbp7Y13CPxNjaWx/FdLUxScXwZjUi
	 VPlFlb6dXJydiO7knmF5naehrQAIABcj+vBXdJE/f2aLhgkYmrUKEjMq4lK85D1IQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xfvvftvbPOWRYd35mClc/2VyRmkKjyfYlDfyaL6TY6I=;
	b=sx2f16NG0NjEqZDlvVG/2BM1OIARBm+1cbqNV8wk5O0L1/cWSKQk4VZZb0bIRQKNCiXw
	 0JYAbCnc0lJlHuqBIZ8ahcPSTqRjcGHp/lOVckU/TxNpMhwt4VJfQhNnI7VWTOtM6x5zR
	 6P5K1mOAuioUSMgKod9ytHVCgZjQliXlgaR3iwtzyEpxun0pjGhLYx2+EuwH7Z0Vbzr6P
	 wjepNG+NJNT8s1lYSPeoQnCGEr51WQBfR+Gt6LXNGQadkXtzfDxmJR/UnxXN/7DBwMSGM
	 4FOOJXPdtVOrbyl3E41CGJDRiQmuQ0Vc9HyBrzcNylnCntOwfNz1A+jzOdf3X1PPjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dCjJvhjU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA7F606A31D;
	Fri, 11 Dec 2026 18:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dCjJvhjU
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0FG71909096;
	Fri, 11 Dec 2026 18:39:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=xfvvftvbPOWRYd35mClc/2VyRmkKjyfYlDfyaL6TY
	6I=; b=dCjJvhjUHppsDTk7qT7SOQKaawXM90bJe/lc5BscSJcJoWnj2KoEaKAC/
	ybFe2m56WTolWTmS8W0XqbZuqjsvyDUl1/UxO6NyMZauElBhpIrY/CxG4QZ/m2ul
	NbQ7iOHpZJnbvBR7OdA6Sa6bNGp3uVf0gGwHAblV3gBO0u05npVHUwBXjvcVX2Z3
	tnq37FE4jPlEKaAXtCOeDZMb4qze/5O38+qoZiexfSgKGKUuHsQbaWi6OxotwyLB
	Uc5Rn8JsHmIy/pSJpXnnCMv072K+YMuZhgbyl9Il+03mB58VufFes68OeCZTNxMV
	40Y5jS1IEmqgCrtjWPApPYqLJ+xow==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uved7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Fdp062366;
	Fri, 11 Dec 2026 18:39:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6m0g3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIduTH61997510
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:39:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F88D5805A;
	Fri, 11 Dec 2026 18:39:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 59A8E58062;
	Fri, 11 Dec 2026 18:39:55 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:55 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com
Subject: [PATCH v3 0/7] s390/vfio-ap: Fixes for queue reset and AQIC handling
Date: Fri, 11 Dec 2026 13:39:47 -0500
Message-ID: <20261211183954.526982-1-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX7w8vVh7Jj8zx
 PQndEB5SOCk4siQhRYViHUSWgaaX3BTWUuiPawRtaVf3eHfSNu14QFEwaC2tFWT+UoXsTUCsffU
 u9fD/ltG0l+/Fr0wZLUNKzijUoUN12wND0S+3hHDKLct9d46+sd9K1minS9MCGkaTAps83ZU2NJ
 4BbvY0p9W4JU2n5wQktWP+7e9pSjjwtMzdTWcqpQB1O83vkWLF7VJ+l+dn/KNA95MxY08jC4Gwz
 cul828/ArjRLO1FJkxferI3qZlRYeVpu7+NQVGhkWVK933BxoeWN048dutu5K1+mvaCAKuLwWDL
 Xbekmd5rcBIrFrGefRmH28WEu4diSPmogEPfaP3DTat4JZocl6FPkExUh9BalOL/VoZ5hnIrmQ8
 r5/dOlGpVjwp9Y+NzvQqK+fh1/8MEAby2P2hq+iJuO0a+U7iF/df1yC51DoNexC3/JAiTyE19D7
 14jNpfpUY4NyIyopm+A==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c437e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=TNq65NexRq60ib-4VcEA:9
X-Proofpoint-GUID: rHwzQDDbq7Ug931gqyMkx8AM69AVqmVZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX5CpzaYgLxopN
 zcrpoOZCZy5/AJ+OGeeWD4Nof1bPB3NvO0RatArAu205Ye198CF+bKaOFNou6++DdOtgoItXjaC
 YE66N8jWB/O/RNajc4UMSqNTJj06ycI=
X-Proofpoint-ORIG-GUID: rHwzQDDbq7Ug931gqyMkx8AM69AVqmVZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

This is a bugfix series to address problems found during ai lead code review.
Its focus is primarily reset & data security related.

Summary of patches:
- Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
  through to guests so we don't risk leaking sensitive leftover data.
- Patch 2: Re-filter queues when a guest is attached to avoid passing unreset
  queues.
- Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
  infinite hangs if resets fail to complete (rare or impossible).
- Patch 4: Hold a private page reference on unconfirmed resets to satisfy
  VFIO DMA unmapping while preventing page reuse/corruption by hardware.
- Patch 5: Reject guest requests to mess with interrupts for queues the guest
  does not own.
- Patch 6: Clear dangling matrix_mdev references and clean up AQIC resources
  for filtered queues during adapter/domain unassignment.
- Patch 7: Fix resource handling and state tracking for rejected or
  non-NORMAL AQIC enable requests.

Changelog:
v3:
- Patch 2: Changed Fixes tags to be more accurate
- Patch 3: Refactored apq_reset_check() loop order:
    - Check for successful reset completion immediately after TAPQ.
    - Check for timeout before re-issuing a ZAPQ on -EAGAIN or deferred resets.
- Patch 4:
    - Fixed missing parameter to vfio_ap_irq_disable() in
      vfio_ap_irq_enable
    - vfio_ap_irq_disable() updated to leak nib on unconfirmed reset, this
      needed vfio_ap_wait_for_irqclear() to return status.
    - A new Fixes tag added to cover new work
v2:
- Added two new patches. #2, #5
- Patch 1: Changed Fixes tags to be more accurate
- Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated path to avoid
  potential adversarial guest from causing host memory leaks


Jason J. Herne (7):
  s390/vfio-ap: Prevent passing unreset queues
  s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
  s390/vfio-ap: bound the wait for queue reset verification
  s390/vfio-ap: Hold a private NIB page reference when a reset is
    unconfirmed
  s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
    APCB
  s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
  s390/vfio-ap: Fix resource handling for rejected AQIC enable requests

 drivers/s390/crypto/vfio_ap_ops.c     | 268 ++++++++++++++++++++------
 drivers/s390/crypto/vfio_ap_private.h |   2 +
 2 files changed, 206 insertions(+), 64 deletions(-)

-- 
2.43.0

