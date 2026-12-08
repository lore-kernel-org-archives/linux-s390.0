Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726158;
	b=4dSYOb0evqOHMjCHK3cN+tV5pGA/p3xnbY8oExzC4ermLe0xUvj9bBmXhm+KhmIIP+4s
	 xfyA62JZwhbuRYuIqSf16YyjPElA2EsOJ2dMKaFQL91wwcSE98lPjFnFaZ61ht1pHS2fO
	 uZSnxZhnevknWcPChPayb1ZVrlnMnMvS8mklFb0LHQETbJ81mb3G/2Sc9hSRQbzPDP2I0
	 q5KUnEmvzl5UMSsAtwWNFsK9MDdyv/HVd7nHFzTO2wkJgnAd3HWYmGSAbuaxjgdck8tev
	 bSGB+aqUuB+mY62LLz21R8omX58j3kx4G7fUUuYbRSxxNO5B8drTPc9ROgOkVJKwLgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9xUsClJd28rnRe8gSRyjykXrDJbhUDHQ5NFuNGJssc=;
	b=FPJg2BHhUj0XH4+RL/BSrbZvyoNwhqGlDgXVD0RzelgX3xmtNrel8PyB2mOHgApfAJJu
	 mrC5GuNNbN/MnMcBeMofsjGGfO5u59bBaV0p06nZ2a6o5DGiu5eLGLmoJOtF62Uo5tg9g
	 PN0Ok+HdNP8fCqW7phzoXyvHOcS640KXM9aXy2b9CxHdP+St0uhtkLb6/LOVaiVXm6W8d
	 s1TV4eZrzPgNl8hYvjZB2qCIEiqTx4+DK6P7iaEOo8/aIHKbSnpcorJNd6D36A54TeBUG
	 R7esrfGrW84EarDJ1o7/GB04/KsyipmMdD3ppgbwcMM+jlZ1K9ieyz7qdKkvMOmWY9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISlkaPt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAEB606A33C;
	Tue,  8 Dec 2026 10:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAEB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISlkaPt
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805gih3556360;
	Tue, 8 Dec 2026 10:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=X9xUsClJd28rnRe8g
	SRyjykXrDJbhUDHQ5NFuNGJssc=; b=FISlkaPt1JbZqMvmqT4XsU2hj5D9Ij0xU
	XtsD9OQAg/sRQLeAqNtAfuisxSzINSDTFB5m8Bdu7szW8bqNsv6Twn1rgIJVhC9N
	LiNA9Nr4bpH3HB4HAz3yY3HFl34tRzb4imP3es5PCdyaBvN7qumHJhSyX4gI+Kf0
	v6mv1fj1BfV3gSR4m0AEqamgsD8/EO4VVvPzX+gqBBTf7f4nw99F6ssNdYgEzVLD
	KZyGM6O67dEO6ViPI0cKgqa1tGz5U05bwmTjEFzEQfVk89Z1HtLCJV7AtpOy3177
	65q7zNmBTPyCA86PyoBoTErN6juCZlv5rYOWBIuh3JrbtZvwFSwjg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qabuv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88fNCw4102899;
	Tue, 8 Dec 2026 10:35:56 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9x7j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZ2AF19661456
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:02 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 098F358072;
	Tue,  8 Dec 2026 10:35:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 345695806A;
	Tue,  8 Dec 2026 10:35:54 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:54 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 3/7] s390/vfio-ap: bound the wait for queue reset verification
Date: Tue,  8 Dec 2026 05:35:46 -0500
Message-ID: <20261208103550.408508-4-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: dkFQdEfKGwJ_GJme61OWH1HVSjhmkG2x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX/Ep+DNSsshdR
 1lAS50+c0Ealm3KvxbNwx2WD9UhzZCc1lVJLqjsjf+E0t/ZCiqNnVPdIXJ73ebW/+/yHZbru3lh
 LPqOSSyUZl0qLBcWe+xZImzyVB/icUztiBv78L52ibE5N3Wxd4YvYcTJ+XacacBQqkoC3I9fTlq
 lS5NAn/yaXEyk0rG3z4WQOmQT+U0lrztUliuuirPXiMOqy/UdmEsIsvboJ6yBBqYdk5fia04JDH
 WSH4oQ5augqthdXHJUpxz1x9jhAbkoNhTohLJlABf+RbOw6hd0a7bvzgf3BY+DugdA2j8p1lQ4z
 0TAhz47ynNnm6EFobLj8hRxd+0PdjoWFo01uqGdLykSbaaDqzCmGWvNJx60s4ZO7QdvlytZPCSJ
 mEww6HiQQaEeNZum2HApqCOkpJ5oZ15kmuad3JHeJ22rzibcRJa12p4t71vdi2BeeLyhvrsp/4E
 dGdsHZrIagWPblJl9wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyIthHU7Hg4FG
 6/569R7OO4iKoE9R4FlToO11ySyg6ZEnmVIPpFeFW1Kch2awjpjFLNSZ/vgLUJ1TPhFbWNndR9a
 zkxq/F8lC3LQviOulKBlFXmkpsspHCM=
X-Proofpoint-GUID: dkFQdEfKGwJ_GJme61OWH1HVSjhmkG2x
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17dd8d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=j4RBNGjmOu7nNenJ9P4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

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
index dfb3928d4dc2..39bf15480437 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -31,6 +31,7 @@
 #define AP_QUEUE_IN_USE "in use"
 
 #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
+#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
 
 static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
 static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
@@ -1982,6 +1983,20 @@ static void apq_reset_check(struct work_struct *reset_work)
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

