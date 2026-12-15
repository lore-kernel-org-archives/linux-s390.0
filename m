Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348424;
	b=beQhWgzEZrqToYMyjlzA79ZtOW76NrtZJ1N2voLWgj9PfiMS0SY8MqTUoiGvlZJzoY0+
	 4MFxwXnh/rGhklhPPNcCUtnMYw18FZxctvC8z1eqIpKnY3wk2Mtz0/3VCT30/6HE5N0yn
	 /4yjPH7dw+t9w6/KNnG/H7m5I9ZmX4/Vxyq1Wn9RzF3RFGeu0SKIwP0KBrsJ/X/d5UKcK
	 NJ4NZyGuB/vyLCU5tyxx/cs3NdmQedtjy12N77jIA8fOOJZR1FcUJBXfyMzuzEmDJQvgk
	 7ckGKXHDvu5Aud0d6b+8leAkAihWbgzIKyVVbTfjXb8fAKAWy1RZau9+FLlbDiwnuVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a7XQutv1Yr9aPK7R58FShOgX0ZncE2dlVmgBvy+VN/E=;
	b=lq27Z1FGel1nKnDi1+ocgzdZBXJ7uFqExN1sje3e0DdpUYcJiOqx53meiMqD8f4makZN
	 N1+JGRQ2gS4HWOvOy4EjWnqeWHOUd9DUTloXnr5TZIMBdBFWyeeolnl2JmJ9/GJLyJD4a
	 7DRkeeXGlbCe29tYv3q3kZndAHAydQqQjZHS5R32yZceghyIXVg7VrCBSqlkrXaYPbpfG
	 5OD2R5uZDRZrDYp/qDrL0YUMJpPW523Pspmca9C6INxWStXR1jKkpCWwRB9O3duPeqp6y
	 q4ljzGgBocVgSnUiNDn+FkEz5EPA3XyyXGVyOcV9kN2y4LgKNGUEcvrqg/sgBt++BzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MjoSe8Mm;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65987606A31D;
	Tue, 15 Dec 2026 15:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65987606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MjoSe8Mm
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0FQN3555409;
	Tue, 15 Dec 2026 15:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=a7XQutv1Yr9aPK7R58FShOgX0ZncE2dlVmgBvy+VN
	/E=; b=MjoSe8MmLKe2yTCLYZ4nyMwEq1yliUQ/BAKaBbGPjB0JnuMJ78sqrn0uL
	TMgz8lB9Iv6n1bIE9IDM0eujkttMg7/MJD4Sd6o41QYIJq0i5Xtc0AbXG/a7amZm
	frHbc+Z8e9TSWwrkyudqHyoRbKMvbbEoPJNwrTl2+uQHXPUsfqWv7qF21z5R3+kQ
	Z5bjltO19yMW13MXt6a/9W4XScgpKqba5z+YqsTEVW2Wr1RcMtZy7baUId3KvIEb
	ed/fxNM8OcAF6UzAry9VtDW3wn9OTtmjY6GgM412tNiHU27g423oLo5E2FZYVatv
	SHvdlCw7IoJ/++RKP2HsiE/MfHrQQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfqfne-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4d341379250;
	Tue, 15 Dec 2026 15:26:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghtnn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:26:58 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFQ3dJ15663640
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:26:03 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0300158052;
	Tue, 15 Dec 2026 15:26:57 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F00C758054;
	Tue, 15 Dec 2026 15:26:55 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:26:55 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 00/10] KVM: s390: Another round of fixes for 7.4
