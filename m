Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049725;
	b=Z8ClhuMHMGUYuAljEYfPmjWxQE5ZEekSM1pIlb4Jer9VbeI3oXkH/bPvyabU1PF9akR+
	 FYIp8JpK2kwVgJPVouwb8HAxmrawOGptvYLRyUWtt1U+QPQZzjMETi3q/CNWVKYMmoa4y
	 pb0rtt/UIQIw0J3x5hN+45NUXPTT2vcIdSXHxTlTyaW/MYE9UJ8MOVN4U40C7YqB7tilL
	 A9Zla3Wmuz84FgZrBk+f/ACd171bD6e20YDBVAI5RDWqn00L53bD4YGz9SRkS08ZPEtpG
	 IJk6UkjlBZ6YwtQKJjgHgJduMxdk+KeUdcUoJAcftyYUYNABOKqIH7U3NR0X99NRQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ieRHT8j8GEOfNHO7JW6WMnNFV5IPnjDGoggHYLheUAc=;
	b=CR/7DCX2gP1R378auB+J1hwDkw7zQd1NGOQrjmug1zsvzYYgqjjz+Mg1dO3U28GNJ+1S
	 r4vqe4AOb3NX/ie/PkAIRpYE8uVQncWaH4IpWfbkz0No5ROCMi9jN8bT1ykqSfnF6Kw7B
	 XSEinKaWsHm9MMo36szcfA4cXTQx5/N3nbbE98fYK2gC1o5ylgn9aTbYbmdOV+Tujn0Wf
	 yZ18XDjqbINt7my08jQMqkL0VW2Y5z5iQnwKKQj+uRmV+TEOfJ3MKu2BIjGzPTBsWvq8o
	 NLtNtdH/aTOSKWV65rbPZzSRMWCIMFrv4Wb4avHCi/UMKlrtfVVwae/mJlX78H+O9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r9zarEY5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FE5606A334
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FE5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r9zarEY5
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0Hiw3978527
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=ieRHT8j8GEOfNHO7JW6WMnNFV5IPnjDGoggHYLheU
	Ac=; b=r9zarEY5YPKdl5wWOyneVDKi4ZgwyOkaOPphq1DVjmCEpSZfvu0UO952c
	SjUp3hVJbPB8FpIryERgTfS6GmX/6txFOq9URfb/VPfkbyF6BCJ+vTntDxMBUsVm
	Trn9IWHSCN65JCe3f/fBPAQ1vmmFw1EgY/ssql1wV9y0hFEdLXeIsKWx1cVtgqFv
	nPBDKTYwKYX7uoGgvz3poY87xMhgbCXjelneq0UWdsdbvxaoBnHXT8j8oI00hgD/
	ji5q+LPeUEMFbWFrW2WIQfvCh3iSI4ty86tkai8UlM+L1Axiotx+ZboK5kgVohA2
	/dAxpJ1ubU+vMh6zaR6kK+6xLbUqQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkk3yu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpGdB2490572
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:22 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g3y3w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNIFLjh31589054
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 18:15:21 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C39358062;
	Wed, 23 Dec 2026 18:15:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E70D45805E;
	Wed, 23 Dec 2026 18:15:20 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.250.97])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 18:15:20 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v2 0/4] s390 PCI error recovery fixes
Date: Wed, 23 Dec 2026 10:15:16 -0800
Message-ID: <20261223181520.839-1-alifm@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: 6l3upTuzxm1swWAHCgwZ1OS7qqcPxkMO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX09p7z1dlhiEO
 22nn0duhRqDTaX2jVKbnZek5HHJnpyvwumQy80tIFKnHU/oAkMY4a628WOhe/r+sUa2Bey0LuHy
 ChW9xZsr1e9GYli85IDaHFGl5GuPKTU=
X-Proofpoint-ORIG-GUID: 6l3upTuzxm1swWAHCgwZ1OS7qqcPxkMO
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2c0fbb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=cZUtuNvKq7oYUXbv4kIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX0Ni+N0B04KsH
 w2gqZrYtk+bgXadxHofhvzkpPr6C++Hde0h5H/yBzM2yy2U6nEHbAS/WIlUEOoSij7re48i4+Os
 85Yq/x/c/j/gAwDCMHczlJ+mpmXAMWRhOS8rRoIHmu2HYrK5QDpSKxyqADBVbjLq+ID/Mgy0Yr/
 8zi5fQodtdUtUjDhNac6U5WE7bZqkoBNYEmjfEQG8NoB/uIZ3r3IKF+aEvNXUGJdohLbqONo5p8
 K5sm5buRBIOsiqshNc4csT46pHWpzh3Rgdjs5gZCB91uDY+t6zTdspwo+d5USea160FqctvMcRC
 yvavqPQBCHWAGTXxJEn6R287CSF0QqpAM76/1XGXC4M3sT94KXdhDl38lyWLnnlkqc2j/zQEJSv
 rTN9/lrsC48shbhDtbKrhXA7DQsoelHfrFiSX/LQ2+CUYoQDotrdCLphneJudAVjvxg7kDzKylM
 ZwH2UTujvDc9A/kpPyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069

Hi,

I found some issues testing vfio-pci error recovery on the most recent
kernel (7.4-rc1). 

Patch 1 removes an unused function.

Patch 2 fixes a bug that was exposed by commit 
2e2f69fc8ae2 ("PCI/MSI: Skip MSI/MSI-X programming while the channel is
offline").

Patch 3 Implements Niklas's suggestion of using READ_ONCE/WRITE_ONCE
macros to access the function handle.

Patch 4 is not strictly a fix, but it attempts to improve on the 
locking behavior when reporting an SCLP event during error recovery.

Thanks
Farhan

ChangeLog
---------
v1 -> v2
   - Address Sashiko feedback on setting pci_channel_io_normal from 
   pci_channel_io_perm_failure (patch 2).
   - Fix git bisectability issue found by Sashiko (patch 3).
   - Fix the missed plain loads to using zdev_fh() (patch 3).
   - Add Niklas's r-bs.

Benjamin Block (1):
  s390/pci: Remove zpci_report_error() as it is unused

Farhan Ali (3):
  s390/pci: Restore device I/O state to normal after slot reset
  s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses
  s390/pci: Report zPCI status without holding device and state locks

 arch/s390/include/asm/pci.h        | 10 +++++--
 arch/s390/kvm/s390/pci.c           |  6 ++--
 arch/s390/pci/pci.c                | 47 ++++++++++++------------------
 arch/s390/pci/pci_clp.c            |  4 +--
 arch/s390/pci/pci_event.c          | 18 ++++++++----
 arch/s390/pci/pci_insn.c           |  2 +-
 arch/s390/pci/pci_irq.c            |  8 ++---
 arch/s390/pci/pci_report.c         | 35 +++++++++++++++-------
 arch/s390/pci/pci_report.h         |  4 ++-
 arch/s390/pci/pci_sysfs.c          | 11 +++++--
 drivers/iommu/s390-iommu.c         |  6 ++--
 drivers/pci/hotplug/s390_pci_hpc.c | 10 ++++++-
 drivers/s390/net/ism.h             |  6 ++--
 drivers/vfio/pci/ism/main.c        |  4 +--
 drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
 15 files changed, 102 insertions(+), 71 deletions(-)

-- 
2.43.0

