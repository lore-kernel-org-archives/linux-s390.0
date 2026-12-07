Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643732;
	b=IAQ4guhbMB40IqTjPnsntuhQOojeYEdNLSvW8KKGByvbuJ5aEFdPSTCTlIEyI/wyN33d
	 /lGpv0fvt/a5pQZH6NPuOST2/VTWdW6QuB9xTmQExRi69qR10SAEaZbYEe23MIk4Khk+l
	 v6QTCyOriu7ATw9jpIml2L9SMLh/aVAYGUxT2/Q+aWur1clkH7wkwU4g8QOp2OtcYjQpQ
	 xUY2w0yYLgLFEyvktxzj9VTPaDpj0f8WPaPkGxQyVrlIlYzGk2DFawOCIRLvGsOD3qDlw
	 Kc7NnA2nB1MYJHwLzBf5pLAsX7Bo+D0O+SIfWF+jm0/o6kSamlFqdUKlQ2N0TF+he7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YQS3h/Rrn/dMak0e3bFo1EjBxRgIJ9yul494xv7+ml4=;
	b=1S5cbRsM6KQSIIBs6HkCoZq8vUfTdLCgdCVi9Xe8ogGE+8HzGau88qlE843YeIyyx9p/
	 o599cEB57CimeHSb2Z/KOFDyK6Hok5iGzk9g1XicFrdDe7RhCmsUO3RYUhp2320CrTI51
	 ZH5X1qZqgyxQq1qGfix1vJPQXbB0midg3FHLWlXK3zeoY+W3y4Q88x/nu8yOzUR2tOPC/
	 7rO5g+AdYT+2tzB0TPZq0h6/sCjXfui9qklBX2Aav1JEoE+707zStVXpXvPCVLS6fXShb
	 62dxkjFZ9eqKU1BpuGhwlD+WnFuEtzdGsFOoD06tGdflmTQbQdLj6TX7IGhe7wenB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="GJ/9gusA";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7B5606A33A;
	Mon,  7 Dec 2026 11:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7B5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GJ/9gusA
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AVYX51914434;
	Mon, 7 Dec 2026 11:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=YQS3h/Rrn/dMak0e3bFo1EjBxRgIJ9yul494xv7+m
	l4=; b=GJ/9gusAaoIYoQGVXbBk/EGOxE3DLhpY17RaIfo8RoiIAHY3tg40mLIcv
	qk5R6vlQKaVTQsqud8AdmG9mZ3xj1T/lyxqjtoy3EOzTZbm4g7KZpU1nwv7GoN5u
	UKsbal5tpKjifql8zlR4jAJmXA0kRSvTCTs7ns3gK9E+OEYfxfHdOD18z8i8Z8wF
	gUiJMIjIMMelHYI2dwjMKy9oKVoyin2nwFZ4SFgbbgdy5m5m3INiNXirS2ZxL9ia
	NDBsi29AvQMbRYWE7wkb/7FgloNmJGsDfm9sFpPbdtq+Zf/ahf2cCmqw+ozgN4Hc
	smjKZ9gdxjCrew6PkOm4K5yy4Egtg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0aqu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:42:06 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYKuJ1641811;
	Mon, 7 Dec 2026 11:42:06 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmy7x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:42:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Bg5Sw28705410
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:42:05 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 17F5458063;
	Mon,  7 Dec 2026 11:42:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE4765805E;
	Mon,  7 Dec 2026 11:42:04 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 11:42:04 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 82D7D160E39; Mon, 07 Dec 2026 12:42:03 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
        samitolvanen@google.com, atomlin@atomlin.com
Cc: linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, pasic@linux.ibm.com, wintera@linux.ibm.com,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH v4] module: drain external refs before freeing a failed-init module
Date: Mon,  7 Dec 2026 12:42:02 +0100
Message-ID: <20261207114202.3068-1-mjambigi@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b169b8f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=WzCu1pZmB6iBO10-79kA:9
X-Proofpoint-GUID: R_IfZ1gVo5-XeaMKxXpWssikYa8-9URJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX2nbcz5laiea4
 FR6o9GMxam/9ozuLXYtC0gOaEgbBOMv7Xw2Di9Q2hHCltgwRpQOf7jIDvOaA3BIY4MZE+ro9B1D
 XDASNpCV8Mep6u8La5yYiwc3xHuEj09JztTAbJzoubFIvZneP4uPOtCFNyGV4pYNB1uxROINEaq
 uG/vqPBiISVuj8dbAq/IRZxPNMkY17L9lMxD7uKTShT2dhSLlMeE8Aow8hty4lW/PDsU1L/gzb4
 XvYI/NqrKApsWmEEvYA6NmOu+EurtCI7ZL1Y+fTJ9DaUEh0WXpqcP0S3VWaUhO8TjuMfqz/wcDa
 AlAB5rFH4LLI76ZXnxF/BzoX5hW4w0/cl/9pyAg9pEw/BinUcgruorb4p7MKNp60sKm2C3nyiXS
 jrRObb7KejbA7i00R9fKpqLazSmWOTNPomzYiFjPRwgOHzVDzgf0If3DQstC0vV5u+lpqonOpJo
 3+y637RP9nze78I2G2A==
