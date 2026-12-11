Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014403;
	b=VsI1+DZV+grfiCWFRJ9zfZ+IeqEy4XMQ5Xhal2bzgXnup/60k68K05NLXots1NtfZa9J
	 pTn3vy1Rn2i3YK5XzmKAieRJwpRjoU3k7Jhm6Tr4P3CTsr0GIdoLJxuhFm2vE62JgBXsp
	 OlLXPckqqF6W4ZQSMfkp72GcGbFXF35qgcZ7/WETzFsKN29nWoAU6BvmVP9M9Bq8bX8Qf
	 QElRQdiczXtvJdEK47qkacl9ZrF7do8OWa2WCY6KAqHn6VBLmZ49Zw2frWHQh0BIdMLmj
	 OnGZDJ8vVxkSX+tb8jZyyqkru9qu2X/d6tcrZbVaGIrk7qq8ri/EgDUqXXYF7eX1tWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qMxtHgs5C6WhigAH4gbAH/LWHRc9mTnPLswcnXfCzwU=;
	b=2529A5iLNkWzVAhd8RDcHGjbNZmeI5+juihMYF1XnYVWx5ckyCMzQPUo6s6RJO5+R53H
	 II8iakWzoEe+dutdtMMJ529oS9RHZjVOSIoNN2wh8SXHSuyJLKxF97YhFZs6F9dRQKJiU
	 QnFHOHjpNHtYebSca+KYftmPAc3LXrJF5g1zd8wPLCti50Feumj7HZgeVihxdfveikhht
	 IhasXm2lBz+MIe4osRLlA7jmsBZUfHlmzwDMKwQ1zANwY07JDRrRAiy8WJtU9ylQ5KQlQ
	 4Yvd3dlnP1mddHt2OjeRTX3s6PtO3CKwi93xtXqVnE6e1OJ1I6YqwD0stWbMW8TYCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qZGFuFb3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B07C606A6A2;
	Fri, 11 Dec 2026 18:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B07C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qZGFuFb3
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0HYo243712;
	Fri, 11 Dec 2026 18:40:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=qMxtHgs5C6WhigAH4
	gbAH/LWHRc9mTnPLswcnXfCzwU=; b=qZGFuFb3J/V90sb9nhiGFV3rIJUK+DSQJ
	WUZjkV8r5xjVIrLOXgRw95+bp95U+2zsM7/cyNlKzFaKQz91uhzU2YvAKET+UvWZ
	mAhovPABWOBAOC9YKh6ClN+yEtaHDrE3vzLxuEv/UK84CpPGMEV+fjo8IBToK31Y
	JVJV6x9C682MLVHf8mw68OCm7IIIv33wpE29SXxrZmoodSekWiIUs6QVXenCGMd5
	OyuGvhZIvBDoEuDIHMLtEck+Q0vADAVDkua1hxUttJQQhb02diMt4Wsaiw0ytkmO
	X4RsRJv6qDln/nRTUt5U18oKyk6W/QzCH9aQ0ZtSczAnQolC2MrCg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r8mys-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:02 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Fj4810013;
	Fri, 11 Dec 2026 18:40:01 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhedy5h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIe0fA29753866
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:40:00 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B86E058052;
	Fri, 11 Dec 2026 18:40:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E65895805E;
	Fri, 11 Dec 2026 18:39:59 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:59 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's APCB
Date: Fri, 11 Dec 2026 13:39:52 -0500
Message-ID: <20261211183954.526982-6-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211183954.526982-1-jjherne@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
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
X-Proofpoint-GUID: AkTyankoArPsNmrh_Db31bgT5Dq6M55R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX0V1U9yFZDOLR
 CDTVrzrri2ktCiEtQmIt+flvMFo2rZoGxWqh2eFD1mTB+rZBnOrgetkdGgq0ctl7ZxXHjbTXB52
 afmx40g9VGQLi7CXrTc2eqTyn7BkFeHoX4e/9mZhsJEM3xgDUFCPG04stVrxuZ/OmcyKytDOBVD
 YKCB7nFTwhGvaqjYyOCwxANQGJkxrNR4bvYQAvqt1zyg+03kWSlyISeUqM0TWDeNu5MvicG/nTz
 LAaNPPdg8vGSTzT/BFUvibBdrszn/D5dOUusU/I1bK7dHkubepU587bhAYPWzKpC1vrQX+F8I0T
 Co5O5D1RdqltI/oUUB/xw1IWxFkQjZDxyKjtpHRHLeyS9OSJmuKfHlP6sKfYu535kQC+BYHt6LU
 lUaqDVUKrAhQzmIn9lZ4kyro33QJgQGiE9EUcsuyiskQEY7r2pw+sfzSjjpHwA5W9fhVKms1rGs
 0uW/NtnwIjevA1/F6Gw==
X-Proofpoint-ORIG-GUID: AkTyankoArPsNmrh_Db31bgT5Dq6M55R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX9cYtL6Sv0Lx6
 XwXm5SEuT+23dZEzzT2fL+yU67I7mZ/W5M1bu1gQMAaSdC00pzxlrAI2JuRqrOLZap+zM4VQlLJ
 6FOFrghuh7irSOI1kjYPCSX/A82BxSo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1c4382 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=xeq00XuGDnoCitg7pF4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

handle_pqap() looks up the target queue in the mdev's queue table but
does not check whether the queue is in the guest's shadow APCB. A queue
that has been filtered from the APCB stays in that table, so a guest
can still issue PQAP(AQIC) against it, pin a NIB page, register a GISC
and arm interrupts.

A filtered queue is not available to the guest. Fail the request with
AP_RESPONSE_Q_NOT_AVAIL, as is done for a queue that is not bound to
the vfio_ap driver. This also ensures that a filtered queue holds no
AQIC resources that later paths would have to clean up.

Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index bd0c6fe686c6..48432da2e1d9 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -623,7 +623,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t *guid, unsigned long *uuid)
  * REG[2]: NIB
  *
  * Response.status may be set to following Response Code:
- * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
+ * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not in the
+ *   guest's APCB
  * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
  * - AP_RESPONSE_NORMAL (0) : in case of success
  *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
@@ -682,6 +683,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
 		goto out_unlock;
 	}
 
+	/*
+	 * Don't allow the guest to operate on a filtered queue. Filtered means
+	 * the guest doesn't have access to that queue.
+	 */
+	if (!test_bit_inv(AP_QID_CARD(apqn), matrix_mdev->shadow_apcb.apm) ||
+	    !test_bit_inv(AP_QID_QUEUE(apqn), matrix_mdev->shadow_apcb.aqm)) {
+		VFIO_AP_DBF_WARN("%s: Queue %02x.%04x not in the guest's APCB\n",
+				 __func__, AP_QID_CARD(apqn),
+				 AP_QID_QUEUE(apqn));
+		goto out_unlock;
+	}
+
 	status = vcpu->run->s.regs.gprs[1];
 
 	/* If IR bit(16) is set we enable the interrupt */
-- 
2.43.0

