Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862449;
	b=IYm24DfMtTs9SOr8P4fkGzKa2hf1nhG+JzDsMsl/j6uXw1mUBWbWbf6Y/UgJcMz+YTrD
	 xOWFZZMikMi1Jid4e7JbqZzrkLBR/ACwJrNhGGu70b9CqSCoemc2Km8JiJfyv4G38Q0yS
	 uPrjWnCsVRSafbIjet19CLFaWc/+rRgVtmwKDzEqUVlMpFeK8N5fminnNBXew6JWlzL/x
	 tlFbtyty1hXFE8qxtcbQP/coBsToAW1lSzgpy5ri0tA9RDzbBcXOndASMQ3fJiBJxzF9N
	 tX3g4ukdnPReBdHaU0VM/A/ubxTjsuYZLSYJjlGeuHv7Zbf64N0eyivejJzwuanjstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1yJp7omrrExeuavO5q+koV91G0T36+9SCRIjp09NdRU=;
	b=4KX4YGxyK9NXhjA3snlC6bYgueNvdA3Wcd73UX6KMsL25pIx6uX7GQUHkLgVW4GnWhrV
	 ercaTGn+SEOHAmc9vxpT8CKdTVTceqUksIQtEY2pHMgsxzsYOnASobAgqNJkHLNcRDthQ
	 KKpCssfOxUaq/sJww0CS0OmXrA4KSeamjLaIBB565ZQ2BYEeBrd7PSefPeKPwnbpqWrnS
	 sRpsDVjcu4xpY65EFUjp5rKCCaDN2VfpA8+DzcvDbmrUWwE1uvXx3FHNGGGe93fbxcPij
	 8UAw7KUsqZiQwyieIgAIC9nIsfEkmMmnOrwRbM31Cnop6n/e7UhJFEXi7mBzXh+f18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qOvMwjm8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09714606A69C;
	Mon, 21 Dec 2026 14:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09714606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qOvMwjm8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUHd3174201;
	Mon, 21 Dec 2026 14:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=1yJp7omrrExeuavO5
	q+koV91G0T36+9SCRIjp09NdRU=; b=qOvMwjm878vpWsDWoUM70jtFVWPEbTZKQ
	YOt82KKVhGTRv78f5FaawypDwO4+yiCm9b68SvB6Xx8Iy1lJlhU+U/c/P9s9xlz+
	ao6chNzNi2x+SDqWkF6aHNhbpCqSNfiEtOrG0BMRzoixw2hVXsMsBmBeUULCpnbd
	SE1HVWFvW+wTl2KNoTWxbeJ4Dj8LTI72b11ZHiMBdmDORWZbzWEx+zmK1GxefFnj
	T+Oodoq3DG4NsIe8c42h1VBHkX9QYECJnM4voa57t3Sv/scqDKcuKy67aOPxMNYD
	fMKPZF1dveBZLvN3MW9+sITeOp1bAMcT91dLYZT8aHFmnQCTvYjqQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfp88x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYEs73326908;
	Mon, 21 Dec 2026 14:14:07 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xycug0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:07 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE5G75899174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:05 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EDDCA5806A;
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2BE1B58052;
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 6/7] s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
Date: Mon, 21 Dec 2026 09:13:57 -0500
Message-ID: <20261221141358.48320-7-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: dgPMaNpj6Wa9it17R7zJ8jLANfYZErgr
X-Proofpoint-GUID: dgPMaNpj6Wa9it17R7zJ8jLANfYZErgr
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29342f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=5l8Vr2Tizv7YdC9F_TgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7rGHERnzpWax
 DqeD4lNQ6XXvjTlsbg8BgZVv5zXGyDuXQ9h4FT4JSiXWbQ3R68dCrtopSDwsL8XqZmZI+UBmXEN
 ChiX724cBUgxk1vR3iiEOnpaXAG8eY8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7s6nKuCGaEyW
 vP7kaEkqjkkUOvBdpViccplbN+r0DMZSNnZ5pBRdiWGYEL6UIMWY7wdpVo1XGn6J/sq6+5xEEzN
 x+V0Fbc3vP7piKGzgciC00rbLppXIT0wz29Tkx2OzSes+xi5fp9X4VYJgOZjLZIvbASGV/TYkUa
 kunHQ/VQcCQn5QDKMquIvT5bXRIk2XjFwBXF6zDp41nWRscOFh2OjhMiIHgP43w47ecj4yg2khp
 OQF1+4VD9SueYFe3ll9ugR2Y+z/V5T1WcJuFMO/Ebq/cLEJX/6dpXqha6c8XV5pXi6bTaLrvz8K
 vX+4RUiEc0tVOZj6yCToS2LoFKo2To0a+TbUojBcxLXkT7k11aG1p3Jd9lHHKyPpGtgfXpfFCrm
 QaZtiD9avKK9rNsqzYzncDPuw6RuCT8ene/t0G+ayoFy18VbZvqaCTZzU/88/z/uZhgBbljW6ZX
 pt41JzCw0woZbKdWryg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

