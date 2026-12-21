Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862444;
	b=MHAObkSWecc4qejN2NyWYcBH/kacpU3AhynXwaA7pBfVcw52HOrF92IEcAByzi/nYM1j
	 6HH8YUBbDm7VCd2kDWYlrSNITnVkoVii2tWn8tQqviD/sSfhOah/w5X4CAe91SlA/5hcZ
	 DRRV2dp1bmhUc38Bt9OLk01arlkExZ69aYIVR9mEdT4A6J38uYMgwn4V40y1PRvnlK26y
	 wm0uiY5SHKoDsHfj/N1iMwPEiO9QeGyBZK9BN/WdA6DIluzdpS2zfKmM/pXJcxtmjYwAZ
	 x4lwMYjkzHJQHJUWvXIQIjYVlTK6RMIv/AVI/7aEhY5gzaLL/aSciBhGSJZsHvTx62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EQfA40ZxCIRNLQrG58XwFU1xROkLx5nU8I5KHhAhFUk=;
	b=0F98oPZQtsqA4EhnV+TbcTCQfaI+NH/gvkMu0RwVUDqOhMIuru56iaCqOlEFEmiIgyBO
	 Yv6lnYIeOFJNLEvag5sonSMFwfmkmWExkE+lFwE/EXlH+y7gMIqs402JkId4x0rnrUe/k
	 slJTJaWrbLcPgNoY29Db9rMyaIh7IbLvhlFY9YUdzeQTrwM/qyX7GEzzCNWeIzvBz/+QZ
	 kJYtLRl2HEJwyhuyar1m5o+hVH3G6/X/3sot1rPatj/hxp8FkSJidO4+N790jPOJMSoni
	 PNFyaGxKnOLShZEiwkuPjM8ckPrd4Mc87ZJAAqfyFfw0G8qqISnp2CvJqxlhHEe9dKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="c/pJsl4R";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E687606A683;
	Mon, 21 Dec 2026 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E687606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/pJsl4R
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUB0t4004799;
	Mon, 21 Dec 2026 14:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EQfA40ZxCIRNLQrG5
	8XwFU1xROkLx5nU8I5KHhAhFUk=; b=c/pJsl4RcDzgh4DXTHC3xq4PZ4siM7bCN
	XqF321ebDXZfR+O5idBAaXZO462XNmmQ4ld/yoDf548XVA1f+ctqCYL46R8dlpZP
	92BWILQ4+FXSIv3xH50e3TgJEJHJjGAR/N1NoJNHdxS/I9I+R2HUzDbiWtdQSKE0
	wgyAl4puECYQwS7VW5V5uzXSLjG3qzx2W3tB5gwLEg3/nrrpkwTMzBPPUTQ7xOkq
	MVOOzNiOB4Abf1CtwToYiP+vqXgmQjVMttX0LIY7oECuneLI6VFouJq/9O/Jnz/h
	en7xfz0eCu4vhNivUMfH5gQZD5oSQgI+H2jcfaqoMahmo9vlCBKLw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm131d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYfgB2224573;
	Mon, 21 Dec 2026 14:14:02 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvxa8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:02 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE0hF61735400
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:01 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50ABC5806F;
	Mon, 21 Dec 2026 14:14:00 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8164B58069;
	Mon, 21 Dec 2026 14:13:59 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:13:59 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 1/7] s390/vfio-ap: Prevent passing unreset queues
Date: Mon, 21 Dec 2026 09:13:52 -0500
Message-ID: <20261221141358.48320-2-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0Lw3veAWTvZl
 mglmvhor1dPE6/cB62mFZnbRP9GSllN1FJT/mv/ffY0J5SOsq/wLak3rcpIbifs0TkLZ1N6sVnQ
 bMvIHCoB9xZfjGOSNksMItPMGLPHDU83JrRQD68X7TWEYsRc/5MYS3ndvNRzuGmUDHQjDJVDNP3
 JuYErRq8exn2aC8Ij8tIFfJlONWq5mzvcKZr4LWA1jN15+85aiC8LEGZ+nwaSHAgNj7p2yvuJNY
 gUyu4OUVkj0yECdenj8b1fouy8c+MAK66c3bgS2IFquP64R7NP1rD5qJjAFSUjTyiui9WrStdht
 65ElZ3SuFQo8UnbUVvw0HsCNswL5yNG6WPC68/TF9Md15fYw3kTJ6v5KyyKWt94FsDRnBreeeS6
 cQkhvqSuIFJwXdkiam2Dgz/RKJ7KTO7NpS90cjSr5D5EkTRY2fFrZvgci9zqibgVEV3qFv6Eauq
 tk2HNkj8tzl3feVT4Rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXwGKWbC3RmD3A
 Zk1WmCuU/3lF8aHRaqQtFxRNr9ygjcgy5yEBqUizdGPz+AltpDNeekmJ3Z5Mhv7Uj8gUOfjH81P
 +s4KYVZSvrzd3A8scF1dBA0dyGxtnj0=
X-Proofpoint-GUID: wgGTf9scpcIVBklec2wU74xizR-yBjxr
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b29342b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=w2vbZzIhpVD-XIEM-kwA:9
X-Proofpoint-ORIG-GUID: wgGTf9scpcIVBklec2wU74xizR-yBjxr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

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

