Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412303;
	b=sCu7Pp1SFvxbwzQ6bO106/iq22lnHmX/yZNxQ4ml4fv2AncVjMmLLdEabSwByIOanNZ7
	 McUUigNlmyaI7b7DUE9s0IT4/tNhVlxSJTO3Uq5ZxObHQxP6cit7XTupmWV5FVopB7gL3
	 kW4HUIP9nQnBoLDawPjUJFsOjLc5MvkhNXxY5PLJ5SZSR+xcwiZyXvcbnfFc4CE+a0+3j
	 WfCbDdBfuRbcMqgKpSZTVzrGFWmA6xYLyXlR8aDLuCvFiyAd0hRe8TAwEsbhj/xV3lmXC
	 tZnsqGUmbHUwj2FH7wJ0i3SQiHtKWtob3h4Eyz1pGd2pohOYQJmF7QvK//AzYYjObYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWNK9Kv9I00ychlMJMBPJ8uoJCs4mQFKUxGQbImFp1s=;
	b=xlD627rLqY5zc+HBz5G2EibtSwxTIAf4PRA3Wvq6H1R8BU31kKvONA5vM5BYodUPH7My
	 yiEjyhuKE2YprP5ebosctL406uoJ+ch6QT9n4dzq4v5605KO05eTR58iVK8I4FKjd8TSq
	 aphrXsqD1LqgDBdOYTrIVKcOk7momJ+e2HmMiNVYLSXtT839jywKSeDkCHyAXrd1EYm3X
	 kcehReQ+xDhQ2kB/Ke6wHJlWyef6d1JrWUseK6WBgx2i/zHpdMDvbH7Vj3BZUBsFnj9tb
	 VL1TRYiqWUnJWGRotI0hH3X2S0bHkjqrodNxW+cy7GFLvrUUf8h7AbfhmailhE8P56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iWCekFiE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A22606A321
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A22606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iWCekFiE
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UGLx3191016
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=xWNK9Kv9I00ychlMJ
	MBPJ8uoJCs4mQFKUxGQbImFp1s=; b=iWCekFiEObu/UkqDUyUYF8tQIvIl3y/4/
	CMAOrbXkxZ4aRPUx2d3EczeA58UtTqDNMafCUGVlgPm0UsKFPbb90JdOXbfEbzXw
	BCEWiny1YlY3ooC2x1tOowpBRbyOfjWtO6lbUerWhebChOoOSRQOv5V9eznD8ldO
	s4Vgt41BPsrs2v36uJIXA6YAEVyDWLnBMrxZSscvtEwq2nOkJGysn0p57T/g9sAm
	BCtQWXROx8O2eHi6F0fAn7azCimUqXQvtubr7Rb2MpKb/J13AKRRIHV+mmbPrQ5G
	vC9lfJi7WVYnmkWUN5v6+zd/jw89IMkzP5QmsVqEOzhHeoNfNrJkw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwcxgu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JSpN3681363
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:41 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptckq2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG9Bd4c34013840
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 09:11:40 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A78FD5803F;
	Wed, 16 Dec 2026 09:11:39 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6732258061;
	Wed, 16 Dec 2026 09:11:38 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.146.170])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 09:11:38 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v3 1/1] s390/ap: Fix warning about sending uevent in non-sleeping context
Date: Wed, 16 Dec 2026 10:11:36 +0100
Message-ID: <20261216091136.45145-2-freude@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216091136.45145-1-freude@linux.ibm.com>
References: <20261216091136.45145-1-freude@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b2255ce cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=Zo8oEO0PjQcW7p6lBoQA:9
X-Proofpoint-ORIG-GUID: 7Q38s_DaojAy59PiZvFAByiMLAZGeQ6v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX9FmwePicExdW
 efclZ/NPSLv1/PiSKM68SSHQ9tXG3fPIAUci0JfYeKrD4EEpjpizZeuYyqFqc8C8H2IR1hTo4DO
 f95bIgxPlEES7FNShFLT0wUlcGUMR88=
