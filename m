Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261964;
	b=tQVMtOdi8SUZTgh2xmAFNn0y9sfRiTHTN3f2R9VkUdNZNakSYuy0g5aC5/24J8dcWB4Z
	 qqfERb9n75rJSIqURS4zsKGGmJJpKRZ1wgpNZW/OkdmXU0QONMADLNusiZljKXdo/6+sP
	 /JRPx0gqH6UZLqKhehFxZ0Ov8mu2AjrchOjOXk1h2lwKQ+Cz5LHzZS+L8Nobxb3PSPAu4
	 xhRsT2TYsA1ZjvrIcRC4WJpwL9zkmIU81TuoZqgXq+j47kJo9Q3s0Oyf/s9+85XGGsfjY
	 6UGOnDiOwlJv2CpV9LNWlPtlzl8kSlF63s4UKE7crv2lP8tZM9RCBqKZ2DcsFx2IIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1BGf9T1oe8aR7P7bgvn4BZxWtBplfhFtS9XLCN2Sxao=;
	b=BjwO9YorbsmEwmW4f8z9Zsfei68VdAKD8m5OK8K4UbvrecPZynuVHubtiNvj/U3wEaCw
	 RUBKiErt+OzbcBK2Qh0QNpX+XcGnMNdHr0X/NJI5eQhnBIGEGF9pAMhiYcG58fgrSTHnU
	 XHz3nQMn7dH+1zBrFMPQd79kcVeE8vUo16yx+jgBRcc/10JR0Hhv5lFpqvUMdeYzfhAOr
	 g0OvbV8MDtCubvP6S6sdAWFXCV+R3PqYxaaL/Z4/veBcGXPUU302TdGUumgg0CkhuLrvd
	 iXUvnSNoL4hViO2vGPHY+xIeQVHB8m+NOTpC3/RuNKH3YqgxFJbji9lqk7COh+Zs8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="BnJ0D/jd";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A489E606A31D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A489E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BnJ0D/jd
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0IsO540820
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:26:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=1BGf9T1oe8aR7P7bgvn4BZxWtBplfhFtS9XLCN2Sx
	ao=; b=BnJ0D/jd77a6n4drG+ICn+Ej0pctBqFEf8rZVwVrrUSTjrXRhf8N9ebME
	eAgrFjrt+KzJp5FF86hcrPcSUPt/zzBSII3sdcgqUbgj6vy5JFh7xMSDJmRQ3jbG
	EMOq1xF2P4TVgwS10aZrfDX0AysnX5QsznuuDT5G6INjdyEJhrcj0UlUr23KDvwW
	DEwk4MdJ98o6xCa5zhdWmNTjwrRqxBNeAZBnatdiDdYmRVCxe8RHMM6gSvRiW1eu
	Jvn3WdbEUmfMKRuQelFh8LIk8ljW7lilh8irtgcUJlZZu0q8HSO4wBly2/mOKWHo
	yojjB4gWYcwIx4vw6dipU9iG871Rw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfhgqh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:26:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnJI04043666
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:26:01 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgd9m0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:26:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEFQ0EA22741574
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 15:26:01 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5DF458052;
	Mon, 14 Dec 2026 15:26:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACEA55805A;
	Mon, 14 Dec 2026 15:25:59 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.143.121])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 15:25:59 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v1] s390/ap: Fix warning about sending uevent in non-sleeping context
