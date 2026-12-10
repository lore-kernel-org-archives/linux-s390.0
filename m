Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907530;
	b=TLJVcucsG2V1026IV9BdRXyD3HNuvAA87JA6kDHz9Su4XTs1rTmb4z+C6von8nWBFnmn
	 KEtW6v6mXgRtjPnvkK+JoWC9V4HMslITXVQ4Mi2Db0pVu2Zt0Ev4eocAgiZ60hcn/S5Nl
	 PlZhpda5jHl2Fps+Aln/QVJic40hIScwp5gP36d2Gi24kjRwqVkW7yc50QKloo/ze/Qfq
	 FAvPN8puu7JCS0Mw3iHT/ggPEzV1rLgHXq35Q1/VMOb4v3qJ0EK77SNueJX1lFBfKhmLD
	 oEvZlOy6HIjtikQbw0Uy5/bj9gKsQ9rsHY7s9K3t4LFll/oN5rQcrJy7axtjx9rkG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JaxUwPiLksZz4H5vSzDmdAPzezqtS1s1Uw26oHIOMiI=;
	b=LA3k4rzh81bqlLf4KwS7FjjMRCWnl2gV873rZvhKJCDkUSdO02nQp24lJJXOrtvMrykC
	 t7dwxXI7LUPLWHusnlDhPV/v8yqzPAA0ZAOFBun0keEAhPlmU0miH7DopVl8G4+/9hWEb
	 /ZxPwo40rZ40KMie5j47tynEthBdt/jEjRVOh5d9NaW0fjilxR1ys2dLS5/exlthbIgKp
	 axVHB0Pvnm1tXxw/vFwAtzf0MBiVGEUVikS5p+cvlQ4OaPIDUpo2Tes3M4cOvFwlcgVYJ
	 H4c2sRyO3g6obXht+q6bbP3qXA9qEFCgln+h1MWrszRVSDiZEt3jnS1K+BIMmoq/Oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sx3xXBc9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E397606A325;
	Thu, 10 Dec 2026 12:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E397606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sx3xXBc9
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA592A12476225;
	Thu, 10 Dec 2026 12:58:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=JaxUwPiLksZz4H5vSzDmdAPzezqtS1s1Uw26oHIOM
	iI=; b=sx3xXBc99EmXF3UXycYzOW8HWO6DqUptpLc90dn9XLTIgMAa2WdUGgnjR
	6d+YZ+DFr0Y67Da64NIgLDhdNKTex9FXrw269axU86nPdcDkLeRU6T+kB1V0quf2
	YnoluB8MxEIOTs6pg5QUKaqQAh2CuZayohrnwN6Fkl++pcKDsfDJzylf4XvqfnwO
	YOr6OpzDq+tVyo1qdIIiTB2sJ77sixffF/KLMUw6pwk4sBveBqqxAfHV+Mliwun4
	bBcnvKbUp+Ai++vkUZq9m4kzxpgLon2CZ1TBo9QsQM/UWv1Ss0UvmH6NrDQSEg71
	/rV5edtvb5na8fuK+7sunskIoPRfw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r18b8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:58:46 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAniee2877014;
	Thu, 10 Dec 2026 12:58:46 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxgcv4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:58:46 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BACwiTj38208246
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 12:58:44 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 640835805F;
	Thu, 10 Dec 2026 12:58:44 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 659BB58051;
	Thu, 10 Dec 2026 12:58:42 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 12:58:42 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 1/1] KVM: s390: Enable 1M pages by default
Date: Thu, 10 Dec 2026 13:58:41 +0100
Message-ID: <20261210125841.173806-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: 6hmhPFpPzy2M9A8AD9ab2IN1yT9SE63A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX/R9r5/SfeLyJ
 9fqvFPwK7B4Dt3OGcgL0aAHbqRZQdCkmVvGWMqvqRcXyM8O62XIT+EMnwSEnN5Ve/yrTj9dhf0S
 N+4lBHH9qOyM6SnAF15CfV1fV916ZkT7AuG0WdhwWZNmiD+xOcqCdqF9AHS7zFlqgYUuUkz3TCn
 0I5RrC5qCr9U8Gw1QLEQ7C4Z5yC5s8M0Ln6OG2hb5aC6nSctPMiBMDiDibglgOxXZSDROejYjbf
 HBzsRTs1W98r1zHRh/NclQl+kukybkqjKg5LmBm8885nR0ZDhISh1NDwPi1weGDDF8Vm8vngMQ5
 MBPeS7aeWuZdIYo20GIFoEYgqYivza6pUU1QhRuKZWS10ie8OJsH7cSH+eAxI1rqExLfVKTMtRO
 S+V81Y9RoJh6jD/yw2JVnECbG/tuNrPkJ2ty6Fb450zLNdspLz2PoTWKOLaxYZVRTJhDULQpm0L
 9QMCewI2/hxQP31Dz/w==
X-Proofpoint-ORIG-GUID: 6hmhPFpPzy2M9A8AD9ab2IN1yT9SE63A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXwv9TxZsQqiAG
 Lx64nQDC3ayoTeYyzVRlst+RH1aGA0DK2L527UbYi3aFGNz/HPG7EAIvMSlgk+jFj/aDy+veUTq
 ML62vyncVB2sMu45wnAyKyr6t7Dwwb0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1aa207 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=GTA4chkwOabIMoMS33IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

When userspace uses hugepages (e.g. hugetlbfs or THP), use hugepages
for the guest mapping by default. Until now the hpage parameter had to
be set manually when loading kvm.

Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/s390.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 9900a1a1c148..09632d31d81b 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -212,7 +212,7 @@ module_param(nested, int, S_IRUGO);
 MODULE_PARM_DESC(nested, "Nested virtualization support");
 
 /* allow 1m huge page guest backing */
-static int hpage;
+static int hpage = 1;
 module_param(hpage, int, 0444);
 MODULE_PARM_DESC(hpage, "1m huge page backing support");
 
-- 
2.56.1

