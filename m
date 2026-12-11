Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014404;
	b=SzWb4XPrcTvSbcrGacrL+/6jI2DbmqmdQ592qAheB9VmbFLfdzibFyhp4H0qVDi/V9Pz
	 A/BJNNcCxmvf8+9QEIQGk166iPvMU37Su4h1tOs0lUP3mLn2Rkit0fTCm18x+8YnjjdPe
	 nRfmXm0qdH6l/yZYYTNKhY30BaIE2Vx9oy6G8WNkEWFfRA7bZO0miVzD8ZlerIqKv4gqT
	 ouOTGNU3rmK+SozwpDewrBQzZDMQIcdnK5zvlBJgpubJYbwuN9pDgKu5Vqc2LHGVH86KZ
	 ySNGE7TP1i+YprkyxXkIEwn1mRGzrHAoYGGjBrZ4kh32ZlraD6VloGAtQe15Gwftaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UH8SeTdQgCWkyWoCjJkIdqdSpSjEuzWNhutc/fxEKE4=;
	b=e1ciRBujxJsqEf2InC9EqZFukKyhqd+91b8JZLaaQ8bfhAhIkqUD42iKXvb7yYln3MyJ
	 hNDm0DeUVAM0sr2TuG+6kDNCXK0H2w/JxEY5j+FfR1f2k2ftK8118zcHPfDaaGkO5BE9s
	 FEX3TJplPRJIA4gKBfekyKdtYeZ2mo4wvq46q6v5uF9yqNU6b1eFDNcdasFfcO2Pvxspn
	 DVaepKvHq8L4dwV+AQsmu5496KflvMXewuT3ize+6C1SV1tsbdgmYbfNfMyhdR1KgrPk3
	 V9tr2siToghHffqHLEqI/9bRV1MGZraphmy+wtM6omz7DhQcYi3WdPiAmHxMO+bM1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YLg3ZF1n;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1D1606A330;
	Fri, 11 Dec 2026 18:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YLg3ZF1n
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0LMh654525;
	Fri, 11 Dec 2026 18:40:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=UH8SeTdQgCWkyWoCj
	JkIdqdSpSjEuzWNhutc/fxEKE4=; b=YLg3ZF1nP0PpqzLBWG4V6r3F11GRUDvkL
	B5B6bUZZyJADzL/JTvOid4fhVALTmyqcPmF98rChFULEscXmThhH1MUIH3nWNPWu
	6PV/x+wuto9NnF2ceF3gnG/WpEQtMPIML3p9liNBQNsNbjvGiXKa/vPPl/0VUuow
	zhXEidLuhmLcWlm7ebAGUBMz32S3lUeptSHJo0xMQd56qTH2EeNkhj4y9dH9T+je
	r1fnFUHWBL/D2p3ETuJ+31EbMq7fSlTUPLnSGeNc1Su3Jpy4YpVLPeYF8VT4Ka99
	Y3NvxkwOSSBFhkK2ZZqRvcQwMMrz49msdsM97GvN1+koClHVvL/YQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy857ve-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4KJp3861841;
	Fri, 11 Dec 2026 18:40:01 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb2xes-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIdx9O32703166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:40:00 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CAEB05805A;
	Fri, 11 Dec 2026 18:39:59 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 03B5358052;
	Fri, 11 Dec 2026 18:39:59 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
