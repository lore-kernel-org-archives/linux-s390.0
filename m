Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699899;
	b=1XEc+Fn/1CGZjIkJoK1FN8cOWHLBuk6tVQyDCSHeO9tWVm1XzKGJwb+bqE6tJ58auvND
	 5rz866GsGBsLJhXJlSF3mr3a0RANFDvR1S6T6y+ccG9ExsfILHMZeSjf9PQDmeZ+vZ9Y6
	 W7DC9g5Pd3DI8E8tytrhIBpoJHp4dXz4UDZeTUC6yV/9j7KjG4Z9K3WmBimGl9VL7OoQ/
	 f7AqZdSlC06PaxDP2PG2AAjyZkqsQSXVnt1b1RilglEfYOQs8YQb3A2d1CoNvWONvpgh2
	 LZFVJuX4VWJyqnLRVCUwyEbkGSLz33cpQDxKwihNRimAaXh041PEzt+Kvb4AiQwO6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TU20HIOe3IG3iwcaE0aRZxpibbazGlOZKYYKRc8uGq8=;
	b=4otNUQ/cYDgSdllgyNrPUuMQP4NAcbPkv7pTpNK8pOLGSAedu8XyX6DKH4o9YJ6y95s8
	 iLYZ2Vk5PDiGJjWy2F6mrreUnjGlDa8P3Cff+KNtzSO5hLpsh5G1o/2edbEY6q6egh2eI
	 yRKnxISiu9YkHWxLxRkDcYTjfVcQn/Evb5ZvYUJE3DwKSChDEaZB1hwjo70RgB+uybMMr
	 eXBMgz/sOz0nOmyHRWRIiVZfhtigOtyouTN6I/bVaW/q8x9NnFiSIy7x96h4NrumH5BoX
	 vGRJ2C5lzC2223mf/fTh+FRT8GAopLEnoj1ixnseD2NJvwiedaeCZpMQpQvPmVnRmdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bRpJLJLg;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9F1606A693;
	Thu, 31 Dec 2026 06:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9F1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bRpJLJLg
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV60CgZ2887749;
	Thu, 31 Dec 2026 06:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=TU20HIOe3IG3iwcaE0aRZxpibbazGlOZKYYKRc8uG
	q8=; b=bRpJLJLgGEoOVh4DOKEq6Yjm1XV/nOJ5sP3CTdioEC69fBvSPLruF8WCE
	8Vm1eignZUn6JOHbk+Zp6Fbqfm0jMc5cLDceBB6WTIT+kkvFdJh7XW0RZbk1U/o/
	W+PExNZON2KRdImP5aU9zLhwvYdJ0ABhMLkVqfa0Kr+7xxo3bUuuNatx6QwUus+S
	7aAZpHoL+ck0+dlanjnSNpGLsEQ7/k9lHZbHbAt5G36wEjkvtMj93Ye7PinV9zSE
	DBR/PEJZYiGRFh06YYMiXFJ/jUMYOy7SMLPAkJDCtAWJZnWl2OPXdczHMLpi7MZ8
	A0dJThdDhtl5Z/9sE4dspOUGWd8GA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58r8vcr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 06:51:24 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV64SkR2519440;
	Thu, 31 Dec 2026 06:51:24 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgxe7e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 06:51:24 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BV6pM7v49349060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 31 Dec 2026 06:51:22 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3EBAA58068;
	Thu, 31 Dec 2026 06:51:22 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C06525805A;
	Thu, 31 Dec 2026 06:51:18 +0000 (GMT)
Received: from t83lp71.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 31 Dec 2026 06:51:18 +0000 (GMT)
From: Nagamani PV <nagamani@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com
Cc: wintera@linux.ibm.com, aswin@linux.ibm.com, hca@linux.ibm.com,
        gor@linux.ibm.com, agordeev@linux.ibm.com, borntraeger@linux.ibm.com,
        svens@linux.ibm.com, kees@kernel.org, linux-s390@vger.kernel.org,
        netdev@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
