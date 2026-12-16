Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438721;
	b=JCfihfzZcq8yqFwUS9bj3bwf29B4w/YDoBLtp1X29ztwJqDmB3FqJWQZ/TbVL8F/6M2u
	 RSvCyVepDLYjmCIDbUAEptY5ceqjWAI14LcPN1BDsWAC3K4jG2g5QRHHxrang4oBszoe0
	 07CtND7PUeZhrWCPsZZNyXXpUQe7xHTFRQCGhaGu3O6/4XKDbqTMBBuLce7qFR6nnI3bq
	 KLUtLRt6frPrjFatszyegF4awVkC3xYBf+FyIECgdCZWa8smSAggtakbaRQT/iGPJjr9E
	 4FXuQ7PggS96vuy0Mm5gLVnkG0aEZApQcoL0qZeNZ5fWyYrMZvB3RvVz7Wl0xdqkenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ySC0V2Z8dxhAlm1jyiKvwB5VQBeDVn8iY3giG8GJcQc=;
	b=YnZiWy/bUq3h0gJ/WqJjAseZodztA9RJwP649nXYZ7dX5Pf20fNHe7FwTePu8BSUGOBF
	 D80T4OjM3mKtP8yG1QeCMvBA9lNC07LloGpdiXc3pQy1KJOMLMganS+yZKnxRAMPvLi9i
	 4Kw1JuzSxLxY3whMYiI8Pf8KiG8do8wX9LzvKTk0LQX05YZ/M2CWGVy646QexEG6+EWik
	 ptJVsj82lvo6AWHS8itODAj5i4px8o16ACum0etqnzTuZKfEMaY9YIpiAEsDXW0DDok2/
	 WBbiRk/LGo81y5/b5gsdRk0KU7zquFbJ0EzuvCJ6oERfkX29mhFZUGavdHoYvGe5ezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FoTOhWWN;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA5B606A322
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FoTOhWWN
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0O332860698
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ySC0V2Z8dxhAlm1jy
	iKvwB5VQBeDVn8iY3giG8GJcQc=; b=FoTOhWWNRZJ4r5DvgUbth+ijmWC4XTp8R
	XuOCyTQ2aiGyhLTF3je7sn8VKpKGoG5U/yCGa6oTTA3MUd7mmzT9Mi70jkN/9oE7
	yeLOnN7vdltEf2btQc2zbItaToqnZrvG5qdoYqfaAESG0usNk1z/lNRQ+NUpdpLj
	MdiNydWDtTbtCFk1NDzOqaJEV4u13KXzrMW2jd+AeYuev2Rokk90xtJApquUiRwE
	xMPKBTmG+UWu3X9rmD4uX8pATaP0ZPFtlogjhPDwaLT9Fe0y+VzBbCSKDWuyEwvX
	evM5vrDCWvyky11MOXq74ubQPsoiW8Q6sLakG4Wzb52rHv2bHP6dw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwxu3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnJXk3571216
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:59 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf9u42-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:59 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGVv7R66716024
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:31:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CD8C5805A;
	Wed, 16 Dec 2026 16:31:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5247C58056;
	Wed, 16 Dec 2026 16:31:56 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.146.170])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:31:56 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v4 1/1] s390/ap: Fix warning about sending uevent in non-sleeping context
Date: Wed, 16 Dec 2026 17:31:54 +0100
Message-ID: <20261216163154.32437-2-freude@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216163154.32437-1-freude@linux.ibm.com>
References: <20261216163154.32437-1-freude@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: QsXIqFs3NmPgEmm5n_tkDjehNOk1w3Qt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXzD/3EG3GVZ3t
 y9pdtm4Bpqpg5wruhiL/yBjcnTL+0E/C4eEbTht1UGzWcvlk4KZM0wcX+Q55eCccNCimqniPEa5
 urJcJYFs7/4ndyarzb1NjpJFdCsFN5o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+PfTfT83xCKa
 5xrNPZK+BZFiXfV/uA3p0H0rTowAUVG77tmDSbGCdx19cA8tlDWHVWqgPEi0XAHzqjf1yIs0aDe
 HPVaePOq2rskIeNv7apEHU8uMBhvqXl0rW6PvMZSLGIMR9TMtq2NbIVP2YK0ZdVCcGihCInXRxf
 U1tGxOS7OtgWfDJ2SUT0uKzqVk/LRc7IVwHnSEZ9L5KlPDCh1ujKXNj5UWVjJtipTSlRySdFPvr
 i4+9Vcxj6ekybYoJ6kKLuOeC54HnFsHzgppGJPTlKZowjUZWlgM+s0KlZ89uY4rvqJaOGeOeATh
 i/7Enlit1pxmbbHmD4dLgE9wZhBaHD6GngfnAgW11YA8zNDwfACpzA3Yfvd2wD/YzHjjcJGYBSO
 ObzVjJaKa+oUoAYMVR8WfwRtTtnCmwlH9c4GnKmgB0pO/35NSRj1Xpugq8y2CpluZ+Ln7XuHouD
 qBR9NA/epkD3MFZC/Lw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22bcff cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=Y9QsoP6knJuD4Ki88NIA:9
