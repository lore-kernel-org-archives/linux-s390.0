Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014405;
	b=o5kAerFdp7Db8Cxm8vfAYlTk9eoeKGBbYRQoKr1DJZ0tS2uMcVeQU5w5kfT+MWcENmnC
	 jYCkNyfmuUxl+uaAoEBum3LnJhF7KuZU87T//8wwSP4B9ORj4xhhII5ap83dQv61XwobP
	 ZraQ/UbNC9PrlDUHlp90+EDTYAIKpmhB9t3Mo3SdgcdxRxgI4aBhOOwjPkIBiiGh4aYUz
	 NnHqcVVfEhoAuYK+2ehSBSVWFCKKi7k7S/M4HFLfy3rjtyZNkuAiDvlsTfck+RfTx6Hc7
	 +6l8y3Qxg72Y+ulzc3yPrt8RFK8wITeeXbyawgjPs+Lp0MAAR+nwRdRjnd6/LGZiWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=peO2McmUASdIdTHdeNadkf3FUcdzzt8VUCAToWn8eHs=;
	b=3CZuxSjnMPLuwaTJeqlAjy3JNffAIjHNlrv1Ago+RRnobuZY2gPaqNbedozTf3r5Cyo1
	 3s4r0GzCOQbLxZvmAso0RGg4YEn4LMKjITVEzBdE2ECRkn5Y2X5Vnr+7i3YWRWQmkL3Nj
	 9IuOsJsWnlxL50FcX7w7c0XFax7LhOTBbE/UZr6l9AmuX8/HZ7ylSjkpy52wWPwrZEflB
	 /5Tc3LHAtYWimaCyaBZFYAdqpn8HBxaGr77ZQphKEEm57jhD0PAC5NUzmHhTM68QEnrzU
	 XWHTCYTgk2moW6tI+Qn02MKKRKtAcJSkDwvXIQKaXQ5e6on4vMD/oAjAAL5RBUbhfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UbS3xMyI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E446606A6BF;
	Fri, 11 Dec 2026 18:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E446606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UbS3xMyI
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0Hnl654045;
	Fri, 11 Dec 2026 18:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=peO2McmUASdIdTHde
	Nadkf3FUcdzzt8VUCAToWn8eHs=; b=UbS3xMyI/1BFMljQUy79Ol+O1tUbKqyj2
	YA73OLq/L75xRK4uTfqqmK842UfdlHs1EaUIst28vZ2FqUJtQ1KoCfMwPRYHvhva
	Ski0JFk5ORpvl8eDx2/TUN4CfB61eCNFeQLCZY5Fh+iJXYHv0UkYzqbQ+NC9d644
	a9/sl7Yn8ne/U8PL8RDYbXXYolEvEkp8BdvxDORqKA2cHDplWUd4Iv2Ue4MXwG8z
	keC4CFEYjh9RTgYUxnoyl4+twOfvquEL0fP1zCQ5/i7rcp6ChfkyOqyiI5eGJh0X
	RgvY/QGlwj/3zvoABu0/hbmi+RDEdo0RHGZyzkHA9TDuHTrLhBPcQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy857vk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:04 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Fj6810013;
	Fri, 11 Dec 2026 18:40:03 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhedy5q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:03 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIe2PU13894190
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:40:02 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 92D4858056;
	Fri, 11 Dec 2026 18:40:02 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1F4658065;
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 7/7] s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
Date: Fri, 11 Dec 2026 13:39:54 -0500
Message-ID: <20261211183954.526982-8-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX2PRgccstekPD
 NWnmTtjRoEi7jjZPjScHNn5oAOVq6faaIPxv8u6IBucSVBeSgj0dW6YPl6AlwbPSqN1v2w3ZW2+
 Vxpw0Vlxz0D+dp493HJZGieHsfx5w5I4xcOeJ500LB7jK3f+ppJQhN33bn39pBzj35oa9d1nsi7
 lrh+KkHeCEz05ysj0cunkt/I38WBg0wC6w1SnVmrKCEqVrGRDUowjOLK3pQrDgQ7NICr3B59E2W
 Z3X0BlLTojCK8dJZlqkb1Hv6QIEEqPhLAYzRoZJr0Uy+uXkjLztE+wBcTPb19EgZ7FiZMYpBjNY
 hYIrVwanM2Zuzzwv6Snf/zsjwhfUSB187YwYBCQjpua9D5VRlzJb6v/8+IZgy52KajKX06zuKA9
 2Z16e6wKOUH/M31E3/35zAy3zuDhrLb7XclNI7cDeW02H+HxZ9wsLA6motzt5xoB5LsaVr9+r1S
 FiIL1123TddxwK6wFtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXzxwU4niWcfkr
 V94Fy7qWJmv7dBO89c8WMBdUvU7YfWM+JEIgeUzEi/lrc3XNocq+kX5beR/dSVBIwcr5wmObjxL
 67obVDsex6QxnX2rwQIlQEM6tSfYbNA=