X-Proofpoint-GUID: 7Q38s_DaojAy59PiZvFAByiMLAZGeQ6v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX69SgOEzc0AOz
 TJV+ZCMKS9hTZfgVFA+R032bezbtxFJoCHb4g/kBHc5CEJnO25xmrWEnDtNr/Z06ZCMmWANyP83
 tmo7qgHSoso2kE8CpsqOyfvfCDcOyklNmFfRNdt2TuMZY4n7LepH73bFsWrYb2ajE696qV6DMu6
 FUWy7pGElrTFzu/8TIvXVyz2idHsjUGE1EUIsmaKfl3ETOJug66B5L8hrbbA9DiLqQYH1spzFaq
 ZOCn+er9l9ESXJQv0j8qA5loI2gevDDNZIsGqjsaO58FbC2OWxixr5MXtyDsy2Om8wAGuLO4I0v
 St3yEff4vut69Tna3UMQBxJE/SYWGBmm4U80KNjqdV5PDJcpilI80xoLltLoUZMWwEd2eSFPfpt
 nIGEmkRO8AF8ztIITD0K52hjOefJNcrKAEfKvCK/l3HXCw64CZFtWuLRPP5BO5rAjlzPM+QoDHi
 OAA3e7/4OlnAMa91BHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035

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
system_wq when the queue is operating. A worker function is invoked
asynchronously which finally emits the SE association uevent in
sleeping context.

Reported-by: Ingo Franzki <ifranzki@linux.ibm.com>
Reported-by: Alexander Gordeev <agordeev@linux.ibm.com>
Fixes: 4179c3984227 ("s390/ap: Implement SE bind and associate uevents")
Cc: stable@vger.kernel.org
Signed-off-by: Harald Freudenberger <freude@linux.ibm.com>
---
 drivers/s390/crypto/ap_bus.h   |  2 ++
 drivers/s390/crypto/ap_queue.c | 39 +++++++++++++++++++++++++++++-----
 2 files changed, 36 insertions(+), 5 deletions(-)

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
index bc03b2101e39..1a731b1ef54b 100644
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
@@ -955,9 +971,16 @@ static ssize_t se_bind_store(struct device *dev,
 	if (rc)
 		return rc;
 
+	/* lock this ap to have fetch and update in an atomic way */
+	spin_lock_bh(&aq->lock);
+
+	if (aq->dev_state != AP_DEV_STATE_OPERATING) {
+		rc = -ENODEV;
+		goto error;
+	}
+
 	if (!value) {
 		/* Unbind. Set F bit arg and trigger RAPQ */
-		spin_lock_bh(&aq->lock);
 		__ap_flush_queue(aq);
 		aq->rapq_fbit = 1;
 		_ap_queue_init_state(aq);
@@ -965,9 +988,6 @@ static ssize_t se_bind_store(struct device *dev,
 		return count;
 	}
 
-	/* lock this ap to have fetch and update in an atomic way */
-	spin_lock_bh(&aq->lock);
-
 	/* Bind. Check current SE bind state */
 	status = ap_test_queue(aq->qid, 1, &hwinfo);
 	if (status.response_code) {
@@ -1102,6 +1122,11 @@ static ssize_t se_associate_store(struct device *dev,
 	/* lock this ap to have fetch and update in an atomic way */
 	spin_lock_bh(&aq->lock);
 
+	if (aq->dev_state != AP_DEV_STATE_OPERATING) {
+		rc = -ENODEV;
+		goto out;
+	}
+
 	/* check current SE bind state */
 	status = ap_test_queue(aq->qid, 1, &hwinfo);
 	if (status.response_code) {
@@ -1170,6 +1195,8 @@ static void ap_queue_device_release(struct device *dev)
 {
 	struct ap_queue *aq = to_ap_queue(dev);
 
+	cancel_work_sync(&aq->assoc_uevent_work);
+
 	spin_lock_bh(&ap_queues_lock);
 	hash_del(&aq->hnode);
 	spin_unlock_bh(&ap_queues_lock);
@@ -1195,6 +1222,7 @@ struct ap_queue *ap_queue_create(ap_qid_t qid, struct ap_card *ac)
 	spin_lock_init(&aq->lock);
 	INIT_LIST_HEAD(&aq->pendingq);
 	INIT_LIST_HEAD(&aq->requestq);
+	INIT_WORK(&aq->assoc_uevent_work, ap_asynch_se_assoc_uevent_work_fn);
 	timer_setup(&aq->timeout, ap_request_timeout, 0);
 
 	return aq;
@@ -1358,6 +1386,7 @@ void ap_queue_prepare_remove(struct ap_queue *aq)
 	aq->dev_state = AP_DEV_STATE_SHUTDOWN;
 	spin_unlock_bh(&aq->lock);
 	timer_delete_sync(&aq->timeout);
+	cancel_work_sync(&aq->assoc_uevent_work);
 }
 
 void ap_queue_remove(struct ap_queue *aq)
-- 
2.53.0

