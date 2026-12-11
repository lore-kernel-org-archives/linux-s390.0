Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014403;
	b=DDGHy/nmUdt7Eastl7NKIOeja4EqPs0WQbiyuQtP0lP/+RbG/qHYP9vofjuc0qiwUiwh
	 VQMn/7jtI4QZuY5bKblrXGWRUh5JVkPctGVn2HmOSFDlszx7FtV+bDxSudTVSmr5j34jq
	 pYKc68N/NAHjyLrXeDtqNGG7Oa3IC6tgtTok4qhseuccVzKJ6XFT9J6YA3+mFvQ0yW01U
	 eaIfArd5JQT7EG9BX6yfjaFMw1/3zhL6njWniWTSlIXqjeGT6n/zONdUDFWT+mzEfFnp0
	 YapXBh34s7OyHbt4G7NYswvIs8enuT3MeEbzDCDE9KodgbBa4kUYiXurgems1ZlVP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bgN7WAEGecNkjtLb9UGX9RK7r+ihOK7hKD55zYgh0a4=;
	b=BtvEuH3dVe7kzk5sUfd49gPywEJ/CbmkrzcKOnyCP6cjFx2dbPht7i5KDd2gCxKHyBmN
	 W9bArwur52yLiL+JLtcYXqd+gJIgv1PVa5uwtKCuCwGa4YmG97397zZE97FGXPmuiYaUr
	 OGUh75WSC99B0qv98/iz8pLEAhp+eIin6IreXVQ571CGoKaQCNnKR6QRPh0XQNrzeTqKX
	 Qxk9DscpOpMN/32+lm01glPLDNsP9mxofHs9kiz4UI7P7dGxgpJF0q1cLG0eSp1s+bub5
	 rhcDPIbQcLY2Q4rF7CplWG+Pdev0GojS+mgwqfl8P8ELZ4MvfT2T3phcjusI8mThdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jPsE3nNE;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73EA606A69F;
	Fri, 11 Dec 2026 18:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73EA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jPsE3nNE
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0F1d1933726;
	Fri, 11 Dec 2026 18:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=bgN7WAEGecNkjtLb9
	UGX9RK7r+ihOK7hKD55zYgh0a4=; b=jPsE3nNEErDhio6f3LlhXR6Cn+S6lSUiC
	dX1Y48dbynP00Iplfawy0tYcKgGxLjv7z97sWM9SenXSjtfiioXz9ASfkW7L6nIB
	0WJeFlckHygunPxZNf2rkwDg/TF42ekvzi1D7DI8AWXxUXsDyjdkrM7vFuM1XoRB
	EvIdxLRBEXHAQ3iGfrqojMyIRdf4vaFfY9NC3x1/th/8xlwlF9ZwjnIARmuuNMrf
	sWGBKurHwHwgPfRfJp1x9m/g6F7j2nHLBdoKfkRhcVQYIfqrduLIcZG3f8HxGcay
	yhUuB/3yRtHdFVEQ6owv5rzIHzqGwQ83Eq75y0GdcJxu/T8nisuJA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qvu04-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4GxZ810026;
	Fri, 11 Dec 2026 18:40:00 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhedy5f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:40:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIdxj729033204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:39:59 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBB855805A;
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1698858052;
	Fri, 11 Dec 2026 18:39:58 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com.com (unknown [9.61.88.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:39:57 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v3 3/7] s390/vfio-ap: bound the wait for queue reset verification
Date: Fri, 11 Dec 2026 13:39:50 -0500
Message-ID: <20261211183954.526982-4-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: _y9Y8gGGYtdczsRiTA9TPBlFecK7U6eP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXxaLMEGulTbu6
 o9z9bWDjXXITPILD1H+G6zP4inHcLu4gnZv9+W+mXlgAtWG9eerUgMwwbtV8wlI1ZbwAN7DLQ16
 Fh8bvoMh+SFqGestuJhcUFOddTz+Avkrl+MEH0sBS6wUKJTzJpi1eFqJ2WGg1Ruavaz50555HDB
 872QpvTVRWWM2f/22c5Jm32NB5CTcP36OWGlgPCCEqvnBmYypSjBUsn6JPKAdv8BwU9nw+7fqK4
 Ssh/qzoK/Bwjfb08/UzgTPcKRok2/H7aNwzcvYfm4W0v4YWFkaSV7aO2rL0dqjTRFqDE3GIlqLs
 5gcfLscTYlHE9DBfd6wZHJ8JE6u2j675le/phlC4juTssvafflcp61eaziETjraefmGP7RHtYsp
 EBB47R0GMB+74SjrzTZWIfxVA4guDRmSg8vPgx1lmuFpTNOIzGzz275/mtYp3CCuB8WiPEsszOR
 77QOIrhYqfg+5sAxtew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX/nXY9VUvBkW4
 INfcwVwKRAI36rkwRkPrXWp/WZOs/Zhot+fbbztGgc7OipJ/5taaJi851sIJ5UzNWDjYL4jSdei
 9yQaKEEHxdZ66VPmY/iAWd1KHlT5zZU=
X-Proofpoint-GUID: _y9Y8gGGYtdczsRiTA9TPBlFecK7U6eP
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c4381 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=GCRbf9d9-vbxgl56MhwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110073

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
 drivers/s390/crypto/vfio_ap_ops.c | 46 +++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index dfb3928d4dc2..14c2d630d593 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -31,6 +31,7 @@
 #define AP_QUEUE_IN_USE "in use"
 
 #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
+#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
 
 static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
 static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
@@ -2002,6 +2003,30 @@ static void apq_reset_check(struct work_struct *reset_work)
 			vfio_ap_free_aqic_resources(q);
 			return;
 		}
+		if (ret == 0 &&
+		    q->reset_status.response_code != AP_RESPONSE_RESET_IN_PROGRESS &&
+		    q->reset_status.response_code != AP_RESPONSE_BUSY &&
+		    q->reset_status.response_code != AP_RESPONSE_STATE_CHANGE_IN_PROGRESS) {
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
@@ -2009,19 +2034,16 @@ static void apq_reset_check(struct work_struct *reset_work)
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
+		 * Because ret is now 0, that means whatever condition was
+		 * blocking our last zapq has cleared, and we're free to try again.
+		 */
+		status = ap_zapq(q->apqn, 0);
+		memcpy(&q->reset_status, &status, sizeof(status));
 	}
 }
 
-- 
2.43.0

