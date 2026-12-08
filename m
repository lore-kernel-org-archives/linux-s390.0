Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722988;
	b=Ww9p1tIxBn50cRiA18nHIR232foo3W4ui1nJ20dG615pXMqljtya52woeGhokHoDl9zM
	 RGSOZPuNyM/PUQr2IOr2XxSq5PEOWjFTDsEa5ZHdhYpG53aAGyp4fZY9e9zU3yZSuZtz7
	 u0BXXM0buPjr+jVd0GAh8nDPhtCaC0udGo/GbK3aUSil+/KqsErTi6zQgfvFKasUjcCW2
	 Hf9I06vA9C95SMUzqeJwhtg20UBa74Nkyc6EJYnDiS4FUavxMfUL1ZMs9TQ9jiWSej7Sp
	 U5fOTLOAjFRr8vdxcNcDs6fBwyk1TrtAYfYCDEkZdVntH75f6Re6gWehtZuQDbw1OWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K7lIZhV5AuZzmwxwy9d8ZXSNqhqj1DlCTgXsO0sZX54=;
	b=KcAY7FrnH+lFjjqSXDWVEss3lkGi4OtMOCvozot7ke5HisIUqgUUYDo3Uk6HrH9yrutq
	 Q2lMkU2f5Sbs2/un0Lo+KO9/MUES1vmDUKqo1/2guyD54AMv6q1D/7+0gO61RPccePT+Z
	 aexQyAD7LqvTHj2GMFE/aUl9dIgvPLcjja93w5Y1TurooOIvFdWoEUmh3bnc2jeKwhM7X
	 0inewEpBVr7ElhIecW0waHzv2vTbE13MyjsaWb1iGafgXJu3T8sNWuZjuTGZ8lzajZarh
	 3Ir0urybtENcaJySAZu25bxr2kjMoKv57MkB+SxLoyX92fxb4jh+od0MhSGUeF2RwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IjOHuiNe;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6D8606A31D;
	Tue,  8 Dec 2026 09:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IjOHuiNe
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B806TCk3557475;
	Tue, 8 Dec 2026 09:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=K7lIZhV5AuZzmwxwy9d8ZXSNqhqj1DlCTgXsO0sZX
	54=; b=IjOHuiNe9J41qmmITCn4/UxMHaOowCzEEwgibtfZCNMfDYWsN/mFH2HeC
	P5+6f9CcoKGpLjiqP3Q/Iw3U6zDrWBEdz2HKn45BsQW0sjMJXaXc3ApblJ2MKyDO
	CR67KucfrrIjxYNuZ8afdtTtuZioKBwjJRc6TvIrVJzxoNUDqtKVXwFwbbQZ39qx
	YczGEZ2egA02oNEdA67v2ZF82FV7KzkOSWhDWX5wT9NH9YzF+z3iRl2h7GvEoVmu
	LxBdYlJMVQ4eHo1q0pha7nmeL1Jbe1k6ABT+VjAd7Gfw4ClbBcCpBOBt/01qk4Ob
	hVCY0hx/xlv3edsoijMeYrrH+6DTw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qa6ua-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:43:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88adU62272478;
	Tue, 8 Dec 2026 09:43:04 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavsyq8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:43:04 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89h2vX20710042
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:43:03 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9BD6858059;
	Tue,  8 Dec 2026 09:43:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 51B1758043;
	Tue,  8 Dec 2026 09:43:00 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:43:00 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: KVM <kvm@vger.kernel.org>, Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: [GIT PULL] KVM: s390: Fixes for 7.4