Subject: [PATCH net v2] s390/ctcm: Serialize fsm_timer event and argument updates
Date: Thu, 31 Dec 2026 07:51:12 +0100
Message-ID: <20261231065112.224366-1-nagamani@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyNSBTYWx0ZWRfXzTEYclUk2c71
 eKHG4Ca347bU3iBDny2bh5OqXrAWAcw+nexTKcARUie4URIuYk3CWsCv7tOUfV+rs/5D5VXFr1A
 9s+r1LuvTx5dXxZrZjsFQ6AL+/NK7XvD2hGDaXkymPAMG+OQUgkbquqhHuY/lX/CiDB0e/wS7ha
 SUv7Nbu0nYDrxD9x/W93mCBFQoK5qSe723hVS5mkWyFaWsPol64Iuq9jMoZt3JLIMfsZnFFjSEs
 guoCHRq5EJwKdC2zSBJhTTUAT8Vs1Ey7ry4vl9dKKXEbj7Ms+Gk+mz7WY/bBaA6H2fbhgYHeLCi
 pCzqRik3layPtp+SZn/wwgjwMufGOCMT93lg/+32ag7zUamLkS9Udx09ieorY67H7LIWpUzBIQg
 aM1Gjzshq856qfgulOsJUSeo/v379kt6VEem6tWpoUs7Pq/3kJZBT9SE/8lJfqC9S0h1JH7HQIw
 ijoLozb7Bg5UzMnAI5g==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b35fb6d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=_vdG8Gygvd47dAtajX8A:9
X-Proofpoint-GUID: cVdWzmfXMQPeqeYNbFLZJk0ZVGrvXWmu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyNSBTYWx0ZWRfX1c8ehj4onI1U
 lMQAzsBNIb4lNEF37IqJ9beoBj49GpRYLp9JS+H/QE4oLnGZ6RV1Ke9/3D83Uwe7tecOOR9WVym
 t1pMJsXjTDQ0CI+shKxkwWBSo0HtTmQ=
X-Proofpoint-ORIG-GUID: kYC-MWar7LdImX0SJrE1Jenhy3Zvd7oB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310025

fsm_addtimer() and fsm_modtimer() store expire_event and event_arg with
plain stores before mod_timer(), while fsm_expire_timer() reads them in
timer softirq context.  If a timer is re-armed while it expires on
another CPU, the callback can read the new expire_event with the old
event_arg, or deliver an arm that has not expired yet.

In ctcm only priv->restart_timer is armed with different events
(DEV_EVENT_START, DEV_EVENT_RESTART and DEV_EVENT_STOP), always with the
net_device as argument; the other fsm_timers use a fixed pair.  RESTART
and STOP are armed only by the MPC group code, and START only from
dev_action_restart(), so this is limited to MPC mode.  The MPC code arms
RESTART and STOP with a 500 ms delay on purpose, because halting
outstanding I/O at once can leave VTAM with an inoperative PU.  A re-arm
that races with an expiry can deliver the new event early, and again
when its delay expires.  I found no path from the mismatch itself to a
crash or memory corruption.

Protect the pair with a per-timer spinlock taken by the arming functions,
fsm_deltimer() and the callback.  The callback skips delivery if the
timer is pending again, because that re-arm delivers the pair; as
fsm_deltimer() also clears an ->armed flag, a re-arm cancelled in the
meantime is not delivered by the earlier expiry.  An arm cancelled
before the callback claims it is never delivered.  A delivery that has
already started is not waited for, as with timer_delete(); a
timer_delete_sync() would deadlock, since FSM actions call
fsm_deltimer() from the callback.  fsm_event() runs after the lock is
dropped, so FSM actions can re-arm or cancel the timer.  A re-arm that
races with an expiry before the callback claims the pair supersedes it
(latest arm wins).

