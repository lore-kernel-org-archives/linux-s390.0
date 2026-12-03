Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334337;
	b=HEUn1oR4czsAqxvM82ALxLlQfnQE1BK++JD5PQY2MM541qhYZgTIcmLHSoopSHTMD883
	 VpB6V/2rjNQMtuXw8dIxT5kNaMNvMZ+CPrKc8TKTeGyZ1nXf3VETdMj2UH8POeNxxvoH1
	 xJXoCyQfziSFE3nj6fJdpY794DCuJdi3goygwcv+HUqacxzr+FStecgjqo+TGfapBmJys
	 mKyAhzSnZ8QSN+qTt545KFYoAX1jKPMK4s3XHHGStafb1Nbls3hjYXJRg+uFB/8rUW/+p
	 CXBLMqBglU9ZPXokIglsiKUAVtNDsAvsbXxRbF3RdnQ5H1ppjCpPtKocKDG5IMB2kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aj61xSfAigtohGjBF+7yDm9n2JXfEMP9FeiXzow7RTg=;
	b=xufgL4Y17ApOUmMhv7d12DZ1xmbMHHFuKWt00w7jndFiVrgXsWPnaZnfKRPsTdwuakZ1
	 XkzkdiC4JOROgf2OE+jZZlf4yhqXf+jVagLXK5zXbmTOHPKZzgFeVjVSJWodw4M/XW6dU
	 35rcyHEeGO+xn9rzZBxADX/qUEpc8fNNSWRJKP5VBDr/qH6z62DuNfOuwM1zORo2R8Gb9
	 ItH1IRSNuqf+mdw9a+F74/NE7ZnWPTaBkKt1RWNwIkI6AT9+3xv53nt/S5pCRqgKtIQiR
	 jptJT3lbD5ePxgjfYIsPxN6WRUayx46uUO8YyVPPZT4Obh8XCHazi3icVWAGRxESi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="CNm/XfZE";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5598C606A334;
	Thu,  3 Dec 2026 21:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5598C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CNm/XfZE
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LYljR341466;
	Thu, 3 Dec 2026 21:45:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aj61xSfAigtohGjBF
	+7yDm9n2JXfEMP9FeiXzow7RTg=; b=CNm/XfZEM/f13QfcIh+JcPiIjiLHfEs5N
	lkkldemhK0P5v92pmEAUoj7LtfKyDNNN0jDCwsBfVCXtA8CmKeIMO/MKQANPoK0J
	ZfIMZz+Be9TabMA6yWldwVlTbNYRv/fv+9A6qwwmKNex6xQQ3lD17RKumsMam3KR
	OM1A2kBLSvPowqI0vOUbfY6xROiwTZt96vixteWvZeZMXdp4c4a4Ga1Wok7ftj1C
	CAeRZKSYn5cdgi6C/HXLajYmx4GtONxrUDrczKJMRB0oaERRO8/RRvtQtun/djt8
	/8GADsXU9nTb8jrx1sj62nm5+O4hWNjVb1WBwJ8ZD5rbkx+lmF2oA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbgfd00uf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 21:45:36 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IKjk22008571;
	Thu, 3 Dec 2026 21:45:35 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv9t0t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 21:45:35 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3LjYqG33620616
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 21:45:34 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1008A58065;
	Thu,  3 Dec 2026 21:45:34 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 460FB58056;
	Thu,  3 Dec 2026 21:45:33 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.13.210])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 21:45:33 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH 2/5] s390/vfio-ap: bound the wait for queue reset verification
Date: Thu,  3 Dec 2026 16:45:28 -0500
Message-ID: <20261203214531.1395796-3-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfXyXr5D4bRcBum
 fp5IVCHiWnacrT7o5Pbd3GTywauM4Eptt4t3tbpLbheOE0kEOINfUGDkJobVcLoIj0PbS9onEUw
 JgU5izNATF4EJKVAxnJE94od6T8soE0uf6W69a35x3rcz5RjEMLU1qIPPnM3c7N51IzBaUHzqiq
 mBAlwZRN4nVbYOJLbsQaR6b0alYyiB/9VBdA8d6s17x55qAVfJ2r7LXt2xplvlg7ym0CKgMXPdE
 8f1ihz/HoxhLLUrAcZnDJWLX804VSaSyQ/cHwOYPDFFN5E/rtCwSxQW4fY/DDKadLIKwZEXV6ef
 F7VXfaVsnsC3cGWy8/tDZqYaZbw28FS3xfGbTSoBpH/C1TIqV0KSt6kNRHULBbB6HKos8TWBOK/
 1Lz+XtfkR7kofmnuEe+68+DkLQSUqZzu2ffVPu/AKYlbL5pYbKH7Iwd7v5TW5wpH8zxvShBclNm
 keUrP+Q3OhQibzljpfQ==
X-Proofpoint-GUID: 8zDsusskB4pPZ8kI5YENWwUaYI242Ood
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX+SM3VAmra4wU
 lqbdK0Tz7rlnVWrl/aVooD4aHbm6I/oOL1nX2kep6gdDYaPHTZ2laZs60EnagvYWxnjRtIiWAlb
 GDDluSYiUdS+48JfYekiQzVfDudUvsY=
X-Proofpoint-ORIG-GUID: 8zDsusskB4pPZ8kI5YENWwUaYI242Ood
X-Authority-Analysis: v=2.4 cv=I9zw19gg c=1 sm=1 tr=0 ts=6b11e300 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=j4RBNGjmOu7nNenJ9P4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030086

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
---
 drivers/s390/crypto/vfio_ap_ops.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 10430b9446db..fba6f256ce77 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -31,6 +31,7 @@
 #define AP_QUEUE_IN_USE "in use"
 
 #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
+#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
 
 static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
 static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
@@ -1974,6 +1975,20 @@ static void apq_reset_check(struct work_struct *reset_work)
 	q = container_of(reset_work, struct vfio_ap_queue, reset_work);
 	memcpy(&status, &q->reset_status, sizeof(status));
 	while (true) {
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
 		msleep(AP_RESET_INTERVAL);
 		elapsed += AP_RESET_INTERVAL;
 		status = ap_tapq(q->apqn, NULL);
-- 
2.56.1

