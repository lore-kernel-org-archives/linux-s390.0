Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726156;
	b=uHG74QxTBGUvu2MI8XKf/yb45cODaoh3+1LDf8+5FuD3M19I0sHkwjfjdmOAINoiPm3Y
	 sBBc+F6NOtMYOB2LWN6l+nizObp5pv1EcDKpKJrndLCosRoGchRWrVpWG3hVXG4kbmXPM
	 Sf10q+hOO91kfriXELoS/GsSatNwSTdN84Gkt149X/Mf+qXpqxtp8b4g5y9unCUK8Gxr3
	 n0xCjkS5zkO+RQoZTpEV+rl2F61nphjJ0pfsaIbg1S7UMvY30z0mHnW9BIUSf/EEuDO/I
	 gWgKvlKmsIKoCRuYoUxDtgdJSxnLjpnN714W+pTRVfj6KHnoHt66tk8nHoseDfzCVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vRblBL1zOaXg5mYYYoAkviOjdFAxIg6ObKTFLLrYy0M=;
	b=Rc4oD3wuhLvsZwu0phhReq4YpOmmjKnSb4lcJlsoIVUyAlNvuks/JFj4/4xYWISA2HRP
	 kEO7j36cx0IKVRc1alnNmtp6jKLvY44vpIaP/f6dmSLPRDgszkZTpz+lAjFYPVL6ejNSc
	 ikxvhnXmLcaRgSPfwFbIrK2j3xU8B6gGhiEvL1pVwrkDVFknnHhaqs+7CYAVozwElvMIL
	 cwtui5kET9ZBrWALLSCoC7cTu45AsKJdsDKh37o43uONoxnpoEwvFXgj7btBe3KKGDsM4
	 Bj7PixUjWjv0AUwS9uXNW0RgPPa8ZuOWrVFNh3XAfCPZJzcDTcrWnG9JI+LggkjgT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZOIbfb5T;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B430606A31D;
	Tue,  8 Dec 2026 10:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B430606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZOIbfb5T
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUqNm1749617;
	Tue, 8 Dec 2026 10:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=vRblBL1zOaXg5mYYYoAkviOjdFAxIg6ObKTFLLrYy
	0M=; b=ZOIbfb5TuqszvH4UNGKCm5hrnvasPXk9NtM7EClKwT45cYTrFEPTYmlHV
	1d3CqepoBQySUSdvlWnnOMT2BZ35n/UL9MoOnB4+REVryjFWazy8q081selk5HNU
	jRl5vAaMWpTgXFrjvAq/kKTDwC6BOtKb1JH5nPcD5aIUd4Vgw0hc54/iqYTTq0V6
	nGijt8kCT2FriuPY/rv7pAQnCQGavMb94CqODaveggYr2dPup/xLc0/22S8b6G/L
	ENRDSmAXX7I9o98WncBkDlNK8V+4032FluPztsft2el+To1cZgz0OUnsQdkDcFzj
	n3Dp44vjvTHS2YaeR79ix1RQCZxKw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jt09-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88fNCv4102899;
	Tue, 8 Dec 2026 10:35:53 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9x7e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:53 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZq3x31130196
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:52 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3726858063;
	Tue,  8 Dec 2026 10:35:52 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E67A5806D;
	Tue,  8 Dec 2026 10:35:51 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:51 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com
Subject: [PATCH v2 0/7] s390/vfio-ap: Fixes for queue reset and AQIC handling
Date: Tue,  8 Dec 2026 05:35:43 -0500
Message-ID: <20261208103550.408508-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4IHOTT4kBH9H
 rw5FTPraBJ+IjPubkml9TCf820g3oSO4JXXtxIAOXbfXSvXuv6fDXe8d2mZngD0l+ntefEW9aK5
 80UpV83giTExl4BwegmoJihBGqGP5rNAIhiFmKL2rgNnaX+pvY5LoDJFINvngjbhg5oIK1Op4Xl
 XcIeaUSilJ/lc66JmKjEvVO34rQTIkpCz3IgLVftt5Mb0IVgV+vTnE2Bg/Q+85wyDTPQ6NA+uv4
 OfMn+qQUP4odyH9l3DBrh34bWi8bSW78ty0CNh98KNyvJMI8KTIPoG7nX29VkXG4WbW3l6p+Tx8
 60IuvuaGlMvEdJus4uPcUn9wt5/hv5AIGkDOLIVKox0i5YmYgobvdtKZ4FwgruasV32aPn82Ok8
 KpOEMFf1xhy3dA9MQikmVsGotnePJLqJ+vb4p4LOOegaiDUMKdQkyHNyWigC7BeMr6I6skOHA6J
 uMH3MA+PoPhQqw0eqcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzvedkF0ei9Ge
 uhFiwf3F3NyLTU8cQONeiMztlua6KBbvItjn1bRrdZ8skpBlpIWF93Miyc4VuttbBG49b7oixve
 6dYwb/ToY7BzufVTAMVPfK1idVczqFk=
X-Proofpoint-GUID: uiVXMrSGtODCR31lqKpkKqwufDqFXqxT
X-Proofpoint-ORIG-GUID: uiVXMrSGtODCR31lqKpkKqwufDqFXqxT
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17dd8a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=EbGZmHyAYc_rodVOdSQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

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
v2:
- Added two new patches. #2, #5
- Patch 1: Changed Fixes tags to be more accurate
- Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated path to avoid
  potential adversarial guest from causing host memory leaks.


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

 drivers/s390/crypto/vfio_ap_ops.c     | 176 ++++++++++++++++++++++----
 drivers/s390/crypto/vfio_ap_private.h |   2 +
 2 files changed, 151 insertions(+), 27 deletions(-)

-- 
2.56.1

