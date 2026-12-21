Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882821;
	b=TP9eIVEPeqjHKeJnAleAwBI+40xedmKIwLWBQheMQY/c2EDXkVXaBnYtcaNT5GGZANxp
	 xs7dDOye2eEP2rgtqq4U+PIpQ+kjG/agA+JX2MKlJNlvsyvxQcpPndMZ7qXcZeVuN33yP
	 615TUm/Ey976hhQALjkJnSQdDF7kVQCugFF9pt31TVTiINqekGB+ZQ3+C1axLpb0IaCYE
	 xzC8Wp0/V8hX/1dk8eWKYyLSm2V0hxffFDEzY4fHkF35fjYYNY6L6LVrYaQ7PptQUMNBU
	 S/1lDuX2fBZY3GokNntWApc6h3QB6Id0CQ4XW5szGyjsnqVGEY9v5yaBOeqK95RuNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85lt78N5f307dkuCFWGpqZ+5TmLqIpbf582j+Xnr3F4=;
	b=YkKqDOlNMSxJ9khfBPzqMQRdJoNUR6fkfigzWxkiLN708dceHhcBnzxdeMxID5Js/+BR
	 mjtKeAMi0IfYMo6bgUSP/bAAer8BnKEeJi6o7Z+INASxfmIrc2m0Yo6mxAHmXS9o8R+S1
	 eRfOraGnvJgwGaO1Uxv3D7HgBij5sweW76TwADb1HTGQ39XwXYonN1iWkOg/1tcGuSiyC
	 Uqnz7lIjnNjFPXVcda1DTbnUD+TdFqim17MJ+SY0Jh+5jg1XdKlHu3hpR4TabyrFsNMz7
	 0bf5EulZ/UFfc8Ubjfr4R7/rrfpzNQOBknYLTXGRmrPV7mSt9clRMpfQhCLWilzB64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KBRTqfoT;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72121606A698;
	Mon, 21 Dec 2026 19:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72121606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KBRTqfoT
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUFrw2024079;
	Mon, 21 Dec 2026 19:53:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=85lt78N5f307dkuCF
	WGpqZ+5TmLqIpbf582j+Xnr3F4=; b=KBRTqfoTTQtbx7n8BRWzleb0guCmELBik
	4b7bbq7ewvkbeY8D5bMM5cv0Z94Vgbp0yJXEKrVVIdCCz3NdrJErOv3PwaTs/taW
	sZgjpEkFio593UhuDMGwoPLPabK+ConCPI8wB+5f44tS7yLKeeoaepbIeoDrZfCI
	IC0HIkE8LIWJqI41XqhXjfQFvYcllltZ6bQ3poj75uB52kD8c6Iq7nxuB+He5Ezy
	XQqlW8Gm16xDDLLFZ2oisGkY3BbMe8F4tlfie1uxncbLGnpMjw5rYbpEuNX7ScsR
	Tk6VKeACxRODzAZLi2NYmgrzRi1bJlZgsV1xROHeWZt9dvfJyK5hQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueqj87-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:40 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnOUM3149634;
	Mon, 21 Dec 2026 19:53:39 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mve7pt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrcP327722452
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:38 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5858958062;
	Mon, 21 Dec 2026 19:53:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88A2F58052;
	Mon, 21 Dec 2026 19:53:37 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:37 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v5 7/7] s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
Date: Mon, 21 Dec 2026 14:53:30 -0500
Message-ID: <20261221195330.160808-8-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221195330.160808-1-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXzDHw8ooWfhwq
 juO0kkVAgw4Bsam1Vvj9UR6sWwlgzkb92xO4BagaHY9p0Rv3Bl/NdsiM6DrUDE6sVD3QxcnPo3D
 +NRx/q6NBUMBLd3xAZSYTTf0vST+LLSXa9QpoVMuyX8etoHu3tdQQeK+1kLw7fyffXkoEQPvafK
 7cUihKztxPwZZ9FdPP8C/CfAPY+8iO+p6dl8O3zsSAsM7xLYQQX3ceWD2jMgw/IJU7ExEW/xeL5
 IkT0ZBSS81ij7Y1eCbWS6p+xXiLc5kZDTOsd83peiffgEAU9MZkDf88hW+hdKLsH257Eh3+/VpT
 l8yvqvhH1jkVdC2VyA9iI4EFvsB4raAadCVRAl85rtgrYP4JRqRB8567ejCc9M7RGgmczMcM0i7
 TEF072hTsEs6TX/Rt6EzaHi0AHoStTjQXK5lgrN+h0Ztc6UsXO8qu2WXIUu9+auwOJz+MXGMv1m
 13a11e/LJEivVqkkQUg==
X-Proofpoint-ORIG-GUID: a-F_CyQhDY3vMO7sgvSvWyZkAozN-cDI
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2983c4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=jAt5QifjKkGrLqHLoXQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX1PtJ0iNIzXCf
 5+bLUteEp6XVh37J6qCloAXyvkb5KS2GFFxeWa1TkKGIc0LfFC4FlZ1S/0zfxtZSK+6k/IOIeXr
 5VX9H1Z6N3+O3stpY6LxQv3nSY+VE2Q=
X-Proofpoint-GUID: a-F_CyQhDY3vMO7sgvSvWyZkAozN-cDI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045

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
index f8efc700db2f..eb3342c5face 100644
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

