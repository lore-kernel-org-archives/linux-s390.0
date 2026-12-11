Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998761;
	b=ZWFvf+31ZwSeD6ufLoRv5y1/KCtxNJjjzoqxfJntuNXrpgM5PbL12Vi03YTrCxVaq3y3
	 bJOIUSi36dBIN4eUkk0kEKCg+Piuv66p9jmyN8oJOQo6Nfu9qwJel8GpO3JTi8gMD8NEu
	 nNPPYpb3yqjNa9/qUTDPtZSF0cBg5eTLS8mHiXi+VxWuLB+oroSTn8wF3BoOCc/uGc6nW
	 Xpd3VCB0On7DkjG7tmFLU/njIF4UDkgwDwytcqiI799f2QXXdtJGe/+TDpEPpNDAmAC/s
	 PBDHhO+gRPz6qtFChDwTYmquQk1cB2/019jm8xyE2IgWh5ZEjYLktrQ1y96wlPqp7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KZMMDGzhkr/nDlkniDQDC+YinOTUYAa6eD12BijHCzY=;
	b=m8tro1I5yHj4lr0XLE+QOQ+6yW5azRXW3dUstvj2+fygWAOYCvR0/aav+bkFytz36i5s
	 YZDLMCFgB0a+65Z5eq1g9mrmAY7a2Sv5qxuAeCNPnLr/Nw9EoKwtXAArsoXoWVshqpxz2
	 E7VEf+vHU6cMzR6+2jECqZ9vAOXjGR6v1td4vRAEu+T7wwwtUX1X2JwVl8Ckfa6zHC49/
	 EaPVwr86ANqgbg6anr1HAKpBEykl/Hjje5nRcMhFDo4idUq5K8wGY1N5JN1eFnjO7KcFC
	 Szs2TRoeQW0SmfGcT8SxorihyQ4L2ICBva/efzUw/RH+EZUka+be4GwuakGuPtpI15Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CCwutXm+;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBF0606A31D;
	Fri, 11 Dec 2026 14:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CCwutXm+
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90FLY925449;
	Fri, 11 Dec 2026 14:19:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=KZMMDGzhkr/nDlkniDQDC+YinOTUYAa6eD12BijHC
	zY=; b=CCwutXm+15yGKjXJDIbuK/m/l49aY+4EixuDzAs4PhBUO6/rD6xST2zmJ
	OqP9OPqwmkpM4nbV+jJFNpHIPp7IqA7fapQlb1BpZV4qbyhdKDwY+Q2Xdoob/BHT
	TFk03CyKFkQBNseUr1XSDay7SSYIs7E69shUutHRiVkcLKzQA0T4Fb20ei2pgXWb
	TfnkEwT1pUHmiWzMkaVVuvkuOynQ0DsD6CMgxxkx55rmEBuIHcVQsb30ucrbJ9Fc
	NvRQm+4X8544axVxBpCODcLYj4TipNSXVyJqG4+1jJcArNBXKmlveY1vU7Xkh+ld
	zYWD2qRwOkMuMR8yaH2EfhkRy0y1A==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uu9rh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:16 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDsVsE147169;
	Fri, 11 Dec 2026 14:19:16 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxnmrw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJEdj31982104
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:14 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EAE958054;
	Fri, 11 Dec 2026 14:19:14 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57B345805D;
	Fri, 11 Dec 2026 14:19:12 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:12 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 0/6] KVM: s390: Last fix series for 7.4
Date: Fri, 11 Dec 2026 15:19:05 +0100
Message-ID: <20261211141911.286908-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxWF3OHkgbqm0
 dHkfu3NR/3g/hIRKgtJFyavqS31XRDuOdnBOY1B9U1rkI1k6gOoag+v4kjQ/i1x2KNY9JcKNgqG
 ZmMruOG1Db9fDT2E2N0LenQDwx+TKPCGxW4dCBoZs1pfIIH0D8tYBVNQlnALYNrIQZPouZ7+Kpi
 E0t3sgtlNzjlb5N9KoyD7YfaB0E1f/a9kY/LEBZPplnyuhMDmNtokPUEUjuFVyIme8uYapK5EJj
 JHFByjCpUN+LU2riZUW6UX62A6qdVTilOY6MX4awE9BNRNjWKOj5X3oIpMrYnnWEMrlUz6R2sJf
 r5jVs8FGM0kkPqh6OD6jrpO5f1An9cmFjc+KzlygPUeOhPY97LUwPs+lyy/lnFpCNVYO813D5yV
 HJwnPFo8PTbWCd/UcxhX62k72divTKENzm1/xrwmeVwwiQJdnkccQYH0EZ5VwhrRWxatVyx3hgM
 W+B3EgW1gZOLZx146Rg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c0664 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=pqz-sjFKrndfxwbp7jYA:9
X-Proofpoint-GUID: rNvtTo6UCyYVEX1WbSH5E8aq5KYZhM_j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX78hXzv35FSa7
 5306ZKBEL8GNYFR9ZCnkeGLtUg94bTRKUI1ure5r9jXBCGD5p9ifzWOSsdpcstHWloZzB/EDJUG
 bZ3REARk0UrIR5dl8htlbTDaU8udjjA=
X-Proofpoint-ORIG-GUID: rNvtTo6UCyYVEX1WbSH5E8aq5KYZhM_j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

99 bugs in the code, 99 bugs in the code! Take one down, patch it
around. 2147483648 bugs in the code.

Anyway, this is the last fix series for 7.4, the rest will have to go
in 7.5.

v1->v2:
* Drop patch 2
* Remove unused kvm parameter in get_top_gisa_isc() 

Claudio Imbrenda (6):
  KVM: s390: Fix minor UB issue
  KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
  KVM: s390: Properly unmap prefixes when moving or deleting memslots
  KVM: s390: Fix NULL ptr dereferences in case of gisa race
  KVM: s390: Prevent leak in dat_set_asce_limit()
  KVM: s390: Fix noinstr for sie64a()

 arch/s390/include/asm/kvm_host_s390.h |  7 +---
 arch/s390/kvm/gmap/dat.c              | 60 +++++++++++++++++++++------
 arch/s390/kvm/gmap/gmap.c             | 12 ++----
 arch/s390/kvm/gmap/kvm_mmu.c          |  2 +
 arch/s390/kvm/s390/interrupt.c        | 52 +++++++++++++----------
 arch/s390/kvm/s390/s390.c             |  9 ++--
 arch/s390/kvm/s390/vsie.c             |  3 +-
 7 files changed, 91 insertions(+), 54 deletions(-)

-- 
2.56.1

