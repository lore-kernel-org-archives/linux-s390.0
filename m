Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862443;
	b=zoxx6z6aGpbidAMhcFTwxatR+LVdRXnfezW9DGqLru8peaX4exbPLLNhDPawKa8MC0ep
	 eZlVG5nf2R3YtrN5kSLzk1+cR3hc2+6ukgC4i+uvcDA+vDiTYSL6aQ/9bpSkprTlEJK5E
	 vlXOjE2gA1kI50L/wHJM8iIsos4jNMbIkwYwZb7Ov1lWDRt5k14sXIpwLLKDrIzjX97aW
	 b2Obk7cx5OW0h/+n1kpUx8i9kL+QIF3KmoTQ5CND64HZpd5IUE1rb5M5jbXF6Gh0Yrcee
	 42y5JiSflbhINcAt/IEoPV8dQA1IyKblDCQkdM48YsCz97//I+8Qs59scgGlwDgeIWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XPCShK554XIMXUgGg+yf9WQMvL6kLzesNTou8/Npa7M=;
	b=K0fPNKwdFWBYG9ZLipOVqAQ1Nk4+WndkBqAgYX7itsl/hjS5Zov+7rul0HHgUhlPVYil
	 mvjgt379cwYWpuAQ74sFVgFcb4pHYKHGS9IYXDpGz19ipKT6T1fc/I+/Pcod+ekCl7qA8
	 HlW+fMKyLO+3ghrHfakEDYHPUXwOHUqHz8pimnjmf1pCmpo1oDCc009/TOV+OtBpL57dX
	 OBqfNfKyxWwiyZjCrql3hVXfyJ5lpK2VkmzHpYkSv2AfY8krQ/zu4FXOhwZm60VmnIUGR
	 VQNM9kYalT2wbWwZaC2Ssbq7Whs9jMQiIgjPbEmbvbLlFvvTdoovI4trbVGtMCc2/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WFNtene+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E3C606A33B;
	Mon, 21 Dec 2026 14:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E3C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WFNtene+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUCuC4004812;
	Mon, 21 Dec 2026 14:14:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=XPCShK554XIMXUgGg+yf9WQMvL6kLzesNTou8/Npa
	7M=; b=WFNtene+FADI7X0TZxrTzezfWsYIXOvREXn+NaB0+8Ow9WPJcylVMjGQw
	/WbufffRJ+n62jQSPsvSvkGGnxF34UfF1DxfinmnBOu8fIFoL/bemNZ96323KNll
	iyZR+e6Eozf15JBSIqYL5z/FsMkCjMq+FwmyIah1l1RlWWeOYXh7lCUIQa/nU6Vg
	TpliP/oATyPlsThJOEIjz+YTVGkQiHaYA2tgYRDhVuWrkaNCikE354zLTCx5SHCg
	meLbhADBLEXRGGOurdeG0/JcnG42ziqR2tTZ5TttgniMDY0sm/4eK+tnSM20+r5Q
	GmbLLbdolSEke5Un6ESRf4r/K4H4w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm1316-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:01 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGOa2602257;
	Mon, 21 Dec 2026 14:14:01 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvd6my-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:01 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEDxse27918972
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:13:59 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6552458052;
	Mon, 21 Dec 2026 14:13:59 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A29805806A;
	Mon, 21 Dec 2026 14:13:58 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:13:58 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com
Subject: [PATCH v4 0/7] s390/vfio-ap: Fixes for queue reset and AQIC handling
Date: Mon, 21 Dec 2026 09:13:51 -0500
Message-ID: <20261221141358.48320-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6P0erKfJw1y1
 wVHyoO55CRuyMkpYlzyRduLEp7laQbY+AamgquS427CkKLbeGZ9LIeDk1reP5nv9XIhDDpKnNpR
 2PZpeYO9vRD9pSJzFGAQ75BCBBJUZ2+BZezJDmSU90/2T2j1wdG9QHvtN9PSl+3CQ7imIl5V/QI
 LuWa9cucfhWjD9CMNSTSpULyyNpk0xjzyAFL+O+Efi0Me64Rw85B2N4k4jPlr9rU+HCtrK+khOs
 R7ecWFRpbDhlvLTDxSD/3fi9wgyKj1Xf2VxeaWQ/rchq3prfudL7uw4Ul/sWevZ2YP/aRf/ftuo
 KqiIBxyJ1JMCdvUXQdCsgf4x4kvZjBVQUO5fZ943BuaDxlcrAbmC78l2Ty/QKKPmtoKQ3gvp3lc
 S3wj70s6vlFb58qQKYpAsSSvOguK+g8vXM6W6sAdAOf8CNNC8On/sxRcswwrzqZfPB9vzo629zg
 OfGjX/wlJzKuacyg4Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX36/W7kC4dmry
 QLAoh2518VVtMSftBz2GadHXEOwSClp1gMPzVn2DRoSJVNG416rzvwGlwA0PVRpHLAmsrGlPTWH
 hYZ7/QdRi8RtT4LAbeajXSA5y/mb1b8=
X-Proofpoint-GUID: mmv11rNf2eNRa7qGvevMk7yJaZLc10LF
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b29342a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=TNq65NexRq60ib-4VcEA:9
X-Proofpoint-ORIG-GUID: mmv11rNf2eNRa7qGvevMk7yJaZLc10LF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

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
v4:
- Patch 3: zapq call in apq_reset_check was missing proper rc checking.
  vfio_ap_mdev_reset_queue had the right code, so move it to helper function and
  call from both places.
- Patch 4:
    - Minor fixups to refit around patch 3 changes.
    - Fence queues that leak a NIB page so a guest cannot repeat the leak and
      exhaust host memory.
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

 drivers/s390/crypto/vfio_ap_ops.c     | 343 +++++++++++++++++++-------
 drivers/s390/crypto/vfio_ap_private.h |   6 +
 2 files changed, 264 insertions(+), 85 deletions(-)

-- 
2.56.1

