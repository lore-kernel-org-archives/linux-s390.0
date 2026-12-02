Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237444;
	b=uDVyjIcUcFrU57OugE7bcEA37k3aCgXtmoDaJa/O+75a2Y83SGXJG/G7G1P2MdHEbXZr
	 e2X/fA5bpmgtX0V+Zf9BWWnQ9bW6CdHTu79O1az1ufE0WtCiroud2q3KMBdoSPlyub0Cq
	 mP8Un0dIRvH1dslgT5qE/rj2O3E8cUiDCf59EYLHC4cg2SkkOmsYs27K48eV8gcw4IOg/
	 AemL5buvp/jv8OZYmxMO2NLkwPYQ37wTXsa+WEufDonEMCBYIf1pb8bxzjLkPP6QNwgC9
	 o+u+u7UOcO7aUiCINUPj1r2VXWuAE4T2UGV5Rjmdlhg7BAx6PJsno9KIafuT8JYiCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jepFX+VZSzCvQKoQjrVgrAkSt3d6Gs8dNvtC1NTxyfw=;
	b=CAjw68Wd0l67Mf/3OmcJMR66F/akwF9mICMKY7WSlZrnB+4tPLE95gfwIy+3A3f8AWg4
	 e/iaohE/MQN1Hc1W9nJD14i8paezaELWRcLawv/XGt9pl85g7DaInPVU1hgTb70GtaqeM
	 J5Lo3L0zxxCAdShTUKktNW9uDYz9cbloE7sbhNcafS1MyhW+oL1rWonzEbpx+uVxtd15V
	 O/e801EXOlNaOPsNWJ2Kt5b7XenxZk+Mk3VGzSfpfUCM52+QBzg5gCW9BAOTasus4BZ1i
	 +Ojnb7FdU/OqBIF6FWahSuqwhwY/6alvCZYI2nNlmYQ6BoA4sXJnhO3sYZBDoVnXpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wvrv+H18;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11DC606A684;
	Wed,  2 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11DC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wvrv+H18
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4tWD1195863;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=jepFX+VZSzCvQKoQjrVgrAkSt3d6Gs8dNvtC1NTxy
	fw=; b=Wvrv+H18lTEFsM5YOvoQUpQXkObve0tZ1TOZLRvojJpqhP+k0U13HoNpM
	kzWtdihwaLovuzyxrNGzAzUc6BiBqp2DqyMD5ZN07R3MIgOV+rxZzVXhbUVc6Zob
	cjq81OCGVm1AmVy2dmG39j0mdY/2YQWiYHdbaPGMwLb6GwDxgCTXS5HayjyXYVVw
	NdWA2slhYEP21lqR2bJ1daCU28ILrmq2oU3GnwXjmUydg6MeiHq9+njluYn2aaQH
	KrtWLY50wWE0uJ/+5Ps4JpKQGExyuHjM884Wf0bfCd+26DJM/y7cGTYTHYfT9Zh4
	z5cPgLU69VLqB66lr1Ck9D+wLqV3g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp63etx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7TSJ737126;
	Wed, 2 Dec 2026 18:50:25 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fxhvv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoLVa46006632
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:21 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3D21420043;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1845920040;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 00/12] KVM: s390: More fixes
Date: Wed,  2 Dec 2026 19:50:08 +0100
Message-ID: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: bqodadIYSV6EUQ_Lofq3SyT2fQF6AxWh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXxrvHA1YdgOXN
 VL1mnDZZHNYeXiB4tHquZu8UY4vWX6dySzlGaCtRiMLMKmFiENHJhwkpZ0oPjv5yvgRao6eF64V
 kACfTRsEt36cnNlY3ZSuTlPqmWvgb0U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXxScKhRJ9GjwU
 RuzD85HWRzvpNxnJHGWk/HhqSf4jzja852JCE2RElQHEuYxBleIp7tKvKd6KDMnvor6cjDX/Hqp
 4g3BSwKUdZTNypTdEyY4oHMyAcIsIWX71sNNlAdRkXoIhoAGIKkFcT+Nj0B0K+x/R3mDk4KfrlF
 CHnnsUtsgpdjMjluPFyFwhPZ3Drn6+gMkqwlFqjiHj/xU5GztTjEwu7EjcbXGKVV47cTA/WF8rn
 AnS5n9ai5+iqxZH496sL7EcVX3ReNCWIDM5p+coWEjOPoFFgYHrdZLYCUQe5jqQjmcN9K8mj5gf
 hxwOyqfukDPEapkHOCBVie0hUHn/l/PWLNqcEkOVdAA1TvR3IJRzITvgCcAHkh1wsixRc5KSAJq
 HnGwdghjW427bDKafms3Dri7eLZFAa2ftfMEUSP+ra6jYq6itw6QD4tTspoC8QVATog17fVgw4f
 ZAdzATtOo6UiO6U/FYg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b106872 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=kGqrgWd52AmznxJEOmgA:9
X-Proofpoint-ORIG-GUID: bqodadIYSV6EUQ_Lofq3SyT2fQF6AxWh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020074

Fix a bunch of gmap bugs. Several patches concern proper handling of
the soft-dirty bit for migration.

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
 arch/s390/kvm/gmap/gmap.c      | 207 ++++++++++++++++++++++++++-------
 arch/s390/kvm/gmap/gmap.h      |   1 +
 arch/s390/kvm/gmap/kvm_mmu.c   |  10 +-
 arch/s390/kvm/s390/gaccess.c   |   3 +-
 arch/s390/kvm/s390/interrupt.c |  17 ++-
 arch/s390/kvm/s390/priv.c      |   8 +-
 arch/s390/kvm/s390/s390.c      |  18 ++-
 8 files changed, 210 insertions(+), 56 deletions(-)

-- 
2.56.1

