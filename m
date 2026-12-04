Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375505;
	b=UWOk3RfTZQLnclK386BZSsbWH3UeOfgpAvFX5wIdaIFjNrDKnaq7k9RTZ0gWMCyzNn5A
	 VnBlbRL6ukswdv9EpszF4L5wjsC9Zj0X5Sw1heI+ENukthhvajPKtg8dYSobwDjcmVCIy
	 NnuHmasKzKpOJIbet6Ca0cUjYZ6lf38pGwRN/hqvJdoeI3xZkxby7zgEUbJ9DjfMavMsI
	 wdnHE4hPphCISDvYxj81j+l6Tz1Nl+IglhiG1ZeohLRD42Oe61rkHnZL4AfI0lKsjRkpr
	 dMH1IgYNs5YnkAIAqik6Vsnts+bhzlPj/omD57HIrTr9Fuy6eIWGuJR7BvqA3U9QEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pw+YrKKwAwVtz50NxpW+EAnFLoUT/2yBFa+BF984tgE=;
	b=qq1kcSHEsuh2iwUu+0LalIPQnHxNvMPKaAkQpWjCNFPZRwJ0nf0NkITzxaRf/TlYfRPk
	 70YhCv42wIALwJfiYfmDrVwK2ePiiL5yc7lvgMSH0Se1IIV2M0CCkOsWXndDtPjYh1WW2
	 A3taQ9CNdScOrv0SBkD6AvNgGDBWyZEql8Z0nYKit6PdFzVgJGZ2zMhg1Epaq2owa+GZq
	 1+N6PbjY4/htsbLZ9G0CvKTyV7obeWLRIglVu5szoUqjl92QVia001m05rasxTSMhYfeS
	 WDkB0ks/hk9mIgP0kz87VllyyRHZOeOBOCQqChUJq6CGnz7pNPXQDpIzI88D+meseRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EpKTfJD3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE156606A322;
	Fri,  4 Dec 2026 09:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE156606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EpKTfJD3
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Z2Fo1276590;
	Fri, 4 Dec 2026 09:11:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Pw+YrKKwAwVtz50Nx
	pW+EAnFLoUT/2yBFa+BF984tgE=; b=EpKTfJD3nhb8/vfdYShop+3IJxYS4KUli
	j4Nsxu+0MKEeVME5WW3BY9mLbZMmcVJGGU+A2z4Xn4nLAOGQeDU2L8Yz/GQK6nAT
	GxX400Lo47PvBlDnMjVDFwECoYeJMF+aYsQevgYgd55y+Yjr1QWDeXYBdAmLeSCa
	T3xQbtf2PdNOU7s/TUc4M5HHY5hauA1CW3zEHCcTlr0DKzmOs+6L3M4fwnt0Ausw
	tGxQGCvqbws/+uEIr2LdbqXJyWy7nUJz54Unna887qGmw0BTAQ3NBaqpg4wxPdOG
	wWS0EsNvgqosNIWhQIPuDAjHXT3VblJXKolox0eFV9a/xSJL4YtJA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg0n7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:42 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46Nw7K610005;
	Fri, 4 Dec 2026 09:11:41 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajshyd8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:41 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49BeWA17105654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 09:11:40 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78BD158054;
	Fri,  4 Dec 2026 09:11:40 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E8D758055;
	Fri,  4 Dec 2026 09:11:38 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 09:11:37 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: [PATCH 2/2] KVM: s390: arm64: Use a sequence number in the s390dbf name
Date: Fri,  4 Dec 2026 10:11:31 +0100
Message-ID: <20261204091131.150681-3-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204091131.150681-1-borntraeger@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 3pH5AaBnDA-9jMdIObjghyyZLeztIhQ9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX97LpBJl/959k
 E0tmb+Eyy1QgVHSEUJyW653Sn1KTWn0utgBNtGuCFXiFRnKphblamk0AzShIut40xqdBLTfV1bZ
 b7peu4cAoD8n8knhEKGN9jNcqVOVVNk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX/lmpnMJap6Zp
 F5mY99x+1EdcydvKrnIywIC0SJLv7Io5JyriSXQhxH7phjVvB2yQUWbCSqlEeuJqsBXlaEnsl5d
 4zW08kd2ddrRizpAxcjbRMznWi/xFvUhYOBwdDIWcwo126I5ZRHoPktHyR4NdKeYHU/2M4ypvGi
 W3yQ6DuazTPW1VoJZc1LqUuWzNeSsj/uM04xLLVMhF1OoUZzJ8oqXzEFpWYlKzysHGWTkTJzZ6g
 YE7vnvDeoNxy33b20/htI4Zb7OzUlQTR9c8b7Y523S0uIMxQv6qZGDNboStZWQ6VOLVNut0Z34w
 EsQqXVXwv9HgX01K27PBD1sSkW/r8QjDK7Tmqo8zdNLIymE+TG0b3XlQvNo3zYsmlsI9yZrhQ9w
 xFnWOpgxXWvgMlfLschnI++4l3OChkLIkv9aqA3ev1YaveEMQez+9U44ja2aRc4zfnMCWI1avIe
 wZWw9TigkcoBI739thg==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b1283ce cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=9_j-YSBRJ8mpEYzC:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=EJBSXT5k7feUAloKMY4A:9
X-Proofpoint-GUID: 3pH5AaBnDA-9jMdIObjghyyZLeztIhQ9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040036

The per-VM s390dbf area is named "kvm-arm64-<pid>-<random>". Two VMs of
the same process can still get the same random number, and debugfs then
fails to create the second directory.

Use the new s390 scheme.

Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/arm64/arm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index bd9d85235f438..6fd0ba2061dcc 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -106,6 +106,7 @@ static int kvm_vm_type_ipa_size_shift(unsigned long type)
 
 int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 {
+	static atomic_t vm_seq = ATOMIC_INIT(0);
 	char debug_name[32];
 	int ret;
 
@@ -121,7 +122,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
 
 	snprintf(debug_name, sizeof(debug_name), "kvm-arm64-%u-%u",
-		 current->pid, get_random_u32());
+		 current->pid, atomic_inc_return(&vm_seq));
 	kvm->arch.dbf = debug_register(debug_name, 32, 1, 7 * sizeof(long));
 	if (!kvm->arch.dbf)
 		return -ENOMEM;
-- 
2.53.0

