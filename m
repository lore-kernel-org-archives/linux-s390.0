Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786307;
	b=NtqEuxo5kCuQSnvvH4Odxj6qsKYBItPcLWOkFyvrONgKrsa/dUBo+GqWR6MSv8hq5MGi
	 1Wt4LSGMiKkCmU56DJOM1KElgSB9KFGPmDC7dGVQjNYu5ZQhuh96dn6k/Dp+YQww8HWGy
	 4DLrMzw+416DTecSkt25Vtu1oRGwEP9jiTsbypQPa72T6eRvefKh4Qat0rkBMt++0rRVK
	 CmjNort7LkQ0Nek2gPVCpAXuwWj7iVkD4i4XkNvYALRQpXOBBQo+n4KeGvV55l2dux8q4
	 EKP36LK0tkPmqFYVfdSzPL6cZjd0LckMMM9T1YODjw63JhxYWr53fWiezwjiXjuOSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xoFmS95H6JJ7CrY0t08B3OflormxaP6ANjOTR7qgscA=;
	b=usaGgrypcU7P8YbSYSsYccqiCbdnhh0NsazbwQcUprzmPwC4C6Z8sqs1UdlUwUgtjc9K
	 Rj+U2i3UC6iabfoKEot4mshC9mHdeOPu/MGbGSGS5+3tTEffcF9htXTPuliD8M+MaS8u3
	 kPRCOYcltDcdjyvmG3IOPpjVwerrCPPsIz8hJ94Hn/0vfHJ8q3WzWONymOvvq8PtMS4xL
	 O6drytdSjzb3xUAfDXY7B592HlZWC3s+JJVCgSd/rCBXF14Q6VQWWzvz8Sk69KPkh4nw2
	 CqMYhLLdMtVsu6//o6lOUEUxv4xXwQ4hbLWZtWaXv8S1zy6tJoF+QSoTXEMBNmxvobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQCB2YSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD3E606A31F
	for <linux-s390@vger.kernel.org>; Fri,  1 Jan 2027 06:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQCB2YSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0121F000C4;
	Fri,  1 Jan 2027 06:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786307;
	bh=xoFmS95H6JJ7CrY0t08B3OflormxaP6ANjOTR7qgscA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQCB2YScrY2TtPdE8GI2PcK0PKvJpZhHLniOH8T3yTCtEU2ViVx0uBb+/qWUlGyp5
	 4XLhOiMuBt8zSaY6RVN7gHD7KE4XKXMyAssYcmBkOW9BpwEPaXLWudaUG9GUpfOGIJ
	 hI8UU4E83yofLxpIW+rekQzgrmmMXxSEszoyKKXuD2ikuZX8hZ3yjZPGviC/2d2h0x
	 WQMTL/EDcutakBaGXTwCzw6g8mSWMRBM7bskgrIzJnrTDtSTWj1JO+qmUgQ08a9Ut+
	 dTilhURjKoSvgVCQrjFgGqPwAvXSMdyXeiywRMyE7JoJe0yw15R4ixVZ9txMqVoV53
	 Ix7cwOt0BeUzQ==
Message-ID: <sashiko-outbox-294539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] s390/ctcm: Serialize fsm_timer event and
 argument updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nagamani PV" <nagamani@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261231065112.224366-1-nagamani@linux.ibm.com>
References: <20261231065112.224366-1-nagamani@linux.ibm.com>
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
Date: Fri, 01 Jan 2027 06:51:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/ctcm: unconditional spin_lock_irqsave() on RX/TX paths
  in fsm_timer
--

commit 48eedddc95fe78b8b5a675ed95d606230c4f6c00
Author: Nagamani PV <nagamani@linux.ibm.com>

s390/ctcm: Serialize fsm_timer event and argument updates

This commit adds a per-timer spinlock and an armed flag to fsm_timer to
serialize expire_event and event_arg updates in fsm_addtimer(),
fsm_modtimer(), and fsm_deltimer() against timer expiry in
fsm_expire_timer().

Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@ker=
nel.org

> diff --git a/drivers/s390/net/fsm.c b/drivers/s390/net/fsm.c
> index 936ed0bc84017..2b0fcff2e5664 100644
> --- a/drivers/s390/net/fsm.c
> +++ b/drivers/s390/net/fsm.c

[ ... ]

> @@ -155,25 +180,34 @@ fsm_settimer(fsm_instance *fi, fsm_timer *this)
>  void
>  fsm_deltimer(fsm_timer *this)
>  {
> +	unsigned long flags;
> +
>  #if FSM_TIMER_DEBUG
>  	printk(KERN_DEBUG "fsm(%s): Delete timer %p\n", this->fi->name,
>  		this);
>  #endif
> +	spin_lock_irqsave(&this->lock, flags);
> +	this->armed =3D false;
>  	timer_delete(&this->tl);
> +	spin_unlock_irqrestore(&this->lock, flags);
>  }
> =20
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
> +	this->armed =3D true;
>  	mod_timer(&this->tl, jiffies + msecs_to_jiffies(millisec));
> +	spin_unlock_irqrestore(&this->lock, flags);
>  	return 0;
>  }

[Severity: Medium]
Does unconditionally taking this->lock in fsm_deltimer() and fsm_addtimer()
add per-packet locking overhead on the RX and TX data paths?

On every received packet interrupt, chx_rx() calls fsm_deltimer(&ch->timer)
while ch->timer is inactive.  Previously timer_delete() took a lockless
read-only fast path in __timer_delete(); now every RX interrupt acquires
ch->timer.lock, saves IRQ flags, and writes ch->timer.armed.

On TX, ctcm_transmit_skb() and chx_txdone() also take an extra
spin_lock_irqsave() held across mod_timer() and timer_delete() on every
packet.

Because ch->timer always uses a fixed (CTC_EVENT_TIMER, ch) pair and only
priv->restart_timer ever changes expire_event, binding fixed (event, arg)
pairs at setup or keeping a lockless fast path for invariant timers would
avoid this overhead on the data path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231065112.2243=
66-1-nagamani@linux.ibm.com?part=3D1
