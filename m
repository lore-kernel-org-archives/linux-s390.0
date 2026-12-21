Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882818;
	b=GcWWEG6MMmAvVxsytxASPSorFxtuTLOi2HVYpBMvdhTbOATNeMt3NV8xhx7K1xBhnmRy
	 KT0Grs1xhdGKD53glfacGTJfQOYdpHVxU4Oz7VMwboXEYWFiiQog6V09uDcB8eRq+pLX4
	 Ty0mHwwG76UY9F+aaFkbCh55tVf74XIJ18AEPzrxwlmkVRgUHgUHjQcqKDG7qO4O878lK
	 hykbl4lGqMYuAxDn5erOt9VtxRErG2uTpPH0LbbUYtLXdjX9G3PxBfFyOn9bHX6yQObXg
	 QYfg6PJAmyfhQ2xA8xGWX869GRw6Rd3n0g/HM9M7TWVRTbof8Pe7kManOIHX+tRfKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Gvrkv57oUlrPGlAxurWeUm/fiRewbksUkgaIGhVjFk=;
	b=JyNOX2gaIchD5seVqiYpxblt5XGZTS33vCa6/5dJ0oRbEgMteGErL2dUNOi8nthO2ADi
	 /L4PCJNoZDPNQ2Ozi9YLK0ah0ZBARKlS1rnSfsjDxuY4spHU2sTUqAQARyaunYhPGbEG5
	 SgQuC1kgEOOH2tP7U8xYLuDjbsKY81ZALoqbCYqsONU8KwZTKYY+0HVchICSnAQwxTI/5
	 5yYCfdN0+R4I1/7scAs55c+urOt08QTVIUstCuHZr8ywPpevZr2/5dUvJQwgsvbtQ8AfG
	 Cjh2bJVUGwJ7BGREBnsy3tXYqrEEuKemjXNgA+qgq0mkECgtKQLSFFf0IkR07h4qxgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nidkJujt;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BDF606A68F;
	Mon, 21 Dec 2026 19:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BDF606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nidkJujt
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUEag2096836;
	Mon, 21 Dec 2026 19:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4Gvrkv57oUlrPGlAx
	urWeUm/fiRewbksUkgaIGhVjFk=; b=nidkJujtCJG2XesUdDqqrL83dFpSofC8T
	DxB0ZgW7FcKKLqr8e390oZ5OSA9/3AO0AhvBx5bnUFhJ9fF7fjYARu2yOccS9c/u
	iG2hzRN70mmSQcy2x3+gcNAbwdDljTejWDYVgslV1IL/fW/AJ9b0flx8cG3mqmf+
	/kG0BM+3vnn7gQcsKGtTrROVRzJMOMMFPQ6ZLJR9UCTOoZfHktutrmgPeujuVwJp
	IWiUvt0+oEmrmfRPPsi53/J3J27IIY9TzNpmEW9Gb0UzlUm3ClNlotYMN9x4eypS
	/K0cj/p7OnkpIG6TSB3zed0YY8bFcCRXXggxFF8fmK2EAdO6X0f1w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp52efx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnOUL3149634;
	Mon, 21 Dec 2026 19:53:36 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mve7pp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrYHQ14221852
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A34B458056;
	Mon, 21 Dec 2026 19:53:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D20CF58052;
	Mon, 21 Dec 2026 19:53:33 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:33 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v5 3/7] s390/vfio-ap: bound the wait for queue reset verification
Date: Mon, 21 Dec 2026 14:53:26 -0500
Message-ID: <20261221195330.160808-4-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX4q+QidDE5pl4
 StNzQyNPQIupts7jp53IJWP+I4ui+UnVMR6k8QWS7X+qEap03lbIewBvMiQs+MbNa4qbuDrJ3/J
 Y0U+Wy/RI7TjxnkD6yIm3ZztwVuWgmE=
