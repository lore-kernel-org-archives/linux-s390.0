Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108118;
	b=cjyfX13X1jN5Cx6b7q4tmcR6rDOksNH24Lro9HXdbOxCD6GKBab4u9Bs2gBF6zdYWmr1
	 uhHBbHyN3tIF8ZyysXyW4xu4LFMB9wq5m1/248W1Onm/KBkEufY91833F5slYHphamzZv
	 8qRdWsiTzUa6MYb6lgdThJCHTNcymiOYmQV+Sn/ey4gROrMjBXD4ozFPWLUGnqL0Vb+nT
	 bet8f4+fi857dSxJPQB7X+etcDh+0ClFbDbZ/trhLcXBZdqaGOGJ09VuNorF0EjAEUHgJ
	 Ak6DukDNFVTxplikmVG7YeApINHy1OhyP4vkWwHSoe2AR9Wwld9uOd1YO/hZYYTdLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108118;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XvVU/NtJg5I+UReL3PQOC8/nJdsyIcBWoM245f14byk=;
	b=4gQZRObsUUBCSmQHWtYggZOKhyVePU0TwuZHIYdzWnpBk7MnQtuqNx4os2QDY+J1GiBq
	 e+7jVR3kv4urptUMpvBJ1JlvOsOH7KZ6/Wu9xi4SRTdE76LvUGUmBWKyGu7VcL2gc8pKt
	 dztsZj14HJIt4Oz8grx0zhULm2H/ug4rZ3jhAz+5yESZumwyeYYkXOFnruQUbojd7nj/e
	 dO3QpIc/mhLhqEnTR89icayAN2LHj+rFcw713DxYpXIPiaoRNNEGz8syS4qxUWRQOUeVs
	 FxEJ+/tofKSpw1rrOpJ0gb0g7YHGwt1Pmkqm8/RSNSyMcXyKEYJPyffiEZiQTMqDItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGlnqGQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553C0606A690;
	Thu, 24 Dec 2026 10:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGlnqGQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002A51F000DA;
	Thu, 24 Dec 2026 10:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108117;
	bh=XvVU/NtJg5I+UReL3PQOC8/nJdsyIcBWoM245f14byk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PGlnqGQs53Y5oz2BfZXRRIYNyzesAMk1kK78+fqhfQBcwG1eU9WJZPfSjjY4JNR3Z
	 RUR4QNXYYZDPs0V6ioVFx9kF+xvs/CRs1rh5Ka79un8J25rbFmuGux0ZFWHBBnSV31
	 +qSmgu4Csjuyb4O37DvW6ur6h/MrwgJvoDQjxiPWUOnbjZv+ja2lci7vPiEV0tCrik
	 PyxIa/nFO1QCIco3vqzKv4RixK5xGQy18s07hNykSdLLRvBkfhXat6SkQ9fry4HUsd
	 u2BZDwTTNITvZL3ODH9xcO4GIr6z2vm5lbshtqGHdqx33k/XfK4McLj42eDy5yBXv0
	 oq2CV3QG2dTHg==
Subject:
 Re: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument updates
From: netdev-bot+sashiko@kernel.org
To: nagamani@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, wintera@linux.ibm.com,
 aswin@linux.ibm.com, hca@linux.ibm.com, gor@linux.ibm.com,
 agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
 kees@kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org,
 sashiko-bot@kernel.org, stable+noautosel@kernel.org
Date: Thu, 24 Dec 2026 10:28:36 +0000
Message-ID: <179810811655.179043.13036295577019527252@kernel.org>
In-Reply-To: <20261221102720.4009317-1-nagamani@linux.ibm.com>
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new ownership check in fsm_expire_timer()
  (drivers/s390/net/fsm.c) misses one case.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch now
  takes a lock inside the same object.

--

s390/ctcm: Serialize fsm_timer event and argument updates

This patch adds a spinlock to fsm_timer. The lock serializes the updates
of expire_event and event_arg in fsm_addtimer() and fsm_modtimer()
against the read in fsm_expire_timer(). If the timer is pending again
when the callback takes the lock, the callback returns without
delivering the event.

Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@kernel.org