Date: Tue, 15 Dec 2026 16:21:39 +0100
Message-ID: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 5GYYP1MOsQZVWZylsZaQE5OMFa7QVtrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX0pPefQI0GZgy
 /MC08f7o4kMbawe9qvgVQvRHJFVKuuyDr3dJWGQbrF8vNUS/hZUfAfoy2CHvVPPwQ73dtx4SJLA
 FiOR54FwE5rYChGzM6/UcftA0nlMJx4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+wPpo8EbvdSX
 Qbx15HxnwrTQgAqGuqP2cBplXj+AVIKDea8eLbNhbyE3JsPSS1QKUCzfi+tQ0RB0dP8tD4Il1mJ
 4hjuPIyUWMEHdXfcgaUkVi7klOaK/f5cmzL1tVF/0dmsSb3FSQgqadd3mR0scncGKRNuqjiQfM7
 iAMWnaETMh6FaHTS+ko+fZX5D0UyjZzQmGqkkIBU1h7j6YaHGLsCZ6lNRdSgcpCfhEINAZFreAf
 7qbjlzfVFHWVxxAe85hmI9BcBfMNG00ryht/zN5gfU+I8m6wC6fLRnLB0rQeR4++3ZR+VPBPqns
 SVqCFrSVvXDKDWZPtCx5MKncJfO5vwugH4w5r2cOglSNrb6Pv1SbAC3Kp/7SQXIAjO8yEZGOaPQ
 S+N+veLGg0y37GajLSsFFvMu9XssjABbqGhndG7OaO4MQnL9WS0iPbFR/5470Wb7vMyHSdE5277
 laMr9lSnyd+pJ9+ziAw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b215c43 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=4ua3zV5nDPyaNahPxw0A:9
X-Proofpoint-GUID: 5GYYP1MOsQZVWZylsZaQE5OMFa7QVtrG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

Paolo,

here are even more fixes.
Claudio fixed more GMAP code and sprinkled in small KVM fixes. He has
even more pending but we decided to cap it here.
Yuho fixed a VFIO CCW reset issue.

If you already started your holiday season we'll figure something out
next year. These fixes aren't high priority I just wanted to keep the
stack of patches from falling over and have a clean to-do list before
2027 starts.

Please pull.

The following changes since commit 7cb86c0b112283708100a53a900e3955ab36a419:

  KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved (2026-12-04 14:48:47 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git tags/kvm-s390-master-7.4-5

for you to fetch changes up to 98fdfb5130f70a143a59f6f9c674e8901062c746:

  KVM: s390: Fix noinstr for sie64a() (2026-12-15 14:22:03 +0100)

----------------------------------------------------------------
 - Even more gmap fixes with even more upcoming
 - Small KVM fixes (gisa, api, noinstr and int promotion)
 - VFIO CCW reset fix
----------------------------------------------------------------

Claudio Imbrenda (9):
  KVM: s390: Only allocate page table when cmma is enabled
  KVM: s390: Fix race in handle_essa()
  KVM: s390: Fix race in _do_shadow_crste()
  KVM: s390: Fix _crste_fc1()
  KVM: s390: Fix dat_split_crste()
  KVM: s390: Fix minor UB issue
  KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
  KVM: s390: Fix NULL ptr dereferences in case of gisa race
  KVM: s390: Fix noinstr for sie64a()

Yuho Choi (1):
  vfio/ccw: Flush notoper_work before returning from reset

 arch/s390/include/asm/kvm_host_s390.h |  7 +---
 arch/s390/kvm/gmap/dat.c              |  3 +-
 arch/s390/kvm/gmap/dat.h              |  5 ++-
 arch/s390/kvm/gmap/faultin.c          | 27 ++++++++++++--
 arch/s390/kvm/s390/gaccess.c          |  2 ++
 arch/s390/kvm/s390/interrupt.c        | 52 ++++++++++++++++-----------
 arch/s390/kvm/s390/priv.c             | 30 ++++++++--------
 arch/s390/kvm/s390/s390.c             | 10 +++---
 arch/s390/kvm/s390/vsie.c             |  3 +-
 drivers/s390/cio/vfio_ccw_ops.c       |  8 +++++
 10 files changed, 96 insertions(+), 51 deletions(-)

-- 
2.56.1

