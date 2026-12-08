Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726162;
	b=ok3f0X7KORJaWEuLRGm54Gn2stxBF/LJ8bHZXGTbM5OkpLWaOq0KyJz64mUL/714skRF
	 ov4J/T7jh+7uTzk646GOs6n1VaYvifCPje1OgkRg4w3MGG67Pdeu0kMIphh1pGeMTfQw/
	 +NanWlSc2nw6SGzNW4MYzToHk53p5KBAZwvLx9tlzlGLiGarby32uSH/JqagllfIZuf/T
	 EI90posj1P6bKaouyxcFkAhMz3iIUNfkdaxAQ/3Pjj/7+ABmQ5jOE3HHzN9KmLeSrdArl
	 kE7DOlro4he+3k9+k7JLZIYYoKX6r3aHotHQ2bykaV9RF+wCd6JvWUIURzMEd7aYF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y/ieELf1bWDSxR/Kb+MzReQTuMWS/Fvv7QDXhNATD/g=;
	b=EqZP9NhThHUR/MLQRJPCC87qXtnRqPQcdvGP1T238fWG4DdWbc77uF4jA6OjuybpN5ck
	 /e/2L8Dt8gKVlgjshRLLT0uDxOoj1dtfCuXgVU6JGFsqgtHWk6SkkiR9g6u82N3TV8/8j
	 XdlNPtJ8VJfcF1biSVxVmnsb7W2dFwNnUY0QOLMX5eADDcm8hz8hXgqBGwwPOA6qKyX6q
	 XX/XRCa1vmev6Z3JQ6UxNEt3rRGPBtqNH53vpz0sOWFjonFML9IqkQLMY/QLwcLiNCMBA
	 PT3lldGyIZ7/IiYwOA49yOrEl6zdMkwbIYQxN6/dsdduJ4hWWj8SCY7WOS9rIIx+1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oQr1Ex12;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C0A606A33B;
	Tue,  8 Dec 2026 10:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C0A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oQr1Ex12
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVYxx1750467;
	Tue, 8 Dec 2026 10:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Y/ieELf1bWDSxR/Kb
	+MzReQTuMWS/Fvv7QDXhNATD/g=; b=oQr1Ex12liRIo7Uciv+uvashTrYk1QtoD
	WcRiV+UgrkNxuJgy4hba5FZtFjdwqBercQoKEZ+HxfkYPOsbGPuu2iOjgWymfPvw
	BrulYzt6t1tYEl7ubLhEN8t/cnGHfYcsn9QABW8zP5VrDP6Cj46gsw8Z2UoOK+2O
	P0JFhiws8Kwh7NUDHibz6HOMKpxW+Ck1VYctbZFh6kILd22U/Kwl/G2siAmkj5BN
	PTArUaxIUY2OBrneYENiVL4BmOS90RjIQUVwwzW4k4XjrnGX261r7qsxm4yG/oxi
	eEGX0srQ5rDLlmYOF91YJXVwkgrtEfRgpXGuFA4BzHv2BmreI4B6Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jt0m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:36:00 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88J3pJ4102866;
	Tue, 8 Dec 2026 10:36:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9x7u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:36:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZw6Z28377698
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:58 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B55525806A;
	Tue,  8 Dec 2026 10:35:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8AEA5807C;
	Tue,  8 Dec 2026 10:35:57 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:57 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 7/7] s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
Date: Tue,  8 Dec 2026 05:35:50 -0500
Message-ID: <20261208103550.408508-8-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208103550.408508-1-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6mHd7w1U3DvG
 IzOg4se1a3hDHukBGE9uYM3ewsU8S+zxx1+Sjwf0unEfAWWNeqzN+QL/C4j8B1ksuLXQzx3ef8r
 ybtTweCqk250qjAQF2BAWURI97MTWVRr84nPVR1Z5ZDf1ycqNevwnuzib7VXl5BNo2yvxcXlipn
 Wim7ASlwCQLeIbZrVNAUgLX7QDlKfsqx3pzne864/wMe0Y/akv7Qa2JCxRnmV69YkkapnTcTdKB
 9I8v8y/DWYzkILjncVIkGERxOhPsxnoqcZYzF7W721tXpZ5zuKvp97U/yrqlrvjZjRO3T5YNngU
 PrRIWxu6bDd59NtPjsl5eE6++92775Zgrl2hT25EYUU50/+fz1ixjkARnijnGw5EmFeovn0rvd6
 Sn7H2Jyuxc7dlNJFMHEPQI86p4AG1NaCZk54M1WoaPnDPnoDU6q9AXN9GOcjCC//up25erJaKIh
 YoJ3fea0ORC2Di0Tzkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6Gi4cEHyVPMf
 +4nJoJrx+JJEJm94XTEUlOEksRDBc9V02C7vV0TufastAPNkG+Z1QaSaIj4bCKoivp/GWGMfWBR
 6xTwyJ7y5KG4ZoqxB1gvGWx5b+dQ+40=
X-Proofpoint-GUID: XKw2k2BWhmxuww9g7NIh9Drc0XG7c-0-
X-Proofpoint-ORIG-GUID: XKw2k2BWhmxuww9g7NIh9Drc0XG7c-0-
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17dd90 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=jAt5QifjKkGrLqHLoXQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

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
---
 drivers/s390/crypto/vfio_ap_ops.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index d019a2b48f95..fd068bb6c722 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -447,6 +447,10 @@ static int ensure_nib_shared(unsigned long addr)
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
@@ -531,21 +535,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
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
-		vfio_ap_irq_disable(q);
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

