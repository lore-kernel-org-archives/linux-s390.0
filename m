Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882816;
	b=D7wEYAovX27fcv9jLfXJIIH4tEjI4EYoKZejSxEKbmaK54r5ngIHFxUr+zGE7yaySCfn
	 7bZzNZzHs843MprjIqf/6uRyjJSboaG+SkOgOr6QSqwN+hd8oGxJPpAJieX78BG7t2jnT
	 zy/WoqasCqgiq62LLtKYrWxuWNXx0MXcV3Y+3T8UPsuqqic2irq+s85hU+LNmVNJODf1w
	 /4m8qTEJE3HiHkm5OjQmcnfI62LGJh7kmthfkuTy6bE8kxWOXgPI8GXAb94HGuAOxxAf3
	 VlRNUp/P3CtByRNcC7ZVXmqugcDlwjDOIAvWJxr04h0s/Tp12sSm+vhjIysVqbi3YYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zZ8d1J+uRVJ6t7vjoxVuIRWwdgOCNRo/FDAPxPwEiso=;
	b=AK6ls4jVlvqCi+kn8LM86BV/7FM6Lw2a4FONTTvGvqaOiteMgZyqW6QqZbeyAK/D/neZ
	 TuN12wOwu24LxnbTgjQ/pjAVrcVSvyB9lzSGdFXBsxYskACNBPFysb74secQEzR5A/sAp
	 u0hJkVlf+/epclN2ed0zptkB+/lBs+vAHQ33EoQjK6LsHQ8vnHFUPjbbm5AIOEpTwaLrU
	 Q59Phn2PVzdKdVJmENqDYxWKhWGmW7bACNZ584V7e9jXRHgUQRADIYuytCTkwWqj0g8MG
	 lbjDg04DQIsSXKDBZ7R6Qu/UuO18E/uJ3od6RPIR6L1BtzvSk5KtRtnVWvQn+RHarOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IeV+RtJh;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D098D606A31A;
	Mon, 21 Dec 2026 19:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D098D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IeV+RtJh
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUHpM2096866;
	Mon, 21 Dec 2026 19:53:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=zZ8d1J+uRVJ6t7vjoxVuIRWwdgOCNRo/FDAPxPwEi
	so=; b=IeV+RtJhAEOBxxRcpMUv9Iva5KN2DRHSPsHKqUU8XMe3HTSNVoKIOrwAo
	K0NQ25YLJ/g4u7fNN0fmuVtcOr+L6WH4gof/wGkroxdB+fCXzoLn+EkxXl7lkHAs
	9MVMDeschKND1wLoWkvDAn7QWAraXZ/BssatIDhVarI4lG0Dg8qE/K8fVcRnNhVR
	r7Vf+wVK8RuXvmR9oIGt+/YgQSPX2v0IyT+ZMnNQd0oE2Y7Iqe/bCARPC2lzIQws
	3WuZU0UIRxa0QfjLF7xWqkRleAGN9xfzgUeUisbfLunFcPbBspNAvkVoSTsWV0Eu
	8yS88Z7YgAYSi9d9XzCnOkXnEuD4w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp52efu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnPdU2772346;
	Mon, 21 Dec 2026 19:53:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffwyje-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrWXJ66781690
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D68EA5805E;
	Mon, 21 Dec 2026 19:53:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E3B458052;
	Mon, 21 Dec 2026 19:53:31 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:31 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com
Subject: [PATCH v5 0/7] s390/vfio-ap: Fixes for queue reset and AQIC handling
Date: Mon, 21 Dec 2026 14:53:23 -0500
Message-ID: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXxQAVMDk8CYa5
 3QNjNsEBTZD8boeKb+RT9k7itrodEPxS5PNbKdnpmkWW3DUeIbgWS74fIEyPwUiaGgdnKKYCvv6
 PN9wSQOV09REss0H16MS0oeVoCcc/3c=
X-Proofpoint-GUID: 6BYEnG94WJ0HUYwcSC7raovis-uMhk3t
X-Proofpoint-ORIG-GUID: 6BYEnG94WJ0HUYwcSC7raovis-uMhk3t
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2983be cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=TNq65NexRq60ib-4VcEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXxYieozffIbNo
 gRJXxLtabrMtueaD4nSIztCzpbxatUrDle8vOxIdMZs/IuaCayyEMe/cAd3d2xBlz5wDUk6kDV0
 JzXYZbAMgyF63hrg5up686fxqoJet2xV2zWdAygl8ZvvyKbj1JlySBO1vEYYrYHbHrh0hI76vaO
 z7QUnbO+wlKDEZYtjVt0qWQl7ijThWD19qpj3sGngVWFTeKsXiOGVWoNzH0H7D3UgrHSUaUj3/c
 ENnFavAuVqQL7EsXUOHJQ+La4TAChygQn/3w8nfsdMeQ50km0OlF7ujzQW/f1tqE4nEbS3+jNge
 SZzwRdL7SA5WMUIc7IWSZuq83ByV2CSo7pZRB+WYh+oLLeVlu35+MnVb2oD4dsGQQdNt0NLr4uy
 sHCNsHmNNi3zAMCoBNOaSMfd80O+D/SHtTRkUEKQRdDvB3lEfgKSnM3SYkTSrHIhUTPVNGH1hVJ
 XKyKPe+TZY4gAlCQZKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045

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
v5:
- Patch 3: Fixed comment typo.
- Patch 4: vfio_ap_wait_for_irqclear handles RESET_IN_PROGRESS like BUSY to
  avoid prematurely freeing interrupt resources.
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

 drivers/s390/crypto/vfio_ap_ops.c     | 345 +++++++++++++++++++-------
 drivers/s390/crypto/vfio_ap_private.h |   6 +
 2 files changed, 265 insertions(+), 86 deletions(-)

-- 
2.56.1