Date: Fri, 11 Dec 2026 13:39:51 -0500
Message-ID: <20261211183954.526982-5-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXwBp2RTqrIxUd
 nOjqzVQbrhkDR0qSb4SA7ZZQ/5pB45PxM5zlVzaFH80Q04AiZhOz9WcPi8AE9VxtLIaX6Go1++f
 8c6dmcNxLD3cHCVPYrDl3Qjmn7Ia+S4xGuJhtC3GHA9RbyCCwzvW2dgFHjkXSt5BqsAaF22BOdj
 bjFS6ae798peAIwJJpYWx45h5aYpgycGWFcLkj2xI6xIflpk5XrIVdbL6dBYbyrT4AMCeKeBGH4
 sp8W0E6NWpakgf0fGuyGFczw8apvj48cm3PN1OLdDkT3z7zNIP7i7WKDstI9gSzGVGhSdashlWL
 sfPAJCpltWFwIb+t07PFyXZKzSB1T0Uwul8CyAKBoNpyER6Z+lodWLe7YvDpLQ+MyuzBaUyRBam
 zrYS6JwZAH5dvfmkOMkDe9LlTTYh3OUE6Hfej+g7LGzDdNESXeXQBNGK7ICoVfSR2yLWCiZbx67
 OQ8Je7iUvm15W+oe+gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX/w7pjLJRv6pC
 C0yVPK81uEt/QwUs9W/D3rMCbZ7SrW9yq8z6UHFKIeLHcLLhLo1e3x1vo1UYwmpUuCS28cweIT8
 lRVn5i/yQ1/9eTkFr9Rx2ThUCA+oEA4=
X-Proofpoint-GUID: d38j4rOdDvgN70N17tvxwTFRToP82W6K
X-Proofpoint-ORIG-GUID: d38j4rOdDvgN70N17tvxwTFRToP82W6K
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c4382 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=dzqxYXk-TiCgdiES:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NuoR2joORjvevvRMIlAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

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
RESET_IN_PROGRESS after the last retry, returns an unrecognized response,
or succeeds but TAPQ still shows the IR bit set, but only when called from
unmap_iova(). That path used to free the resources, including the unpin,
even though interruption may still be enabled, and it cannot return busy
because VFIO requires the unpin.

Do not leak when vfio_ap_irq_disable() is called from handle_pqap() for a
guest PQAP(AQIC) with IR clear. A guest can issue PQAP(RAPQ) and
PQAP(ZAPQ) without interception, so it could keep the queue busy or
resetting across the retries and repeat this to leak host memory, since
the leak releases the pin and its RLIMIT_MEMLOCK accounting. Instead keep
the pin and the saved NIB state and return the busy status so the guest
can retry. The resources are released later by the reset, unassign and
remove paths, or when the guest enables the interrupt again.

Fixes: ec89b55e3bce ("s390: ap: implement PAPQ AQIC interception in kernel")
Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
Cc: stable@vger.kernel.org # 6.6.x
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c     | 125 ++++++++++++++++++--------
 drivers/s390/crypto/vfio_ap_private.h |   2 +
 2 files changed, 90 insertions(+), 37 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 14c2d630d593..bd0c6fe686c6 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -227,16 +227,18 @@ static struct vfio_ap_queue *vfio_ap_mdev_get_queue(
 }
 
 /**
- * vfio_ap_wait_for_irqclear - clears the IR bit or gives up after 5 tries
+ * vfio_ap_wait_for_irqclear - Waits for IR bit clear or gives up after 5 tries
  * @apqn: The AP Queue number
  *
  * Checks the IRQ bit for the status of this APQN using ap_tapq.
- * Returns if the ap_tapq function succeeded and the bit is clear.
- * Returns if ap_tapq function failed with invalid, deconfigured or
- * checkstopped AP.
- * Otherwise retries up to 5 times after waiting 20ms.
+ * Retries up to 5 times after waiting 20ms.
+ *
+ * Return: true if the IRQ is clear, or the queue is not operational
+ *	   (deconfigured, checkstopped or not available) and so cannot raise an
+ *	   interrupt or store to the NIB; false if the IRQ state could not be
+ *	   confirmed clear.
  */