X-Proofpoint-GUID: l7F_nWPmndOQhP9sC8GnSDgTUNm2HCjk
X-Proofpoint-ORIG-GUID: l7F_nWPmndOQhP9sC8GnSDgTUNm2HCjk
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c4384 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=jAt5QifjKkGrLqHLoXQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

When the guest enables interrupts, vfio_ap_irq_enable() pins the new NIB
page and registers the guest ISC, then issues PQAP(AQIC). The resources
are kept only if the hardware accepts the new NIB. Two cases are
handled wrongly:

* For any response other than NORMAL or OTHERWISE_CHANGED, the code
  warned and called vfio_ap_irq_disable(). That issued PQAP(AQIC) with
  ir=0 to the hardware, switching off the guest's working interrupts
  even though only the new enable request had failed, and then freed
  the previously saved NIB page and ISC. It also never released the
  newly pinned page and registered ISC, so they leak.

* OTHERWISE_CHANGED (interrupts already enabled, or a prior
  asynchronous request still completing) is not a failure, but was
  logged as one.

Handle every response other than NORMAL the same way: release the newly
pinned NIB page and the newly registered ISC, and leave the previously
saved resources untouched. Do not disable interrupts in the hardware.
Log a failure only for responses other than NORMAL and
OTHERWISE_CHANGED. The status from PQAP(AQIC) is still returned to the
guest as is.

Also update the function and case comments to describe this.

Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index fc39721f65fe..459aadde16e5 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -459,6 +459,10 @@ static int ensure_nib_shared(unsigned long addr)
  * Register the guest ISC to GIB interface and retrieve the
  * host ISC to issue the host side PQAP/AQIC
  *
+ * The newly pinned NIB and registered ISC are saved in *q only if ap_aqic()
+ * returns AP_RESPONSE_NORMAL. Otherwise they are released and the previously
+ * saved NIB and ISC are left untouched.
+ *
  * status.response_code may be set to AP_RESPONSE_INVALID_ADDRESS in case the
  * vfio_pin_pages or kvm_s390_gisc_register failed.
  *
@@ -543,21 +547,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
 		q->saved_isc = isc;
 		break;
 	case AP_RESPONSE_OTHERWISE_CHANGED:
-		/* We could not modify IRQ settings: clear new configuration */
+	default:
+		/*
+		 * We could not modify IRQ settings: release the new configuration.
+		 * Keep the previously saved configuration: for most responses the
+		 * queue is still operational and the hardware may still be using it.
+		 * If the queue is not operational the saved resources are released
+		 * by the reset/unassign/remove paths.
+		 */
 		ret = kvm_s390_gisc_unregister(kvm, isc);
 		if (ret)
 			VFIO_AP_DBF_WARN("%s: kvm_s390_gisc_unregister: rc=%d isc=%d, apqn=%#04x\n",
 					 __func__, ret, isc, q->apqn);
 		vfio_unpin_pages(&q->matrix_mdev->vdev, nib, 1);
 		break;
-	default:
-		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
-			status.response_code);
-		vfio_ap_irq_disable(q, true);
-		break;
 	}
 
-	if (status.response_code != AP_RESPONSE_NORMAL) {
+	if (status.response_code != AP_RESPONSE_NORMAL &&
+	    status.response_code != AP_RESPONSE_OTHERWISE_CHANGED) {
 		VFIO_AP_DBF_WARN("%s: PQAP(AQIC) failed with status=%#02x: "
 				 "zone=%#x, ir=%#x, gisc=%#x, f=%#x,"
 				 "gisa=%#x, isc=%#x, apqn=%#04x\n",
-- 
2.43.0

