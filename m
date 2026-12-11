Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014405;
	b=NkVl8HU/qfw4DgviyK/rI5mzMGFh2YEo4ybdNswUttkfTONOvqBfmdrcPwUdP340oLRL
	 4uBYJbiiIG9qKFlbGgkv2U+KnTAnRgu41rIbRI07KdQwnhL3UZYkkmUFBXmdH7XMHg0BJ
	 urxX05sQK4eK7chMm6RKrFlB+R63qszwvtCKP8+FNM8Kyt2E4xhryBQSIh0VR+7VyFphq
	 SMsSFfqpYKbOPeoYML4ZJgD68UDlIDvsH2iyZZu4XVKiX5ANCKLpFAAMmHGNHYnrJHXkW
	 KUG9jlP0TaxDCneLSUq1AfmL1+09Is/iyd2amTCPZZbUYPAymZq7qCoUwtmvaKJ8tdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wIsU4cIJjMgfvqNjtdD8cFNf1l36eiW8HY5Q9A/SzRc=;
	b=H/SEspKjWkF/ZwPWhtK2NODMif1eszntuFXm01MvdM8xqZkEOumEY2XrrHKSmCE2Hth1
	 /D5/I623XZiQWiFtuuIP4dV5YBtXtfb2Vs6dsm7CKwIiHfSgcP24U0KUaZm7vjp5bt0GG
	 6wqyHu67ROLGCXfDWcNvJte97kHmsViir0QJz8w7gsXoV3WaJd4QWDICxAeUXYZTYOUkM
	 0x4VpQ9YQAPKR+kPIj/EM4nddnjb9nhU5vXUfLMtgSdlnNo7O7I1Bx3pVnlzU4AmPn9h2
	 GMI4DFznnIkJ+4zfeog2suGGEO/jjW6IcJG3HLFBqXifwkURhyvW95to/rnplb+VqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sCYZunTW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D52606A33C;
	Fri, 11 Dec 2026 18:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D52606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sCYZunTW
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0I1D2060970;
	Fri, 11 Dec 2026 18:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wIsU4cIJjMgfvqNjt
	dD8cFNf1l36eiW8HY5Q9A/SzRc=; b=sCYZunTWsvKvTa5bWpbq64EtSCvqO4ptU
	L2I53SoWYZpg5u2Fn2Ef0J1lF/TRtenu5diYxY1WHl2hi1HCVtggKvdtoi7ApEYT
	HszXVM4odQqjmIiYV++jvMn2Kd6RP4k2EZRdBEUqyh5k/FarvrlvEPXfR22Stdqr
	sN0Lz/2qLEZtIAKvgjJXaE5oI911+3g/5ANLiQ2JEQilouceKVotmQf7cMsYBV8u
	QFHyrlcwQ46iVKTbIaLKXAh5hVEpJX8tmqrj9gf82Fo2WLDNEjiclC8bAnTRh9Z+
	73c93j/d+ng3ZzMQro/ueBKczea7Oe6q92JYHSfhp/PDZax29MH1g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43rp6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4KB11902499;
	Fri, 11 Dec 2026 18:40:03 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxv042x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:02 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIe1587668418
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:40:01 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A5AC158062;
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D48C958056;
	Fri, 11 Dec 2026 18:40:00 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:40:00 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 6/7] s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
Date: Fri, 11 Dec 2026 13:39:53 -0500
Message-ID: <20261211183954.526982-7-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX+qKz4QAyKG6R
 Odh5bJzQwPJhhAM7FEm9p1nStODnM1WICx3ybPXi2LiPiOYosNc5/jmIvf9vfBFlU96hrVerNNd
 OqtfBBviivDxuDwnBjNp6V7yxHkqVMhC/b9U6trEm4Ks3pxiHU1aV4Qa883UF1akaxVnw1dyqm1
 Zn/4JrERvtchCeGgnH5apUcIO//gxF2fwdil8OjMPXSxvyzLFIraIoIN8m2cdu1umLwdK3/w3Zp
 aJamv57vb2+pSPuCWmDksnSUEkNoOk5Z+omrQHXGyd+a4GAohrWcAKualKsg9aXKmVHzcAzATfi
 H2V3qSd+I7wZEiBXWBSmsc/dtvGLWA8a1xYDC+48k/sKh36Cma15GqEDJxXHlzyLMqzfEr8Pw55
 y0jneqzdJDdFFN5ND7Mj1DvpdhhZRYwGCN/7Oy4T2kGdGdbb3ElXncvRgmQ7q/OKLCyVN55OGOo
 IbK/Z6Os8Se9k4FITBw==
X-Proofpoint-GUID: gxhxW2iMTAYiQ1Ke_rIZvan99TPJAuIO
X-Proofpoint-ORIG-GUID: gxhxW2iMTAYiQ1Ke_rIZvan99TPJAuIO
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1c4383 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=5l8Vr2Tizv7YdC9F_TgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX4k2X4KitCFQb
 k01vsLjAmaYqsVJewzLq+9fKhRbP32MXfiE3Uzo9uvLnGKaV8GxHu3lLBl3z1qj2Qih1px4GD6p
 JsHJfHYIFCFeGUKt95k3BYMoe2hswQA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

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
---
 drivers/s390/crypto/vfio_ap_ops.c | 40 +++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 48432da2e1d9..fc39721f65fe 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -1205,6 +1205,22 @@ static struct vfio_ap_queue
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
@@ -1223,12 +1239,14 @@ static void vfio_ap_mdev_unlink_adapter(struct ap_matrix_mdev *matrix_mdev,
 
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
 
@@ -1424,12 +1442,14 @@ static void vfio_ap_mdev_unlink_domain(struct ap_matrix_mdev *matrix_mdev,
 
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
2.43.0