X-Proofpoint-ORIG-GUID: cGl5_GEoG8OeSOO1yvSooxa0A7mtM2dT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX0avvyShHcwg/
 6EXZwflXIrzscbhKATOk9qtZCKBUVrQ+C2soZCtb7pwfsbToFU2X243gp/MNeXdQKAkOadl38mX
 NK9zBoUnYH/dYV/h7jGXjhMpHlivDIg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035

When a module's __init makes it externally reachable and a later __init
step fails, do_init_module() frees the module while callers that entered
through that interface and called try_module_get() may still be running
module code. The normal unload path in try_stop_module() refuses to
proceed while references are held; the init-failure path has no such
check.

Drop the base reference and wait for the remaining ones to be put before
the GOING teardown and free_module() run, as the unload path does; a
getter that raced the state change is either counted and waited for, or
finds a zero count. If references have to be drained, idempotent loads
of the failed module are released before the wait, so only the loading
task is delayed.

The base reference is dropped with atomic_dec_if_positive(), so a buggy
init that put more references than it took leaves the count at zero
instead of underflowing it; a getter then cannot revive the module. The
drain reads the count with acquire ordering, pairing with the fully
ordered module_put(), so the teardown that follows cannot miss a
reference holder's earlier work.

The wait is not interruptible and has no timeout. It sleeps idle and
freezable, so it neither contributes to the load average nor blocks
system suspend, and it polls once a second. A reference that is never
put keeps the module in MODULE_STATE_GOING and the loading task waiting;
after 10 seconds the loader warns once with the remaining count and
keeps waiting. A module that loads successfully and then leaks a
reference like this cannot be unloaded either, where rmmod returns
-EWOULDBLOCK. A dependent load waiting for a symbol from the failed
module does not wait indefinitely: resolve_symbol_wait() gives up after
30 seconds, so a long drain shows up as that error.

The missing check predates the git history, so there is no Fixes: tag.

Link: https://lore.kernel.org/linux-modules/85cb4573-32dd-44fd-a034-12372a362aa0@linux.ibm.com/
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
Changes in v4:
- Drop the base reference with atomic_dec_if_positive() instead of
  atomic_sub_return(MODULE_REF_BASE). A buggy init that over-put could
  leave a negative count, which atomic_inc_not_zero() in
  try_module_get() accepts, reviving the module.
- Read the count with atomic_read_acquire() in the drain loop, so the
  GOING teardown after it pairs with the ordered module_put().
- Move the idempotent completion inside the drain branch. Complete
  before the wait when references are held, but keep the previous
  post-free_module() ordering when there is nothing to drain.
- Sleep with TASK_IDLE | TASK_FREEZABLE and a one-second interval
  instead of a fixed 20 ms msleep(), so the drain neither blocks system
  suspend nor inflates the load average nor wakes 50 times a second.

Changes in v3:
- Drain the references before the GOING notifier chain, klp_module_going()
  and ftrace_release_mod(), the order try_stop_module() establishes on the
  unload path. kprobes, SRCU, livepatch and ftrace teardown run there and
  assume no task is still executing module code. v2 drained after the
  notifiers so that a consumer torn down there could drop its reference
  first, but such a consumer would already hold up try_stop_module() and
  make rmmod fail with -EWOULDBLOCK before the notifiers run.
- Poll the count instead of waking it from module_put(). module_put() runs
  with interrupts disabled under a raw spinlock from the clockevents
  path, where a regular wait queue cannot be used, and the rare failure
  path adds no wake-up cost to that hot path; a reference still held
  after 10 seconds is reported once.
- Log when a reference held past the 10 second warning finally drains,
  so a slow but legitimate holder is distinguishable from a leak.
