Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862446;
	b=gDRsJwIH1yTlmfAxWJsizovPPmy1EU2Xa8z96x2vWF2amlD/B601sV8Kq5qYiWnVigoy
	 J6tv3kB6Mj8wF4QCuCRDbdQMSu6eKYiVROhh7pEtPNT2yXIWDPo2yo5ceWNONqK3OX2fB
	 atoTJ+aB8ZUdQWbnYmSOdkHI1XW6GglS+PjvQxiL5Uyd6wAt7AN41UC3KTrjH0DtR8J6+
	 Hra7WRGMhc4OEDKSsqhBTMH5ipvBZFV68ctyT2v1qs1NK4zxQBaVVGi82JERJ2tU3uSQz
	 vDRIh8P5tzE1QJazKzrYT8CDok3Z3JveFozJwFRyNG0Et9Dzn9P57TTv1lCOT58caNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=65/mFwQ2EZTowqbf8N17qUAjq0mQ6iTDBNMnW3+q48U=;
	b=gLnpVpz0xDN6ynnw+kJZBjv4dS8d0w4gK3M/JsXKB25vPAFWO7HpBmIUAm/PJiyCs4GG
	 UIElDHURvdINMwFlRq3zrJGlII9tFlXRCysAUx2Zz21hnFQfGO9PlguBgHIkE+PD9bh+T
	 xDoK+cFn7MbyCiE2/awE5xeJUCxjY7i3/QYAPioGnl4iKyGFpfqMp4bzODA04C9YgEUnr
	 Uyp0Rs2OfZjSwUT4FwR1K/YtCqBv6a/PnQnWFqUL+rYhUrCrMeMFLyjEcmEB8gGUNtaXf
	 E3wxrmyTRBZC6Fq9qkhgCmIrgMzSnQeo3qclBSSNfeHNmuXFuKsjJ7BMAcWNA1siIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RpzpBdje;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA5D606A33B;
	Mon, 21 Dec 2026 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA5D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RpzpBdje
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUHiL1417020;
	Mon, 21 Dec 2026 14:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=65/mFwQ2EZTowqbf8
	N17qUAjq0mQ6iTDBNMnW3+q48U=; b=RpzpBdjeYy4UTVF7IPj5mGo0FmwqR4dHZ
	7X36c76DHNQQGip79WxMUsmgQAgl3GWXV0N2KVwlabIVAiroMwaV6PCyumKU0Yhi
	fRitMe84NF6lTLdeo0iE/y2XUJvVO/J2TmH16bbAxJqRvNZB3g8Z9PEw/FjeMZDV
	WbgQM0vFJC2HkzbxOP/VzJ0rk4GaUcMe1TjlxdKUsKlNrRBU6XvFCHfl1r4IWRvW
	EFYCf3hxhVsU0Y2ACC3vwpl7vBgrUf+z59P3iXGSgX1LHcInz1BF4a3uHAcl17Vn
	7x49/gNct3NdMZnmXjMbAb1NxZEzUUyh4HWLAUIYgjkg0it8d0f9w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkuss1sk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYKr82224412;
	Mon, 21 Dec 2026 14:14:04 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvxad-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE4Fa31064720
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:04 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 103FA58068;
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3FC9D58052;
	Mon, 21 Dec 2026 14:14:03 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:14:03 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's APCB
Date: Mon, 21 Dec 2026 09:13:56 -0500
Message-ID: <20261221141358.48320-6-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221141358.48320-1-jjherne@linux.ibm.com>
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6rTLfxzKyFYm
 1Wc+D4RdaMF52Stl4RvAi33OuhBPDOAawgP4Z6EYd2Dla7wPwOUdNbPXkQ+Lg8YlvusFeT7Vx1E
 gcstRpIXebETUVqcr7vFpd3t+zyk08ynlTAmRRJNU2FuRkctyxlXQEATsWww/EaYOLDkRZhSPcU
 8ZSMEsVlEXMFmIk7sB42U9+s4Q3fGmKQEtTfuX9Qvjs7bqydmgAoYw7DoI7rkP70X1eQQMkhbw3
 2LCGpZGWKkubnPPeDYKmSxDJDkHraTEuKtSKVFfjIvXlD5mRz9egiFnef+XpRziVmJFBqr3FWJI
 GwoMDN0gXG5gOXl6AF5c7FdqZpIj4XeBzbfEQxUUSUsuF6T5GCbnI/1iH1vYUcXYQX3gkk8jsIO
 rEHXErMfeMX/u6NZKLpbIUn2GgblcCoVwUVTU/tGmZGwp1gNPEA5to2lvu3RJW4BzvDH8Wo88WJ
 ndndLCcJ8s7aR7b98oA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2+wIciKlMSo2
 kcsqwzDW5qeE1Bjt8IJiuXqwnjhiP2onErkyVQzHH2JKJAMy+j+g52Y2w4S+I5KPb+/PGrLa+x8
 +fArZtv/0P3hoEMcsepdbZqeybP3/Ww=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b29342d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=xeq00XuGDnoCitg7pF4A:9
X-Proofpoint-ORIG-GUID: Q8xdX1jpKJc2UTEIc_k3Zr-z8EyR4IlO
X-Proofpoint-GUID: Q8xdX1jpKJc2UTEIc_k3Zr-z8EyR4IlO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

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
Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index e436078a3145..6e0a3cd94cc6 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -631,7 +631,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t *guid, unsigned long *uuid)
  * REG[2]: NIB
  *
  * Response.status may be set to following Response Code:
- * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
+ * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not in the
+ *   guest's APCB
  * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
  * - AP_RESPONSE_NORMAL (0) : in case of success
  *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
@@ -690,6 +691,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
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
 	/*
 	 * A fenced queue has leaked host memory on behalf of the guest; refuse
 	 * both enable and disable so the guest cannot cause further leaks.
-- 
2.56.1

