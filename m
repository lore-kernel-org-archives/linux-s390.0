Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644769;
	b=DrNNfXso7bJsmxjJ/5tsTu4zup+qmJjfWXdJoE32EQlKLmYyOelbGzQjEeN9ickr6LXs
	 jNrp82awCQl7Fq4y1ffWwvd+YSRzi8EU631DgLrV7m+dhzMMNLwiZIDEMlGknJ1pQdOkI
	 vSUVziV4+pg2ETryyh/WtSMCoGzV5/zZlinDsGFySYeq8ja/9krMJX1RFI9mOa2lBkhvp
	 pXlLvHk1uaUfCjw1QRUBbU1K7aOwCQhZYUzNYXYoymcaD0A/WXBKyAaDSoj3D35P+X/1d
	 YqNr5Loy9XVB6nfM2Ao/gfNNdxvXmE9HIIYoDbW15mu+xrp8PrBK7Sweh9J3we+b0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zkFcyzXKALf1sLhKcxQJ1V9x6uuYVfT9OaRu2Ppb1qM=;
	b=UZLBFGZso2jc54/N8cxE/4mk+fNRAvlp73Tcp70znOrMWydY0grTGZD09yKxr8OZaIv2
	 YqE9MtifopAYt8JzuOhyu/LXj/eIbrSQx2BwPQw2pXQg2SNbuYg5ucygzncmnDDB7tK7e
	 7W1i6n2Rx4UpxOZ0lnMjJBDqMzdkGojpKsNFOV4vQ0pR2/nvyRXMOW4RTJcnGmJRsgjix
	 uioyNYyRYJ92LEkSW5J3Tp4kqBRKXSfnHbbrMpl+Eo9j7HQMfGDBVGJePO+3y3x/XnHwC
	 BM78E0yyJhOiiBS6BHWwddxOUbHSqvGG9XXMvvBxlv88e08vPTfXx0WgYlPfzRpnw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=st10L0N1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CB5606D985;
	Mon,  7 Dec 2026 11:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CB5606D985
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=st10L0N1
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUrla1913736;
	Mon, 7 Dec 2026 11:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=zkFcyzXKALf1sLhKc
	xQJ1V9x6uuYVfT9OaRu2Ppb1qM=; b=st10L0N1M5+Qqf0O0uFmaCVKJu+Tl/NSk
	cVj9L1HGJQJaLthRp+sG2Lk+aDMMQxKsprky/OeWCAJV1az7nKcccWcAXaDiVhbp
	rQwka3flEPMWtxAZDYtA9QOIQ6uAyplD9Dnb/C4LSSeG+uL+CsrSFnnESQt2ZBoR
	Ko/XiO37+GEllpDo5/9JORkELYGa8F4waBU7/A7FDVXnmCFVwnuR7VXsQXZ2ep7Z
	NCY3m6WBivEAsSyN25swiyos3lE6+EIkve4JsbF5EfOHmgasGgpf9xZk9GsYbTzM
	Jv2hW8adRgTLb7TP888M5Hfz+tXITfaLNgboCr6EYWeGM7IX0u8Hg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0cjc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYKli3471736;
	Mon, 7 Dec 2026 11:59:26 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4us7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BwV1V30147234
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:58:31 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57B555805A;
	Mon,  7 Dec 2026 11:59:24 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8ACF58056;
	Mon,  7 Dec 2026 11:59:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:59:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v2 5/5] KVM: s390: Fix dat_split_crste()
Date: Mon,  7 Dec 2026 12:59:11 +0100
Message-ID: <20261207115911.155224-6-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115911.155224-1-imbrenda@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b169f9e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=vrwSpWrq_QCKnBXoLO4A:9
X-Proofpoint-GUID: j67-OYYm52TF5pCk09Qa85NpqOsnHkXf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX7AoxpcBKRycm
 jqxrTnW0HUlIPT61l0CG8+LUpT9DS6BqSkFYurLtzJoWKwFdOy9E3uBLC7E8HOi3X+CltIOAbId
 /vA/W+0PyTJ2c3ZcMRCWOlJcStFMfU4CAUN1ZuG50B0/2c1Cha6wPrts02QD2nCi2Xj9avUoBKR
 CZNzv23xgKHcHJtNqCxZ9hcl0oZjxGX75mvpA/lkAVQPoSfKJ8JXbXf80pvMeBbob/u7pz8/ZQr
 vz6wbiZBG10lnkvHKbmD/eXUC7WFis3PZA9NqaIIKmrXViQih/MCKnOWY3fWTJJRcQXP5EhWXGF
 bncZlPlOp8MisB/GHHsjrM/AixTWnsAps07YNd4/H409G6i0qBuuECZrycCMFRzOf8FxPfiyphA
 ajVLhrk2Nij4Q4nABdxrr3Dd4iyAm9YCDxNGekOCr1We+DlWFVDVTwvo7JETIUn3fL09Pfjxy/h
 S3cJ/6KBit0oSObareg==
X-Proofpoint-ORIG-GUID: j67-OYYm52TF5pCk09Qa85NpqOsnHkXf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXz+TQMyWKMaU6
 l+Xwc4k8zc1maVRoebFGuap9ua4cWIO81Lx28y32D7aiAHwtcPc3KCDpbdIjtZKHF3itbgfCew6
 UTEA2qUlsAaKzAsNiQadfuxtxvDF1Ng=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035

A large region-3 entry (pud) might have stray bits where the segment
index is located, which is not a problem by itself, since hardware
ignores them.

The problem arises in dat_split_crste(), which assumes that there are
no stray bits. The stray bits were not cleared and could have ended up
overlapping the actual segment index of the split table.

Fix by clearing the segment index in dat_split_crste().

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index aee22867309c..02bc874d004f 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {
-- 
2.56.1