Date: Tue,  8 Dec 2026 10:42:59 +0100
Message-ID: <20261208094259.568531-1-borntraeger@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: a1c0TxY3sIB-hxQc07a9YYGDT8qbEUEm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6nmEVnvbbwhd
 PxsU3x/NqcXYO9kHNrHDEu8BaeSBRfMoK1+o45XeGHTpLqzNb7IZAd8pxiFUoYcTqzzfoKFktIv
 CUNFsqRCGlevHKvoKkZI+ehzs1QwYsVM3W6Owr7l3FhqaZ8oXHSJsxQPoNxQuTxF5mwf6zB/Qyp
 pgGpEMR4bnvHuab84oN4NP5vE658X3WO28hggE5ZQpfuupx7cBpCYowAlBiyrgG2SEHgtHN4AAq
 17BsQ3kXRiaVsCTO3ES0B+cAGbt+tJEAC56OUkJNi2mPWHPZDtZWoBCQgi686uUUST5ReXgbMJS
 AtSg/s9IPQuuGZMfziO6WdW0b/znvEFGYLGWDeWzqFRW0+ISqd4J7crR5+p2w4brePxE539YJPy
 NUvDZKcT43UfoeG/Q7sCNjBrxXcI8Kum+k3UduLFIgwXPSQ724cyAD49vgUaKKDmROoOdo9YEeG
 xbtoaqVbdPDbAlxfu0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3O+odKRTfuEV
 KcoLORjj4xA6umrDLTi6mVTfJUoiYjbIzEwtKN9e11vDaGfMwb2NL7/lrzLG37E2TFbIscLU554
 xd0AumGCIkyfVtKpBNMm8VTsmv4j2V0=
X-Proofpoint-GUID: a1c0TxY3sIB-hxQc07a9YYGDT8qbEUEm
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17d128 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=ceHgLwqqfGwLprRFJG0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

Paolo,

more fixes. As in the past lots of AI found corner cases in the memory
management. We are already in way better shape than before but AI is
feeding us with new things but findings are now tending towards low and
no longer high or medium.

The following changes since commit 7d0dce6d8913d06fd0789cafebc184ce96b4e631:

  KVM: s390: Don't kick vcpus for floating IRQs that are no longer pending (2026-12-01 10:04:55 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git  tags/kvm-s390-master-7.4-4

for you to fetch changes up to 7cb86c0b112283708100a53a900e3955ab36a419:

  KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved (2026-12-04 14:48:47 +0100)

----------------------------------------------------------------
KVM: s390: Fixes for 7.4

- uvdevice fixes
- arm s390 mmio fix
- more memory managment fixes (mostly AI reported aspects)

----------------------------------------------------------------
Christian Borntraeger (1):
      KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved

Claudio Imbrenda (11):
      KVM: s390: ucontrol: Do not mask -ENOMEM when translating
      KVM: s390: Fix potential leak in kvm_s390_get_io_int()
      KVM: s390: Small miscellaneous CMMA fixes
      KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
      KVM: s390: Fix soft-dirty handling in _gmap_link()
      KVM: s390: Fix race in gmap_clear_young_pte()
      KVM: s390: Properly adjust page size before calling _gmap_link()
      KVM: s390: Fix *_test_and_clear_softdirty() functions
      KVM: s390: Do not unnecessarily drop the soft-dirty bit
      KVM: s390: Disallow 2G pages for guests up to 2G
      KVM: s390: vsie: Fix improper shadowing of non-present host ptes

Steffen Eiden (1):
      KVM: s390: arm64: Drop an incomplete MMIO access when resetting a vcpu

Timo Keller (2):
      s390/uvdevice: Fix UVC bit for retrieve secret ioctl
      s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

 arch/s390/include/uapi/asm/uvdevice.h |   2 +-
 arch/s390/kvm/arm64/reset.c           |   2 +
 arch/s390/kvm/gmap/dat.c              |   2 +-
 arch/s390/kvm/gmap/gmap.c             | 203 +++++++++++++++++++++++++++-------
 arch/s390/kvm/gmap/gmap.h             |   1 +
 arch/s390/kvm/gmap/kvm_mmu.c          |  10 +-
 arch/s390/kvm/s390/gaccess.c          |   3 +-
 arch/s390/kvm/s390/interrupt.c        |  17 ++-
 arch/s390/kvm/s390/priv.c             |  14 +--
 arch/s390/kvm/s390/s390.c             |  18 ++-
 drivers/s390/char/uvdevice.c          |   2 +-
 11 files changed, 212 insertions(+), 62 deletions(-)
