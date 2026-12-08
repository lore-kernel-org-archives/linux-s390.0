Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726161;
	b=wjZi9k8wJ113y3mlgn7J1vslv9Oj+Vd/Z5DmaGcSmP5XVilatZoYgpGPyLaBgYiGzoU+
	 Tb/Xg0HAWCT+F1azvD+Kk+rIgDfSOKD9V9yv13d8WGmA22MZHs+ILC1OesvhXfzUX4fN9
	 MXP+RwwPxZX8HU9TuwDVgpigSTCEc/K8OMMB3HAGesPQ/zpEM7EtQf/fpoPHWuhs5n5xL
	 X9C1bmsPZDuD8pWR84r2hly78OCQ3vLhQfaiSMwqcSqJPdg0zvCedlGzLtSh0BFwvtkYJ
	 hw3v8NDm17Pbx9xaqKZbnTV4VoqADU/UEsxfN42ZYi4DBqed4H+NUuA1ybPkHX3P7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gNrfqZwHY2jrkm533bQHn4v9I12BL+RPu/BAoFw1fFU=;
	b=WBkkrZ9SYDyg67m8+zYbFsJtCxYZHeRxZeJJD/50XPloCqTinC3MHk059PLSzs5UpHDt
	 ZnJvip5DjrXCEjRD1hGqyAOr9UA0kw5IdM/72uOUUsU3N/U2bepMT20pvmqL9MVa/XkdP
	 nhqGgygSKuSqV7oYtUwngjX25l5kblUlo13fUzJ9W40MV9BFEB1hzUbP3AK5WQ16ZwOhr
	 j74vv6p+32dPI/Cwf33bbEGuZXVjPO5RGJZQTT+aXu8kdocHRlNW1JVZ3hlvvFp0aNvO0
	 yQvNSIfgj/zFWxwbnzVHMMA+NHSPwoE+spPnbbDAwwXba5s357OdLY/1kKRFp1eE2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YD07gzt8;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC5E606A333;
	Tue,  8 Dec 2026 10:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC5E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YD07gzt8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVYxw1750467;
	Tue, 8 Dec 2026 10:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gNrfqZwHY2jrkm533
	bQHn4v9I12BL+RPu/BAoFw1fFU=; b=YD07gzt87CdAbAXsnE/H9W7RIc3nLZnuH
	c27MUC8MzQgiC8jt/IMvU9RqzwMzvrUJJuhldTIul/zJyOB1cpYMsgKucOSTlsQX
	wVS/mNxVmaiBemL6nzFATxeTs9FKMbXxVxwsFnA8Lohaq/Sor6wybBCW9LthGjwZ
	9xKItda149uKB7thiTSPk67SmMgSCcHuOGOaBjD5/creClLERoQJSpqYcIa9VO77
	aUgmRhsNcU8MMuSwbfRs+Af8ppRW3AART2OGuYvcaQpDcddI0Y3zjB+aiwokZ1CJ
	3Rg2QN4ZhvItLNZMgx+TMeN0c6/rirRMxN2MHUsiW3/4MYWSjp3jg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jt0h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88rdv34102860;
	Tue, 8 Dec 2026 10:35:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9x7m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZu7u41550226
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ED5855806A;
	Tue,  8 Dec 2026 10:35:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 25C8558086;
	Tue,  8 Dec 2026 10:35:55 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:55 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 4/7] s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
Date: Tue,  8 Dec 2026 05:35:47 -0500
Message-ID: <20261208103550.408508-5-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3hTST68NJ6h2
 9k9v9hJp9rCl3eRK2uqKwaPaFfGfDV4HSxGfdMZJjB4zDELQwtxUKvfx+4M3yv5627DYVbGi7ZB
 BTG2XfdRmrttRivvSnbD7Zp33BT7fAac3MBV/XOyoB93vuAwCVdPqashg08yL/PdkIGzzflg3a9
 2Ez/u4aPhaZVQqxxi5j2VBZ2fTydCuDA5NaXSUIFJSwduDtuNjFfXfVnyasJ8fGfsBfQVmGOucv
 Io3z0Uf3uyDRZT0gRkX611ERvUrzy0zn8bXdD8usOIasZckTmJUAEh6XD9ivFsz8W+Ox3+yMHvX
 aacoYABQtQZwMIDiyavNZFR601psVkaNcslF+bsISsmCzfGI0mnqA5Q96Pf1H6pE1tsUrl12Mnr
 vY2a2y6VbiiBsMQWrkSz6eik+BAuBuSAouBr8UKO3u29bEpNIsnG3AGv4oHpZyCs3Pfp0G94nF0
 tk216+qIRTa66MA+pTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6yIBPf1V5mnb
 hJO0dnbY6aHh0KF1KaQeZ5CjfbNUrsaRRq+jo6o6kO7NZqydBOdC3I266QsmP1N1DiqNMxN4tzw
 UJWDmLvJyJD6m42t0t7mknVfyUP/vto=