> diff --git a/drivers/s390/net/fsm.c b/drivers/s390/net/fsm.c
> index 936ed0bc84017..10166c73d6bcc 100644
> --- a/drivers/s390/net/fsm.c
> +++ b/drivers/s390/net/fsm.c
> @@ -134,17 +134,39 @@ static void
>  fsm_expire_timer(struct timer_list *t)
>  {
>  	fsm_timer *this = timer_container_of(this, t, tl);
> +	unsigned long flags;
> +	int event;
> +	void *arg;
> +
>  #if FSM_TIMER_DEBUG
>  	printk(KERN_DEBUG "fsm(%s): Timer %p expired\n",
>  	       this->fi->name, this);
>  #endif
> -	fsm_event(this->fi, this->expire_event, this->event_arg);
> +	/*
> +	 * Read event and argument as one pair. If the timer is pending
> +	 * again, it was re-armed before this callback read the pair, and
> +	 * the stored pair belongs to the re-armed timer. Its expiry
> +	 * delivers it, unless the timer is cancelled first. A timer
> +	 * cannot run concurrently with itself, so that expiry runs only
> +	 * after this callback has returned.
> +	 */
> +	spin_lock_irqsave(&this->lock, flags);
> +	if (timer_pending(&this->tl)) {
> +		spin_unlock_irqrestore(&this->lock, flags);
> +		return;
> +	}

[Severity: High]

Can this check still let fsm_expire_timer() deliver the pair of an arm
that was cancelled and never expired?

fsm_addtimer() and fsm_modtimer() change the pending state under
this->lock. fsm_deltimer() does not take the lock, and it leaves the
stored pair in place:

fsm_deltimer() {
    ...
	timer_delete(&this->tl);
}

Consider this interleaving:

CPU1 (timer softirq)
  detaches this->tl and enters fsm_expire_timer(),
  but has not yet reached spin_lock_irqsave(&this->lock)

CPU0
  fsm_addtimer(this, ..., E2, A2)
    stores E2/A2, mod_timer() makes the timer pending again
  fsm_deltimer(this)
    timer_delete() makes it not pending

CPU1
  spin_lock_irqsave(&this->lock)
  timer_pending() returns false
  reads E2/A2
  fsm_event(fi, E2, A2)

In that case the callback delivers the pair of a newer arm that was
cancelled. The commit message says this case is closed:

  "It can also read the pair of the new arm before that arm has expired"

It also goes against the new comment ("Its expiry delivers it, unless
the timer is cancelled first") and against the fsm_deltimer() kernel-doc
in fsm.h ("Stops and removes the timer").

There are arm-then-cancel sequences in-tree, for example in
ctcm_transmit_skb():

	fsm_addtimer(&ch->timer, CTCM_TIME_5_SEC, CTC_EVENT_TIMER, ch);
	...
	rc = ccw_device_start(ch->cdev, &ch->ccw[ccw_idx], 0, 0xff, 0);
	...
	if (rc != 0) {
		fsm_deltimer(&ch->timer);

The error paths in chx_txdone() and chx_firstio() in ctcm_fsms.c follow
the same pattern.

For priv->restart_timer, mpc_action_go_inop() re-arms it with
DEV_EVENT_RESTART or DEV_EVENT_STOP, and ctc_mpc_dealloc_ch() cancels it.
So a DEV_EVENT_* could still be delivered after the cancel.

Taking this->lock in fsm_deltimer() alone doesn't seem to be enough,
because the callback would still see "not pending" afterwards.

Would it work for the cancel to invalidate the stored pair under
this->lock, for example with an armed flag or a generation counter? The
callback could then check that value together with timer_pending().

> +	event = this->expire_event;
> +	arg = this->event_arg;
> +	spin_unlock_irqrestore(&this->lock, flags);
> +
> +	fsm_event(this->fi, event, arg);
>  }

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. Now
that the callback also writes to this->lock, what keeps the fsm_timer
alive here for priv->restart_timer and grp->timer?

fsm_deltimer() uses the non-sync timer_delete(). On the MPC shutdown
path, neither timer seems to be cancelled at all.
ctcm_shutdown_device() calls ctcm_close(), which does nothing for MPC
devices:

	if (!IS_MPC(priv))
		fsm_event(priv->fsm, DEV_EVENT_STOP, dev);

ctcm_free_netdevice() then frees the memory:

		if (grp) {
			if (grp->fsm)
				kfree_fsm(grp->fsm);
			...
			kfree(grp);
			priv->mpcg = NULL;
		}
		if (priv->fsm) {
			kfree_fsm(priv->fsm);

ctcm_remove_device() later calls kfree(priv).

The other cancel paths, ctc_mpc_dealloc_ch() and mpc_action_go_inop(),
also go through fsm_deltimer(). Only ch->timer and ch->sweep_timer get
timer_shutdown_sync(), in channel_remove().

Suppose grp->timer (the XID timeout) or restart_timer is still pending
when the device is set offline or removed. Could fsm_expire_timer() then
run spin_lock_irqsave(&this->lock), read the pair and call
fsm_event(this->fi, ...) on freed grp/priv memory? That would end in an
indirect call through fi->f->jumpmatrix.

Would calling timer_shutdown_sync(&grp->timer.tl) and
timer_shutdown_sync(&priv->restart_timer.tl) before these frees fix
this?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221102720.4009317-1-nagamani%40linux.ibm.com