This relies on fsm_addtimer() no longer calling timer_setup() on an
initialized timer; see commit 10c339aff290 ("s390/ctcm: Fix timer
corruption in fsm_addtimer()").

Not seen on real hardware.  Found by code review and reproduced with a
test module that re-arms one fsm_timer from several CPUs, not through
the driver's own paths.  On the unpatched code it showed a few
mismatches per minute on 8 CPUs, and many more with delays injected to
widen the window; with this patch it showed none.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: <stable+noautosel@kernel.org> # not seen outside a test module
Signed-off-by: Nagamani PV <nagamani@linux.ibm.com>
---
Changes in v2:
  - Close the re-arm/cancel race reported by Sashiko: fsm_deltimer() now
    takes the per-timer lock and clears ->armed, and the callback delivers
    only if armed and not pending.
  - Document the latest-arm-wins semantics.
  - Commit message: state the effect of the race and how it was reproduced.
  - Drop Aswin Karuvally's Reviewed-by, as the patch changed substantially.
  - Link to v1: https://lore.kernel.org/r/20261221102720.4009317-1-nagamani@linux.ibm.com

Tested with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on s390x z/VM under ctcm
traffic and link flaps: no lockdep or sleeping-function reports.
---

 drivers/s390/net/fsm.c | 40 +++++++++++++++++++++++++++++++++++++++-
 drivers/s390/net/fsm.h |  7 ++++++-
 2 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/drivers/s390/net/fsm.c b/drivers/s390/net/fsm.c
index 936ed0bc8401..2b0fcff2e566 100644
--- a/drivers/s390/net/fsm.c
+++ b/drivers/s390/net/fsm.c
@@ -134,17 +134,42 @@ static void
 fsm_expire_timer(struct timer_list *t)
 {
 	fsm_timer *this = timer_container_of(this, t, tl);
+	unsigned long flags;
+	int event;
+	void *arg;
+
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Timer %p expired\n",
 	       this->fi->name, this);
 #endif
-	fsm_event(this->fi, this->expire_event, this->event_arg);
+	/*
+	 * The latest arm owns the stored pair.  If the timer is pending
+	 * again, it was re-armed while this expiry was in flight; let the
+	 * new arm deliver the pair when it expires.  fsm_deltimer() clears
+	 * ->armed under the same lock, so an arm cancelled before this
+	 * callback claims it is never delivered; a delivery already started
+	 * is not waited for.  A timer cannot run concurrently with itself,
+	 * so the next expiry runs only after this callback has returned.
+	 */
+	spin_lock_irqsave(&this->lock, flags);
+	if (!this->armed || timer_pending(&this->tl)) {
+		spin_unlock_irqrestore(&this->lock, flags);
+		return;
+	}
+	this->armed = false;
+	event = this->expire_event;
+	arg = this->event_arg;
+	spin_unlock_irqrestore(&this->lock, flags);
+
+	fsm_event(this->fi, event, arg);
 }
 
 void
 fsm_settimer(fsm_instance *fi, fsm_timer *this)
 {
 	this->fi = fi;
+	spin_lock_init(&this->lock);
+	this->armed = false;
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Create timer %p\n", fi->name,
 	       this);
@@ -155,25 +180,34 @@ fsm_settimer(fsm_instance *fi, fsm_timer *this)
 void
 fsm_deltimer(fsm_timer *this)
 {
+	unsigned long flags;
+
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Delete timer %p\n", this->fi->name,
 		this);
 #endif
+	spin_lock_irqsave(&this->lock, flags);
+	this->armed = false;
 	timer_delete(&this->tl);
+	spin_unlock_irqrestore(&this->lock, flags);
 }
 
 int
 fsm_addtimer(fsm_timer *this, int millisec, int event, void *arg)
 {
+	unsigned long flags;
 
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Add timer %p %dms\n",
 	       this->fi->name, this, millisec);
 #endif
 
+	spin_lock_irqsave(&this->lock, flags);
 	this->expire_event = event;
 	this->event_arg = arg;
+	this->armed = true;
 	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
+	spin_unlock_irqrestore(&this->lock, flags);
 	return 0;
 }
 
@@ -181,15 +215,19 @@ fsm_addtimer(fsm_timer *this, int millisec, int event, void *arg)
 void
 fsm_modtimer(fsm_timer *this, int millisec, int event, void *arg)
 {
+	unsigned long flags;
 
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Restart timer %p %dms\n",
 		this->fi->name, this, millisec);
 #endif
 
+	spin_lock_irqsave(&this->lock, flags);
 	this->expire_event = event;
 	this->event_arg = arg;
+	this->armed = true;
 	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
+	spin_unlock_irqrestore(&this->lock, flags);
 }
 
 EXPORT_SYMBOL(init_fsm);
diff --git a/drivers/s390/net/fsm.h b/drivers/s390/net/fsm.h
index 6a0b47ca87f0..7bca3a074f36 100644
--- a/drivers/s390/net/fsm.h
+++ b/drivers/s390/net/fsm.h
@@ -10,6 +10,7 @@
 #include <linux/sched.h>
 #include <linux/string.h>
 #include <linux/atomic.h>
+#include <linux/spinlock.h>
 
 /*
  * Define this to get debugging messages.
@@ -90,6 +91,8 @@ typedef struct {
 typedef struct {
 	fsm_instance *fi;
 	struct timer_list tl;
+	spinlock_t lock;	/* serializes arming against expiry */
+	bool armed;		/* an arm has not been consumed yet */
 	int expire_event;
 	void *event_arg;
 } fsm_timer;
@@ -238,7 +241,9 @@ void fsm_settimer(fsm_instance *fi, fsm_timer *this);
  * fsm_deltimer - Clears a pending timer of an FSM instance
  * @timer: The timer to clear
  *
- * Stops and removes the timer. Safe to call on an inactive timer.
+ * Stops and removes the timer.  An expiry that has not yet claimed the
+ * stored event is not delivered; one that has is not waited for.  Safe to
+ * call on an inactive timer.
  */
 void fsm_deltimer(fsm_timer *timer);
 
-- 
2.50.1 (Apple Git-155)

