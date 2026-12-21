Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862450;
	b=CoJ9EjEpCwXpKnNZ4WpLmKLCtGjH9IEkOplCTIea3nwn2+0Y8hpKRoMIHE9IUsv0iQB/
	 pGA5Uq8qQEzEM0p0iddyOcWoz+HvbWTqXBRfGMSYku8uUzous+TbJVRmMPcb+VP81zIs8
	 OjLDRyw5zzTWb9317V1TD+l+9mOlxdDmkVG+uOL59zTLOqAEoWThKRA5rArZ8luryj7Xd
	 XJOTPC9D8rt6tdPlzD09TylL6zYHKVLJsU+9m66Tn5/186TxW68MzQQAv9888vwpdC4VJ
	 pCUWUFQL+4P0lc0tDu/t/q4R/VJg5p0Lpnn5MwLmQxW+RI5xlHusTojLLSQx8mbVCOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2qeNqQOj3LaPGjbaFtUThkFnduAPm58NAEBIGsNmnJY=;
	b=al9ZKMnyXWt91fwRGYHDWLxeCEh2ZX/mwkY7ILKL/0eKlvWZ7LpxrKy34sEFGSQSpBZJ
	 UY20tmAzcqlua6e6VYs6rvtS/Xecm/UCFL3wPzyG+WHofzdhjnDwdFHt9oXESDAuhTtFB
	 WkkfDSz/+P22e/2RPS3lCBw8rg0APiOgEfMqKFRqPG6sO8iHaAwp87TQKdfZUk/ZnySAZ
	 ZMRtS4geXx7MHSUIoPpWVYl+exeApqZX5bsCUDOWOxX2wQG7hD/8rJa4IdWz/HDJprTbQ
	 pC+j5toVGI53rnASCVmdAwkDD42wyb2GrBpbqyHGqF0JYXAYvkoyeHMZM0G+yJfwSUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OwEjfY1w;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52E260A2624;
	Mon, 21 Dec 2026 14:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52E260A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OwEjfY1w
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJ2G174228;
	Mon, 21 Dec 2026 14:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=2qeNqQOj3LaPGjbaF
	tUThkFnduAPm58NAEBIGsNmnJY=; b=OwEjfY1wDQL4n6nSC3eGVVXvnKTA36Won
	/kAO8PmXaP3pYwQEZPSLenNPCpccD9Waf5cUpUck1NDtwvfSAkGqgWAmhaEX1DHR
	hQ6DCqmt/ZkjoAolOeMICX266iE/GnPsH3xOvpx3dBZvszTpPub+4eceTlYKd29N
	/5cvgGHDjVgYVZp61UGQ5thTCwnyc7H8CgAE9KPm+7ojEt9g/62HrgZlrOGxZENl
	59g10cckAxRhKPbBxyt+hkEiO7OSNZ5XjDMWYYj0kZx6zwGUtXS1MUoS/LUjUg3t
	C4HLkVwMzy0OFlDyUbb5dpgIZp6nhjsoiul7yiOtblQii+3S/juhQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfp893-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:08 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYNIp3214373;
	Mon, 21 Dec 2026 14:14:08 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw899-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:08 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE60F63111588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:06 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7F9D58068;
	Mon, 21 Dec 2026 14:14:05 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 156BB58052;
	Mon, 21 Dec 2026 14:14:05 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 7/7] s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
Date: Mon, 21 Dec 2026 09:13:58 -0500
Message-ID: <20261221141358.48320-8-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: sHSJGJs-6dZWGT-oWIgaESYyF6SPxGNE
X-Proofpoint-GUID: sHSJGJs-6dZWGT-oWIgaESYyF6SPxGNE
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b293430 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=jAt5QifjKkGrLqHLoXQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7cKSW8O/hefS
 CLt8/WLvJznNyZWU0/Bmap9qkqNOR7gdjbJK41FmgyQDeGF4nTSxxrooRyweNH5UFL1sanU0cV5
 RpcRj5TXMsVHdm/WvxWO/DI5oakYPDU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+W9hG1Jmjiz/
 OdKXxCAfEYXb/7EqmidfaPVNRjpxi+zPrSJimqPUqLzT5yKU/OIPYRejvBnnbgbdDi18HZKvDh6
 NqytXV/mVNS8k7HvHNjKdkitBXkhgrBz1jnY8WdLSOgy+1XbMdTwbPjHGYb3J9IrWVnINQqdIxu
 +QArSFrc2w/SZQaXpEpA/qaR4AJatw9ZDOWpZJqJSv77XsQ6WVwjRZZ6U3+YPxrlBEQ4vmw9GKd
 6diQhrgQnO74Czcdh3/YVKRoPH9JvBhElrKQM6tLgPkGjRPxBOSFSOOIdsfYmQCY5lsNCYl62Y1
 QUxg0i4BtSKiPkCrtyKHZuyStdewRfoDEo7IZ5vI2vXHNbCErXXyXHE1BJb8eEInZomqOCVeIDI
 8hXXAZ6Yqoay/PJ4c5jSh97v39eqddMrAK2ue5SG3nDU6ryFRfxiL2aTzAXahDsnytpCHwLO8A4
 USDPbeF1rgdb+a5eUIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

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
index 3dd6f5ef245d..8b30593d5801 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -467,6 +467,10 @@ static int ensure_nib_shared(unsigned long addr)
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
@@ -551,21 +555,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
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
2.56.1