-static void vfio_ap_wait_for_irqclear(int apqn)
+static bool vfio_ap_wait_for_irqclear(int apqn)
 {
 	struct ap_queue_status status;
 	int retry = 5;
@@ -247,7 +249,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
 		case AP_RESPONSE_NORMAL:
 		case AP_RESPONSE_RESET_IN_PROGRESS:
 			if (!status.irq_enabled)
-				return;
+				return true;
 			fallthrough;
 		case AP_RESPONSE_BUSY:
 			msleep(20);
@@ -255,15 +257,17 @@ static void vfio_ap_wait_for_irqclear(int apqn)
 		case AP_RESPONSE_Q_NOT_AVAIL:
 		case AP_RESPONSE_DECONFIGURED:
 		case AP_RESPONSE_CHECKSTOPPED:
+			return true;
 		default:
 			WARN_ONCE(1, "%s: tapq rc %02x: %04x\n", __func__,
 				  status.response_code, apqn);
-			return;
+			return false;
 		}
 	} while (--retry);
 
 	WARN_ONCE(1, "%s: tapq rc %02x: %04x could not clear IR bit\n",
 		  __func__, status.response_code, apqn);
+	return false;
 }
 
 /**
@@ -272,7 +276,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
  *
  * Unregisters the ISC in the GIB when the saved ISC not invalid.
  * Unpins the guest's page holding the NIB when it exists.
- * Resets the saved_iova and saved_isc to invalid values.
+ * Resets saved_iova, saved_isc, saved_page.
  */
 static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
 {
@@ -286,28 +290,61 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
 	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
 		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
 		q->saved_iova = 0;
+		q->saved_page = NULL;
 	}
 }
 
 /**
- * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
+ * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue that may
+ *				 still be able to store to the NIB
  * @q: The vfio_ap_queue
  *
- * Uses ap_aqic to disable the interruption and in case of success, reset
- * in progress or IRQ disable command already proceeded: calls
- * vfio_ap_wait_for_irqclear() to check for the IRQ bit to be clear
- * and calls vfio_ap_free_aqic_resources() to free the resources associated
- * with the AP interrupt handling.
- *
- * In the case the AP is busy, or a reset is in progress,
- * retries after 20ms, up to 5 times.
- *
- * Returns if ap_aqic function failed with invalid, deconfigured or
- * checkstopped AP.
- *
- * Return: &struct ap_queue_status
+ * VFIO requires the driver to unpin pages when it is told to invalidate a DMA
+ * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference of our
+ * own on the page before it is unpinned and never drop it. The page can then
+ * not be freed and reused for something else while the queue may still write
+ * to it. This leaks the page (the whole folio if it is a large one).
  */
-static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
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
+/**
+ * vfio_ap_irq_disable - disables and clears an ap_queue interrupt
+ * @q: The vfio_ap_queue
+ * @must_unpin: true if the NIB page must be released even if the interrupt
+ *		could not be disabled (DMA unmap), false if the caller can
+ *		retry (guest PQAP(AQIC)).
+ *
+ * Uses ap_aqic to disable the interruption. In the case the AP is busy, or a
+ * reset is in progress, retries after 20ms, up to 5 times.
+ *
+ * If the disable command succeeded, or the IRQ disable command already
+ * proceeded, vfio_ap_wait_for_irqclear() is called to check for the IRQ bit to
+ * be clear. If it is clear, or ap_aqic reported the queue as not available,
+ * deconfigured or checkstopped (the queue cannot raise an interrupt or store to
+ * the NIB), vfio_ap_free_aqic_resources() is called to free the resources
+ * associated with the AP interrupt handling.
+ *
+ * If the queue is still busy or resetting after the last retry, ap_aqic
+ * returned an unrecognized response, or the IR bit could not be confirmed
+ * clear, the interrupt may still be enabled. If @must_unpin is set, the NIB
+ * page is leaked by vfio_ap_leak_aqic_resources() instead of being released.
+ * Otherwise the resources are kept so that the guest can retry; this keeps a
+ * guest from leaking host memory.
+ *
+ * Return: &struct ap_queue_status. If the IR bit could not be confirmed clear,
+ *	   the response code is set to AP_RESPONSE_BUSY.
+ */
+static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q,
+						  bool must_unpin)
 {
 	union ap_qirq_ctrl aqic_gisa = { .value = 0 };
 	struct ap_queue_status status;
@@ -318,7 +355,11 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
 		switch (status.response_code) {
 		case AP_RESPONSE_OTHERWISE_CHANGED:
 		case AP_RESPONSE_NORMAL:
-			vfio_ap_wait_for_irqclear(q->apqn);
+			if (!vfio_ap_wait_for_irqclear(q->apqn)) {
+				/* IRQ disable could not be confirmed */
+				status.response_code = AP_RESPONSE_BUSY;
+				goto end_unconfirmed;
+			}
 			goto end_free;
 		case AP_RESPONSE_RESET_IN_PROGRESS:
 		case AP_RESPONSE_BUSY:
@@ -327,17 +368,22 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
 		case AP_RESPONSE_Q_NOT_AVAIL:
 		case AP_RESPONSE_DECONFIGURED:
 		case AP_RESPONSE_CHECKSTOPPED:
-		case AP_RESPONSE_INVALID_ADDRESS:
+			/* Queue is not operational, it cannot store to the NIB */
+			goto end_free;
 		default:
-			/* All cases in default means AP not operational */
+			/* Unknown whether the interrupt was disabled */
 			WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
 				  status.response_code);
-			goto end_free;
+			goto end_unconfirmed;
 		}
 	} while (retries--);
 
 	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
 		  status.response_code);
