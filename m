Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395645;
	b=GQgDnRfI9dI1en32ZfgBut09f8h3pdS4P4CmrbLaVPUYKGHwLsCWqTlqjNH9VYiQN/Qm
	 y9vTinVKRZsYDjzfkg313turuQNRirJKyMGID/EBEyVEoDL5f5OKaQFDYYv5dd1tbQfnX
	 pzcmPQ+qusIljOQyAP/CeW7oQokvVEbXFNzqAkkMSJ85MWWufsS4QyBfQs6EuqRzs9QmS
	 5B6fsSpjw36PB20qOwsHylWYMplEP89ZjgQ+9egbBwqnb/ZH/aM85x8x32LAA/rb9iqI/
	 1G/hinM/P48mphPhfvdbO+mKwxexV6mc/MRrv99kaHw1KxA48cP1U3/xzQS37FuNEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R4XOyh2ib6R9AJInXS4Xg5qNrTog+tuWZKi+xpvi2Ug=;
	b=KU46aqSJVOWH/tIzdeG/IHoEP/FFnmTR+xApg0DigxmPj29egtx4g25NhqRmfdsCglUq
	 dTWIBTlNxhaHA6nqibCXIPgx+3TnvcNQOimtvpjK9vcpl/BjNZs8ISVDzGbX7AibGUeZf
	 llHzbb8xeRCbkhQom6/uHjDC0+Ii1ruSdXEkIZc14PdvXbyhAUeISKVCGRGyZufbHAdWJ
	 UyWwrN0auObt1zHIhtfpO3j9Y8jo90FYpn0gkpHLz5YVm0+f/aJYRqIqOLTGUOjXXiA7N
	 5dvqHo092vvfu0GCKOiWk95VZHOzqmoz7fyXwh3xBXyuJhPxt/nLTu2QAoxH983dtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XgjoxP6r;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172B7606A32C;
	Fri,  4 Dec 2026 14:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XgjoxP6r
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EZ1SA2385946;
	Fri, 4 Dec 2026 14:47:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=R4XOyh2ib6R9AJInXS4Xg5qNrTog+tuWZKi+xpvi2
	Ug=; b=XgjoxP6r81LUpDdxcrmghdUY5sRIO2jf5pvBRicQ3vO0rxRZD0ix47rAf
	8UbNj7eXSYw0bCkvM7xfEC3K6IMLJDnWljoaQk3QX2OlSt3kRdLuhyx3fNqJuEv+
	+3fhekBS3lrXZ6JVFWVpzYrPgy2wx0WhZ5Af+xMCt1vGWAYNJM9EplDV8UUEeWbt
	EYrQDiXZypcIr9/IghNoW7l0m+JdVCvwYKX4Yabi9VbCeX5RVF939MjygtZ7Nq8h
	FDRRqNXfslmY19MfOE2r5kjlG4PeN5uHeA/p6KP3UBVTBEVveaDjOidg0Cn+smAN
	ZyAMdfKDfI32sjBufBXvrhQNVgTAA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgetbxs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:07 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYGrb3669818;
	Fri, 4 Dec 2026 14:47:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6h5p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:06 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4El5DI21627460
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:47:05 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 023295805E;
	Fri,  4 Dec 2026 14:47:05 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C74BB5805C;
	Fri,  4 Dec 2026 14:47:04 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 14:47:04 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 92265160D19; Fri, 04 Dec 2026 15:47:03 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: [PATCH 0/3] Add arm on s390 accelerator driver
Date: Fri,  4 Dec 2026 15:45:26 +0100
Message-ID: <20261204144529.960326-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6FXJ+28iO0YG
 L8v8qDKuxoxUIQDydCcyXRrdmKIWceKRVeVHB1D5deQaTS1E0vutSza8bsuHe1VQlDue+BNWoVO
 Y1WvXucC7ZB3l/KtJlyKAxI5GozD23CCOcQ7ZR2bVtThTrnht8wUxkShfgH/ySbRlqyraT91oK4
 dBD3j1BF3m1nu/VZVi0nUM1vWdzRLpdOoSRfNV7lUqT/5ZSviagpLmwpVfFw5NZyqHK/Oqck4J9
 GctC13hY43SfgBCsMJf6/GD0GxonL5pDChDOf5w0+H0jPS2fDGV70glIRuBHuBwkQ13lki2HVew
 faSGyRJvrfZUJcRrykUI3gLYE2jwpzofs4UZXAXULFfF306yRc3rj72CRLCZfohUR/QzoIUGill
 TKNVTaH1/jt1wlQpVuIF14uQAYaZXHw515OnYMfW4KXEBN4DrV5MuCRqtXA1vlfrfzwgjuaPyPc
 1VU9TlzzFjxcw/NmOIw==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12d26b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=ouUuaqiQFg7WhvaImR8A:9
X-Proofpoint-GUID: GDpVaOjAd7cWoV-XsyAOtv39cX4PvTVb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX0LL9wImsFqUg
 0JHLsMnshSlerqaiOp8MbvnaPgmjP0UJDHzHeul5Dfs3z9fEaXm1DNWOpegRT/pNmEd0puXsa4I
 sflrZuK5tsFy6XeE7NoqVyrGGjbwEKk=
X-Proofpoint-ORIG-GUID: GDpVaOjAd7cWoV-XsyAOtv39cX4PvTVb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

Upcoming s390 machines will support crypto/deflate hardware acceleration
for arm64 guests. This works by providing a memory region to the guest
which can be written to via the st64bv0 instruction. In order to use this
instruction from userspace programs, a driver is needed that allows to map
the accelerator memory region via mmap(). Programs can then call
acceleration functions by writing a parameter block + function code with
st64bv0 to this memory region.

st64bv0 writes 32 bits of data taken from the ACCDATA_EL1 register together
with the other data. An additional patch is needed to make it possible to
use st64bv0 without a PASID. I agreed with Arnd that I send the patch
with this driver, as it is the use case for it.

NOTE: the patchset depends on patches 2-4 of the series from:

https://lore.kernel.org/all/20261203095703.655796-1-arnd@kernel.org/

Arnd Bergmann (1):
  iommu: sva: allow SVA without PASID

Sven Schnelle (2):
  dt-bindings: firmware: platform-accel: add yaml documentation
  drivers: firmware: add ARM on s390 accelerator driver

 .../bindings/firmware/platform-accel.yaml     |  37 ++++
 MAINTAINERS                                   |   7 +
 drivers/firmware/Kconfig                      |  10 ++
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/platform-accel.c             | 168 ++++++++++++++++++
 drivers/iommu/iommu-sva.c                     |  31 +++-
 drivers/iommu/iommu.c                         |  21 ++-
 include/linux/iommu.h                         |   8 +
 8 files changed, 275 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/firmware/platform-accel.yaml
 create mode 100644 drivers/firmware/platform-accel.c


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
prerequisite-patch-id: 2ad19c35e53aa86d4d706692b991a5eb9d4a4dc7
prerequisite-patch-id: 334d1217dd04cccac70aafe00ce6e318e13c5afd
prerequisite-patch-id: 58d0d38039709bf5b6a592bd356257cc5cecba7e
-- 
2.56.1

