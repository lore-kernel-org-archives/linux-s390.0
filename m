Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848858;
	b=2G/GaC5ufhK7BXnT9Ixw6ab87kPCJXI4iIJQ6N7Qz4XGwfnUKk3wHhOR0zPrk9ScHBhx
	 lr10tfNlqueymrzwe+C9dyW1PbH864IcKHMLyEgz7QVFDGbM0pyC3Cn7Aq2ra10VvIK6M
	 TpuXoItmfNJTi8DmTjzyDCHMjA1/3p/6cpMsVIziQfr/ymQBXfkhei6+shxIIpuZUR4rY
	 IpFo5DbFC639OereklGDwv9oqq1OZaYZW3dB51lp3qTwgh9PMq0/kC8rohFyeDXtSJo6+
	 sQx4Wg2t4hqdgfm6U1oPFY5+dmAjZLjecafRp41T2r+BcVl5pra6rPqrtrK3Iok1hfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gMs5qs0KQcIT3Iw48q8owXFYBTXbwTH7df+9YDKg+KI=;
	b=SXYs4iMDGEfQbHN+JzNcOZjYB407WwVbqYV1qyHhw/OyFLNlHspynNmTSGkL47Sn1KkK
	 6gCXu5uTwcnp/5pSwhCw1MH+JG8U7MIiZdN2RRbH7vK0PYlSlDtJ1sovYJ6gSG141jBQr
	 hJ91V+jsi/aT/xDpN53spH1FqOzfeduphBZFLk+OB/4K0nku8gpVReAD2WczryRQwZH6J
	 0sdmyX///INvr19qaALDFaS1363XHu61DIpf9YoPhKn9iUSVOs6j9iqQFrbIt//qHAeHX
	 6ziOL4qbyxDGwrnoBc8vt3iQFq6lKlwVqfd9foe2Pg9Lgi0EwFBmmaGXhzH0I+8PkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YMebzBG0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F09606A31A;
	Mon, 21 Dec 2026 10:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YMebzBG0
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80K093876836;
	Mon, 21 Dec 2026 10:27:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=gMs5qs0KQcIT3Iw48q8owXFYBTXbwTH7df+9YDKg+
	KI=; b=YMebzBG0/fvmWc1zkrODmbCMXtOebfcqKFgfk41spoREhnuuNJmgVWwFI
	9eNCqwYnIDH92BuZuou9upXnhLuMUIXvGxFDrhJgKKxgCCRMfVkbDzTwvEJd4S9m
	2t4I1KbT62Yzze7DZRwpg0sC9hiDCFawZLf4JbjJCBnopPGoXnUvKchn1VnuN4Q8
	D9+9mHRxHkFOarzeViTQDyKq5XvBp0vE0QDpiTuktBAqvBB9syEGVNJa+emeo1oi
	mwp9Leeq0LzMb1O5y+FlsP65pIFoNsk45h6je/OmD0sASzV1R2yEKpOX5JtAP6jD
	geuj+cHrvCTYnlQQFm0wNUg3nZyNg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfnaw9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:27:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oOvr399862;
	Mon, 21 Dec 2026 10:27:29 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jvb8c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:27:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLARRDY13566602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 10:27:28 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C257C5805A;
	Mon, 21 Dec 2026 10:27:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5EBEF58054;
	Mon, 21 Dec 2026 10:27:24 +0000 (GMT)
Received: from t83lp71.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 10:27:24 +0000 (GMT)
From: Nagamani PV <nagamani@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com
Cc: wintera@linux.ibm.com, aswin@linux.ibm.com, hca@linux.ibm.com,
        gor@linux.ibm.com, agordeev@linux.ibm.com, borntraeger@linux.ibm.com,
        svens@linux.ibm.com, kees@kernel.org, linux-s390@vger.kernel.org,
        netdev@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
