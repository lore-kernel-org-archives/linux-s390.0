Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348423;
	b=j/jPJ8+m+LCvKbCckXB7X8YD5w/xJhsQYodpuZQ/S9Ik/Mb0tmWdox44XyNzzPQuOiJK
	 UfFnpzjwCENFlXqJsh0hh6XWZwJ0DW6n3cvrqdbOj/mXEsWlpHQH2EbgOgtoi5bI40YDk
	 ebP3CgldVzTdyrEXt5+VWrhLSYbFaqnwTn5erQTuzwwcmT/f21IrLMnaL48DtmINS/lij
	 C5rfhbfHqJeJx2Ffrv3OstBbuEO+Yt7XOjeQ5Cc/3M9NlHhvdnSkDRtKJqZqyMrZPyE7S
	 Das5NFhRVnL10od6WfK1drXi/osUZmb1lXU0dkvNJa1oXXoPFJtwbYqH6kah9n9WZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z3wFkV3YMYGt+IPbISrd4o5KMCmUI4m0wuQqnpcy+Gc=;
	b=N+1PfDakK+54fSazRKMx30Xzt7KkuJx+iNjlkgXc78XNZ8Kdm/OA45zzwWfe98cJLEUT
	 ZIpFRiTYE9Q/NCBG0o3woyQrgrT9snVijomsxM0LdqFyYJD4I8JEOcwyfoglppjHJBE6Y
	 5oD/RZnzc6+MAfm6T+tX0GgQliargA9lv1JC+co+rLBygMg2q5ivDVV+Ib/H+RhqjzDQN
	 38MSTNEjM+fHGjuyG/PDkvL3NflhH/zxH4O2YpKQGT8SNayEmuvb4+Pd+TG7fCPlH4Fr7
	 FWwrWF04d/kXD7QpU7TRpJ20BK3LjpNydqoSmaOwvM7ea6CrjYnuCL07bkbUWXmx0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M1G9E6dZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A52606A31F;
	Tue, 15 Dec 2026 15:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M1G9E6dZ
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0PYJ607547;
	Tue, 15 Dec 2026 15:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=z3wFkV3YMYGt+IPbI
	Srd4o5KMCmUI4m0wuQqnpcy+Gc=; b=M1G9E6dZ3AYPJHgXHgdSXnXjN+gbeI35s
	Pwwmp2ofsiySRbImQsC/kZ8+d3WUm3+P868oNi55zZKo7AXQd8opZRzSpNWECT+i
	UAcfYHumaDjiC8XikyEMV+ej2wwa98G4vpa4cCibGrwfbZAan6rgmyY9B0dyqEsB
	gc7QTFLnrH4OTMoPflbGJomf8QUqPXIoC7lKsQnXItgjBj3m11u6/V+u35qRV0+W
	HGsl7ObtqNp42GxObUCFW2Oc8KGFxoN2z4WHeYbGa+HsNXIhVf6vNfzwnbpnLOlV
	yc7OkrK8nR+x2zuoNyaXiQR+QUe7Z1r4HMEL68+AOsgooI/kcYCkg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbfjaq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4Rsm1780499;
	Tue, 15 Dec 2026 15:26:59 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvj34y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFQw8x64160220
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:26:58 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37AD258050;
	Tue, 15 Dec 2026 15:26:58 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3039658045;
	Tue, 15 Dec 2026 15:26:57 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:26:57 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 01/10] vfio/ccw: Flush notoper_work before returning from reset
Date: Tue, 15 Dec 2026 16:21:40 +0100
Message-ID: <20261215152630.555303-2-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: iLuQdQYTjhD1Yd8gZ7DnFF_8lo4wKTxv
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b215c43 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=4NTvZvrxldC5HbvolB4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+uDYLJGRXJv4
 p8/hPGi6BeY9ReUIl5al3pqk5PF9IttOJVIWM35c/zXgMiH03NGV4qWk3W7wBpHy5xKlNcveUIm
 W+wUjBfMrJiwfQHtb7eIAy4CaYtcgKQLezoRPsR/bzoLeEoxj7pfh0NM5IeTCAqGbCqfKAAnicU
 FsL6smEbpJbOPTZixLkc+JDThj3931plL1Mt/K8Zy0ogGYZjhX71oYrUVR6ZRJ+shzluIybEC04
 PO2rLZQFtXmHVJ0+eEuNZvop3gLyvrm9fStNbHqKFE7fU47lxQOm0/o9SnMV4LpxDYwm3PG71pu
 Pu/Ydf4inSPaE1ad7uj8+q78224ZbwCAqRQH8JiB4qfKdMOTHKfQWSW9IXgtmh91klQ4xYSTEd8
 Vg5akSH6JBMVAqi3/9h6U1+Q3Lr4usYVwS3HHSEcgDAn0sOT75llBDYXDkcu8JKnijHhz772sKy
 M023FoklAzi19lnbZBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX5LQ0RQAampBp
 jpdK1DmExTrOAOtvz4zJ9KgHwZkFIq+ChzMU/KRA6fHNEMpFaE+qtKfVrOM3miCI8jGqAMiKpIp
 V76CwgGsi+z9092+5MQ2AD75zANC5OE=
X-Proofpoint-GUID: iLuQdQYTjhD1Yd8gZ7DnFF_8lo4wKTxv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Yuho Choi <oss.patchbox@gmail.com>

vfio_ccw_dma_unmap() is the DMA invalidation callback, which must unpin
the pages covering the range before it returns.  It calls
vfio_ccw_mdev_reset(), which raises a CLOSE event.

On the normal path fsm_close() calls cp_free() itself, so the pages are
unpinned synchronously.  But if the subchannel cannot be disabled or
quiesced, fsm_close() falls through to a NOT_OPER event.  Since commit
0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational"),
fsm_notoper() only queues notoper_work, which is where cp_free() then
runs.  That commit flushes the work in vfio_ccw_mdev_close_device() and
vfio_ccw_mdev_release_dev(), but nothing waits for it on the reset
path, so the callback returns with the pages still pinned.

Because notoper_work runs asynchronously, vfio_dma_do_unmap() can exhaust
its 10 retries before cp_free() completes, hitting BUG_ON(++retries > 10)
and taking the host down.  A further CLOSE cannot help either, as both
CLOSE and OPEN are fsm_nop in the NOT_OPER state.

Flush notoper_work after the CLOSE event, as vfio_ccw_mdev_close_device()
already does.  The flush returns immediately when the work was never
queued, so the normal path is unaffected.

Fixes: 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Eric Farman <farman@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 drivers/s390/cio/vfio_ccw_ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/s390/cio/vfio_ccw_ops.c b/drivers/s390/cio/vfio_ccw_ops.c
index 5ce91285c7d5..8e0a2edbd34a 100644
--- a/drivers/s390/cio/vfio_ccw_ops.c
+++ b/drivers/s390/cio/vfio_ccw_ops.c
@@ -25,6 +25,14 @@ static int vfio_ccw_mdev_reset(struct vfio_ccw_private *private)
 	 * and re-opening the mdev, return an error.
 	 */
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_CLOSE);
+
+	/*
+	 * A failed CLOSE leaves the FSM Not Operational and defers cp_free()
+	 * to notoper_work. Wait for it, so the channel program pages are
+	 * unpinned before this returns.
+	 */
+	flush_work(&private->notoper_work);
+
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_OPEN);
 	if (private->state == VFIO_CCW_STATE_NOT_OPER)
 		return -EINVAL;
-- 
2.56.1

