Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726157;
	b=Ohqf5KgAJdH34DaCSrOYZ9F8nvXULdamgd3o8aTL92xc6eDM9yemY+dPDCG49+6+PARq
	 6LGflIskj4ds338VNj/dKZimsjX3wVqt5auIsXZ1dPPFWcU+Zt3tWq4JEWz+z/aSWbSXG
	 dk4KFgQObYDtp79MCgUNbgxvhMjJ7X+aEQJ60p0Zm8Zw/I6rqp19fChrEwQ20JY1P6TaL
	 hDKjH5xQtcRZH3k5aICjYid7oiAyXQz1L/G75O1nXGZAiRkQWT6WVwqf5CP51pOnfBh8Y
	 TMpTJPi9EbgyhUXLPcq+e3jqKuvRKw50VNkEzSDY3Wbfcq2IcxHGAUaE5VXdPFUw8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UmDttxQ6mqTAnA2uyKuXkQfvn1BIzBmEceslbIarTcs=;
	b=5coI2ebaT3IwMDDLgLBtzc8Y49e16A+PA95fiLFLOvOj8UP47oT0OxCthfCNCGBcHu+i
	 sCtpuPoL+KCUDanqInSY9sQ82VQvRQSriltlejBTCxYnpN69ReQGnBczRVee/hXM7UHgW
	 LVFRJ6cT7VsiTS7GKNOUezolWu/saSfDAFJ9j4Y17SdKNWnaL8f6N9UbBMsln5FUJ7yCj
	 v+Z/W2WojPhy02fGDFLioJfoJ3Etp8Qnt1kxHuAASRkywlQhfQU20fTi5g9Nk805bw245
	 J/eNqPXaL5dpCCYRY2hejyN2SDciBWgVp5xEqGfewXjk/XXj7ig3pALzroucuR9nqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BH1Loxkt;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251B1606A330;
	Tue,  8 Dec 2026 10:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BH1Loxkt
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUvDs3168154;
	Tue, 8 Dec 2026 10:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=UmDttxQ6mqTAnA2uy
	KuXkQfvn1BIzBmEceslbIarTcs=; b=BH1Loxktxv2U8JuXaEynbrTENslnWEfw8
	1rm05d/O8CIWqb/kHOkjkyN6NilarayfKT6Fv7muyntRUXZLkBV6YiVGDs1k/SIj
	DN5VmYY84/xxLTZpsdgMy86B7NREORP2E0wgLEmFIwLdjvIuNb3YKA6oTos5gdaf
	cFXvMk0PJeBO2SNhG0l8/SDyPBzP95YZTCJR0ryzV6It/wsHmIpawAKAGSGzD28k
	LUGsIVldTuguF5UIGKmk13B65Dy06abujYbolGr5vtV3ay+jVXhaag9RsITRre9C
	tqctPIrL+7pZM5sM9x5i8McWfhboccKt0fjnGZXeKgWCIDeBIlZ2g==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435rb0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:55 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88lFRQ3029660;
	Tue, 8 Dec 2026 10:35:55 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsr27-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZrvC28443380
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:53 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2809D58077;
	Tue,  8 Dec 2026 10:35:53 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53C645806D;
	Tue,  8 Dec 2026 10:35:52 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:52 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 1/7] s390/vfio-ap: Prevent passing unreset queues
Date: Tue,  8 Dec 2026 05:35:44 -0500
Message-ID: <20261208103550.408508-2-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX5Hyp612DE+Zc
 y+B2iYQpxzbrk8tmo69mLqrdtje8S0+y09ND5bLGCLp52t2MUjjlQUUHKthFUtB0iWVOHKjD8bw
 oqwt0LDcsMT1U50/Tn631EQxtYdk7whRqQ6RjSH/Zxv5abdVhas7wKlRCHvtRY+BvIVzvyMkKTB
 rXb9aqCESUoArHPYj6nKNv/Ssvo2dhYP7OHGtsLxlEQOr1Kxu9Rxd8olm8WZyc7M3kLGdhsjhxt
 QGYClTM5Q0JnRhYTYr8SOmzGzImVsumOq6Ed7x25ZsOhe42oR86HyYA7t0A4Z1I+7C7NWrZHV4U
 Hl0+xO8c2BONVtqh3jSKQOwkdEMViZ4GQ5cv03vV1dnnOdLx+fQ0c+MvhqtUpcbzvgwF9jBQDdr
 fKk7F2vVeWBYsHtAyQz9Qfv6b5O/HO/O0vAXK97/bBwy4UYpgjkMEN09GaRSW1H2H9w4sFjSfpY
 XKOSRnzZcq99kQdJFiQ==
X-Proofpoint-GUID: M7YPeDctqeEOp-37UfAyPhfMrUA5HFt7
X-Proofpoint-ORIG-GUID: M7YPeDctqeEOp-37UfAyPhfMrUA5HFt7
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17dd8b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=w2vbZzIhpVD-XIEM-kwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyAD7NOF2AqV4
 XQA2WFrYeplI87yDcxv7Yb95BCXyQrvhs5HCaWX0yB9kxahf4alhEzNhiic5TvNLLFA5jMGKRsN
 HHTUeFM0bJQXB6cj0uCmM1mIgOQ2kRg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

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