+end_unconfirmed:
+	if (must_unpin)
+		vfio_ap_leak_aqic_resources(q);
+	return status;
 end_free:
 	vfio_ap_free_aqic_resources(q);
 	return status;
@@ -493,6 +539,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
 		/* See if we did clear older IRQ configuration */
 		vfio_ap_free_aqic_resources(q);
 		q->saved_iova = nib;
+		q->saved_page = h_page;
 		q->saved_isc = isc;
 		break;
 	case AP_RESPONSE_OTHERWISE_CHANGED:
@@ -506,7 +553,7 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
 	default:
 		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
 			status.response_code);
-		vfio_ap_irq_disable(q);
+		vfio_ap_irq_disable(q, true);
 		break;
 	}
 
@@ -641,7 +688,7 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
 	if ((status >> (63 - 16)) & 0x01)
 		qstatus = vfio_ap_irq_enable(q, status & 0x07, vcpu);
 	else
-		qstatus = vfio_ap_irq_disable(q);
+		qstatus = vfio_ap_irq_disable(q, false);
 
 out_unlock:
 	memcpy(&vcpu->run->s.regs.gprs[1], &qstatus, sizeof(qstatus));
@@ -1874,7 +1921,7 @@ static void unmap_iova(struct ap_matrix_mdev *matrix_mdev, u64 iova, u64 length)
 
 	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
 		if (q->saved_iova >= iova && q->saved_iova < iova + length)
-			vfio_ap_irq_disable(q);
+			vfio_ap_irq_disable(q, true);
 	}
 }
 
@@ -1990,11 +2037,12 @@ static void apq_reset_check(struct work_struct *reset_work)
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
@@ -2009,22 +2057,23 @@ static void apq_reset_check(struct work_struct *reset_work)
 		    q->reset_status.response_code != AP_RESPONSE_STATE_CHANGE_IN_PROGRESS) {
 			/* Tapq rc is 0, and the last zapq was accepted. */
 			memcpy(&q->reset_status, &status, sizeof(status));
-			if (q->saved_isc != VFIO_AP_ISC_INVALID)
-				vfio_ap_free_aqic_resources(q);
+			vfio_ap_free_aqic_resources(q);
 			return;
 		}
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
 		if (ret == -EBUSY) {
@@ -2075,6 +2124,8 @@ static void vfio_ap_mdev_reset_queue(struct vfio_ap_queue *q)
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
2.43.0

