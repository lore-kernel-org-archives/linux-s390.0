Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350280;
	b=mGR+OTYvDCO0ot9XKVot4y/ipWU1QPBnbaDQ3SYJDtm3m5QfKRoh8xzuaN1I+bhUIX/n
	 JK6+kTYNL6D84tAZ1JIAhswAauAnxD/HjNGYwBQO638LNa02KaZKhFmllp8TBfxAw4jIy
	 NnJwVoRfuwRiYueDtw6VHf2pKNpT6df8f1iKMavXs9I+y6EaOzPjd2wSCv2iS9RU8Ie0S
	 3bnum5BkkP9FBNsv0IIXPRdDJIdW6wtwJp3/PL1/TjSKrN9g97KfSKykpcRJ0+SgHWbXn
	 TW/yurFtDDi2mZpzHLieoHsapxs+q2W0I4//myBLuD9GbfAztaTRR7cL2PVa404rXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SA6AFagd3tVor0rWoGPhD2lEnOsOK6YrclBfHalPvyo=;
	b=iMFX4FKhGMrMDMbxgDRHzZpW/M7jQ3kFr6xMdgJrEQJLHnY/9VwB04LZ5YniAvCbztnE
	 lOUHfejSDisJSvvtGE96c0PoR7H0wubU0ux0HqXbVCn6SsQ1Yh0KHSS+Jd84j/FCPIFqO
	 01j5avxVw1QIbcuBVGsKmHL3BhvL3kaiedeJS2ZUIjoQ0G6BbeBW0tKuC8engP84OslIY
	 D0GWb6GHUnI5TbPxgMXB6E3A/mqm5V/yMvLSoVt9mqqKosjxuNmIQ3IJrCKIWhySDPMI5
	 Rv/j3Ch4Bxn4tRK4grFCg5+up2w5qE59YV4u36I4eDcEGlpoeLPzSNcXS0CkssN2jvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L9v8o6K2;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9D2606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L9v8o6K2
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD08Jf3134461
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SA6AFagd3tVor0rWo
	GPhD2lEnOsOK6YrclBfHalPvyo=; b=L9v8o6K26kIIBKNHaNzTo4vnAFBBJwTzF
	ESmGJyKC7H9fhh5Qli9tU3580adiAo20ct13o3G+J2Hh9vfxOGX7IT0Dc1RA4lX/
	xvgSn2oDVygV0iYvUJnyye8n/vBsOMvjwWJtrWN/HCyyFY4l6kBk37xatCrsEFPE
	11Az4uSrPOukStZMoeTznaVonguaBenMTwNOdR3ELPbdbLRpYnABWxWmEj4IuTh3
	3rdCg+Gd5TuFxyWVRlJl+qDjvZsVJ7MMMIsP/ssAXxRKIEZl1J5qFADghDmqbN73
	vfnk9KtTwv5vIKhWIYqwBtlmk2BvQNx9nFxbe4OXgedai1fq9hGOg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemgbq4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4pUq3615577
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h21mx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFv2Uw24183480
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:57:03 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 975AD58057;
	Tue, 15 Dec 2026 15:57:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 678D55805D;
	Tue, 15 Dec 2026 15:57:55 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.143.148])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:57:55 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v2 1/1] s390/ap: Fix warning about sending uevent in non-sleeping context
Date: Tue, 15 Dec 2026 16:57:53 +0100
Message-ID: <20261215155753.41848-2-freude@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155753.41848-1-freude@linux.ibm.com>
References: <20261215155753.41848-1-freude@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0Y3NQe+zkSoR
 mtkphsXMu0ojeJTnnUbGPN9BbmbR5CTplCWVA0dxNkxZTqcs3DeBt3CPKXDSjij7Ff/LYm1OAlP
 DrRNiC4aEBOoU2jcBuUSUZSZNP0Va40=
X-Proofpoint-GUID: AA5RB-PiEJ_RIsur1JaxLtod4LWBHh_F
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b216386 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=gfIABFua8H-zJ6v3SPkA:9
X-Proofpoint-ORIG-GUID: AA5RB-PiEJ_RIsur1JaxLtod4LWBHh_F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXynuWhdPtLqfZ
 IXlP9z2WPqpJiVsf0y4BeKAQVqItnCxG1TXNJnWV0M8am42devKBpcw6kUPLSPyykyHoXigLOai
 7FVzEkTjF3pFVBiaG5+K23p5+G1pu4kJt/v56l+lC7ufs5RA2ZrIh8DS2LzqHLNyEOfrwcnW9gN
 2KzkCuX3xei8Pt+AejoVXLfcDAdXQVMdVsHnMbgJC8UE0L6hij0zWWWyydxatqx0FbXfPkaqbc/
 FqHFt6Msi+W3s1KgKhxgL9XEGEWROyAEYyfJw8KoO4TehvudSnhQycIrYmOh+15ky959xHzHynr
 ZYPugodJgVJVw1rFBhpP/dfZfT9yvveUgu/0L6ErC89Dg2nGK7zBYs8z9NoQKIvb+FMhQ7Plyy0
 BAyy5cDXqQPRE1WAqIg2Vvc0fTeHmJ26+O0Vs9GrWoC96SCq2iNGDMylu3lbiERUlRgE3eJG4Zm
 BPi2qwHvycQmtUYp1PA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

