Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862447;
	b=Q0w4DsA4VBcnYU0lhncyUCICmC+ImYvwXo9Up30FNxKVdX95GSjvayhvSN+S7l5oTnQE
	 nMsE1qNW9FxhOCmn/86orCrYOucG+lU5zZLI0mlpcXJUyHoMS52f1LMjs2mYKcyHNxFy3
	 5eIAHFwt5VCV7ypvfgWrqeNUGphSbar4QEQyus1ZjJMQpy0oCrFryx83mdyxYwqcERXS3
	 FBtooirEX16FVuw8b07CrD33ltj+PbWtLjpcCdIG2LbcjW037c2ulidXNi/9iPA4zZrqD
	 BZijfj9yHFuCfHZDTQoJbdf84cuUvNmiVex4EGc8X1pD9w/qx7qm2pUevbe6wUrFEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kf3c+T9rsz5dcsU2rJXv1KTnhESy9NWSLnAmI8XuK20=;
	b=F8w+ZTX/HYR/OwlwUDfgRnzUw2n8GZkzjQj+Zuu5ZyXGpL0d3JPUd9d3WUvaTRn2DaY9
	 /Z3lWM9tLr0xZaIGAFMu4CMjnXH/6Zhxm69ZfLVgH+K6qkGzfZgaoQt8lO/zeCMcr/EHT
	 0dMfSc4mLfcfABTluQBa6dHrokcjS2GHh6nVi0LK2uJZ4UFLfgfgzn3elb8CVpy5HMot+
	 5/N3iRRKb85l9vXqjZtx0h+uR5l8zB0sUwdOBBVJgXDBmyelNyqRGeasqYeiodIZ0f3Wf
	 vUWeesaN8abBbgobVYD9gZdV4mc3xSIBbBJa2mbm/Z5WeXChxN5NqovdXsmdZt71ufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YVWlV6dI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4667A606A6A5;
	Mon, 21 Dec 2026 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4667A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YVWlV6dI
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJdL1444485;
	Mon, 21 Dec 2026 14:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Kf3c+T9rsz5dcsU2r
	JXv1KTnhESy9NWSLnAmI8XuK20=; b=YVWlV6dIfSsorqsQECMY21/7n0O0Qe2Gh
	skEIuWVJoKCNEag9phj4JxpX3wZ7QtqTRvzhyODUIc/Iq4lMMKufpCJQNrr4mKH2
	de/C9PjM7wQRQyPNtbtbggqnEMvtqWT5/sDlbN30cGonOfxbel3fjciIgvmoxevf
	n0OQgbywTVTZ+Ri5R4+kGzCKuEbQKSDJedFhiBbnAmuKaKKmnzcs9hQEj3A3szAi
	wVb5avukyeuQJrHUWnKcnRUqOXVRAtmQ9ZPBFWWQUD9lkfKZ1hl5t4vRX3ufOV1U
	lDQyhwZZzfKENGcMZRWP8qS/1dxoCtIHvF9DkNdVW+0OxoQlOtvhw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk8y5e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYOpm2224437;
	Mon, 21 Dec 2026 14:14:04 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvxab-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:04 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE2pZ22610564
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:02 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3503758052;
	Mon, 21 Dec 2026 14:14:02 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 60C4D58068;
	Mon, 21 Dec 2026 14:14:01 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:14:01 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 3/7] s390/vfio-ap: bound the wait for queue reset verification
Date: Mon, 21 Dec 2026 09:13:54 -0500
Message-ID: <20261221141358.48320-4-jjherne@linux.ibm.com>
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
X-Proofpoint-GUID: Bz8dg1ZumiBFMTEZTrQB2X_TKmKP7uk7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4GumTItWMxiJ
 3+ZouOHPQ+GixZ/MoJXKEh+zqQ28dythbx5Wil9Y/km0lxsJvycYXZZfoOIAOOqBlZovLtgstvl
 d5jcZEZwmXpjDxweX8uvwSgM0Y0ypWY=
X-Proofpoint-ORIG-GUID: Bz8dg1ZumiBFMTEZTrQB2X_TKmKP7uk7
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b29342d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=8g3zyCv4Zj8YoVc9X7wA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXx7ioZ4j4TrcK
 0f/s1ber0V11F8oqyRWKXjzYJabOEswoPfVl1lG4oIVAf0eu7sZvLFLhvw/0u+B8jgX1+Ws8CNb
 77te1zeAuwNcoaRzakvEEqaX10swDoWzaTFdo+Vb5R+ebq1t9xulqPVvss+GhBDGFrEU4OvH5JC
 3bZbGUrQE9Mk8/N9vqPX1rW8DjRm9BnZ9cQUBDBALfQSeYd9jfsp8c4KWwqsCp2B0rlgwkLGqti
 +N5fPkRrNQuDKWknJyNv5WA3SyMOGzxl5cHp/EkwHzLNlzwBSaCW9jrOfk6ANwy2gW/9kDi/s0b
 x9N95lYKVJQrDJwyytxG/7Zg2SrMT3tK9GdH/pjFe0LdzbSxFRhmBL5/xQHTjNRzTC3axxxDRs9
 KX5o6oDG+u1MknMjihRmbV3gCPLceUf2WfDMQ1BKqFljclBexwyOXUv/Xsw01jemKajoH1jgqPd
 HTr14tAO20wKG5tj+9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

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
index dfb3928d4dc2..f4cd58be0368 100644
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
+		 * ret == -EAGAIN, or ret == 0 and our previous ZAPQ was rejected.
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

