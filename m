Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935270;
	b=AUhWs8NDwV/xgS/U+A9raYnmfPIWgIkNTklLOAG+E0DNtWFFCKeyjLM9+HPC9JD3Fgq1
	 cIaY98tsI7q5CoZ1842fANh1Za3Jx2/sCM8PiTP0dyo0aeio6P9qa98P5XO17Jf80GTHB
	 iPJBZLllbPsjL6PhzenyylImJ5s66hOszufvsmKI8Dj+YtFA63J5kXR1WffVCp8N84oOA
	 wg6DXWb1n3H1yfd5DXwoCil24UBNoaH8hd7GK5qTq19WrUq55S+9CzDviUnBxfKTdpBBK
	 LnKSnw4Mu+Zfw6OsVQOPbePTEMP40ZQDxKqKEsqWHo7NkqlSSK4a1QoM19fsG+0t4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JnHfXKeZvSNmFBRqM0avHX61BVV//+ItZOUeJ1koHY=;
	b=N3paPzkQyJK40yAr/I3PnnLPCEZpvmu8Bn9BxesGNaioRCpRobazGdlbHjdQVMPRn3Cy
	 Ob7CkpbMMQPNPsRQtcHXgLxY8QV9u2ZPwtDdRAaDQMaN8LJoQX2icj+p1gfED9sOL5NAN
	 OP5y816EB+cfyQf4uuqqBYAr9ZXEgGMoBTfUAkyxIs0mj70m8H7MDfW3I9rOBcgnUpeDJ
	 /Ca5G6jTqtM7F/FuMdrxmBEOsy0GmZBEbmMzaMlqzcP+F4hlCzefsO9tkKErdr7BYoL0l
	 nMgYkjcMBTMlcZhKXageuoMhW2n6THdF75iw0cgvxlKDAONg3LwfeFYMcx44k73HdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K85LOnLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CAC606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 10:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K85LOnLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3E7E1F000D9;
	Tue, 22 Dec 2026 10:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935270;
	bh=4JnHfXKeZvSNmFBRqM0avHX61BVV//+ItZOUeJ1koHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K85LOnLCo3y0O/6C3UZ4v3a83rEV7dlAuax8d7MsQHsMxoBY4cLeM4QEkzMf/tDpL
	 xEwFQtpZ2rnZwLMW3rUwW9Qs6jZZub671m9kKjMo76FK42eQjbSbw6T+NyUghXU1nr
	 rLQpNHsq8DOVkUviXScOUtZr94FuuNixpD/uppyqPKx8qIMbK6/I5MFvz+UceLPcXC
	 QsR4p8W52MWRfitkdmFXAmXueEyvZQCvaBd/hDivySL3WRq6jqfMbx3CwnzjbcVUBs
	 Mf/K46BxjQlcY8xSvSqJ2DUmXyp6k9RnybtKu2t8T0jdeC8gsAKKy1yjwlv0/Osfec
	 f84UXGl96LzZA==
Message-ID: <sashiko-outbox-284129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument
 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nagamani PV" <nagamani@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221102720.4009317-1-nagamani@linux.ibm.com>
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:27:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] s390/ctcm: ABA race on timer_pending() delivers cancelled
  fsm_timer event
- [Medium] s390/ctcm: unconditional spin_lock_irqsave() in
  fsm_addtimer() on TX hot path
--

commit 497381de47b808fcbbc941287ebefe45389ce3dc
Author: Nagamani PV <nagamani@linux.ibm.com>

s390/ctcm: Serialize fsm_timer event and argument updates

This commit adds a spinlock to fsm_timer to serialize updates to
expire_event and event_arg in fsm_addtimer() and fsm_modtimer() against
reads in fsm_expire_timer(), and skips delivery in the callback if
timer_pending() is true.

Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@ker=
nel.org

> diff --git a/drivers/s390/net/fsm.c b/drivers/s390/net/fsm.c
> index 936ed0bc84017..10166c73d6bcc 100644
> --- a/drivers/s390/net/fsm.c
> +++ b/drivers/s390/net/fsm.c
> @@ -134,17 +134,39 @@ static void
>  fsm_expire_timer(struct timer_list *t)
>  {
>  	fsm_timer *this =3D timer_container_of(this, t, tl);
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
> +	event =3D this->expire_event;
> +	arg =3D this->event_arg;
> +	spin_unlock_irqrestore(&this->lock, flags);
> +
> +	fsm_event(this->fi, event, arg);
>  }

[Severity: Medium]
Can an ABA transition on timer_pending(&this->tl) cause fsm_expire_timer()
to deliver a cancelled timer's event?

fsm_deltimer() calls timer_delete(&this->tl) without taking this->lock or
recording cancellation state, and timer_delete() detaches a pending timer
even while it is running on another CPU.

CPU0                              CPU1
expire_timers()
  detach_timer(&this->tl)
  fsm_expire_timer()
                                  fsm_addtimer(..., E2, A2)
                                    spin_lock_irqsave(&this->lock)
                                    this->expire_event =3D E2
                                    this->event_arg =3D A2
                                    mod_timer(&this->tl, ...)
                                    spin_unlock_irqrestore(&this->lock)
                                  fsm_deltimer(this)
                                    timer_delete(&this->tl)
  spin_lock_irqsave(&this->lock)
  timer_pending(&this->tl) =3D=3D 0
  event =3D E2; arg =3D A2
  spin_unlock_irqrestore(...)
  fsm_event(this->fi, E2, A2)     <-- delivers cancelled re-arm

For example, ctcm_transmit_skb() arms ch->timer with fsm_addtimer() and
immediately cancels it with fsm_deltimer() when ccw_device_start() fails.
If that happens in this window, fsm_expire_timer() delivers the cancelled
event immediately, triggering an unintended FSM transition.

Synchronizing fsm_deltimer() under this->lock and tracking an armed flag
or generation counter would avoid relying on timer_pending() alone.

[ ... ]

> @@ -165,15 +187,18 @@ fsm_deltimer(fsm_timer *this)
>  int
>  fsm_addtimer(fsm_timer *this, int millisec, int event, void *arg)
>  {
> +	unsigned long flags;
> =20
>  #if FSM_TIMER_DEBUG
>  	printk(KERN_DEBUG "fsm(%s): Add timer %p %dms\n",
>  	       this->fi->name, this, millisec);
>  #endif
> =20
> +	spin_lock_irqsave(&this->lock, flags);
>  	this->expire_event =3D event;
>  	this->event_arg =3D arg;
>  	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
> +	spin_unlock_irqrestore(&this->lock, flags);
>  	return 0;
>  }

[Severity: Medium]
Does acquiring spin_lock_irqsave(&this->lock, flags) across mod_timer()
add avoidable overhead on the CTCM transmit hot path?

ctcm_transmit_skb() and chx_txdone() (along with their MPC counterparts)
call fsm_addtimer(&ch->timer, CTCM_TIME_5_SEC, CTC_EVENT_TIMER, ch) on
every transmit I/O, so every TX now pays for an extra interrupt-mask
save/restore and spinlock around mod_timer().

Across drivers/s390/net/, ch->timer, ch->sweep_timer, and grp->timer
always use fixed (event, arg) pairs; only priv->restart_timer changes
expire_event.  Binding invariant event and argument values at timer setup
would keep this locking off the transmit path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102720.4009=
317-1-nagamani@linux.ibm.com?part=3D1
