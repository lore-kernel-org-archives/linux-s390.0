Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351010;
	b=1zP771zWZg/E9xom3x8DTgveRSLCud5Id0FLUP9KjxVVm2uG9rpyuq2B4hH19/VgWqqf
	 7Bo4zaQlPMbq0yp2Ffw7z6kYvIHbRd9QfjSr5EFl62x1Uw8MElv59fXsDGkLxbSvBnYke
	 mJq1h2mR9tCmmqESDspGycz4fCWfO0lUcG2kKVzeHmUqVa+gA4vdcTW5XYdNhE4lhiE3b
	 hphu0aPvncfnw7f04dCh/+GxCSbSwz/av/cYvQbdWAkVH7IUUz0lb9GyQSl61C3oEoqPW
	 VmcC+UEHvJRjSIVn+Lf8IMHJDtuFYPzGnWOyVRsD7gqkH4NLK5FPwYYXgZQGM1v/4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UyfdvkBtC6v0A2eUEOwewNurYB30vdnp2T4SWb7Y6ew=;
	b=GsxvshsF40IL7sZrFmVH2jvt4rWJI0okDO5I06sb7FAzuwXNPnRVJXAPaKWA2fYA8wfL
	 O558eN9674WxOhBgqaJUhNh8hB8/wh8xKuy1ACu9APiYsfGKliLloUo3GlJKBWRI12/7q
	 JXFNoKcv8DNU2MJHh8bg4CyfVVMkXrADFiyxGp26p9rd/auXZXgueRY6V93zlSlL5x20b
	 +B1Z0Uy2SKMvzTXPBjcRKSAbOVgnXpyPJ37brsTbMRtGgQkKleWxyHZr8GD33nd4vC8KZ
	 BPIELa+NXDLY87YEUCrdh27TNUO39Wn/F5ARPV9InX5YmLicLQAFHm13LVfsIF7cKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1cMGyjD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648EB606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 16:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1cMGyjD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EF61F00936;
	Tue, 15 Dec 2026 16:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351010;
	bh=UyfdvkBtC6v0A2eUEOwewNurYB30vdnp2T4SWb7Y6ew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q1cMGyjDt0X9DX8EpTc7YTDm1Eyd7wfsRZAszkVnSrL1APErH+eX3sptRvopaC0PO
	 Nv2jPPjSzNCNP5ugdlbOVOk0Br3oLg6hDi9MrOx9cSP/Rb04IxrYsXSDvN/KI4l36m
	 9QjMtRCf7T5CszuaVzwAbbfLr3/Yptsx7xGjlwfwl82tECEcmg3ZhfRM0iGnPR5M6N
	 7Zaw/AHUXgDli0/oO+8o0s1G0t+Et0MaF9UwX9kciIRH0RhF/AzPC9aRoProUulZbM
	 J1AQDsffparnkFgsonsDBWIcWfnKQ4atX753jpwiQd/wIAlPLAmaScM7jMoQu7hW2C
	 QmBjgAkRlHiZQ==
Message-ID: <sashiko-outbox-271052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] s390/ap: Fix warning about sending uevent in
 non-sleeping context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harald Freudenberger" <freude@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215155753.41848-2-freude@linux.ibm.com>
References: <20261215155753.41848-1-freude@linux.ibm.com>
 <20261215155753.41848-2-freude@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 16:10:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] s390/ap: use-after-free of ap_queue via uncancelled
  assoc_uevent_work
- [Medium] s390/ap: premature or stale SE_ASSOC uevents in
  assoc_uevent_work
--

commit d10d9650c0249c3916b32c46141457c5feb96e4a
Author: Harald Freudenberger <freude@linux.ibm.com>

s390/ap: Fix warning about sending uevent in non-sleeping context

This commit adds a work_struct to struct ap_queue and defers sending SE
association uevents from ap_sm_assoc_wait() to a system workqueue callback,
ap_asynch_se_assoc_uevent_work_fn(), cancelling the work in
ap_queue_prepare_remove().

> diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queu=
e.c
> index bc03b2101e397..bc11dbd6eabf0 100644
> --- a/drivers/s390/crypto/ap_queue.c
> +++ b/drivers/s390/crypto/ap_queue.c
> @@ -438,6 +438,20 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_q=
ueue *aq)
>  	}
>  }
> =20
> +static void ap_asynch_se_assoc_uevent_work_fn(struct work_struct *work)
> +{
> +	struct ap_queue *aq =3D
> +		container_of(work, struct ap_queue, assoc_uevent_work);
> +	unsigned int assoc_idx;
> +
> +	spin_lock_bh(&aq->lock);
> +	assoc_idx =3D aq->assoc_idx;
> +	spin_unlock_bh(&aq->lock);
> +
> +	if (assoc_idx !=3D ASSOC_IDX_INVALID)
> +		ap_send_se_assoc_uevent(&aq->ap_dev, assoc_idx);
> +}
> +
>  /**
>   * ap_sm_assoc_wait(): Test queue for completion of a pending
>   *		       association request.

[Severity: Medium]
Can ap_asynch_se_assoc_uevent_work_fn() emit premature or stale SE_ASSOC
uevents because it only checks assoc_idx !=3D ASSOC_IDX_INVALID?

se_associate_store() sets aq->sm_state =3D AP_SM_STATE_ASSOC_WAIT and stores
the new aq->assoc_idx immediately while the hardware association is still
pending.  If work scheduled by an earlier association is delayed across an
unbind, rebind, and new association request, the worker reads the pending
index and notifies userspace before the association completes (or even if
it fails):

CPU0 (sysfs)                      kworker
se_bind_store(0)
  _ap_queue_init_state()
se_bind_store(1)
se_associate_store(idx2)
  aq->sm_state =3D AP_SM_STATE_ASSOC_WAIT
  aq->assoc_idx =3D idx2
                                  ap_asynch_se_assoc_uevent_work_fn()
                                    spin_lock_bh(&aq->lock)
                                    assoc_idx =3D aq->assoc_idx  /* idx2 */
                                    spin_unlock_bh(&aq->lock)
                                    ap_send_se_assoc_uevent(..., idx2)
                                      <-- premature SE_ASSOC uevent

Error and shutdown paths (ap_queue_prepare_remove(), ap_queue_remove(), and
checkstop/deconfig transitions in ap_scan_domains()) also leave
aq->assoc_idx set, so an already-dequeued worker can emit a spurious
SE_ASSOC uevent for an errored or shutting-down queue.  In addition,
se_bind_store(0) does not cancel assoc_uevent_work, so a worker that has
already snapshotted an old assoc_idx can deliver a stale SE_ASSOC uevent
after a subsequent synchronous SE_BIND=3D1 uevent.

Checking dev_state =3D=3D AP_DEV_STATE_OPERATING, se_bstate =3D=3D AP_BS_Q_=
USABLE,
and sm_state !=3D AP_SM_STATE_ASSOC_WAIT under aq->lock, and cancelling
assoc_uevent_work on unbind, would prevent these out-of-state uevents.

> @@ -478,7 +492,9 @@ static enum ap_sm_wait ap_sm_assoc_wait(struct ap_que=
ue *aq)
>  		pr_debug("queue 0x%02x.%04x associated with %u\n",
>  			 AP_QID_CARD(aq->qid),
>  			 AP_QID_QUEUE(aq->qid), aq->assoc_idx);
> -		ap_send_se_assoc_uevent(&aq->ap_dev, aq->assoc_idx);
> +		/* trigger asynch SE assoc uevent via system_wq */
> +		if (aq->dev_state =3D=3D AP_DEV_STATE_OPERATING)
> +			schedule_work(&aq->assoc_uevent_work);
>  		return AP_SM_WAIT_NONE;
>  	case AP_BS_Q_USABLE_NO_SECURE_KEY:
>  		/* association still pending */

[Severity: Medium]
Can assoc_uevent_work run after struct ap_queue is freed, causing a
use-after-free?

schedule_work(&aq->assoc_uevent_work) does not take a struct device
reference and relies solely on ap_queue_prepare_remove() to cancel the
work.  However, ap_queue_prepare_remove() runs before ap_drv->remove() and
hash_del(&aq->hnode), while se_bind and se_associate sysfs attributes are
still active.  During that window, se_bind_store(0) (or checkstop-off and
config-on transitions in ap_scan_domains()) calls _ap_queue_init_state(aq),
resetting aq->dev_state back to AP_DEV_STATE_OPERATING and allowing
assoc_uevent_work to be re-scheduled after cancel_work_sync() has returned:

CPU0                              CPU1
ap_device_remove()
  ap_queue_prepare_remove()
    aq->dev_state =3D AP_DEV_STATE_SHUTDOWN
    cancel_work_sync(...)
  ap_drv->remove()
                                  se_bind_store(0)
                                    _ap_queue_init_state(aq)
                                      /* dev_state =3D OPERATING */
                                  se_associate_store()
                                    ap_sm_assoc_wait()
                                      schedule_work(&aq->assoc_uevent_work)
  ap_queue_remove()
device_unregister()
  ap_queue_device_release()
    kfree(aq)
                                  ap_asynch_se_assoc_uevent_work_fn()
                                    spin_lock_bh(&aq->lock)
                                      <-- use-after-free

The same use-after-free can happen on an unbound queue if ap_device_probe()
fails after zcrypt_cex4_queue_probe() initializes queue state, since the
probe error path does not call ap_queue_prepare_remove() and later
device_unregister() skips ap_device_remove().  When CONFIG_AP=3Dm,
ap_module_exit() also does not flush or cancel pending assoc_uevent_work
items on system_percpu_wq before unloading ap.ko.

Taking a device reference with get_device(&aq->ap_dev.device) when
schedule_work() queues the work and releasing it in
ap_asynch_se_assoc_uevent_work_fn() (along with cancelling the work on
probe failure and before module unload) would keep aq and the module alive
until the work completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215155753.4184=
8-1-freude@linux.ibm.com?part=3D1
