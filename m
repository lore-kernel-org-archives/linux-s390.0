Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663394;
	b=pgcmLBiJOMhKU8Cq9ycUXqrsDGPlxba2aPGwrX67/LiVYfUW7sln/gNMqUiYll6om2kc
	 ByjSiELiixZGOnFW3e6z8+HUPsfKy6Hx70TaVhdose5ql0c9DGgimWG5KJqrDdfCMPiBH
	 1beVVA5eyHezs/xCvQrxDYfDkvGVVIRO1xOWOv3/T8qHGJZbnnjCnLJyBfAZJ8ALY6WeT
	 nohd661r4eW1BUoe4WR/iqpfDP5ZMyTF8dkA72icOEYvO6iFTw/ZSK56pbsYkCI56iljD
	 b9zCRSwHFWYfAY87z8ycIA9D8FQD3rAip4ci+acmE580Kxfz1mAlvapIs3arxUSDwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g/Q6DGja4Gw71g8dAzXGfdNnQQbefqq0+mDQycRjF0w=;
	b=wQcL2DVtSPWlwduOAUw2ZPVxExtMpRA3eWkekTVrHgabj7ArvZvckfphNJToHe2+CUWN
	 7Elv0Jdy8wWPXBZhDTaLiNrdfJvKYShnDxqTt9Pbd7ONxXo28twuU3/fzdehjPHVMhWHW
	 dZErx0V4JKMKu11T3YmY1SeBIRv0SlzFLj1geGQ7Bgau7z+++MDe5PpA0iuWJoS4r7kyP
	 fk+KQ9GESwsxpf8U+L9wndlsvVc/4CbXmiA6SMbbxGhn5+31xQhriq7iBu/iiAgKCWHDd
	 IoxpIo8n58j6Esy/O5RbLPLnSsm7Ggq4LOcPRH97ptbpQSR2cmgbYzrMuwbMCWFYQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oY62tWbW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB1606A31D;
	Mon,  7 Dec 2026 17:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oY62tWbW
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUh4f2799063;
	Mon, 7 Dec 2026 17:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=g/Q6DGja4Gw71g8dAzXGfdNnQQbefqq0+mDQycRjF
	0w=; b=oY62tWbWUD5ccMbIXE7/vaEJ6kEXXklUDXDztO5wEG4EcyaZfduCnkk3C
	bn8D/3igZrjcyRdhP+QhVHucXoOvNT0SceorsNtEtxmEO23RyY2bVADEcmulspDV
	f3O5o6y7Ghzoh2NvPDi2McdepkdM8LmwGYXFRMugXuWXV0Owuo0z8B2zXBA8G71F
	o3BnFrxCvJuafay8JG6ZiVjiCf6WQcrEVF+9aVscFerPXfjLqn9GgoeLnMpCxECC
	Wuf3mSK7XNiz7lTGl90DnF8lgmJKVSojKw5FZYvSijyFBUax8nmMG2VxYFm2euyb
	bi5qTwGDioMWyZO3MpAG0RkUlFK3g==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca4322ew-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYKBZ2805572;
	Mon, 7 Dec 2026 17:09:50 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnvtg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:50 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7H9ncs14811826
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:09:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41B9D58061;
	Mon,  7 Dec 2026 17:09:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78BE958059;
	Mon,  7 Dec 2026 17:09:47 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:47 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 0/5] KVM: s390: Even more fixes for 7.4
Date: Mon,  7 Dec 2026 18:09:41 +0100
Message-ID: <20261207170946.56593-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX4cVo8uNb37yD
 57nsauYPh78iRnolrfEd5MV/CjSgd46W7Q3y3483TtLpByWFtianKjOFnReL1GadDoKSsAP2HiC
 6wFemchyVE826j9PHAnFXNy0n7yOG7lNTaL6n07t+nq/OOH+m8lSMPYWPhMGYgk/rBezdNupjWk
 xzwoivQUxEfv9sRFaIbhgHLFvVFn0uM2WqzBf9CYZdJXH0O35mrv4VZseVzIAI1iwQRDvXggRWV
 PlNU6GjEEN6LHHVGNIw5N7LnZWEURcXuQv42eoiHHqH2XObnLqBzq03VwZ5ik7MRIKYkMQzvo4X
 e5f85Clnxpr63H04d9M6wa0rkZAWQc3bc9INlIdWhXWWMlAdN4A9QDZDUp93aA6PJmnZQPJAd9G
 vPDX26khC/w3zXK6F2e3gdumG2qiC2XSvKoZjUJ0MQzxxFG5g/9r3Fi1y9COvUoP6VHinSHZa0O
 ZUXFy9O78/DuwahedFA==
X-Proofpoint-GUID: FgyNhCJaHu7qXagDJOQSrxWAIw4-gvnJ
X-Proofpoint-ORIG-GUID: FgyNhCJaHu7qXagDJOQSrxWAIw4-gvnJ
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16e85f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=qfrWjopoPeESiLT6X8EA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX83EUNTJ8IIHP
 s1EUnY/KZnOHh0UpgVXsz8n+H+5eTPpr42AfFjUmeUTZg3OXwOt7/ETI0frZNhv87/yJvvVQHEb
 ZV/UfTxJTnZ+OMIiiUs3lGOuuc+OVQA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

Builds on top of my previous series "KVM: s390: More fixes"

When the guest is using CMMA, only allocate the pte tables, do not
fault-in the memory at the first fault in the segment (1M block).
This fix was postponed from the previous series because it was not
ready.

Fix a few other small but important issues, including some races and
stray bits in page tables that were not ignored as they should have.


I am afraid this might not even be the last series of fixes for 7.4.

v2->v3:
* Fix handling of storage keys in patch 1

v1->v2:
* Perform top-up of the mmu cache before attempting to allocate the
  page table for a cmm first fault
* Explicitly compare the table type with TABLE_TYPE_REGION3
* Minor improvements in patch descriptions.


Claudio Imbrenda (5):
  KVM: s390: Only allocate page table when cmma is enabled
  KVM: s390: Fix race in handle_essa()
  KVM: s390: Fix race in _do_shadow_crste()
  KVM: s390: Fix _crste_fc1()
  KVM: s390: Fix dat_split_crste()

 arch/s390/kvm/gmap/dat.c     |  1 +
 arch/s390/kvm/gmap/dat.h     |  5 ++++-
 arch/s390/kvm/gmap/faultin.c | 27 +++++++++++++++++++++++++--
 arch/s390/kvm/s390/gaccess.c |  2 ++
 arch/s390/kvm/s390/priv.c    | 34 ++++++++++++++++++----------------
 arch/s390/kvm/s390/s390.c    |  1 +
 6 files changed, 51 insertions(+), 19 deletions(-)

-- 
2.56.1