ap_sm_assoc_wait() runs in non-sleeping context but
ap_send_se_assoc_uevent() invokes kobject_uevent_env() which may call
kmalloc and thus sleep. The result is a warning:

BUG_SLEEP_IN_INVALID_CONTEXT
2026-12-14 02:43:19 kernel (3)BUG: sleeping function called from invalid context ...
2026-12-14 02:43:19 kernel (3) in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/0
2026-12-14 02:43:19 kernel (3) preempt_count: 503, expected: 0
2026-12-14 02:43:19 kernel (3) RCU nest depth: 0, expected: 0
2026-12-14 02:43:19 kernel (4) INFO: lockdep is turned off.
2026-12-14 02:43:19 kernel (3) Preemption disabled at:
2026-12-14 02:43:19 kernel (3) [<000003f56c236846>] schedule_preempt_disabled+0x36/0x50
2026-12-14 02:43:19 kernel (4) CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Tainted: ...
2026-12-14 02:43:19 kernel (4) Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE, [K]=LIVEPATCH
2026-12-14 02:43:19 kernel (4) Hardware name: IBM 9175 ME1 701 (KVM/Linux)
2026-12-14 02:43:19 kernel (4) Call Trace:
2026-12-14 02:43:19 kernel (4)  [<000003f56b00924e>] dump_stack_lvl+0xae/0x108
2026-12-14 02:43:19 kernel (4)  [<000003f56b0b6bde>] __might_resched+0x1de/0x2f0
2026-12-14 02:43:19 kernel (4)  [<000003f56b4a9062>] __kmalloc_cache_noprof+0x3d2/0x810
2026-12-14 02:43:19 kernel (4)  [<000003f56c204184>] kobject_uevent_env+0xd4/0x420
2026-12-14 02:43:19 kernel (4)  [<000003f56bea2a38>] ap_send_se_assoc_uevent+0x68/0x90
2026-12-14 02:43:19 kernel (4)  [<000003f56bea3784>] ap_sm_assoc_wait+0x144/0x220
2026-12-14 02:43:19 kernel (4)  [<000003f56bea58b2>] ap_sm_event_loop+0x32/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56bea2660>] ap_tasklet_fn+0x80/0xd0
2026-12-14 02:43:19 kernel (4)  [<000003f56b071506>] tasklet_action_common+0x356/0x530
2026-12-14 02:43:19 kernel (4)  [<000003f56b06fb36>] handle_softirqs+0x1c6/0x630
2026-12-14 02:43:19 kernel (4)  [<000003f56b070156>] __irq_exit_rcu+0x1b6/0x1f0
2026-12-14 02:43:19 kernel (4)  [<000003f56b070ee2>] irq_exit_rcu+0x22/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56c22f982>] do_ext_irq+0x102/0x3c0
2026-12-14 02:43:19 kernel (4)  [<000003f56c24766c>] ext_int_handler+0xec/0x118
2026-12-14 02:43:19 kernel (4)  [<000003f56c22ed8c>] arch_cpu_idle+0x11c/0x140
2026-12-14 02:43:19 kernel (4) ([<000003f56c22ed2a>] arch_cpu_idle+0xba/0x140)
2026-12-14 02:43:19 kernel (4)  [<000003f56c233250>] s390_enter_idle+0x20/0x30
2026-12-14 02:43:19 kernel (4)  [<000003f56c231a40>] cpuidle_enter_state+0x100/0x8c0
2026-12-14 02:43:19 kernel (4)  [<000003f56be31da6>] cpuidle_enter+0x46/0x60
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef26c>] cpuidle_idle_call+0xdc/0x240
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef4c0>] do_idle+0xf0/0x1d0
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef880>] cpu_startup_entry+0x40/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56c233424>] rest_init+0x1c4/0x1c8
2026-12-14 02:43:19 kernel (4)  [<000003f56d2a6982>] start_kernel+0x5f2/0x5f8

