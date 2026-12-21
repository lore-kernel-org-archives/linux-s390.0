Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882816;
	b=36l7S2hpRJnRPoxGMHcABhfzCDxXE4V/9Xs8XzqZLQpgMN149C7MPRnzfp4gJIaR5arO
	 STG2m+tMP2J3m+uVQ1C1g7A0qmwZXOX6Hqd3qgIvW4JskxCVk6psh+na7bOpZDsB98fQv
	 PKaNZy4+/iVWob/m++eHcTVWFEYXTf2kUtDop6u5AO69wSs7Y7sMxA93z6m0ScCfgUqkv
	 5Ked70ic8112gN8BNcbStLtMNGC6FYfiG3NFUm0Bwuxti1SPEPjdwVECiEXhw4Qp+t5aV
	 RhhK+F75FwfnOZXMzHBQpsRJuGi9HNI6f/Ffwr/edlUDFjpuajpdioKwlMmrenIH++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EQfA40ZxCIRNLQrG58XwFU1xROkLx5nU8I5KHhAhFUk=;
	b=T/H9Nqpfrk/Ym8BSXF7DtSmbyy8ScVf3qKHP0iokEMVHQj0DfQM4e3mxPaoyJM5c0UGL
	 PbrWKkfnl1RkdNGRdYhsnXGEyEJJDwgkO7PXPT781DRxlaK08xeqBD0qiJ+aB4lVEAFmG
	 HN1E3M0C8d/p57mBGWVdSFgIopczw8tY9NIYxKLidvZo3fjGiU5uxkVM7BDep2EKXvlhw
	 xfL40PjZeS1ZKIQ7+bSlyujcl85+RiezXt0hdFccInB9Zh+edxT1QPk0Qiq+/7I4oQqwH
	 HXXKertZxKSUU5aMnDieLZR9bX9QyIYVd+czNuhBpVX/l9P6s9LM7ydtRy86ywi2AmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JbOu5QoC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166A7606A330;
	Mon, 21 Dec 2026 19:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166A7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JbOu5QoC
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUfM01981210;
	Mon, 21 Dec 2026 19:53:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EQfA40ZxCIRNLQrG5
	8XwFU1xROkLx5nU8I5KHhAhFUk=; b=JbOu5QoC3gzK7g77nTHTbM90n9E0pouuL
	KIkTaU085gbchUowgVjD+xoiaoA1pLoKkrhHMDm4vyu1ZZbyjgnOR9cpBv1MhVcU
	khBvinOlYDTBdFOdI0g/j50xYDrRgwe7akUgQRVG43WwLkwF6lrfo/bkN4ItqaOO
	PFq7OPp8kB8SaHDwaYzVpXTwbx3kAFmT2HujMT5Aw6poBjhNA3ua5MbutWxuUl5N
	bjGeJAoaEj+GUyrf2I/qqbL36RbQmsmPzqvqjWpgFNkNfg/yvBgQ9GSs45KVneJy
	PmYryEPU6Gjm2G0TrL85z+UTkffIR6nne9cySGHe0VQqz/G6+K2og==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmka97h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:34 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJndNf1190244;
	Mon, 21 Dec 2026 19:53:34 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jx5mw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrWPD55443930
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CAB5058056;
	Mon, 21 Dec 2026 19:53:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F202858052;
	Mon, 21 Dec 2026 19:53:31 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:31 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v5 1/7] s390/vfio-ap: Prevent passing unreset queues
Date: Mon, 21 Dec 2026 14:53:24 -0500
Message-ID: <20261221195330.160808-2-jjherne@linux.ibm.com>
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
X-Proofpoint-GUID: vPrOx5tz4GETX7oWLUimuqjq_rqlvg4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXz6vcc0/wY+Jz
 5SjQkMtVXwTBeyE7twBaXYeMB5NgE6QJxRbeNKrhjC96h2iZ27zZVXkNapEuvawtFKiZGUYwvyt
 bl+tjLTfdgtxur6aI6/mlv9vP0h68YM=