- Drop the early module_wq wake. Waking while the module is still listed
  in MODULE_STATE_GOING makes resolve_symbol_wait() return -ENOENT for a
  symbol it found, which bypasses the weak-symbol fallback in
  simplify_symbols(). A duplicate load that was already waiting on
  module_wq now sleeps until the trailing wake-up; one that arrives
  during the drain sees MODULE_STATE_GOING and returns -EBUSY through
  module_patient_check_exists().
- Keep the idempotent completion before the drain.
- Follows the reply to Petr's review of v1 (Link). The three answers still
  stand: struct module is unchanged, module_put() takes no part in the
  drain, and duplicate finit_module() loads are completed before the wait.
  Only the wait queue named in that reply is replaced by the poll above.
- Note that the trace_module_put() window between the decrement and its
  use of mod->name is unchanged and also present on the unload path.

Changes in v2:
- Use a global wait queue instead of a completion in struct module. The
  new wake-up path in module_put() touches no module memory, so it
  cannot race with free_module() reached through delete_module().
- Drop the base reference and wait on the raw count. try_module_get()
  then fails once the count reaches zero, so a racing getter cannot
  resurrect the module, and module_put() wakes only on the last
  reference. module_refcount() reports one less than the held
  references until the module is freed.
- Release duplicate and idempotent loads before the wait, and keep the
  trailing module_wq wake-up so a loader that finds the module UNFORMED
  during free_module() is not left asleep.
- Make idempotent_complete() a no-op on the second call for the same
  request, so entries from a newer finit_module() during the wait are
  left alone.
- A load of the same name that starts during the wait now fails with
  -EBUSY instead of blocking; callers retry it.
- No change to ref_module(): strong_try_module_get() already refuses
  MODULE_STATE_COMING, so a failed init cannot be pinned through a
  module dependency.
- Without CONFIG_MODULE_UNLOAD there are no reference counts and nothing
  to drain; the wait is compiled out. The wait is not interruptible,
  since after the base reference is gone nothing else can free the
  module.

 kernel/module/main.c | 82 +++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 75 insertions(+), 7 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..5ae04d9977fc 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -29,6 +29,7 @@
 #include <linux/rcupdate.h>
 #include <linux/capability.h>
 #include <linux/cpu.h>
+#include <linux/jiffies.h>
 #include <linux/moduleparam.h>
 #include <linux/errno.h>
 #include <linux/err.h>
@@ -3095,13 +3096,17 @@ void flush_module_init_free_work(void)
 static bool async_probe;
 module_param(async_probe, bool, 0644);
 
+struct idempotent;
+
+static int idempotent_complete(struct idempotent *u, int ret);
+
 /*
  * This is where the real work happens.
  *
  * Keep it uninlined to provide a reliable breakpoint target, e.g. for the gdb
  * helper command 'lx-symbols'.
  */