Date: Mon, 14 Dec 2026 16:25:58 +0100
Message-ID: <20261214152558.13097-1-freude@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: GsPO5vY85Ze-kS8RE3FYJM-xlAEOBOPA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8gLzSIF3yPvp
 IyNHMcepqT9UuLEjnkN+c6tCjERlpispC2rZ4LCDx6kQZ47jCqAApHp/+MfFlPxnHOgtY4FzcOi
 JML4IXdRJoXLhWszh/XpR2cvyw0k3Wo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX86IZ2djiXdFu
 HBK6DUIJqo7fn7AojbGRKAR9+lER1NUGp4cOXIDaevg2VPe52tgRLnoRyUPO/p1eio8ytrJXQMs
 f4uKfPqaJrwGYFn3kLsTTiL85kWNjMBvlT/E7qDx/RN3mJOT9JXp0gBlYwxlrkBzmrb8MCT/ItI
 OVoY5zKcOAaFV1x+2UzBfTx1TZtao3LXHPYGK6BjTdLezYqnqbiJaakfnGVhGC8AMybG7FniJVc
 X9gLh1Rml6vWjWB7+R93B+f3FkbHqKYIZb6xKc1+xxBeiPZvVMfErPSFjjRjC6ka7DX6BK6C4nX
 4x2pxwim7im2qI+Wi4hTx+RXVZPlTNg5qLAsBR+s+VU04aXL7YDnw50IFzVHZY1VWi4GsldZMyr
 2WRzljylzQIkywMXfrW6r4kYYoTiIC8bm0YNwXRjniiFtkkiTFkzUt9BVfiXfb9ov4+Ufjxdd/i
 Lpkg0/MaPHooySGQXig==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b200a8a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=Y9QsoP6knJuD4Ki88NIA:9
X-Proofpoint-GUID: GsPO5vY85Ze-kS8RE3FYJM-xlAEOBOPA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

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

So do the sending asynchronously. Set up a struct and a worker
function and invoke this function via system_wq. The system work queue
runs in 'sleeping context' and thus it is valid to invoke
kobject_uevent_env().

Fixes: 4179c3984227 ("s390/ap: Implement SE bind and associate uevents")
Signed-off-by: Harald Freudenberger <freude@linux.ibm.com>
---
 drivers/s390/crypto/ap_queue.c | 42 +++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queue.c
index bc03b2101e39..78ee35241c35 100644
--- a/drivers/s390/crypto/ap_queue.c
+++ b/drivers/s390/crypto/ap_queue.c
@@ -11,6 +11,7 @@
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 #include <asm/facility.h>
 
 #define CREATE_TRACE_POINTS
@@ -438,6 +439,45 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_queue *aq)
 	}
 }
 
+/*
+ * The following struct and the next two functions do the
+ * job of asynch sending out an SE_ASSOC uevent via system_wq.
+ * ap_sm_assoc_wait() runs in non-sleeping context but
+ * ap_send_se_assoc_uevent() invokes kobject_uevent_env()
+ * which may call kmalloc and thus sleep. So do this sending
+ * of the uevent asynch via this struct + worker function.
+ */
+
+struct ap_se_assoc_uevent_work {
+	struct work_struct work;
+	struct ap_device *ap_dev;
+	unsigned int assoc_idx;
+};
+
+static void ap_se_assoc_uevent_work_fn(struct work_struct *work)
+{
+	struct ap_se_assoc_uevent_work *w =
+		container_of(work, struct ap_se_assoc_uevent_work, work);
+
+	ap_send_se_assoc_uevent(w->ap_dev, w->assoc_idx);
+	put_device(&w->ap_dev->device);
+	kfree(w);
+}
+
+static void ap_queue_send_async_se_assoc_uevent(struct ap_queue *aq)
+{
+	struct ap_se_assoc_uevent_work *w;
+
+	w = kmalloc_obj(*w, GFP_ATOMIC);
+	if (!w)
+		return;
+	INIT_WORK(&w->work, ap_se_assoc_uevent_work_fn);
+	w->ap_dev = &aq->ap_dev;
+	get_device(&w->ap_dev->device);
+	w->assoc_idx = aq->assoc_idx;
+	schedule_work(&w->work);
+}
+
 /**
  * ap_sm_assoc_wait(): Test queue for completion of a pending
  *		       association request.
@@ -478,7 +518,7 @@ static enum ap_sm_wait ap_sm_assoc_wait(struct ap_queue *aq)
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

