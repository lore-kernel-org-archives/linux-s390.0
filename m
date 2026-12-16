Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413310;
	b=dQvDfLrbE1CLpG2dnaeSqxWPsw+i4YHbkemeDoVDzdgWV8YAUDUG0lVU3mJIeFBLNt7C
	 G9/KehjJDfluESVi4OkKevdSzmbX+9NInA26qM5Gc/47IjHymr/LdVBf91sNVhLthEKWL
	 BDTCq9AZZF56lfn/kITRepiEF6ToP5HXxettlWfJmevpnrFi4mTtLMRz5xlFpQmtRR3I8
	 atJvOOATzSLjQ3DinALbdtpEiTdqhdnXGCE84DUcOKVZISoi57E7SzPPfmq/jImUav9qy
	 K4y40SJcAI/YX3MEWf9nqUuJeYCjySGzsYoapS1b3cP8QoqmDUNC6CCYxs3LHlA8pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3A6S6MEsflXtx8vd5l9SXIlORvKNnl0Z0hwLJ6N/oAE=;
	b=hkHoJAbxkVfrBUFJqaIET/ViOaVbM5GoxHp2I2KzettLSNQ2AcklN3GlO4opik8YY2LR
	 SCaYJLwDF7nPfnol9beDM9kZ7CXGs1EuaVDI/StworaGtFw9zzmbgsxLW01BuT/XnpWzY
	 WSxM+Tp1pQHcdocrVciV/Xf8Y0xRXDACrNJ8Jv2gcYp2Kq1PaxqOZRQkev/ilyiCxGTco
	 y/uy49Yb4r6JSh81lymKAan3+J1NNYlE/JjsGgQ9aLZj7C3FwDRREYYH/pZNxT94NM94L
	 crTUFcvzlZpNGjIp+BwZ82aoa+AT5cDRfSMeJIFL0Gq1A9UqxZOLeK4VDC422TBCcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuZQLzcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5034606A320
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuZQLzcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259701F01562;
	Wed, 16 Dec 2026 09:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413310;
	bh=3A6S6MEsflXtx8vd5l9SXIlORvKNnl0Z0hwLJ6N/oAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuZQLzcHMkGv+80B44EWEoUudQu9TeGx99Rmia1k6Q7uvmYomky6cFlw/XITeyZv9
	 unFBuR8VByR4C0VwPSdUsAFdmW6T+yPIPUbLYokFCIeeq45Ag9rQVMwQWRsAmcP4Ab
	 ZiTDHmN0SMDnSWIw9LbI/WaiMH6c1+TkQsY0K82qtQKKU5MN1CnzEU4upnsVpTUIsD
	 Vtv2GctcftjGUeTTmJYFhvg0kI1ecyndaEECW13Is6z67xJBqEOUAVblu/5Vg1BkYV
	 AwSPD0BcjZ8cMwJBrfqrMOoAnLSNl/CosEUeLsLiNM7BfaleeYP4SXtiIWrlOhXKjS
	 Wpuh7Mg+kXqGA==
Message-ID: <sashiko-outbox-272640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] s390/ap: Fix warning about sending uevent in
 non-sleeping context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harald Freudenberger" <freude@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216091136.45145-2-freude@linux.ibm.com>
References: <20261216091136.45145-1-freude@linux.ibm.com>
 <20261216091136.45145-2-freude@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 09:28:29 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] s390/ap: cancel_work_sync() in ap_queue_device_release() sleeps
  under spinlock
- [Medium] s390/ap: se_bind_store() blocks unbind in AP_DEV_STATE_ERROR
  and alters ABI
- [Medium] s390/ap: premature, spurious, or reordered SE_ASSOC uevents
- [Medium] s390/ap: ap_module_exit() does not cancel pending
  assoc_uevent_work
- [Medium] s390/ap: assoc_uevent_work can UAF ap_card or unloaded ap.ko
  text
--

commit b99a3e3e0e2cd06302470d97cf5dc6c9467c300c
Author: Harald Freudenberger <freude@linux.ibm.com>

s390/ap: Fix warning about sending uevent in non-sleeping context

This commit adds a work_struct to struct ap_queue to emit the SE
association uevent asynchronously from system_wq instead of calling
ap_send_se_assoc_uevent() directly from atomic context in
ap_sm_assoc_wait(). It also adds dev_state checks to se_bind_store() and
se_associate_store() and cancels the work item in
ap_queue_prepare_remove() and ap_queue_device_release().

> diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queu=
e.c
> index bc03b2101e397..1a731b1ef54bf 100644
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

[Severity: Medium]
Can ap_asynch_se_assoc_uevent_work_fn() emit premature, reordered, or
spurious SE_ASSOC uevents because it only checks
assoc_idx !=3D ASSOC_IDX_INVALID?

se_associate_store() sets aq->sm_state =3D AP_SM_STATE_ASSOC_WAIT and stores
the new aq->assoc_idx immediately while the hardware association is still
pending. If an earlier queued work item runs in that window, it reads the
new index and emits SE_ASSOC before association completes:

CPU0 (sysfs)                        kworker
                                    (assoc_uevent_work queued from assoc 1)
se_bind_store(0) -> unbind
se_bind_store(1) -> bind
se_associate_store(val2)
  aq->sm_state =3D AP_SM_STATE_ASSOC_WAIT
  aq->assoc_idx =3D val2
                                    ap_asynch_se_assoc_uevent_work_fn()
                                      assoc_idx =3D aq->assoc_idx  /* val2 =
*/
                                      ap_send_se_assoc_uevent(..., val2)
                                        <-- premature SE_ASSOC before done

