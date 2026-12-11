Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014400;
	b=JH8RTjVicpPYPGl4pIX7e1a5lVeTuVQIIdn+BMWT7R6wSIpbaPMBj57debG8ByQ0cjvB
	 q3xCFUUEpmO6sVXn/lNCRD+e05qvW1w3EPZ7GWnLYlunaQx3UvIkVnzYUtPlMVgFj44SX
	 iKIrFh8Kz4+yY32CnlkMBj8AiuVrh9vAKMT7/vf0EMlj0wCJM/j88rYGea0+2ddWByDnJ
	 fmzlvroIBgz/DDgZU6BqykiqjRFqIR3YLQMU4JcHSnATBY/zp/ip1wleXW4DxWdUc5GOA
	 HTcWt/JHmxmraNYXz/MDdz1yUnwx1btO920Nod5yMR3OIWdiiSdYmDFPZAR+IAz1BiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NJ2Gu/qWSk7yXJdXEIoTqSDOgwXNbZNt9UUZAPYeIlI=;
	b=VNeea6QN/IYmNyCynMmhIVdCxvimVCeml28ovamOZ279LXeldj4tFApxQyJf4nYq1trL
	 P0Qkn65Es7VwvZx6VYnKYGA9Xdm8+hH4kB/SdaHya2NcyCvrTI4HFEJSCnTT7cy7oXoAs
	 q08GpGarcadOLaSA/qtZzeKZarJstlWCtoLBhG9xfpgrDXyYWHPS3zLk8nIK977ej3qFX
	 yP86bwCRu4ohlzs6LORmA9ivUifh6pfCCef47o9pE6vnY7oJWXE7D4PIYnTGX3WU8FJeE
	 ezx0DOqYoJk/s9Gt1wjTKo4kLwSwedVQqoP2XwfZUazGMhy/1wUwx9jYzp2TBmZxDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="bKGQ2/03";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF88606A31A;
	Fri, 11 Dec 2026 18:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bKGQ2/03
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0GtY653994;
	Fri, 11 Dec 2026 18:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NJ2Gu/qWSk7yXJdXE
	IoTqSDOgwXNbZNt9UUZAPYeIlI=; b=bKGQ2/03QJ+b7L72hs//9sS1QBNDksZih
	KX5PJrIVzKnapYf55+a/O6Cs2eYbo5CGO4Go/RF4vh+hIvdmpT3v0X9MtENh6Tty
	elNH6rvHfYTYa9ZIhD29U2SRD6c83MN3/9eqVpxcB9sEOuck/EkFtvdIiliLy+bI
	rrtnPVDuaVRBw6D91qkgpYE/RmHmYu56psYMHVDZSMJScMBtbvjH5fpNbxTuwzWs
	AwCg6Qz4e7rijweVwzosOz8ywrL6P7sJEw+V6GQuGeSNwICfB0QHKvgxzYkvATy6
	9jWtAvRc1qxHmVfXmq6sVIW5L4tRqjwNUB5GDjszcjDK90af2toUg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy857v8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4KB01902499;
	Fri, 11 Dec 2026 18:39:58 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxv042s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIdv341704506
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:39:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 14BEF58062;
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B90658052;
	Fri, 11 Dec 2026 18:39:56 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:56 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 1/7] s390/vfio-ap: Prevent passing unreset queues
Date: Fri, 11 Dec 2026 13:39:48 -0500
Message-ID: <20261211183954.526982-2-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX5XYNWTR5I1A/
 C8A9yVhQqQuxNCqnFbKgbI4QOkUBP0mFTR3cSnoQnzcxAeRJSwCTSqp1qF+Zp0HYPokxlL6FLos
 EeRe9+CuMyBQSi0AZN/p+tfSRP/sH4VngwRtSsWMToN/NHOUi+pzlet3EZb64lh1Gu8ScCFxfFK
 /K5cR8cK+uonrYKQLmv5Tou/eHOm1mRSaAQPjZOEOliTQssxaKAe3VqOCi8xBma7aDiNecSbjhr
 AsloxrpjhTzgoKvqqcBkVeXHPQdYoBWqiCjvMlt5XOn6NxDpSQL6fORFq161d8uvVFqIfWeTrsP
 toHqh9WGEgSqzq16PazDCFzn3PD0p24fjGfXf2R4lIVhrO/cWyJsELOZGYJj49fyBhAJ31FwbHC
 zxVoauaNjzYra5t5dLjQKU38Cy0ZkPjZAeUr5pDIYrWoV189RNBklbMyiUtXQmFwKDQFO7DL41D
 +T1NpY+8SdcBjXttAJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX451OPenlX2vs
 o/0yBmDGO70ZF9NFbOC3ujZB/R0yBD9B29Ci5Uf1UOzNNv+sPd1fmIwHv5EG7jYrv5QgLSLbP5u
 dMmpNVJRcifDcHL99rqKizZSHjpB3Us=
X-Proofpoint-GUID: K8C8PFx4P7Ray5q9Eo8qPm0ialJIWIID
X-Proofpoint-ORIG-GUID: K8C8PFx4P7Ray5q9Eo8qPm0ialJIWIID
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c437f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=w2vbZzIhpVD-XIEM-kwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073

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
2.43.0