X-Proofpoint-GUID: kRG-jwdVKeyRlSdXcQtk-Kfu-xcE8b5y
X-Proofpoint-ORIG-GUID: kRG-jwdVKeyRlSdXcQtk-Kfu-xcE8b5y
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17dd8d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=dzqxYXk-TiCgdiES:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=YpMvmRijfu9iQPbs_4sA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

When a queue reset times out or returns an unrecognized TAPQ or ZAPQ
response, the hardware may still write to the NIB. Previous behavior
left the NIB pinned in VFIO to protect the page, but VFIO requires
drivers to unpin on a DMA unmap callback. The pin is also orphaned when
the queue is freed. A later VFIO_IOMMU_UNMAP_DMA of that range then makes
type1 loop until BUG_ON(++retries > 10), which panics the host if
panic_on_oops is set or hangs the container otherwise.

Take a reference of our own on the NIB page before unpinning it from
VFIO, and never drop it. VFIO gets its unpin, and the page cannot be
freed and reused while the hardware might still write to it. The cost is a
leaked page (the whole folio if the page is part of a large one) per
distinct NIB on an unconfirmed reset.

Use this in apq_reset_check() for the timeout and invalid-TAPQ-response
cases that previously skipped the free. Also use it in
vfio_ap_mdev_reset_queue() for an invalid ZAPQ response. That case queues
no reset work and previously left the NIB pinned, so the pin was orphaned
when vfio_ap_mdev_remove_queue() freed the queue.

Also use it in vfio_ap_irq_disable() when AQIC still returns BUSY or
RESET_IN_PROGRESS after the last retry, but only when called from
unmap_iova(). That path used to free the resources, including the unpin,
even though interruption may still be enabled, and it cannot return busy
because VFIO requires the unpin.

Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
PQAP(ZAPQ) without interception, so it could keep the queue busy or
resetting across the retries and repeat this to leak host memory, since the
leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep the
pin and the saved NIB state and return the busy status so the guest can
retry. The resources are released later by the reset, unassign and remove
paths, or when the guest enables the interrupt again.

Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
Cc: stable@vger.kernel.org # 6.6.x
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c     | 58 ++++++++++++++++++++++-----
 drivers/s390/crypto/vfio_ap_private.h |  2 +
 2 files changed, 51 insertions(+), 9 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 39bf15480437..aac457eb5256 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -272,7 +272,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
  *
  * Unregisters the ISC in the GIB when the saved ISC not invalid.
  * Unpins the guest's page holding the NIB when it exists.
- * Resets the saved_iova and saved_isc to invalid values.
+ * Resets saved_iova, saved_isc, saved_page.
  */
 static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
 {
@@ -286,12 +286,38 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
 	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
 		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
 		q->saved_iova = 0;
+		q->saved_page = NULL;
 	}
 }
 
+/**
+ * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue that may
+ *				 still be able to store to the NIB
+ * @q: The vfio_ap_queue
+ *
+ * VFIO requires the driver to unpin pages when it is told to invalidate a DMA
+ * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference of our
+ * own on the page before it is unpinned and never drop it. The page can then
+ * not be freed and reused for something else while the queue may still write
+ * to it. This leaks the page (the whole folio if it is a large one).
+ */
+static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
+{
+	if (q->saved_page) {
+		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it\n",
+				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
+		get_page(q->saved_page);
+		q->saved_page = NULL;
+	}
+	vfio_ap_free_aqic_resources(q);
+}
+
 /**
  * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
  * @q: The vfio_ap_queue
+ * @must_unpin: true if the NIB page must be released even if the interrupt
+ *		could not be disabled (DMA unmap), false if the caller can
+ *		retry (guest PQAP(AQIC)).
  *
  * Uses ap_aqic to disable the interruption and in case of success, reset
  * in progress or IRQ disable command already proceeded: calls
@@ -300,14 +326,19 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
  * with the AP interrupt handling.
  *
  * In the case the AP is busy, or a reset is in progress,
- * retries after 20ms, up to 5 times.
+ * retries after 20ms, up to 5 times. If the queue is still busy or resetting
+ * after the last retry, the interrupt may still be enabled. If @must_unpin is
+ * set, the NIB page is leaked by vfio_ap_leak_aqic_resources() instead of being
+ * released. Otherwise the resources are kept and the busy status is returned so
+ * that the guest can retry; this keeps a guest from leaking host memory.
  *
  * Returns if ap_aqic function failed with invalid, deconfigured or
  * checkstopped AP.
  *
  * Return: &struct ap_queue_status
  */