-static noinline int do_init_module(struct module *mod)
+static noinline int do_init_module(struct module *mod, struct idempotent *idem)
 {
 	int ret = 0;
 	struct mod_initfree *freeinit;
@@ -3229,6 +3234,58 @@ static noinline int do_init_module(struct module *mod)
 	mod->state = MODULE_STATE_GOING;
 	synchronize_rcu();
 	module_put(mod);
+
+#ifdef CONFIG_MODULE_UNLOAD
+	/*
+	 * The state change refuses new references. Dropping the base
+	 * reference lets the count reach zero, so a getter that raced the
+	 * state change is either counted and waited for here, or finds
+	 * zero. Wait for the remaining references to go before the GOING
+	 * teardown, which assumes that no reference is held, as
+	 * try_stop_module() guarantees on the unload path. Until then
+	 * module_refcount() reports one less than the references held.
+	 *
+	 * module_put() can run under a raw spinlock with interrupts
+	 * disabled, so a regular wait queue cannot be used and the rare
+	 * failure path should not add a wake-up to that hot path. Poll the
+	 * count instead, and warn once if a reference is still held after
+	 * 10 seconds.
+	 *
+	 * dec_if_positive keeps the count from underflowing if a buggy
+	 * init dropped more references than it took; a count of zero then
+	 * stays zero and no getter can revive the module. The sleep below
+	 * is idle and freezable, so it neither contributes to the load
+	 * average nor blocks system suspend, and it polls once a second.
+	 */
+	if (atomic_dec_if_positive(&mod->refcnt) > 0) {
+		unsigned long start = jiffies;
+		unsigned long warn_at = start + msecs_to_jiffies(10 * 1000);
+		unsigned long delay = msecs_to_jiffies(1000);
+		bool warned = false;
+		int refs;
+
+		/*
+		 * Release idempotent loads before waiting, so a failed init
+		 * delays only the task that ran it.
+		 */
+		if (idem)
+			idempotent_complete(idem, ret);
+
+		while ((refs = atomic_read_acquire(&mod->refcnt)) > 0) {
+			if (!warned && time_after(jiffies, warn_at)) {
+				pr_warn("%s: init failed but %d reference(s) are still held after 10s\n",
+					mod->name, refs);
+				warned = true;
+			}
+			set_current_state(TASK_IDLE | TASK_FREEZABLE);
+			schedule_timeout(delay);
+			__set_current_state(TASK_RUNNING);
+		}
+		if (warned)
+			pr_info("%s: init failed, references drained after %lu s\n",
+				mod->name, (jiffies - start) / HZ);
+	}
+#endif
 	blocking_notifier_call_chain(&module_notify_list,
 				     MODULE_STATE_GOING, mod);
 	klp_module_going(mod);
@@ -3450,7 +3507,7 @@ static int early_mod_check(struct load_info *info, int flags)
  * zero, and we rely on this for optional sections.
  */
 static int load_module(struct load_info *info, const char __user *uargs,
-		       int flags)
+		       int flags, struct idempotent *idem)
 {
 	struct module *mod;
 	bool module_allocated = false;
@@ -3610,7 +3667,7 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	/* Done! */
 	trace_module_load(mod);
 
-	return do_init_module(mod);
+	return do_init_module(mod, idem);
 
  livepatch_cleanup:
 	if (is_livepatch_module(mod))
@@ -3687,7 +3744,7 @@ SYSCALL_DEFINE3(init_module, void __user *, umod,
 		return err;
 	}
 
-	return load_module(&info, uargs, 0);
+	return load_module(&info, uargs, 0, NULL);
 }
 
 struct idempotent {
@@ -3695,6 +3752,7 @@ struct idempotent {
 	struct hlist_node entry;
 	struct completion complete;
 	int ret;
+	bool completed;
 };
 
 #define IDEM_HASH_BITS 8
@@ -3710,6 +3768,7 @@ static bool idempotent(struct idempotent *u, const void *cookie)
 
 	u->ret = -EINTR;
 	u->cookie = cookie;
+	u->completed = false;
 	init_completion(&u->complete);
 
 	spin_lock(&idem_lock);
@@ -3731,6 +3790,9 @@ static bool idempotent(struct idempotent *u, const void *cookie)
  * up completing the operation. We now need to walk the list,
  * remove everybody - which includes ourselves - fill in the return
  * value, and then complete the operation.
+ *
+ * Only the first call for a request walks the list, so entries of a
+ * newer request for the same file are left alone.
  */
 static int idempotent_complete(struct idempotent *u, int ret)
 {
@@ -3741,6 +3803,10 @@ static int idempotent_complete(struct idempotent *u, int ret)
 	struct idempotent *pos;
 
 	spin_lock(&idem_lock);
+	if (u->completed)
+		goto out;
+	u->completed = true;
+
 	hlist_for_each_entry_safe(pos, next, head, entry) {
 		if (pos->cookie != cookie)
 			continue;
@@ -3748,6 +3814,7 @@ static int idempotent_complete(struct idempotent *u, int ret)
 		pos->ret = ret;
 		complete(&pos->complete);
 	}
+out:
 	spin_unlock(&idem_lock);
 	return ret;
 }
@@ -3774,7 +3841,8 @@ static int idempotent_wait_for_completion(struct idempotent *u)
 	return u->ret;
 }
 
-static int init_module_from_file(struct file *f, const char __user * uargs, int flags)
+static int init_module_from_file(struct file *f, const char __user *uargs, int flags,
+				 struct idempotent *idem)
 {
 	bool compressed = !!(flags & MODULE_INIT_COMPRESSED_FILE);
 	struct load_info info = { };
@@ -3810,7 +3878,7 @@ static int init_module_from_file(struct file *f, const char __user * uargs, int
 		info.len = len;
 	}
 
-	return load_module(&info, uargs, flags);
+	return load_module(&info, uargs, flags, idem);
 }
 
 static int idempotent_init_module(struct file *f, const char __user * uargs, int flags)
@@ -3822,7 +3890,7 @@ static int idempotent_init_module(struct file *f, const char __user * uargs, int
 
 	/* Are we the winners of the race and get to do this? */
 	if (!idempotent(&idem, file_inode(f))) {
-		int ret = init_module_from_file(f, uargs, flags);
+		int ret = init_module_from_file(f, uargs, flags, &idem);
 		return idempotent_complete(&idem, ret);
 	}
 
--
2.50.1 (Apple Git-155)