X-Proofpoint-GUID: R57b2abtvt-_efxh3f4pwpmyyqJ8PRyH
X-Proofpoint-ORIG-GUID: R57b2abtvt-_efxh3f4pwpmyyqJ8PRyH
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2983c0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=8g3zyCv4Zj8YoVc9X7wA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXyyyoRkaMT5NX
 V5km3SBrvoplZoHBhkrzITSqCZLGXkVHetQPEj2gU5qJFEZh+BWuzWI/vcoV2fsFjILsHvo3sys
 MAK2/sJrcIjT8dR8YVSn70XkBTojKU2yi/CrTNWh37Wk+lpH1Lp7bpUVrvGN1zzOwqU/ZwK7t0K
 m7U5bxs7JO/FOILj5BUOkpF89p+TOBtVuBmMXr/fHEGH+mOs2ANMjUc0oH7dMorgtp4Tom+nGRC
 qdd79PM3S/+tzUpOSbRV4y+bg5MmAOwvaKWaAC73TZMYuYc1kGuvdXNB53VmE/FIgWDMsg3L+Eb
 lXZIl5RHeIzLqjUfoaXg0+hngXsY1KrTs6PQwQ0wzP9AARJ6K0cIhwCmaxAq8Mz9U9Ulb1G61D4
 xKx12PmPAf38/H/V1GUjzcVVYMnSDm+4qcBUb2j9rCjz09bzmRX6Uexc36JAluw1EWRCVmfdzz9
 s3NR9Hw2g3w4g1qAzQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045

apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
reset to complete") removed the time limit, because the architecture
defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing the
AQIC resources could let a still-active queue write to a reused NIB page.

That left the loop with no exit if the reset never completes. This can
happen when TAPQ keeps returning a busy/reset-in-progress response, or
when the ZAPQ is repeatedly rejected with reset-in-progress or
state-change-in-progress (or the queue keeps reporting an asynchronous
association failure) and is reissued on every pass. The work item then
spins forever, and anything that flushes it, such as
vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
forever with it.

Give up after 2 seconds. A timeout does not confirm the queue was
reset, so do not free the AQIC resources, which leaks the pinned NIB page
rather than risk a write to memory that has been reused.
Record the last TAPQ status in q->reset_status, substituting
AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
considered passable and the reset callers report -EIO.

This keeps the original safety property (never free resources for a queue
whose reset is unconfirmed) while removing the hang.

Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 101 ++++++++++++++++++++----------
 1 file changed, 68 insertions(+), 33 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index dfb3928d4dc2..d514e1ea0cdc 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -31,6 +31,7 @@
 #define AP_QUEUE_IN_USE "in use"
 
 #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
+#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
 
 static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
 static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
@@ -1971,6 +1972,38 @@ static int apq_status_check(int apqn, struct ap_queue_status *status)
 	}
 }
 
+/*
+ * Record the status of a ZAPQ and act on it.
+ *
+ * Returns true if the ZAPQ was accepted (or is still pending) and the caller
+ * must verify completion with TAPQ. Returns false if the outcome is final and
+ * the AQIC resources have already been dealt with; q->reset_status holds the
+ * ZAPQ status so the queue is not passable.
+ */
+static bool vfio_ap_zapq_status_check(struct vfio_ap_queue *q,
+				      struct ap_queue_status status)
+{
+	memcpy(&q->reset_status, &status, sizeof(status));
+	switch (status.response_code) {
+	case AP_RESPONSE_NORMAL:
+	case AP_RESPONSE_RESET_IN_PROGRESS:
+	case AP_RESPONSE_BUSY:
+	case AP_RESPONSE_STATE_CHANGE_IN_PROGRESS:
+		return true;
+	case AP_RESPONSE_DECONFIGURED:
+	case AP_RESPONSE_CHECKSTOPPED:
+	case AP_RESPONSE_Q_NOT_AVAIL:
+		vfio_ap_free_aqic_resources(q);
+		return false;
+	default:
+		WARN(true,
+		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
+		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
+		     status.response_code);
+		return false;
+	}
+}
+
 #define WAIT_MSG "Waited %dms for reset of queue %02x.%04x (%u, %u, %u)"
 
 static void apq_reset_check(struct work_struct *reset_work)