Subject: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument updates
Date: Mon, 21 Dec 2026 11:27:20 +0100
Message-ID: <20261221102720.4009317-1-nagamani@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Xb6MXo0q1UZ8r4d52cySo32JSm-2uFeA
X-Proofpoint-GUID: aJapLS9HY-yT3cMpvDawVZfvZBr-CMON
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b28ff12 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=YvBxfBg-h9ekbpc9UUEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwdDOsNGi3BSc
 JA6iLLgq1IRlkhuJ/fXCVBDHZbzTEvTGuiLv6FllUv7a7qkdZQXOGuSg2QulL1tOlfyr6V8Bb03
 5grarpKQeMPST6YZ35Y81R8MtB0kwXs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1WFn5RK2HSdE
 EclaR55BCWKGl9VVIQyxo/isp9/fR9v8hwQvR+CwJTJfdte/hgQ/ClJHBP3cSenzmpCxR0rxzpz
 1KcB8p49RqdXlQD9nSbkE1hmSb1pB5GsbYm2mLjisNx+KGHctsITSxftez8dR+kisUEG0uoUyN4
 OlPvtNS0qd3vEi3p5dqDyMUapAvXy4k1XEWYCdaxys8urff7o87IAa7QNJZX0bh23EVEOKqVghK
 P9gLRvGZGBpd+b2LtcF5XHDJsAmaU77Pkgob/6gtjSoe3cKgqzaDc8lbgBW94Xi6EXdngb1yVeX
 WnmzIsccLxz0loz9Dl9mOcAmxUu1Yu9p15gJjeM32HGPcHy7FRpxZvWsavt/AzSLxT2LhgixtkI
 X9P2dSrkiwQIqtRx+bPp2UKOus9iAyzqIrU2eZlaFXreZTecpnPPyAzQZMqqV4ScXB2/7F/hLOo
 TDY3HJJapGgJGpY3+xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

fsm_addtimer() and fsm_modtimer() store expire_event and event_arg with
plain stores before calling mod_timer(). fsm_expire_timer() reads both
from timer softirq context, with no lock or barrier shared with the
writer.

If a timer is re-armed while it expires on another CPU, the callback can
read the new expire_event with the old event_arg. It can also read the
pair of the new arm before that arm has expired, so that the FSM sees
the event twice.

Protect the pair with a spinlock taken by the arming functions and by
the callback. The callback returns without delivering if the timer is
pending again: the pair then belongs to the re-armed timer, which
delivers it on expiry unless it is cancelled first. fsm_event() is
called after the lock is dropped, so FSM actions can re-arm the timer.

This relies on fsm_addtimer() no longer calling timer_setup() on an
already initialized timer; see commit 10c339aff290 ("s390/ctcm: Fix timer
corruption in fsm_addtimer()").

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable+noautosel@kernel.org # no observed failure
Signed-off-by: Nagamani PV <nagamani@linux.ibm.com>
Reviewed-by: Aswin Karuvally <aswin@linux.ibm.com>
---
 drivers/s390/net/fsm.c | 30 +++++++++++++++++++++++++++++-
 drivers/s390/net/fsm.h |  2 ++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/net/fsm.c b/drivers/s390/net/fsm.c
index 936ed0bc8401..10166c73d6bc 100644
--- a/drivers/s390/net/fsm.c
+++ b/drivers/s390/net/fsm.c
@@ -134,17 +134,39 @@ static void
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
+	 * Read event and argument as one pair. If the timer is pending
+	 * again, it was re-armed before this callback read the pair, and
+	 * the stored pair belongs to the re-armed timer. Its expiry
+	 * delivers it, unless the timer is cancelled first. A timer
+	 * cannot run concurrently with itself, so that expiry runs only
+	 * after this callback has returned.
+	 */
+	spin_lock_irqsave(&this->lock, flags);
+	if (timer_pending(&this->tl)) {
+		spin_unlock_irqrestore(&this->lock, flags);
+		return;
+	}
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
 #if FSM_TIMER_DEBUG
 	printk(KERN_DEBUG "fsm(%s): Create timer %p\n", fi->name,
 	       this);
@@ -165,15 +187,18 @@ fsm_deltimer(fsm_timer *this)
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
 	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
+	spin_unlock_irqrestore(&this->lock, flags);
 	return 0;
 }
 
@@ -181,15 +206,18 @@ fsm_addtimer(fsm_timer *this, int millisec, int event, void *arg)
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
 	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
+	spin_unlock_irqrestore(&this->lock, flags);
 }
 
 EXPORT_SYMBOL(init_fsm);
diff --git a/drivers/s390/net/fsm.h b/drivers/s390/net/fsm.h
index 6a0b47ca87f0..6d4440243488 100644
--- a/drivers/s390/net/fsm.h
+++ b/drivers/s390/net/fsm.h
@@ -10,6 +10,7 @@
 #include <linux/sched.h>
 #include <linux/string.h>
 #include <linux/atomic.h>
+#include <linux/spinlock.h>
 
 /*
  * Define this to get debugging messages.
@@ -90,6 +91,7 @@ typedef struct {
 typedef struct {
 	fsm_instance *fi;
 	struct timer_list tl;
+	spinlock_t lock;	/* serializes arming against expiry */
 	int expire_event;
 	void *event_arg;
 } fsm_timer;
-- 
2.53.0