So do the sending asynchronously. The ap_queue struct now contains a
worker struct which is scheduled via schedule_work() into the
system_wq. So a new function ap_asynch_se_assoc_uevent_work_fn() is
then invoked asynchronously which finally ejects the SE association
uevent. The system work queue runs in 'sleeping context' and thus it
is valid to invoke kobject_uevent_env().

Reported-by: Ingo Franzki <ifranzki@linux.ibm.com>
Reported-by: Alexander Gordeev <agordeev@linux.ibm.com>
Fixes: 4179c3984227 ("s390/ap: Implement SE bind and associate uevents")
Cc: stable@vger.kernel.org
Signed-off-by: Harald Freudenberger <freude@linux.ibm.com>
---
 drivers/s390/crypto/ap_bus.h   |  2 ++
 drivers/s390/crypto/ap_queue.c | 20 +++++++++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/ap_bus.h b/drivers/s390/crypto/ap_bus.h
index fb4d678336e4..edab35c389b5 100644
--- a/drivers/s390/crypto/ap_bus.h
+++ b/drivers/s390/crypto/ap_bus.h
@@ -16,6 +16,7 @@
 #include <linux/device.h>
 #include <linux/types.h>
 #include <linux/hashtable.h>
+#include <linux/workqueue.h>
 #include <asm/isc.h>
 #include <asm/ap.h>
 
@@ -196,6 +197,7 @@ struct ap_queue {
 	ap_qid_t qid;			/* AP queue id. */
 	unsigned int se_bstate;		/* SE bind state (BS) */
 	unsigned int assoc_idx;		/* SE association index */
+	struct work_struct assoc_uevent_work; /* asynch SE assoc uevent work */
 	int queue_count;		/* # messages currently on AP queue. */
 	int pendingq_count;		/* # requests on pendingq list. */
 	int requestq_count;		/* # requests on requestq list. */
diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queue.c
index bc03b2101e39..bc11dbd6eabf 100644
--- a/drivers/s390/crypto/ap_queue.c
+++ b/drivers/s390/crypto/ap_queue.c
@@ -438,6 +438,20 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_queue *aq)
 	}
 }
 
+static void ap_asynch_se_assoc_uevent_work_fn(struct work_struct *work)
+{
+	struct ap_queue *aq =
+		container_of(work, struct ap_queue, assoc_uevent_work);
+	unsigned int assoc_idx;
+
+	spin_lock_bh(&aq->lock);
+	assoc_idx = aq->assoc_idx;
+	spin_unlock_bh(&aq->lock);
+
+	if (assoc_idx != ASSOC_IDX_INVALID)
+		ap_send_se_assoc_uevent(&aq->ap_dev, assoc_idx);
+}
+
 /**
  * ap_sm_assoc_wait(): Test queue for completion of a pending
  *		       association request.
@@ -478,7 +492,9 @@ static enum ap_sm_wait ap_sm_assoc_wait(struct ap_queue *aq)
 		pr_debug("queue 0x%02x.%04x associated with %u\n",
 			 AP_QID_CARD(aq->qid),
 			 AP_QID_QUEUE(aq->qid), aq->assoc_idx);
-		ap_send_se_assoc_uevent(&aq->ap_dev, aq->assoc_idx);
+		/* trigger asynch SE assoc uevent via system_wq */
+		if (aq->dev_state == AP_DEV_STATE_OPERATING)
+			schedule_work(&aq->assoc_uevent_work);
 		return AP_SM_WAIT_NONE;
 	case AP_BS_Q_USABLE_NO_SECURE_KEY:
 		/* association still pending */
@@ -1195,6 +1211,7 @@ struct ap_queue *ap_queue_create(ap_qid_t qid, struct ap_card *ac)
 	spin_lock_init(&aq->lock);
 	INIT_LIST_HEAD(&aq->pendingq);
 	INIT_LIST_HEAD(&aq->requestq);
+	INIT_WORK(&aq->assoc_uevent_work, ap_asynch_se_assoc_uevent_work_fn);
 	timer_setup(&aq->timeout, ap_request_timeout, 0);
 
 	return aq;
@@ -1358,6 +1375,7 @@ void ap_queue_prepare_remove(struct ap_queue *aq)
 	aq->dev_state = AP_DEV_STATE_SHUTDOWN;
 	spin_unlock_bh(&aq->lock);
 	timer_delete_sync(&aq->timeout);
+	cancel_work_sync(&aq->assoc_uevent_work);
 }
 
 void ap_queue_remove(struct ap_queue *aq)
-- 
2.53.0