@@ -2002,6 +2035,28 @@ static void apq_reset_check(struct work_struct *reset_work)
 			vfio_ap_free_aqic_resources(q);
 			return;
 		}
+		if (ret == 0 &&
+		    q->reset_status.response_code == AP_RESPONSE_NORMAL) {
+			/* Tapq rc is 0, and the last zapq was accepted. */
+			memcpy(&q->reset_status, &status, sizeof(status));
+			if (q->saved_isc != VFIO_AP_ISC_INVALID)
+				vfio_ap_free_aqic_resources(q);
+			return;
+		}
+		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
+			/*
+			 * Reset timed out. The queue could still be active so
+			 * leak AQIC resources rather than risk wild DMA write.
+			 */
+			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
+					    AP_QID_CARD(q->apqn),
+					    AP_QID_QUEUE(q->apqn));
+			memcpy(&q->reset_status, &status, sizeof(status));
+			if (!q->reset_status.response_code)
+				/* Record BUSY status so queue is not passable. */
+				q->reset_status.response_code = AP_RESPONSE_BUSY;
+			return;
+		}
 		if (ret == -EBUSY) {
 			pr_notice_ratelimited(WAIT_MSG, elapsed,
 					      AP_QID_CARD(q->apqn),
@@ -2009,19 +2064,18 @@ static void apq_reset_check(struct work_struct *reset_work)
 					      status.response_code,
 					      status.queue_empty,
 					      status.irq_enabled);
-		} else {
-			if (q->reset_status.response_code == AP_RESPONSE_RESET_IN_PROGRESS ||
-			    q->reset_status.response_code == AP_RESPONSE_BUSY ||
-			    q->reset_status.response_code == AP_RESPONSE_STATE_CHANGE_IN_PROGRESS ||
-			    ret == -EAGAIN) {
-				status = ap_zapq(q->apqn, 0);
-				memcpy(&q->reset_status, &status, sizeof(status));
-				continue;
-			}
-			if (q->saved_isc != VFIO_AP_ISC_INVALID)
-				vfio_ap_free_aqic_resources(q);
-			break;
+			continue;
 		}
+
+		/*
+		 * ret == -EAGAIN, or ret == 0 and our previous ZAPQ was rejected
+		 * because the queue was busy and is now available. That means
+		 * whatever condition was blocking our last zapq has cleared, and
+		 * we're free to try again.
+		 */
+		status = ap_zapq(q->apqn, 0);
+		if (!vfio_ap_zapq_status_check(q, status))
+			return;
 	}
 }
 
@@ -2032,28 +2086,9 @@ static void vfio_ap_mdev_reset_queue(struct vfio_ap_queue *q)
 	if (!q)
 		return;
 	status = ap_zapq(q->apqn, 0);
-	memcpy(&q->reset_status, &status, sizeof(status));
-	switch (status.response_code) {
-	case AP_RESPONSE_NORMAL:
-	case AP_RESPONSE_RESET_IN_PROGRESS:
-	case AP_RESPONSE_BUSY:
-	case AP_RESPONSE_STATE_CHANGE_IN_PROGRESS:
-		/*
-		 * Let's verify whether the ZAPQ completed successfully on a work queue.
-		 */
+	if (vfio_ap_zapq_status_check(q, status))
+		/* Verify whether the ZAPQ completed successfully on a work queue. */
 		queue_work(system_long_wq, &q->reset_work);
-		break;
-	case AP_RESPONSE_DECONFIGURED:
-	case AP_RESPONSE_CHECKSTOPPED:
-	case AP_RESPONSE_Q_NOT_AVAIL:
-		vfio_ap_free_aqic_resources(q);
-		break;
-	default:
-		WARN(true,
-		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
-		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
-		     status.response_code);
-	}
 }
 
 static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev)
-- 
2.56.1

