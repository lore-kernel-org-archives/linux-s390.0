Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334340;
	b=jTHFiczrUR7ppr8yIOjK9N8RjC4ziry2iO0jAouhYdaCBiYGpiUEFfIg6KluiVXVxJQI
	 pOA4SqIjRfHcAXsnwyBeR8kmWBBszYIU6/ZaMW9P6dEJxud+V4CnyzIFLtQ7br2/CCdsr
	 +deFgW1VJQy+ScrIF+AQ6XNk3fU6S43dM9gBr1mjDR6Ld1vt6cMxMUNRJTKj1qmlLiwfd
	 GfmjYXNcHeGRi2jgl7h67Oh0/3h1DZT+hBGEGvrm8+7WYB7uag4Zbhino+uMQzwNyi7+w
	 5cO/jik6x5vyY8f1byTABccxhJeZDs/9KJCnX9uualwytKoPR+GqAeFyCp9HuFaFTQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fN2kmFr4TKWl6kfyNDLF/e6B37pRywBbV1nTcZsY3ys=;
	b=tJDCsO7fEIWaO8CuRKqwFdpssfMGwSnMcyCwgbtp+sBhqsQq18TB/kQToR6PoTv3PfCe
	 GXHVhHg9mANFytZejVZcg8U9CX5PC9FBxo4J2liYBP1WLMGccPopz3sWkbO/QVTvMfmvD
	 NM7X0UXScDvCvswPr+XE04csFxTcrudQM7wKPZ51BkszcrgjRpSMY1BgBv43Ln4nkTsjq
	 hq8btj7bq2fpcpFri8IHWQh4g8dFUUZUJoHhtcU9TSPC7RWqNYTk7ez9pRpLqx5iPlk5E
	 au+SKKR07R3D+/eVbrc6L+dicrbgrw1l+zMAp58J6OQ3YO1yj8eaKGxcrjCcx0bI1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="B19olFN/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EC3606A6A8;
	Thu,  3 Dec 2026 21:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EC3606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B19olFN/
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LYjNl341458;
	Thu, 3 Dec 2026 21:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=fN2kmFr4TKWl6kfyN
	DLF/e6B37pRywBbV1nTcZsY3ys=; b=B19olFN/n5GwhGXXAwqZeQXqaknCsAG6K
	NJcpdehVBNsQzqiKdY1AdsrvdebagDuMT6CydEIx/7lUvxQT77ZnEwacKbLNhBtk
	yZXC1Cy4VqapCZnpVlEJBaJOXFnbJE05Yz4BdEI3RJY1usL0rS9Yn4IM/onjuaGV
	YDmiATQjzB0liiRdwmFwNPFOtFqVxtTpWEoVpoFeWsVXpSd6ltwULaFQNFvKRWWJ
	iw/1sSO+h69lUjXgZF2PqXItRMR4QpK4MRXrLl1W1RRc/P4gpnn1nYVTXlqlGwvz
	91o4EGePAunyAW59SX16gM4JfXZEpl9q2Zd7QJFKSt1iRlAicJaeA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbgfd00um-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 21:45:39 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IKmaM944786;
	Thu, 3 Dec 2026 21:45:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9a55a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 21:45:38 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3LjaAD31523348
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 21:45:37 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B6A6958068;
	Thu,  3 Dec 2026 21:45:36 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEA985805D;
	Thu,  3 Dec 2026 21:45:35 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.13.210])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 21:45:35 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH 5/5] s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
Date: Thu,  3 Dec 2026 16:45:31 -0500
Message-ID: <20261203214531.1395796-6-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203214531.1395796-1-jjherne@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX3CVAAuqc5x7Z
 FYs4FdOHBalxrbimPhhYtHKDHYCbBCD3ycxf7IMFSAWL7BIravqJUMuYLdHzZdk71XDYNrnZVzE
 7dlCY9EnUjQcPzmDIlW9C6wIXTT/cplbpec7DLeROfKwTrcUWZM/WkCELnUNa/wSCHRm8GgDz+x
 6/5/SJOkU8KOAqJxH+s2d5v5jFEaaMPG478H45DiOEu38tNZilwgr6NF7K60ypfMd/LOFKC0dm0
 wAwzehTqrb3Bft/ep9GG278u4lZ4uvap+IZuHHe0KIMb9TSpkUl/IwuHwA5JUKQkzpJPCT+lcc4
 uKknVxgC6/0Z3jZzq96klfhmbbuzl5f5WTMe8XDdSdYxqIQz112oQmSq1O88M6NYIXcfyRTYduC
 uccjVcpEM1PDMFHl/t376x9dcl2vFyDbwEPQwl96xVbeu/GgROWL6C052BmBlIM26V1VKmpdF2V
 slZzWuZNCkAE7W5jsuw==
X-Proofpoint-GUID: 4JfQTcx5WuCoS4DPfLqHEE332UvgG_lL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX/H+gPv4Dwhkf
 biAXZCC/hc5x5znSeYVhjq6rdmzm6rHxUT3DaeTZilJLibZNOyD1xaKjIeMRxbvL3Web1sptlSP
 zREt7JCE7tcBxgqQ4z8lseoriWCedNM=
X-Proofpoint-ORIG-GUID: 4JfQTcx5WuCoS4DPfLqHEE332UvgG_lL
X-Authority-Analysis: v=2.4 cv=I9zw19gg c=1 sm=1 tr=0 ts=6b11e303 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=jAt5QifjKkGrLqHLoXQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030086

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
index 836551e9f65b..3a09a93c09eb 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -440,6 +440,10 @@ static int ensure_nib_shared(unsigned long addr)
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
@@ -524,21 +528,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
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