X-Proofpoint-ORIG-GUID: vPrOx5tz4GETX7oWLUimuqjq_rqlvg4a
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2983be cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=w2vbZzIhpVD-XIEM-kwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX3TsPvF1cNTOU
 uytH9MudMNR5MPOEIKIwq+y/gXHyysgnQk03SBAV0sdKcjFbKmfQ97DHopdLZTwqgrNk0uM7WNI
 OQsE91UfCEISJR9LxixJxvjf0cRNqYo0MYw7NatQr2d3SVZ+weRFpUw4JSbpYyY7xmaIsjslN+C
 yJmQDI6SPpFxjAoovHJKnV8erEaVF2Y+Tre6U1tCkv89UHL/agrHf0sXY8JXj6PzglvP++4ZG6o
 2UTaFnqRIzigwKwBo47ujSxjI+vNdgzlz+lWx7pleVtkXqI4gLcObW5jgBiWXSSxcOb6UV1XYuo
 tO0upKYmZnqlDr+4x9DqFaBpMcPphEC67aW43Fc98KV/TCg8QjsG2dg0YXK+xAUmz38kPgrCwvB
 aZVVVH6toUXD39Cpr4mfIdZTOIFZNtcS8jwFGvubWb+ecPorMAeM+Ghz10G2p5QZJaBBaQ8tmrq
 frGKItemLJWedgwzKXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045

vfio_ap_mdev_reset_queues() and _queue_passable() use q->reset_status
to decide whether a queue was reset and may be passed to a guest.
apq_reset_check() can leave the status from the initial ZAPQ (usually
AP_RESPONSE_NORMAL) in place when the reset is not confirmed, so an
unreset queue looks reset. Fix the cases where this happens:

 - TAPQ returns an invalid response code (-EIO), or
   AP_RESPONSE_Q_NOT_AVAIL (-ENODEV, e.g. ZAPQ rc 00 then TAPQ rc 01):
   the worker returns without saving the TAPQ status. Save it. In the
   -EIO case the AQIC resources are still intentionally leaked, since
   it is unknown whether the queue can still write to the NIB. Not
   saving the status on -EIO predates the DECONFIGURED and
   CHECKSTOPPED handling below. Q_NOT_AVAIL was an -EIO case until
   it was given its own -ENODEV return, which also did not save the
   status.

 - AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED are treated
   as success by apq_status_check(), but neither confirms a zeroize:
   all status bits are zero for these codes and a checkstop resets the
   queue rather than zeroizing it. Return -ENODEV for them so the
   worker frees the AQIC resources (the queue can no longer write to
   the NIB) and saves the status.

Make _queue_passable() accept only AP_RESPONSE_NORMAL, so deconfigured
and checkstopped queues are no longer passed to a guest. This drops
the policy of passing such queues through, introduced by commit
a681226c675c. This change is meant to avoid possible data leaks.

Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")
Fixes: 65e05ec252a9 ("s390/vfio-ap: fix KVM GISC and page leak when queue removed from host config")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 373ce574c431..10430b9446db 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
 
 	switch (q->reset_status.response_code) {
 	case AP_RESPONSE_NORMAL:
-	case AP_RESPONSE_DECONFIGURED:
-	case AP_RESPONSE_CHECKSTOPPED:
 		return true;
 	default:
 		return false;
@@ -1927,9 +1925,20 @@ static int apq_status_check(int apqn, struct ap_queue_status *status)
 {
 	switch (status->response_code) {
 	case AP_RESPONSE_NORMAL:
+		/* TAPQ => AP_RESPONSE_NORMAL means reset/zero complete. */
+		return 0;
 	case AP_RESPONSE_DECONFIGURED:
 	case AP_RESPONSE_CHECKSTOPPED:
-		return 0;
+		/*
+		 * The queue is non-operational: interrupts are not possible so
+		 * AQIC resources can be safely freed. However, zeroization
+		 * cannot be confirmed because all status bits are zeroed when
+		 * these response codes are returned. There is no way to
+		 * distinguish a zeroized queue from one that has not been
+		 * zeroized. Return -ENODEV to signal that AQIC resources should
+		 * be freed but that zeroization has not been confirmed.
+		 */
+		return -ENODEV;
 	case AP_RESPONSE_RESET_IN_PROGRESS:
 	case AP_RESPONSE_BUSY:
 		return -EBUSY;
@@ -1969,9 +1978,19 @@ static void apq_reset_check(struct work_struct *reset_work)
 		elapsed += AP_RESET_INTERVAL;
 		status = ap_tapq(q->apqn, NULL);
 		ret = apq_status_check(q->apqn, &status);
-		if (ret == -EIO)
+		if (ret == -EIO) {
+			/*
+			 * Invalid TAPQ response code. It is unknown whether the
+			 * queue can still write to the NIB, so leak the AQIC
+			 * resources rather than let the NIB page be reused.
+			 * Record the status so the queue is not passable.
+			 */
+			memcpy(&q->reset_status, &status, sizeof(status));
 			return;
+		}
 		if (ret == -ENODEV) {
+			/* Record the status so the queue is not passable. */
+			memcpy(&q->reset_status, &status, sizeof(status));
 			vfio_ap_free_aqic_resources(q);
 			return;
 		}
-- 
2.56.1

