Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644260;
	b=D+7w1z5Sp2hobmtQj9iv/uHfXQmRUGdnUIhoV9hQcA08ckABdygpKAjsqzBKiwbnkXif
	 RXaVMwY0BzBlQwNniYgQSvBnSqzkZhtnuEvs0VrYG5g73xXzT11KYl7szxwUmAWC24zMp
	 PTE9Xp3tuEergQqfQ3d0vTJ13kmEPw7AjRMrfikG4lzI4X5gK8Pm4Mz0/29WxLuITAKUU
	 cDeGyxKVWb9s4JKLF6qx7fJW6rX1+9QavqeO7qFZUzc2TCkvncpROOhvGQBsi+BwiQ54w
	 rLKUuwLSZbfR6e1ccuviCrCA59SGe0ZXn6mIS5sUXIci2aFIoLgtI3NTYMiRezjzIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mOipiYLuaxpwkCxet/b1vqUlsjNCmKSJF2gRsFblNuU=;
	b=xIs4NR3h6lab2jR/XyT3z1qikjF6X44ZhyQwGGUVzeEDJ+H0C5gWp1lWh1S8Hw8LyAyA
	 m9dtZ0ciH+g2KGpFRjObcskozpEO7uk91FubuB5H4Ic6E/boJ6VOFAOl7lJRtxvCeo2eS
	 KvuS8XrnumnZgfY1ykV7lhMkH+Hx2758WMIK2lIQ8avrCPYX8zULCZ9DXBde/LpvemvCv
	 /iVRX2KXRUpq3/n6nvHF048GIL9eoJK1NAB5JPCDdH4JmOs6fOMmI9nOzUyTUvpCVwU7w
	 uekZFoqw52Z2rBCI+neLxF4VGkHlHb0LJgmublaq/EmIzctIS2eOc48sibNSEkOppiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SphsJbnU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B16606A322;
	Mon,  7 Dec 2026 11:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SphsJbnU
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUJf91912651;
	Mon, 7 Dec 2026 11:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=mOipiYLuaxpwkCxet/b1vqUlsjNCmKSJF2gRsFblN
	uU=; b=SphsJbnUFWCBeTkWG08E8DWpXmg8v2mtnTsUs3NPkpAaFHhedatRl9EtC
	uXx5HWmDlS66hPPP1ZX9Zsb+vJ6Kn6HpzBIEmwGs9joly++7toRO70qclPzbDC7h
	DQxkmecbu2cDCet8MWd3pDHODP91GZA0JjrbEz+g7suvulj650MxYNMr69pZUXXn
	kYJxodrKoHUxDVn5Fh7uMVBrhDbT25uD6sy4/ccqqSt47GW7qYrAta+5N1oNxUfk
	HL6mRsVbpaoajGKFuKN7vk1dP0XG5/yQNUFyn1xFWV2kQAO/Ac3HWt41hgelS5wf
	pUizb5E1c6MK4qIyImhGQBD27T0SA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0btu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:50:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYLab3471741;
	Mon, 7 Dec 2026 11:50:55 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4u2j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:50:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BosUa64618872
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:50:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5310C58060;
	Mon,  7 Dec 2026 11:50:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFC9B58056;
	Mon,  7 Dec 2026 11:50:51 +0000 (GMT)
Received: from li-d98989cc-2c66-11b2-a85c-93ab83b7dd53.ehn-de.ibm.com (unknown [9.68.16.159])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:50:51 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, linux-s390@vger.kernel.org,
        Thanos Makatos <thanos.makatos@nutanix.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Halil Pasic <pasic@linux.ibm.com>
Subject: [PATCH 0/2] fix new ioeventfd testcase for s390
Date: Mon,  7 Dec 2026 12:50:47 +0100
Message-ID: <20261207115051.152083-1-borntraeger@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b169da0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=0UOrKlkzjfr8f3HuEZwA:9
X-Proofpoint-GUID: CH_W4SUrEtJvBu7tRuwp_qS_tON7ImQz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX/vJRkzHA8wjZ
 i2TS5MCNF/tQfJomTrMVV0qgc4bB6b6VRHVtupEVb1Lr51Ub1Ab8PWU0WNL1wkxanxguSTgLRF9
 i1pgr1HT38pt4Men6smb9uyLOoE1btxoJ7u1PKDxf2CMNVv9mJFi5Cy7QZEbVoZ2jUrJopGPBck
 R2NBJ/VFMbhj4kgrRivdw7nuiKsq3LmIS25bCb7qPGXk7yPbcCpfQQpeg6O4FQZ0+T5HhdBNjKe
 Dmep5aYYunYzaxMZ/xBCJo6Pd7otdwRJjYxSWhP6S0BfQX+ax02a3zX512L3nUun6Ri/EhK1rm9
 giQ49Wm3njhaL8tTaO/SwB+tCC5ewFfKqWqvH05wko3fEwxgF7eGRcCa8m4MtTI6HQvxtcr7Ezf
 05u9cNeTJFLsYrIFTxD+YuZ12rwstAyXUQ9TULrTNRHZVt7j8c6KxESJCQ1AIe5UqWZViqMr/IO
 +z1IHayGd1TFqqdV+Ew==
X-Proofpoint-ORIG-GUID: WlHkueIEaw8vA_ulqoYqW91X0CSdKWME
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX8J1zcyCb1wO5
 gIrSRBtBvRFazde9adB7Hw5PPQmowdp1UE7b6oKla89KIP89VtmGx757qg41mGVyBWf/jEm+TyF
 SawLriFkr8LyNbC3QEM7xN7TK5DTL5M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1011 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035

Sean,

this was a new failure in CI for linux-next and here is a fix and an LLM
created s390 variant.

The alternative would be to skip this test on s390 and write a
separate testcase for s390.


Christian Borntraeger (2):
  KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
  KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on
    s390

 .../kvm/ioeventfd_posted_write_test.c         | 194 ++++++++++++------
 1 file changed, 135 insertions(+), 59 deletions(-)

-- 
2.56.1