X-Proofpoint-GUID: QsXIqFs3NmPgEmm5n_tkDjehNOk1w3Qt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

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

Fix this by sending the uevent asynchronously. When association completes,
a work item is allocated with GFP_ATOMIC, snapshots the association index,
holds references to the queue and parent card devices, and is scheduled
onto system_wq. The work handler then safely invokes kobject_uevent_env()
in process context before releasing the device references.

Reported-by: Ingo Franzki <ifranzki@linux.ibm.com>
Reported-by: Alexander Gordeev <agordeev@linux.ibm.com>
Fixes: 4179c3984227 ("s390/ap: Implement SE bind and associate uevents")
Cc: stable@vger.kernel.org
Signed-off-by: Harald Freudenberger <freude@linux.ibm.com>
---
 drivers/s390/crypto/ap_queue.c | 38 +++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queue.c
index bc03b2101e39..f2c4cd26ec0a 100644
--- a/drivers/s390/crypto/ap_queue.c
+++ b/drivers/s390/crypto/ap_queue.c
@@ -11,6 +11,7 @@
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 #include <asm/facility.h>
 
 #define CREATE_TRACE_POINTS
@@ -438,6 +439,41 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_queue *aq)
 	}
 }
 
+struct ap_se_assoc_uevent_work {
+	struct work_struct work;
+	struct ap_device *ap_dev;
+	struct ap_device *card_dev;
+	unsigned int assoc_idx;
+};
+
+static void ap_asynch_se_assoc_uevent_work_fn(struct work_struct *work)
+{
+	struct ap_se_assoc_uevent_work *w =
+		container_of(work, struct ap_se_assoc_uevent_work, work);
+
+	ap_send_se_assoc_uevent(w->ap_dev, w->assoc_idx);
+	put_device(&w->card_dev->device);
+	put_device(&w->ap_dev->device);
+	kfree(w);
+}
+
+static void ap_queue_send_async_se_assoc_uevent(struct ap_queue *aq)
+{
+	struct ap_se_assoc_uevent_work *w;
+
+	/* if allocation fails, we drop an uevent which is acceptable */
+	w = kmalloc_obj(*w, GFP_ATOMIC);
+	if (!w)
+		return;
+	INIT_WORK(&w->work, ap_asynch_se_assoc_uevent_work_fn);
+	w->ap_dev = &aq->ap_dev;
+	w->card_dev = &aq->card->ap_dev;
+	get_device(&w->ap_dev->device);
+	get_device(&w->card_dev->device);
+	w->assoc_idx = aq->assoc_idx;
+	schedule_work(&w->work);
+}
+
 /**
  * ap_sm_assoc_wait(): Test queue for completion of a pending
  *		       association request.
@@ -478,7 +514,7 @@ static enum ap_sm_wait ap_sm_assoc_wait(struct ap_queue *aq)
 		pr_debug("queue 0x%02x.%04x associated with %u\n",
 			 AP_QID_CARD(aq->qid),
 			 AP_QID_QUEUE(aq->qid), aq->assoc_idx);
-		ap_send_se_assoc_uevent(&aq->ap_dev, aq->assoc_idx);
+		ap_queue_send_async_se_assoc_uevent(aq);
 		return AP_SM_WAIT_NONE;
 	case AP_BS_Q_USABLE_NO_SECURE_KEY:
 		/* association still pending */
-- 
2.53.0

