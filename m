Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402263;
	b=G5On+lDZxGPtNz3lJhSXxt1LOV7hPW3xpr/ue1UBbE9crEdhJqAbv7Z3CsRy9aruqbkR
	 HcITxS7F5T29nZsN/9M3AkGiRRBU9+nRH7ROxto0QJPeW12vpLoho6ZEOMCRrcLjOBFFb
	 x+YSKdKdcVXDW4nOy+exbQkkqxfXJvBcSkF435wb0ITF1UUWqSCmuvyPsATj9ZA7zwwUo
	 Q6esbSN0sCVcJj/5oZs1qCQqUlfxV3WKdD2pFGuq1psU+yPikDZTtmpGXyjU9HzorVOqW
	 cHurZrBFMzMH12TuMUQpu3cFPmlKS3EWKJBAVRy5l2C5Mmm7dbtK2G4ueshcPdwIL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gtw72HyC7JPvlJPVYnhcc+eJF47xlatkthNuOdKE+nQ=;
	b=XdyCt9wGB1FNEIE0wkkvTkPNZ6jk8PK96pjjszHQ/t9UXXcolndC+p437jTEA8QSc2MI
	 WuQwC6SOBa6uUImPF93wk9UGdqkQqD1uft1NdeX+isxWr+XhgOuK0yimYWeoEdVxUiB8S
	 vH3ZPKYokveWFeKPKLU+2CGTFLUMxT5UCX7vt2VFZOgT8lH1erJwci/NCK1iClJJ3dG1h
	 2ziytpcgLYA8/uCvY6Zcj0vXj4nP/DTmp58A8v2dNVjEbQryETdoYCbi4X5leRew/fLYE
	 PRfPMGW0UoN0EIDRD8VokvrVZko1kOP0exNbieT8JiXYw373nN0joKUJo2S7T72XxEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SBV3QLLV;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AFD606A322;
	Fri,  4 Dec 2026 16:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SBV3QLLV
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYrkm2517377;
	Fri, 4 Dec 2026 16:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=gtw72HyC7JPvlJPVYnhcc+eJF47xlatkthNuOdKE+
	nQ=; b=SBV3QLLVE5h5PIbXusPnIMqs67iybcAqWYnB+okaeM8l0lBO6WwC/juW1
	BNLXSIA3FFFnXo+b3dhosOMl2Axc8WTN9iTRTHxbf3zUzniX4ej3g6A0Jukj537/
	pPKwmXJOSUEcTy75u6nf+fOADmIvaC969KVQJbPXLFF0yTZokbAzl3c78arqQzEs
	zGnPtwb5NnJLkEI0ZZRw80K1PlNKJHvi/Pc8HaaS6Dj0firEt3mdLTwrrH00Lvlv
	34GgQmbRXDo+fuHw6shFIiz7Dr0STGOKmChqOrUoi2vzE+pmdCGh7Ov0VIraYIEh
	6kFTPoph0LqKPJB743uW94X2P8s7A==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgc2u2g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:40 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVCI1530417;
	Fri, 4 Dec 2026 16:37:39 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskrrf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:39 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4Gbcw127132502
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:38 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 533645805A;
	Fri,  4 Dec 2026 16:37:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 617095805C;
	Fri,  4 Dec 2026 16:37:36 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:36 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 0/5] KVM: s390: Even more fixes for 7.4
Date: Fri,  4 Dec 2026 17:37:30 +0100
Message-ID: <20261204163735.237528-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Z5O7lVNvnAGp1Hwnlq9CszR0S3YeFiOv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfXwBtaccZYEZ9p
 I4IC7b+vNss61EgLFjEcfCy2Wc1x5/bkZN//NDVOeGTQPH0DJt6Fcpws6pGV3NDQlwVCZ66IACr
 R926bNDubDhGF0O5qy88YY76D3Lpg3t6py5N7qQKpZfQn250xNcUxcpG0Dul3zHggbgx0VsQ2L1
 KfCYMTNABQ+ZF2TjkwXk58EYt2WzQ74E0w29W+e8jhsxy5P54+Rp2WkdHCU7kHRkdY2otwzpIzO
 ahfPeVQ9C5g0ZUGKfrRgpQOBNYlhheovKCjmaChJncz3TaRKsOfZ0Z9ZsOiQO4QgVTbTdgPM4ei
 Z0mFPwjZZKjavYapU8OaJaPKxVPyRfYlBEWQ/GJ+ZJG/Mhp73UIzxgNNjt4CwuiM5iP4OcNWcU+
 vuPE/mNGBUYPl3gga2wyvGnEapzUFwZJlwJ/N5ojG64Oqju+q3qK7zQLXHG3L9Zpj+AJurFJ6aJ
 zSRhGXWM+tv8WZYp2WQ==
X-Authority-Analysis: v=2.4 cv=A435rKWG c=1 sm=1 tr=0 ts=6b12ec54 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=-a_TxDVBQYcafsWyYmYA:9
X-Proofpoint-GUID: Z5O7lVNvnAGp1Hwnlq9CszR0S3YeFiOv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX+BEXudoD8n0H
 jV05bMUQkFvqYbIOFU79sdGdX6uk3OHM1TZldi6JQHSoq8WxwaeOxCJ8wNsx6ZaI8/2GYSJenny
 WwvoZz4w6ODbFsC3G4Z2EMTq7/Pt3I4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066

Builds on top of my previous series "KVM: s390: More fixes"

When the guest is using CMMA, only allocate the pte tables, do not
fault-in the memory at the first fault in the segment (1M block).
This fix was postponed from the previous series because it was not
ready.

Fix a few other small but important issues, including some races and
stray bits in page tables that were not ignored as they should have.


I am afraid this might not even be the last series of fixes for 7.4.


Claudio Imbrenda (5):
  KVM: s390: Only allocate page table when cmma is enabled
  KVM: s390: Fix race in handle_essa()
  KVM: s390: Fix race in _do_shadow_crste()
  KVM: s390: Fix _crste_fc1()
  KVM: s390: Fix dat_split_crste()

 arch/s390/kvm/gmap/dat.c     |  1 +
 arch/s390/kvm/gmap/dat.h     |  3 ++-
 arch/s390/kvm/gmap/faultin.c | 21 +++++++++++++++++++--
 arch/s390/kvm/s390/gaccess.c |  2 ++
 arch/s390/kvm/s390/priv.c    | 34 ++++++++++++++++++----------------
 arch/s390/kvm/s390/s390.c    |  1 +
 6 files changed, 43 insertions(+), 19 deletions(-)

-- 
2.56.1