When an adapter or domain is unassigned from a matrix mdev,
vfio_ap_mdev_unlink_adapter() and vfio_ap_mdev_unlink_domain() remove
each affected queue from the mdev's hash table. Only queues that are in
the guest's APCB are added to the reset list. A queue that was already
filtered from the APCB is unlinked but never added to that list, so
vfio_ap_unlink_mdev_fr_queue() is never called for it. Its
q->matrix_mdev keeps pointing at the mdev.

The mdev's matrix.apm/aqm no longer include the adapter or domain at
this point, so vfio_ap_mdev_unlink_fr_queues() called from
vfio_ap_mdev_remove() will not visit the queue either. When the mdev is
freed, q->matrix_mdev is left dangling. Later paths that dereference it,
such as vfio_ap_mdev_remove_queue(), can then access freed memory.

Clear the link for these queues in an else branch. Queues that are added
to the reset list keep their link until the reset completes, as before.

Clearing the link has a side effect. vfio_ap_free_aqic_resources()
needs q->matrix_mdev to unpin the NIB page and unregister the ISC, and
vfio_ap_mdev_remove_queue() calls it for queues that are no longer in
the host's AP configuration. Such a queue can still hold AQIC resources.
This happens when the adapter or domain is removed from the host
configuration while a guest is using AP interrupts. That path only
clears the shadow APCB bits and does not reset the queue. If the
adapter or domain is then unassigned before the AP bus removes the
queue device, the link is cleared first. The later cleanup hits
WARN_ON(!q->matrix_mdev) and leaks the pinned page and the ISC
registration.

A queue outside the host configuration is deconfigured, so it cannot
write to the NIB. Release its AQIC resources before clearing the link.
Queues still in the host configuration that were filtered from the APCB
have already been reset, or had their resources released or leaked by
the reset, so they have nothing left to free here.

Also drop the "qlist" NULL check. Both helpers have a single caller, and
that caller always passes a freshly initialized list.

Fixes: 70aeefe574cb ("s390/vfio-ap: reset queues after adapter/domain unassignment")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 40 +++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 6e0a3cd94cc6..3dd6f5ef245d 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -1225,6 +1225,22 @@ static struct vfio_ap_queue
 	return q;
 }
 
+/*
+ * Unlink a queue that is not being reset. If it is no longer in the host's AP
+ * configuration it is gone, but vfio_ap_mdev_remove_queue() can't release its
+ * AQIC resources once the mdev link is cleared, so release them here.
+ */
+static void vfio_ap_unlink_mdev_fr_unreset_queue(struct vfio_ap_queue *q)
+{
+	if (!test_bit_inv(AP_QID_CARD(q->apqn),
+			  (unsigned long *)matrix_dev->info.apm) ||
+	    !test_bit_inv(AP_QID_QUEUE(q->apqn),
+			  (unsigned long *)matrix_dev->info.aqm))
+		vfio_ap_free_aqic_resources(q);
+
+	vfio_ap_unlink_mdev_fr_queue(q);
+}
+
 /**
  * vfio_ap_mdev_unlink_adapter - unlink all queues associated with unassigned
  *				 adapter from the matrix mdev to which the
@@ -1243,12 +1259,14 @@ static void vfio_ap_mdev_unlink_adapter(struct ap_matrix_mdev *matrix_mdev,
 
 	for_each_set_bit_inv(apqi, matrix_mdev->matrix.aqm, AP_DOMAINS) {
 		q = vfio_ap_unlink_apqn_fr_mdev(matrix_mdev, apid, apqi);
+		if (!q)
+			continue;
 
-		if (q && qlist) {
-			if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
-			    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
-				list_add_tail(&q->reset_qnode, qlist);
-		}
+		if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
+		    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
+			list_add_tail(&q->reset_qnode, qlist);
+		else
+			vfio_ap_unlink_mdev_fr_unreset_queue(q);
 	}
 }
 
@@ -1444,12 +1462,14 @@ static void vfio_ap_mdev_unlink_domain(struct ap_matrix_mdev *matrix_mdev,
 
 	for_each_set_bit_inv(apid, matrix_mdev->matrix.apm, AP_DEVICES) {
 		q = vfio_ap_unlink_apqn_fr_mdev(matrix_mdev, apid, apqi);
+		if (!q)
+			continue;
 
-		if (q && qlist) {
-			if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
-			    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
-				list_add_tail(&q->reset_qnode, qlist);
-		}
+		if (test_bit_inv(apid, matrix_mdev->shadow_apcb.apm) &&
+		    test_bit_inv(apqi, matrix_mdev->shadow_apcb.aqm))
+			list_add_tail(&q->reset_qnode, qlist);
+		else
+			vfio_ap_unlink_mdev_fr_unreset_queue(q);
 	}
 }
 
-- 
2.56.1

