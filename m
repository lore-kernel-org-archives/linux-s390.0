Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314536;
	b=N2mG6Q3y1XGw7kM6fQcADOHajk6vbKcGmoqo9tXIiHy1WboKA9uoIjBNih3xwuUFFt0i
	 2BzfnpkEuQUoSe+xf3t4qCvc71mGsUE4dQuSJ672CNegf0pHOUT3wleE7XSviU6eZK8/e
	 /WEZV88QfxozOrAJLaJiMXqSzTHMiGRY5JDUz4x0o7bCPNjp2BXnNX6+5EeuSyoQ8d5n1
	 lZ7WyXrhhqFhsiOM2MecFB/oI5qGNCoFF6WIWiB0mGMxcE6xRg/6dg3bmwxgaeG5bVWOE
	 qzhK5rVozb0z7y8B0eyfDEYZinnM6yCb24wtdI9aaRsotdStMvBvljhz9DZ4f3aZdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UlJxbfVmKxBvBov+SnKWQmDOiKHazHtazE490zdWSa4=;
	b=f5FqNztttTjWdJDCO06Dw8f68ck8bAPl7nZ30VZBOXeg/GFjHVuOpx/PUbFWGJejdALP
	 LAh2b4kGfIhzGJ4aO7XUWypoPTJf+QSdgt+0LQbetrdULRT6QW7/xzXUFqNywxESWs8jC
	 /s2sU3Yt6Ea+PU8l7qcExlAi8QXvNrCxNmqGbaaoHKceiK2iz9vioUsaGbyqoZIAUeLgr
	 YSr+fPU7yHWBJAc/2MAazuXsVKpR6h+SsdcZxotSkegcnIw9Qr4nBSFhErW1psQZaGqGc
	 afxtbJVyD8q73y3YA4HcVDNLQArRO4Z7tn7sY5PctVp5NHSvwKctGc7l1ng4LFJqIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pzzYXvDa;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D034606A33D;
	Thu,  3 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D034606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pzzYXvDa
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4Yuo3981936;
	Thu, 3 Dec 2026 16:15:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=UlJxbfVmKxBvBov+SnKWQmDOiKHazHtazE490zdWS
	a4=; b=pzzYXvDaDbO7YxQW14DKeh1J9wbwUWMFDGnJ+P/dyLRbkm9J2lvR1pJCZ
	tbWnf+W73vH+BT7FB2BtG6Czj5lb8JomCxJ0Su6uVZNef40jYkMRjMdd2gK8da3g
	R80pHAfxgQIBNlULb+ZwBo+5XEOeg1ruxG+V/saLM4VwyNwSV2QItTLRXQru7Ija
	+rtIYZIsCBZljzNqPJ9fuHARMweTds6SMe5jMqZfp8PGiZCDkqj8tEZQxN1T1Bod
	aLD6muaE15uYqQE9eVqkzPJA+NOSTUjeeUIY1yqEyAbfkgz0m5v72CJOhdQ753Tj
	es+oRwTqC47u7ss47D01tfZWc2yxQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf47w2x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp7Bx771790;
	Thu, 3 Dec 2026 16:15:31 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98xu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:31 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFR4847186366
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6774F2004B;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 442CA20049;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 00/12] KVM: s390: More fixes
Date: Thu,  3 Dec 2026 17:15:15 +0100
Message-ID: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX4lexJcLg//uC
 Je9dVwm2OfZaH3Fw56McPKd6U7ZsRmpCyTfFn6C1BPQtvn3z+rFCKMGjVITJkhSZQglLKr5jsgO
 nI2ZaSZ81p2ruE67FAnpJegZ4NXl39g=
X-Proofpoint-ORIG-GUID: 5Xs0lNDFBdt1OSj1v4_ZlY754BN6L3oR
X-Proofpoint-GUID: 5Xs0lNDFBdt1OSj1v4_ZlY754BN6L3oR
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1195a4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=kGqrgWd52AmznxJEOmgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX6TDLlExQFZpv
 1DcTW1Tezha/RtoYP5yHr8Pd84A8bazUAawcjrRAgJgoBITg5CkT2me3Sdq+WtTdl1gEpfPKnRk
 1HFavBtq3JBU8PDYRm/ti4SFlIgtlHkLVpebJMgXwycKqSy/kd5B7ih0IgKhf1Y77YLeu6PhbUt
 lbKlVnNFP+Tfj+E0jTcSB+qufSkjlqWuOOgn8Rdlf+0Ooutr0iniF31kW5ndY+BgenPVqv3QM6z
 XZr5gdcEh42tq8cn02/nKaP1DJEIP+G9wxlckYwX3ygagvCqbsrlm62RzVnIP1mfgC2rIebktNu
 XqssTfKOjhAJplSUpkxNrsOyHPmY/hBcBFuzx2C5Hzz/Tt7PNVGhKHLFfC8/GH8epCMWjykDTEa
 JcIGbXhudSo3TJCB3K/fiXZHBUUyrvdiPVT7UGpH/UcH4g6bkIypi6QLHL0JPrsBSBM5nDp8+dk
 w2tkNyutJWygcEsB8FQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

Fix a bunch of gmap bugs. Several patches concern proper handling of
the soft-dirty bit for migration.

v2->v3:
* Fix comment in patch 3
* Do not skip marking dirty an unused page in patch 8
* Use WRITE_ONCE instad of normal assignments in patch 9
* Minor fixes in the patch descriptions

v1->v2:
* Inject interrupts in the wrong order instead of dropping them
  altogether if the queue is full
* Remove the handling of cmma page faults; will be dealt with in the
  next series
* Do not drop the zero bit from PGSTEs when testing for soft-dirty
* Fix some typos
* Destroy shadow gmaps when removing memslots (thanks Christian)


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

 arch/s390/kvm/gmap/dat.c       |   2 +-
 arch/s390/kvm/gmap/gmap.c      | 203 ++++++++++++++++++++++++++-------
 arch/s390/kvm/gmap/gmap.h      |   1 +
 arch/s390/kvm/gmap/kvm_mmu.c   |  10 +-
 arch/s390/kvm/s390/gaccess.c   |   3 +-
 arch/s390/kvm/s390/interrupt.c |  17 ++-
 arch/s390/kvm/s390/priv.c      |  14 +--
 arch/s390/kvm/s390/s390.c      |  18 ++-
 8 files changed, 208 insertions(+), 60 deletions(-)

-- 
2.56.1