-static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
+static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q,
+						  bool must_unpin)
 {
 	union ap_qirq_ctrl aqic_gisa = { .value = 0 };
 	struct ap_queue_status status;
@@ -338,6 +369,9 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
 
 	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
 		  status.response_code);
+	if (must_unpin)
+		vfio_ap_leak_aqic_resources(q);
+	return status;
 end_free:
 	vfio_ap_free_aqic_resources(q);
 	return status;
@@ -493,6 +527,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
 		/* See if we did clear older IRQ configuration */
 		vfio_ap_free_aqic_resources(q);
 		q->saved_iova = nib;
+		q->saved_page = h_page;
 		q->saved_isc = isc;
 		break;
 	case AP_RESPONSE_OTHERWISE_CHANGED:
@@ -641,7 +676,7 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
 	if ((status >> (63 - 16)) & 0x01)
 		qstatus = vfio_ap_irq_enable(q, status & 0x07, vcpu);
 	else
-		qstatus = vfio_ap_irq_disable(q);
+		qstatus = vfio_ap_irq_disable(q, false);
 
 out_unlock:
 	memcpy(&vcpu->run->s.regs.gprs[1], &qstatus, sizeof(qstatus));
@@ -1874,7 +1909,7 @@ static void unmap_iova(struct ap_matrix_mdev *matrix_mdev, u64 iova, u64 length)
 
 	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
 		if (q->saved_iova >= iova && q->saved_iova < iova + length)
-			vfio_ap_irq_disable(q);
+			vfio_ap_irq_disable(q, true);
 	}
 }
 
@@ -1986,15 +2021,17 @@ static void apq_reset_check(struct work_struct *reset_work)
 		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
 			/*
 			 * Reset timed out. The queue could still be active so
-			 * leak AQIC resources rather than risk wild DMA write.
+			 * leak the NIB page rather than risk a write to memory
+			 * that has been reused.
 			 */
-			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
+			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x\n",
 					    AP_QID_CARD(q->apqn),
 					    AP_QID_QUEUE(q->apqn));
 			memcpy(&q->reset_status, &status, sizeof(status));
 			if (!q->reset_status.response_code)
 				/* Record BUSY status so queue is not passable. */
 				q->reset_status.response_code = AP_RESPONSE_BUSY;
+			vfio_ap_leak_aqic_resources(q);
 			return;
 		}
 		msleep(AP_RESET_INTERVAL);
@@ -2004,11 +2041,12 @@ static void apq_reset_check(struct work_struct *reset_work)
 		if (ret == -EIO) {
 			/*
 			 * Invalid TAPQ response code. It is unknown whether the
-			 * queue can still write to the NIB, so leak the AQIC
-			 * resources rather than let the NIB page be reused.
+			 * queue can still write to the NIB, so leak the NIB page
+			 * rather than let it be reused.
 			 * Record the status so the queue is not passable.
 			 */
 			memcpy(&q->reset_status, &status, sizeof(status));
+			vfio_ap_leak_aqic_resources(q);
 			return;
 		}
 		if (ret == -ENODEV) {
@@ -2068,6 +2106,8 @@ static void vfio_ap_mdev_reset_queue(struct vfio_ap_queue *q)
 		     "PQAP/ZAPQ for %02x.%04x failed with invalid rc=%u\n",
 		     AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn),
 		     status.response_code);
+		/* Unknown whether queue was reset, it may still write the NIB */
+		vfio_ap_leak_aqic_resources(q);
 	}
 }
 
diff --git a/drivers/s390/crypto/vfio_ap_private.h b/drivers/s390/crypto/vfio_ap_private.h
index 9bff666b0b35..cd8fc1fba151 100644
--- a/drivers/s390/crypto/vfio_ap_private.h
+++ b/drivers/s390/crypto/vfio_ap_private.h
@@ -132,6 +132,7 @@ struct ap_matrix_mdev {
  *			  vfio_ap device driver
  * @matrix_mdev: the matrix mediated device
  * @saved_iova: the notification indicator byte (nib) address
+ * @saved_page: the host page holding the nib while it is pinned by VFIO
  * @apqn: the APQN of the AP queue device
  * @saved_isc: the guest ISC registered with the GIB interface
  * @mdev_qnode: allows the vfio_ap_queue struct to be added to a hashtable
@@ -143,6 +144,7 @@ struct ap_matrix_mdev {
 struct vfio_ap_queue {
 	struct ap_matrix_mdev *matrix_mdev;
 	dma_addr_t saved_iova;
+	struct page *saved_page;
 	int	apqn;
 #define VFIO_AP_ISC_INVALID 0xff
 	unsigned char saved_isc;
-- 
2.56.1