Because se_bind_store() never cancels assoc_uevent_work on unbind or before
calling ap_send_se_bind_uevent(), a preempted worker can also deliver a
stale SE_ASSOC after SE_BIND=3D1. In addition, error and shutdown transitio=
ns
in ap_queue_prepare_remove(), ap_scan_domains(), and state-machine error
paths do not clear aq->assoc_idx, so an already-dequeued worker can emit a
spurious SE_ASSOC after the queue has left AP_DEV_STATE_OPERATING. Checking
aq->dev_state =3D=3D AP_DEV_STATE_OPERATING, aq->se_bstate =3D=3D AP_BS_Q_U=
SABLE,
and aq->sm_state !=3D AP_SM_STATE_ASSOC_WAIT under aq->lock, and cancelling
the work item on unbind, would avoid these races.

[ ... ]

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
Can assoc_uevent_work dereference a freed aq->card in ap_uevent() if it is
scheduled on an unbound queue?

If ap_drv->probe() fails in ap_device_probe(), the error path unhashes aq
without resetting dev_state or sm_state, leaving an unbound queue in
AP_DEV_STATE_OPERATING and AP_SM_STATE_IDLE where writing se_associate can
schedule assoc_uevent_work (similarly, ap_scan_domains() can re-initialize
aq back to AP_DEV_STATE_OPERATING during ap_device_remove()). When
ap_scan_rm_card_dev_and_queue_devs() later unregisters the unbound queue
and its parent ap_card, device_del() skips ap_queue_prepare_remove() and
drops the parent ap_card references before ap_queue_device_release() runs:

CPU0 (card remove)                    kworker
device_unregister(&aq->ap_dev.device)
  device_del()  /* drops ac refs */
  /* release deferred by other ref */
device_unregister(&ac->ap_dev.device)
  ap_card_device_release()
    kfree(ac)
                                      ap_asynch_se_assoc_uevent_work_fn()
                                        kobject_uevent_env() -> ap_uevent()
                                          aq->card->hwinfo
                                            <-- use-after-free

Any transient reference on aq->ap_dev.device (for example from a concurrent
bus_for_each_dev() walk) defers ap_queue_device_release(), allowing ac to
be freed while assoc_uevent_work still invokes ap_uevent().

[Severity: Medium]
Does ap_module_exit() leave queued assoc_uevent_work items running after
ap.ko is unloaded when CONFIG_AP=3Dm?

If an unbound queue left in AP_DEV_STATE_OPERATING and AP_SM_STATE_IDLE
(such as after an ap_device_probe() failure) has assoc_uevent_work queued
on system_percpu_wq, rmmod ap runs ap_module_exit() without unregistering
existing ap_queue devices or cancelling pending work items. The worker can
then execute ap_asynch_se_assoc_uevent_work_fn() after the module text has
been freed.

[ ... ]

> @@ -955,9 +971,16 @@ static ssize_t se_bind_store(struct device *dev,
>  	if (rc)
>  		return rc;
> =20
> +	/* lock this ap to have fetch and update in an atomic way */
> +	spin_lock_bh(&aq->lock);
> +
> +	if (aq->dev_state !=3D AP_DEV_STATE_OPERATING) {
> +		rc =3D -ENODEV;
> +		goto error;
> +	}
> +
>  	if (!value) {
>  		/* Unbind. Set F bit arg and trigger RAPQ */
> -		spin_lock_bh(&aq->lock);
>  		__ap_flush_queue(aq);
>  		aq->rapq_fbit =3D 1;
>  		_ap_queue_init_state(aq);

[Severity: Medium]
Does checking aq->dev_state !=3D AP_DEV_STATE_OPERATING before the !value
branch break unbind recovery when a queue is in AP_DEV_STATE_ERROR?

Previously, writing 0 to se_bind flushed the queue and called
_ap_queue_init_state() to reset and recover it immediately, even after an
error transition such as an out-of-band bind state reset in
ap_sm_assoc_wait(). With this check in place, unbind returns -ENODEV until
the periodic 30-second ap_scan_domains() scan recovers the queue.

This also changes the sysfs behavior of both se_bind_store() and
se_associate_store() for non-operating states without mentioning it in the
commit message.

[ ... ]

> @@ -1170,6 +1195,8 @@ static void ap_queue_device_release(struct device *=
dev)
>  {
>  	struct ap_queue *aq =3D to_ap_queue(dev);
> =20
> +	cancel_work_sync(&aq->assoc_uevent_work);
> +
>  	spin_lock_bh(&ap_queues_lock);
>  	hash_del(&aq->hnode);
>  	spin_unlock_bh(&ap_queues_lock);

[Severity: High]
Can cancel_work_sync() in ap_queue_device_release() sleep in atomic context
under zcrypt_list_lock?

zcrypt_pick_queue() acquires a reference via
get_device(&zq->queue->ap_dev.device) and releases zcrypt_list_lock while a
request executes. If the AP queue is unregistered concurrently,
zcrypt_queue_unregister() drops its references without waiting for
in-flight requests, leaving the finishing request holding the final device
reference and dropping it under spin_lock(&zcrypt_list_lock):

  zcrypt_rsa_modexpo()
    spin_lock(&zcrypt_list_lock)
    zcrypt_drop_queue()
      put_device(&zq->queue->ap_dev.device)
        ap_queue_device_release()
          cancel_work_sync(&aq->assoc_uevent_work)  <-- might_sleep()

Because __cancel_work_sync() unconditionally calls might_sleep() for non-BH
work items (and may block in __flush_work()), this triggers a
sleeping-in-atomic-context bug on concurrent AP queue hot-unplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216091136.4514=
5-1-freude@linux.ibm.com?part=3D1
