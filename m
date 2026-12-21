Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875995;
	b=PhjJ47Cx3BBhi59OfxoXeg28s0a0VzO7CskVApvMx7WkZCH2Yis3VIH4Gvv/8S6UrJXt
	 Z12f758kRhY9lEB//rxcsUkzqrzeGSObSwt2c0DV8TgJAAAlXC4i8UY6Dckk5NQb/GZmO
	 vgdTPrZY75S/BRiMxl/dW8oZHd4gxn32RtvAtP+casxqAdAvUzPykaLTGEQ8Q3qsAboA1
	 4HGwrQ+sL64+RLce6fMA9fsVuRYJivj/5YjpEHzPsvCfGCBUHOQNfeA4IYRhVmWsqvzLJ
	 5An4nZ2L45KwmYy+jMZHNNO9mOTB9lxd97FrN3IKaR44HNoy3dA6zwBurTq4YJ0eLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rHBIP+upx0sYJw4XkT/GUaH5hxX2K0H5EAS1VhOa4xo=;
	b=oUJJUznj7J2t0LvspR4suTWjRgIC5l4O3EcEMEBXl8922iZJTbIk3H3bxP4xkolEdJUy
	 Dhk1pY2/6WiLY+3XTAg1gEa/uanmhJ/QJghibvIwerda6sqMhy+5vfvJVd8wMcO32oUXe
	 UsvvbC5fiUIuPLljhRebbfrqD3BU4XJS2uovjwGU/8vC1sPhaPS68L6jFdGx+yNtz+Kwd
	 eOh3rkFeES/Wb6u1d8sgy13gNVVwbOaNeKAYPD+nUDjZo1vQUBbsYeC9zLRJ7KaMf8q26
	 4z5VXlxE34tnZA7BSh5d6uROcQ6vUeVWFiCVrvI11KFsXKBxPUaEzYiizknZNof07OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VsPbbUu6;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D8606DA4C
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162D8606DA4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VsPbbUu6
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUG7L1980793
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=rHBIP+upx0sYJw4XkT/GUaH5hxX2K0H5EAS1VhOa4
	xo=; b=VsPbbUu6QnZObv694vU8kHBd6O7xIjoU88MFezTF2TV9je0UjBgPrU7qG
	2LjGtxjYWph9mC7QIydEG5YiBwKz/Eh+oqrXmPw2xRcqy7yVS4jXhLQwCRHYCzWs
	GJoqw+R4GddOxsHuch/KtBZo6uEXEpRux1T1rwjq3C5RrukPfiLWp+5x/KTe4/Sw
	tT9o5sBfPdHel/KIyOh0kWYK7CGJDTa+MBMRkg2Bftbv1+VRpQbmbz1Dw3zvHNHn
	RC9gG8xLSvlrpD6eJqI1XEutkVIhtbLF035QeVadDs6mGAz5WVWy1iLRC0QcWdBh
	ke5/VbVw1TMPziutQaZrglRXlITPw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk9wm7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:53 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYSmH3490549
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:53 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pwy2c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHxp3Q24445626
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:59:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C63E55805A;
	Mon, 21 Dec 2026 17:59:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B07E958054;
	Mon, 21 Dec 2026 17:59:50 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.247.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:59:50 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v1 0/4] s390 PCI error recovery fixes
Date: Mon, 21 Dec 2026 09:59:44 -0800
Message-ID: <20261221175948.925-1-alifm@linux.ibm.com>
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
X-Proofpoint-GUID: hx_wil6uArWkcUZJ7qbScbotaWHJDQxs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8z3SINtqhdob
 krBQI3jWu297sSkjqXX7hNWT2NhV76/ExP0Wz8rManaHHXUTrUcJcjy9DbRIv+Xk7JqEv1Fo30m
 +IvgZEu0cAcwKzcp1lshL4AVb40SeBY=
X-Proofpoint-ORIG-GUID: hx_wil6uArWkcUZJ7qbScbotaWHJDQxs
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b296919 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=cZUtuNvKq7oYUXbv4kIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX03MLG8FdhrgN
 YGMubNfI/4+UAIPnG+omP1h1wkS7IYW9/juSTwdHsnPAeLnWtxVBi/Fj8bA9ezz+nCG4rjobfMy
 2WuUeGXdoJWokN0HP362YYbugv7OeNbljFNH34rbD2sdyVpBOU+QYcRFb8HqCg5R8FdnlAgBKAV
 GMQeI8FNwO5YUQxCwCxkTxnhRA4h7HJspOShc5wIGNIm/ASNDEZUpIY+P0zu2Ld3qbeXwpMVrcN
 4ju29nJ7802/rKQKxYO0IT1cKClKuyIzf0qCzEmOKHv44ihf6pWHq2HrujKylaBiOWAk4vf4FNY
 F1kZeB0Kephp9XG2b+nYpezLdLHBGFe9jU1Ofvy5esMWXE4pkiE391oCAJXJFyb3s5YHAFJmLOQ
 +065ONMOc8UnvpRKQmVJCmzyokV0uxXu2JOZjk/rZ7Z2KIRv0xAKo4YiKhxDLRimsajaBZXlKEH
 kNXrb4ndPnKCuXua6vw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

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


Benjamin Block (1):
  s390/pci: Remove zpci_report_error() as it is unused

Farhan Ali (3):
  s390/pci: Set PCI device state to normal on hot reset
  s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses
  s390/pci: Report zPCI status without holding device and state locks

 arch/s390/include/asm/pci.h        | 10 ++++--
 arch/s390/kvm/s390/pci.c           |  6 ++--
 arch/s390/pci/pci.c                | 50 ++++++++++++++----------------
 arch/s390/pci/pci_clp.c            |  4 +--
 arch/s390/pci/pci_event.c          | 19 +++++++-----
 arch/s390/pci/pci_insn.c           |  2 +-
 arch/s390/pci/pci_irq.c            |  8 ++---
 arch/s390/pci/pci_report.c         | 38 ++++++++++++++---------
 arch/s390/pci/pci_report.h         |  4 ++-
 arch/s390/pci/pci_sysfs.c          | 11 +++++--
 drivers/iommu/s390-iommu.c         |  6 ++--
 drivers/pci/hotplug/s390_pci_hpc.c |  2 +-
 drivers/s390/net/ism.h             |  6 ++--
 drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
 14 files changed, 97 insertions(+), 71 deletions(-)

-- 
2.43.0

